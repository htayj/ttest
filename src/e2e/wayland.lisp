(in-package #:ttest)

(defun e2e-wayland-environment (context)
  (append (remove-if (lambda (pair)
                       (member (car pair) '("DISPLAY" "WAYLAND_DISPLAY" "SWAYSOCK" "DBUS_SESSION_BUS_ADDRESS"
                                            "XAUTHORITY" "FONTCONFIG_PATH") :test #'equal))
                     (e2e-context-value context :launch-environment))
          (e2e-owned-environment context)
          (e2e-context-value context :wayland-environment)))

(defun e2e-wayland-command (context arguments)
  (append '("env" "-u" "DISPLAY" "-u" "WAYLAND_DISPLAY" "-u" "WAYLAND_SOCKET" "-u" "SWAYSOCK"
            "-u" "DBUS_SESSION_BUS_ADDRESS" "-u" "XAUTHORITY" "-u" "FONTCONFIG_PATH"
            "-u" "FOOT_CLIENT_PID" "-u" "KITTY_LISTEN_ON" "-u" "GHOSTTY_RESOURCES_DIR")
          (loop for (key . value) in (e2e-wayland-environment context)
                collect (format nil "~A=~A" key value))
          arguments))

(defun e2e-wayland-run (context arguments &key input)
  (uiop:run-program (e2e-supervised-command (e2e-wayland-command context (append '("timeout" "5") arguments)))
                    :input input :output :string :error-output :string))

(defun e2e-wayland-json (context arguments)
  (com.inuoe.jzon:parse (e2e-wayland-run context arguments)))

(defun e2e-wayland-sway (context command)
  (let ((reply (e2e-wayland-json context (list "swaymsg" "-r" command))))
    (unless (and (plusp (length reply))
                 (every (lambda (item) (gethash "success" item)) reply))
      (control-fail "Owned compositor rejected a window action"))
    reply))

(defun e2e-wayland-nodes (node)
  (cons node (loop for field in '("nodes" "floating_nodes")
                   append (loop for child across (gethash field node #())
                                append (e2e-wayland-nodes child)))))

(defun e2e-wayland-tree (context)
  (e2e-wayland-nodes (e2e-wayland-json context '("swaymsg" "-r" "-t" "get_tree"))))

(defun e2e-wayland-rectangle (object)
  (loop for key in '("x" "y" "width" "height") collect (gethash key object)))

(defun e2e-start-wayland (context)
  (uiop:run-program (list "python3" "-I" (namestring (merge-pathnames "scripts/e2e-dispatch.py" (system-root)))
                          "--check"))
  (when (e2e-context-value context :wayland-process)
    (control-fail "Context already owns a compositor"))
  (let* ((work (uiop:ensure-directory-pathname (e2e-context-value context :work-directory)))
         (runtime (merge-pathnames "runtime/" work))
         (config (merge-pathnames "config/sway.conf" work))
         (fonts (e2e-context-value context :fontconfig))
         (fd nil))
    (e2e-owned-environment context)
    (unless (and fonts (probe-file fonts)) (control-fail "Pinned fontconfig is required"))
    (when (probe-file config) (control-fail "Wayland work directory must be fresh"))
    (setf fd (sb-posix:open (namestring runtime) sb-posix:o-rdonly)
          (e2e-context-value context :wayland-runtime-fd) fd)
    (let ((alias (format nil "/proc/~D/fd/~D" (sb-posix:getpid) fd)))
      (setf (e2e-context-value context :wayland-environment)
            (list (cons "XDG_RUNTIME_DIR" alias)
                  (cons "FONTCONFIG_FILE" (namestring fonts))
                  (cons "WLR_BACKENDS" "headless") (cons "WLR_RENDERER" "pixman")
                  (cons "WLR_LIBINPUT_NO_DEVICES" "1")
                  (cons "TTEST_E2E_WAYLAND_HARNESS" "1")))
      (with-open-file (stream config :direction :output :if-exists :error)
        (format stream "output HEADLESS-1 mode 1920x1200@60Hz~%output HEADLESS-1 scale 1~%default_border none~%default_floating_border none~%focus_follows_mouse no~%input * xkb_layout us~%")
        (if (e2e-context-value context :escape-hold)
            (format stream "input * repeat_delay 250~%input * repeat_rate 0~%")
            (format stream "input * repeat_delay 0~%"))
        (format stream "seat seat0 hide_cursor 0~%font pango:DejaVu Sans Mono 12~%xwayland disable~%for_window [app_id=\"^ttest-.*\"] floating enable~%"))
      (handler-case
          (let ((process (e2e-launch-owned-program
                          (e2e-wayland-command context
                            (list "sway" "--unsupported-gpu" "-c" (namestring config)))
                          :input nil :output (merge-pathnames "logs/sway.log" work)
                          :error-output :output :if-output-exists :supersede))
                (deadline (deadline-after 10)))
            (setf (e2e-context-value context :wayland-process) process)
            (loop
              (unless (uiop:process-alive-p process) (control-fail "Owned sway exited during startup"))
              (let ((wayland (remove-if (lambda (path) (string= (or (pathname-type path) "") "lock"))
                                       (directory (merge-pathnames "wayland-*" runtime))))
                    (ipc (directory (merge-pathnames "sway-ipc.*.sock" runtime))))
                (when (and (= (length wayland) 1) (= (length ipc) 1))
                  (setf (e2e-context-value context :wayland-environment)
                        (append (e2e-context-value context :wayland-environment)
                                (list (cons "WAYLAND_DISPLAY" (file-namestring (first wayland)))
                                      (cons "SWAYSOCK" (format nil "~A/~A" alias (file-namestring (first ipc)))))))
                  (e2e-wayland-start-seat context)
                  (e2e-wayland-start-events context)
                  (return context)))
              (unless (plusp (seconds-until deadline)) (control-fail "Owned sway startup timed out"))
              (sleep 0.02)))
        (error (condition) (e2e-stop-wayland context) (error condition))))))

(defun e2e-wayland-seat-pin (context)
  (let ((name "ttest-e2e-wayland-seat"))
    (if (e2e-context-value context :render-policy)
        (or (find name (getf (e2e-policy-data context) :helper-pins)
                  :key (lambda (pin) (getf pin :program)) :test #'equal)
            (control-fail "Wayland seat helper missing from render policy"))
        (e2e-program-pin name))))

(defun e2e-wayland-stop-seat (context)
  (let ((process (e2e-context-value context :wayland-seat-process)))
    (when process
      (ignore-errors
        (let ((input (uiop:process-info-input process)))
          (when input
            (format input "quit~%")
            (finish-output input))))
      (with-e2e-cleanup-attempts (attempt)
        (attempt (e2e-stop-process process))
        (attempt (let ((input (uiop:process-info-input process))) (when input (close input :abort t))))
        (attempt (let ((output (uiop:process-info-output process))) (when output (close output))))
        (setf (e2e-context-value context :wayland-seat-process) nil
              (e2e-context-value context :wayland-held-buttons) nil)))))

(defun e2e-wayland-start-seat (context)
  (when (e2e-context-value context :wayland-seat-process)
    (control-fail "Wayland seat helper is already running"))
  (let* ((work (e2e-context-value context :work-directory))
         (pin (e2e-wayland-seat-pin context))
         (process (e2e-launch-owned-program
                   (e2e-wayland-command context (list (getf pin :file) "--isolated-headless-sway" "1920" "1200"))
                   :input :stream :output :stream
                   :error-output (merge-pathnames "logs/wayland-seat.stderr" work)))
         (ready nil))
    (setf (e2e-context-value context :wayland-seat-process) process
          (e2e-context-value context :wayland-held-buttons) nil
          (e2e-context-value context :wayland-seat-failure) nil)
    (unwind-protect
         (let ((line (handler-case
                         (sb-ext:with-timeout 5
                           (read-line (uiop:process-info-output process) nil nil))
                       (sb-ext:timeout () (control-fail "Wayland seat helper startup timed out")))))
           (unless (equal "ready" line)
             (control-fail "Wayland seat helper failed to start: ~S" line))
           (setf ready t)
           process)
      (unless ready (e2e-wayland-stop-seat context)))))

(defun e2e-wayland-seat-request (context args &optional (deadline (deadline-after 5)) observe)
  (when (e2e-context-value context :wayland-seat-failure)
    (control-fail "Wayland seat helper failed: ~A" (e2e-context-value context :wayland-seat-failure)))
  (let* ((process (or (e2e-context-value context :wayland-seat-process)
                      (control-fail "Wayland seat helper is not running")))
         (input (uiop:process-info-input process))
         (remaining (seconds-until deadline))
         (completed nil)
         (failure nil))
    (unwind-protect
         (handler-case
             (sb-ext:with-timeout remaining
               (unless (plusp remaining) (control-fail "Wayland seat helper deadline expired"))
               (format input "~{~A~^ ~}~%" args)
               (finish-output input)
               (when observe (funcall observe))
               (let ((reply (or (read-line (uiop:process-info-output process) nil nil)
                                (control-fail "Wayland seat helper exited: ~S" args))))
                 (when (uiop:string-prefix-p "err " reply)
                   (control-fail "Wayland seat helper rejected ~S: ~A" args reply))
                 (setf completed t)
                 reply))
           (sb-ext:timeout ()
             (setf failure (format nil "Wayland seat helper deadline expired: ~S" args))
             (control-fail "~A" failure))
           (error (condition) (setf failure condition) (error condition)))
      (unless completed
        (setf (e2e-context-value context :wayland-seat-failure)
              (or failure (format nil "Interrupted during ~S" args)))
        (e2e-wayland-stop-seat context)))))

(defun e2e-wayland-pointer-move (context x y)
  (unless (equal "ok" (e2e-wayland-seat-request context (list "move" x y)))
    (control-fail "Invalid Wayland pointer move reply"))
  t)

(defun e2e-wayland-pointer-button-name (button)
  (case button (:left "left") (:middle "middle") (:right "right")))

(defun e2e-wayland-pointer-button (context button down)
  (let ((name (or (e2e-wayland-pointer-button-name button)
                  (control-fail "Unsupported Wayland pointer button: ~S" button))))
    (when down
      (pushnew button (e2e-context-value context :wayland-held-buttons) :test #'eq))
    (unless (equal "ok" (e2e-wayland-seat-request context (list "button" (if down "down" "up") name)))
      (control-fail "Invalid Wayland pointer button reply"))
    (unless down
      (setf (e2e-context-value context :wayland-held-buttons)
            (remove button (e2e-context-value context :wayland-held-buttons) :test #'eq))))
  t)

(defun e2e-wayland-pointer-wheel (context event)
  (let ((direction (ecase event (:wheel-up "up") (:wheel-down "down"))))
    (unless (equal "ok" (e2e-wayland-seat-request context (list "wheel" direction)))
      (control-fail "Invalid Wayland pointer wheel reply")))
  t)

(defun e2e-wayland-pointer-state (context)
  (let* ((reply (e2e-wayland-seat-request context '("state")))
         (parts (uiop:split-string reply)))
    (unless (and (= 4 (length parts)) (equal "state" (first parts)))
      (control-fail "Invalid Wayland pointer state reply: ~S" reply))
    (list :x (parse-integer (second parts))
          :y (parse-integer (third parts))
          :held-mask (parse-integer (fourth parts)))))

(defun e2e-wayland-pointer-release-all (context)
  (when (e2e-context-value context :wayland-seat-process)
    (let ((reply (e2e-wayland-seat-request context '("release-all"))))
      (unless (uiop:string-prefix-p "ok " reply)
        (control-fail "Invalid Wayland pointer release-all reply: ~S" reply)))
    (setf (e2e-context-value context :wayland-held-buttons) nil)
    (let ((state (e2e-wayland-pointer-state context)))
      (unless (eql 0 (getf state :held-mask))
        (control-fail "Wayland pointer buttons remained held after release-all: ~S" state))))
  t)

(defun e2e-stop-wayland (context)
  (let ((fd (e2e-context-value context :wayland-runtime-fd))
        (failure nil))
    (unwind-protect
         (progn
           (handler-case (e2e-wayland-stop-seat context)
             (error (condition) (unless failure (setf failure condition))))
           (dolist (key '(:wayland-event-process :wayland-process))
             (handler-case (e2e-stop-process (e2e-context-value context key))
               (error (condition) (unless failure (setf failure condition))))
             (setf (e2e-context-value context key) nil)))
      (when fd (sb-posix:close fd))
      (setf (e2e-context-value context :observe-geometry-events) nil
            (e2e-context-value context :wayland-runtime-fd) nil
            (e2e-context-value context :wayland-environment) nil))
    (when failure (error failure)))
  t)

(defun e2e-wayland-start-events (context)
  (let ((log (merge-pathnames "logs/sway-events.jsonl" (e2e-context-value context :work-directory))))
    (setf (e2e-context-value context :wayland-event-log) log
          (e2e-context-value context :wayland-event-process)
          (e2e-launch-owned-program
           (e2e-wayland-command context '("stdbuf" "-oL" "swaymsg" "-m" "-r" "-t" "subscribe" "[\"window\",\"output\"]"))
           :input nil :output log :error-output (merge-pathnames "logs/sway-events.stderr" (e2e-context-value context :work-directory)))
          (e2e-context-value context :observe-geometry-events) #'e2e-wayland-observe-events)
    (unless (uiop:process-alive-p (e2e-context-value context :wayland-event-process))
      (control-fail "Owned sway event subscriber exited"))
    log))

(defun e2e-wayland-observe-events (context &key (measure t))
  (let ((process (e2e-context-value context :wayland-event-process)))
    (unless (and process (uiop:process-alive-p process))
      (control-fail "Owned sway event receiver is unavailable")))
  (let* ((path (e2e-context-value context :wayland-event-log))
         (text (and path (probe-file path) (uiop:read-file-string path)))
         (end (and text (position #\Newline text :from-end t)))
         (offset (e2e-context-value context :wayland-event-offset 0)))
    (when (and end (> (1+ end) offset))
      (dolist (line (e2e-x11-lines (subseq text offset (1+ end))))
        (let* ((event (com.inuoe.jzon:parse line))
               (node (gethash "container" event)))
          (when (gethash "change" event)
            (push (list :change (gethash "change" event)
                        :id (and node (gethash "id" node))
                        :rectangle (and node (e2e-wayland-rectangle (gethash "rect" node))))
                  (gethash :wayland-events context)))))
      (setf (e2e-context-value context :wayland-event-offset) (1+ end)))
    (when (and measure (e2e-context-value context :window) (e2e-context-value context :text-rectangle))
      (let ((measurement (foot-e2e-measure-geometry :foot context)))
        (e2e-observe-geometry context (getf measurement :geometry) (getf measurement :rectangle)
                              (getf measurement :client))))
    (reverse (e2e-context-value context :wayland-events))))

(defun e2e-wayland-key-probe-p (text)
  ;; Bind each key to the receiver's last effective state. Accept duplicate
  ;; modifier notifications, never extra key events or an uncleared lock.
  (let ((state nil) (events nil))
    (dolist (line (e2e-x11-lines text))
      (cond ((uiop:string-prefix-p "mods " line) (setf state (subseq line 5)))
            ((uiop:string-prefix-p "key " line) (push (cons (subseq line 4) state) events))))
    (and (equal state "0 0 0 0")
         (equal (mapcar #'car (reverse events))
                '("a 1" "a 0" "Control_L 1" "c 1" "c 0" "Control_L 0"
                  "Caps_Lock 1" "Caps_Lock 0" "A 1" "A 0" "Caps_Lock 1" "Caps_Lock 0"
                  "Num_Lock 1" "Num_Lock 0" "KP_0 1" "KP_0 0" "Num_Lock 1" "Num_Lock 0"
                  "Control_L 1" "z 1" "z 0" "Control_L 0"
                  "Hyper_R 1" "Meta_R 1" "a 1" "a 0" "Meta_R 0" "Hyper_R 0" "Up 1" "Up 0"))
         (equal (loop for (key . mask) in (reverse events)
                      when (member key '("a 1" "c 1" "A 1" "KP_0 1" "z 1" "Up 1") :test #'equal)
                        collect mask)
                '("0 0 0 0" "4 0 0 0" "0 0 2 0" "0 0 16 0" "4 0 0 1" "160 0 0 0" "0 0 0 0")))))

(defun e2e-wayland-hold-escape (context &optional observe)
  (unless (and (e2e-context-value context :escape-hold)
               (equal "ok" (e2e-wayland-seat-request context '("hold-escape" 725) (deadline-after 3) observe)))
    (control-fail "No isolated Escape hold")))

(defun e2e-wayland-hold-probe-p (text)
  ;; The preceding key probe ended with a focused, unmodified keyboard.
  (let ((events nil))
    (dolist (line (e2e-x11-lines text))
      (cond ((uiop:string-prefix-p "key " line) (push line events))
            ((or (uiop:string-prefix-p "focus " line)
                 (and (uiop:string-prefix-p "mods " line) (not (equal "mods 0 0 0 0" line))))
             (return-from e2e-wayland-hold-probe-p nil))))
    (equal (reverse events) '("key Escape 1" "key Escape 0"))))

(defun e2e-wayland-calibrate-input (context)
  (let* ((work (e2e-context-value context :work-directory))
         (name (concatenate 'string (foot-e2e-app-id context) "-receiver"))
         (log (merge-pathnames "logs/wayland-receiver.log" work))
         (receiver (make-e2e-context :work-directory (merge-pathnames "receiver/" work)))
         (process nil) (clipboard nil) (pointer-proof nil) (hold-proof nil))
    (unwind-protect
         (progn
           (ensure-directories-exist (merge-pathnames "receiver/identity" work))
           (setf process (e2e-launch-owned-program
                          (e2e-wayland-command context (list "ttest-e2e-wayland-receiver" name))
                          :context receiver :input nil :output log :error-output (merge-pathnames "logs/wayland-receiver.stderr" work)))
           (let ((node (e2e-calibration-wait
                        (lambda ()
                          (find-if (lambda (node) (and (equal (gethash "app_id" node) name)
                                                       (eql (gethash "pid" node) (e2e-context-value receiver :pid))))
                                   (e2e-wayland-tree context))))))
             (e2e-wayland-sway context (format nil "[con_id=~D] focus" (gethash "id" node)))
             (e2e-calibration-wait (lambda () (search "focus enter" (uiop:read-file-string log))))
             (foot-e2e-type context :a nil)
             (foot-e2e-type context :c '(:control))
             (foot-e2e-type context :a nil '(:caps-lock))
             (foot-e2e-type context :kp-0 nil '(:num-lock))
             (foot-e2e-type context :y '(:control) nil :second-group)
             (foot-e2e-type context :a '(:hyper :meta) nil :hyper-meta)
             (foot-e2e-type context :up nil)
             (e2e-calibration-wait
              (lambda () (search (format nil "key Up 0~%") (uiop:read-file-string log))))
             (unless (e2e-wayland-key-probe-p (uiop:read-file-string log))
               (control-fail "Independent Wayland receiver observed wrong keys or modifier states"))
             (when (e2e-context-value context :escape-hold)
               (let ((offset (length (uiop:read-file-string log))) (start (get-internal-real-time)))
                 (e2e-wayland-hold-escape context)
                 (let* ((elapsed (round (* 1000 (- (get-internal-real-time) start)) internal-time-units-per-second))
                        (events (e2e-calibration-wait
                                 (lambda ()
                                   (let ((text (subseq (uiop:read-file-string log) offset)))
                                     (and (search (format nil "key Escape 0~%") text) text))))))
                   (unless (and (<= 700 elapsed 1100) (e2e-wayland-hold-probe-p events))
                     (control-fail "Independent Wayland receiver did not confirm one Escape hold"))
                   (setf hold-proof (list :receiver name :pid (e2e-context-value receiver :pid)
                                          :events events :elapsed-ms elapsed :helper (e2e-wayland-seat-pin context)
                                          :observer (e2e-program-pin "ttest-e2e-wayland-receiver"))))))
             (e2e-wayland-sway context (format nil "[con_id=~D] resize set width 128 px height 96 px" (gethash "id" node)))
             (e2e-calibration-wait
              (lambda ()
                (let ((candidate (find (gethash "id" node) (e2e-wayland-tree context)
                                       :key (lambda (item) (gethash "id" item)))))
                  (and candidate
                       (equal '(128 96) (cddr (e2e-wayland-rectangle (gethash "rect" candidate))))
                       (search (format nil "committed 128 96~%") (uiop:read-file-string log))))))
             (e2e-wayland-sway context "output HEADLESS-1 mode 1900x1200@60Hz")
             (e2e-calibration-wait (lambda () (search "output mode 1900 1200 " (uiop:read-file-string log))))
             (e2e-wayland-sway context "output HEADLESS-1 mode 1920x1200@60Hz")
             (e2e-calibration-wait (lambda ()
                                     (let* ((text (uiop:read-file-string log))
                                            (changed (search "output mode 1900 1200 " text)))
                                       (and changed (search "output mode 1920 1200 " text :start2 changed)))))
             (setf (e2e-context-value context :wayland-geometry-proof)
                   (list :receiver name :events (uiop:read-file-string log)
                         :window-configure '(128 96) :output-modes '((1900 1200) (1920 1200))
                         :attribution :sway-events-and-sampled-window :continuous-server-fence nil))
             (let* ((candidate (or (find (gethash "id" node) (e2e-wayland-tree context)
                                         :key (lambda (item) (gethash "id" item)))
                                   (control-fail "Independent Wayland receiver absent before pointer calibration")))
                    (rect (e2e-wayland-rectangle (gethash "rect" candidate)))
                    (rx (first rect)) (ry (second rect)))
               (unless (and (equal '(128 96) (cddr rect)) (plusp rx) (plusp ry))
                 (control-fail "Independent Wayland receiver geometry invalid for pointer calibration: ~S" rect))
               (e2e-wayland-sway context (format nil "[con_id=~D] focus" (gethash "id" node)))
               (e2e-wayland-pointer-move context 0 0)
               (e2e-wayland-pointer-move context (+ rx 20) (+ ry 14))
               (e2e-calibration-wait
                (lambda () (search (format nil "pointer enter 20 14~%") (uiop:read-file-string log))))
               (e2e-wayland-pointer-move context (+ rx 35) (+ ry 28))
               (e2e-calibration-wait
                (lambda () (search (format nil "pointer motion 35 28~%") (uiop:read-file-string log))))
               (e2e-wayland-pointer-button context :left t)
               (e2e-calibration-wait
                (lambda () (search (format nil "pointer button left 1~%") (uiop:read-file-string log))))
               (e2e-wayland-pointer-button context :left nil)
               (e2e-calibration-wait
                (lambda () (search (format nil "pointer button left 0~%") (uiop:read-file-string log))))
               (e2e-wayland-pointer-release-all context)
               (let ((state (e2e-wayland-pointer-state context)))
                 (unless (and (eql (+ rx 35) (getf state :x)) (eql (+ ry 28) (getf state :y))
                              (eql 0 (getf state :held-mask)))
                   (control-fail "Wayland seat helper state disagrees after calibration: ~S" state)))
               (setf pointer-proof
                     (list :receiver name :pid (e2e-context-value receiver :pid)
                           :enter '(20 14) :motion '(35 28) :button :left :released t
                           :events (uiop:read-file-string log)
                           :helper (e2e-program-pin "ttest-e2e-wayland-seat")
                           :observer (e2e-program-pin "ttest-e2e-wayland-receiver"))))
             (setf clipboard
                   (e2e-launch-owned-program
                    (e2e-wayland-command context '("wl-copy" "--foreground" "--primary"))
                    :input (make-string-input-stream "independent-WAYLAND-clipboard") :output nil :error-output nil))
             (e2e-calibration-wait
              (lambda () (equal "independent-WAYLAND-clipboard"
                                (ignore-errors (e2e-wayland-run context '("wl-paste" "--primary" "--no-newline"))))))
             (e2e-capability-records
              (list :key (list :receiver name :pid (e2e-context-value receiver :pid)
                               :events (uiop:read-file-string log) :helper (e2e-program-pin "ttest-e2e-wayland-seat")
                               :observer (e2e-program-pin "ttest-e2e-wayland-receiver"))
                    :escape-hold hold-proof
                    :paste-primary '(:owner :wl-copy :receiver :wl-paste :selection :primary
                                     :exact "independent-WAYLAND-clipboard")
                    :mouse pointer-proof
                    :mouse-pixel pointer-proof
                    :focus (list :receiver name :enter t)
                    :resize (e2e-context-value context :wayland-geometry-proof)))))
      (ignore-errors (e2e-wayland-pointer-release-all context))
      (ignore-errors (e2e-wayland-sway context "output HEADLESS-1 mode 1920x1200@60Hz"))
      (e2e-stop-process clipboard)
      (e2e-stop-process process))))

(defun call-with-e2e-wayland (context function)
  (unwind-protect (progn (e2e-start-wayland context) (funcall function context))
    (e2e-stop-wayland context)))
