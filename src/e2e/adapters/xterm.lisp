(in-package #:ttest)

(defparameter *e2e-x11-palette*
  '("000000" "cd0000" "00cd00" "cdcd00" "0000ee" "cd00cd" "00cdcd" "e5e5e5"
    "7f7f7f" "ff0000" "00ff00" "ffff00" "5c5cff" "ff00ff" "00ffff" "ffffff"))

(defun e2e-x11-command (argv &key (ignore-error-status nil) (external-format :default))
  (uiop:run-program (e2e-supervised-command (append '("timeout" "5") argv)) :output :string :error-output :string
                    :external-format external-format :ignore-error-status ignore-error-status))

(defun e2e-primary-drain (stream buffer &optional (limit 1024))
  (when stream
    (loop repeat 4096 while (listen stream)
          for character = (read-char-no-hang stream nil nil)
          while character
          do (when (< (length buffer) limit) (vector-push-extend character buffer)))))

(defun e2e-primary-command (argv deadline owner &optional (output-limit 1024))
  (let ((start (get-internal-real-time))
        (out (make-array 0 :element-type 'character :adjustable t :fill-pointer 0))
        (err (make-array 0 :element-type 'character :adjustable t :fill-pointer 0))
        (status :deadline) (process nil))
    (unwind-protect
         (when (plusp (seconds-until deadline))
           (setf process (e2e-launch-owned-program argv :output :stream :error-output :stream))
           (loop
             (e2e-primary-drain (uiop:process-info-output process) out output-limit)
             (e2e-primary-drain (uiop:process-info-error-output process) err)
             (cond ((not (uiop:process-alive-p owner)) (setf status :owner-exited) (return))
                   ((not (plusp (seconds-until deadline))) (return))
                   ((and (not (uiop:process-alive-p process))
                         (not (listen (uiop:process-info-output process)))
                         (not (listen (uiop:process-info-error-output process))))
                    (setf status (uiop:wait-process process)) (return)))
             (sleep (min 0.005 (seconds-until deadline)))))
      (when process (e2e-stop-process process)))
    (list :status status :stdout (coerce out 'simple-string) :stderr (coerce err 'simple-string)
          :elapsed-ms (round (* 1000 (/ (- (get-internal-real-time) start) internal-time-units-per-second))))))

(defun e2e-x11-acquire-primary (context owner text &key (deadline (deadline-after 2))
                                                    (reader '("xclip" "-selection" "primary" "-out"))
                                                    (state-reader '("ttest-e2e-xevent" "--state")))
  (let ((start (get-internal-real-time)) (attempts nil) (state nil) (success nil)
        (owner-error (make-array 0 :element-type 'character :adjustable t :fill-pointer 0)))
    (unwind-protect
         (progn
           (setf state (e2e-primary-command state-reader deadline owner))
           (loop while (and (uiop:process-alive-p owner) (plusp (seconds-until deadline)))
                 for result = (e2e-primary-command reader deadline owner (max 1024 (1+ (length text))))
                 for exact = (and (eql 0 (getf result :status)) (string= text (getf result :stdout)))
                 do (setf (getf result :stdout) (subseq (getf result :stdout) 0 (min 1024 (length (getf result :stdout)))))
                    (push result attempts)
                    (when (> (length attempts) 8) (setf attempts (subseq attempts 0 8)))
                    (when exact
                      (setf state (e2e-primary-command state-reader deadline owner))
                      (when (and (uiop:process-alive-p owner) (plusp (seconds-until deadline)))
                        (setf success t) (return)))
                    (e2e-primary-drain (uiop:process-info-error-output owner) owner-error)
                    (sleep (min 0.01 (seconds-until deadline)))))
      (e2e-primary-drain (uiop:process-info-error-output owner) owner-error)
      (let ((diagnostic (list :success success :owner-pid (uiop:process-info-pid owner)
                              :owner-live (uiop:process-alive-p owner)
                              :owner-status (unless (uiop:process-alive-p owner) (uiop:wait-process owner))
                              :owner-stderr (coerce owner-error 'simple-string) :selection-state state
                              :elapsed-ms (round (* 1000 (/ (- (get-internal-real-time) start)
                                                           internal-time-units-per-second)))
                              :readers (reverse attempts))))
        (setf (e2e-context-value context :primary-diagnostic) diagnostic)
        (when (e2e-context-value context :work-directory)
          (with-open-file (stream (merge-pathnames "primary-diagnostic.lisp" (e2e-context-value context :work-directory))
                                  :direction :output :if-exists :supersede)
            (write diagnostic :stream stream :readably t)))
        (unless success (control-fail "PRIMARY acquisition failed: ~S" diagnostic))))
    t))

(defun e2e-x11-input-state ()
  (let* ((*read-eval* nil)
         (state (read-from-string (e2e-x11-command '("ttest-e2e-xevent" "--state")))))
    (unless (and (recognized-plist-p state '(:mask :keys-held :primary :clipboard))
                 (every (lambda (key) (typep (getf state key) '(integer 0)))
                        '(:mask :keys-held :primary :clipboard)))
      (control-fail "Invalid independent X11 input state"))
    state))

(defun e2e-x11-assert-input-released ()
  (let ((state (e2e-x11-input-state)))
    (unless (every (lambda (key) (zerop (getf state key))) '(:mask :keys-held :primary :clipboard))
      (control-fail "Owned X11 input or selection survived cleanup: ~S" state))
    state))

(defun e2e-x11-number (text)
  (parse-integer (string-trim '(#\Space #\Tab #\Newline #\Return) text)))

(defun e2e-x11-lines (text)
  (remove "" (uiop:split-string text :separator '(#\Newline #\Return)) :test #'equal))

(defun e2e-x11-safe-name (value)
  (unless (and (stringp value) (plusp (length value))
               (every (lambda (c) (or (alphanumericp c) (find c "-_"))) value))
    (control-fail "Unsafe X11 instance name"))
  value)

(defun e2e-x11-config-file (context name text)
  (let ((path (merge-pathnames name (e2e-context-value context :config-directory))))
    (ensure-directories-exist path)
    (with-open-file (out path :direction :output :if-exists :error :external-format :utf-8)
      (write-string text out))
    path))

(defun e2e-x11-spec (adapter context argv &key files (inset 0) (spare 0) (top 0) (paste :middle))
  (let ((name (e2e-x11-safe-name (e2e-context-value context :window-class))))
    (setf (e2e-context-value context :x11-inset) inset
          (e2e-context-value context :x11-spare) spare
          (e2e-context-value context :x11-top) top
          (e2e-context-value context :x11-paste) paste
          (e2e-context-value context :insets) (list inset (+ inset top) (+ inset spare) (+ inset spare))
          (e2e-context-value context :measure-geometry) #'e2e-x11-measure-geometry
          (e2e-context-value context :observe-geometry-events) #'e2e-x11-observe-events
          (e2e-context-value context :x11-render-settings)
          (list :schema 1 :adapter adapter :template 1 :window-class :window-class
                :font "DejaVu Sans Mono" :faces '("Book" "Bold" "Oblique" "Bold Oblique")
                :size 12 :dpi 96 :palette (copy-list *e2e-x11-palette*)
                :foreground "ffffff" :background "000000" :geometry '(24 80)
                :inset inset :spare spare :paste paste
                :render-profile (e2e-context-value context :render-profile :m3-static)))
    (unless (eql 0 top)
      (setf (getf (e2e-context-value context :x11-render-settings) :top) top))
    (list :argv argv :env (e2e-owned-environment context) :config-files files
          :discovery (list :pid :owned-process :class (or (e2e-context-value context :x11-class) name))
          :capabilities (e2e-ready-capabilities context))))

(defun e2e-native-dump-spec (spec context runner-argv &optional (enabled (link-observer-argv-p runner-argv)))
  (when enabled
    (let* ((control (second (member "--control" runner-argv :test #'equal)))
           (alias (and control (uiop:string-prefix-p "unix:/proc/" control)
                       (uiop:pathname-directory-pathname (subseq control 5))))
           (work (e2e-context-value context :work-directory)))
      (unless (and alias (equal (truename alias) (truename work)))
        (control-fail "Native readback requires the control listener in this instance directory"))
      (setf (cdr (assoc "XDG_RUNTIME_DIR" (getf spec :env) :test #'equal))
            (namestring (merge-pathnames "runtime/" alias)))
      (when (eq :escape (e2e-context-value context :isolated-shortcut))
        (setf (e2e-context-value context :kitty-shell-runtime) (merge-pathnames "runtime/" alias)))))
  spec)

(defun e2e-scope-pin (key observe)
  (let ((pins (e2e-context-value *e2e-display-scope* :pins))
        (current (funcall observe)))
    (unless current (control-fail "Missing display admission pin ~S" key))
    (multiple-value-bind (entry present) (gethash key pins)
      (if present
          (unless (equal current (cdr entry)) (control-fail "Display admission pin changed: ~S" key))
          (setf (gethash key pins) (cons observe current))))
    current))

(defun e2e-verify-display-scope ()
  (when *e2e-display-scope*
    (maphash (lambda (key entry) (e2e-scope-pin key (car entry)))
             (e2e-context-value *e2e-display-scope* :pins))))

(defun e2e-display-value (key function)
  (if *e2e-display-scope*
      (let ((values (e2e-context-value *e2e-display-scope* :values)))
        (multiple-value-bind (value present) (gethash key values)
          (if present value (setf (gethash key values) (funcall function)))))
      (funcall function)))

(defun e2e-scope-file-id (file)
  (let* ((path (truename file)) (stat (sb-posix:stat path)))
    (list (namestring path) (sb-posix:stat-dev stat) (sb-posix:stat-ino stat) (sb-posix:stat-size stat))))

(defun e2e-scope-live-id (pid)
  (let ((id (e2e-process-identity pid)))
    (unless (e2e-process-live-p id) (control-fail "Display admission process ~D is gone" pid))
    (list pid (getf id :start) (namestring (truename (format nil "/proc/~D/exe" pid))))))

(defun e2e-scope-program-id (program pid)
  (let ((id (e2e-scope-live-id pid)))
    (unless (equal (third id) (getf (e2e-display-helper-pin program) :file))
      (control-fail "Display admission process ~D is not the pinned ~A" pid program))
    id))

(defun e2e-stop-receiver (process)
  (when process
    (unwind-protect (e2e-stop-process process)
      (let ((input (uiop:process-info-input process)))
        (when input (close input :abort t))))))

(defun e2e-x11-server-id ()
  (let ((display (uiop:getenv "DISPLAY")))
    (unless (and display (= 4 (length display)) (string= ":31" display :end2 3) (digit-char-p (char display 3)))
      (control-fail "Display admission is outside the leased range"))
    (let ((n (subseq display 1)))
      (list display (e2e-scope-file-id (format nil "/tmp/.X11-unix/X~A" n))
            (e2e-scope-live-id (e2e-x11-number (uiop:read-file-string (format nil "/tmp/.X~A-lock" n))))))))

(defun e2e-x11-screen-metrics ()
  (let* ((lines (mapcar (lambda (s) (string-trim " " s))
                        (e2e-x11-lines (e2e-x11-command '("xwininfo" "-root" "-metric" "-stats")))))
         (metrics (loop for prefix in '("Width:" "Height:" "Depth:") collect
                    (or (find-if (lambda (line) (uiop:string-prefix-p prefix line)) lines)
                        (control-fail "Missing X11 screen metric ~A" prefix)))))
    (unless (every (lambda (line) (search "mm" line)) (subseq metrics 0 2))
      (control-fail "Missing physical screen dimensions"))
    metrics))

(defun e2e-x11-helper-pin (context)
  (let ((name "ttest-e2e-xinput"))
    (if (e2e-context-value context :render-policy)
        (or (find name (getf (e2e-policy-data context) :helper-pins)
                  :key (lambda (pin) (getf pin :program)) :test #'equal)
            (control-fail "X11 helper missing from render policy"))
        (e2e-display-helper-pin name))))

(defun e2e-x11-stop-helper (context)
  (let ((process (e2e-context-value context :xinput-process)))
    (when process
      (with-e2e-cleanup-attempts (attempt)
        (attempt (e2e-stop-process process))
        (attempt (close (uiop:process-info-input process) :abort t))
        (attempt (close (uiop:process-info-output process)))
        (setf (e2e-context-value context :xinput-process) nil)))))

(defun e2e-x11-request (context args &optional (deadline (deadline-after 5)))
  (let* ((scope (unless (member (first args) '("capture" "capture-stable" "capture-compact") :test #'equal) *e2e-display-scope*))
         (owner (or scope (e2e-context-value context :xinput-owner) context)))
    (when (e2e-context-value owner :xinput-failure)
      (control-fail "Instance X11 helper failed: ~A" (e2e-context-value owner :xinput-failure)))
    (let* ((process (or (e2e-context-value owner :xinput-process)
                        (let ((pin (e2e-x11-helper-pin owner)) (work (e2e-context-value owner :work-directory)))
                          (setf (e2e-context-value owner :xinput-process)
                                (e2e-launch-owned-program
                                 (cons (getf pin :file)
                                       (when (and work (not scope))
                                         (list (namestring (merge-pathnames "captures/.xinput-frame" work)))))
                                 :context scope :input :stream :output :stream :error-output :interactive)))))
           (input (uiop:process-info-input process)) (remaining (seconds-until deadline)) (completed nil) failure)
      (unwind-protect
           (handler-case
               (sb-ext:with-timeout remaining
                 (unless (plusp remaining) (control-fail "X11 helper deadline expired"))
                 (format input "~{~A~^ ~}~%" args)
                 (finish-output input)
                 (prog1 (or (read-line (uiop:process-info-output process) nil nil)
                            (control-fail "X11 helper exited: ~S" args))
                   (setf completed t)))
             (sb-ext:timeout ()
               (setf failure (format nil "X11 helper deadline expired: ~S" args))
               (control-fail "~A" failure))
             (error (condition) (setf failure condition) (error condition)))
        (unless completed
          (setf (e2e-context-value owner :xinput-failure) (or failure (format nil "Interrupted during ~S" args)))
          (e2e-x11-stop-helper owner))))))

(defun e2e-x11-mutate (context &rest args)
  (unless (equal "ok" (e2e-x11-request context args)) (control-fail "Invalid X11 helper acknowledgement: ~S" args)))

(defun e2e-x11-window-geometry (context id)
  (mapcar #'parse-integer (uiop:split-string (e2e-x11-request context (list "geometry" id)))))

(defun e2e-x11-window-pid (context id)
  (e2e-x11-number (e2e-x11-request context (list "winpid" id))))

(defun e2e-x11-class-p (context id name)
  (unless (and (plusp (length name)) (every (lambda (c) (or (alphanumericp c) (find c "._-"))) name))
    (control-fail "Invalid X11 window class"))
  (equal "yes" (e2e-x11-request context (list "class" id name))))

(defun e2e-x11-window-matches-p (context id pid name)
  (unless (and (plusp (length name)) (every (lambda (c) (or (alphanumericp c) (find c "._-"))) name))
    (control-fail "Invalid X11 window class"))
  (equal "yes" (e2e-x11-request context (list "check-window" id pid name))))

(defun e2e-x11-check-window (context)
  (let* ((window (e2e-context-value context :window)) (id (getf window :id)))
    (unless (and window (typep (getf window :pid) '(integer 1)) (= (getf window :pid) (e2e-context-value context :pid))
                 (e2e-x11-window-matches-p context id (getf window :pid) (getf window :class)))
      (control-fail "Owned X11 window identity or mapping changed"))
    (if (e2e-context-value context :xgeometry-process)
        (e2e-xgeometry-pump context)
        (e2e-x11-observe-events context))
    id))

(defun e2e-x11-owned-windows (context pid name)
  (remove-if-not
   (lambda (id) (and (ignore-errors (= pid (e2e-x11-window-pid context id)))
                     (ignore-errors (e2e-x11-class-p context id name))))
   (e2e-x11-lines (e2e-x11-command
                   (list "xdotool" "search" "--onlyvisible" "--pid" (princ-to-string pid))
                   :ignore-error-status t))))

(defun e2e-x11-discover (context &key (observe-events t) verify-owner)
  (let ((deadline (deadline-after 15))
        (pid (e2e-context-value context :pid))
        (name (or (e2e-context-value context :x11-class)
                  (e2e-x11-safe-name (e2e-context-value context :window-class)))))
    (loop
      (let ((ids (e2e-x11-owned-windows context pid name)))
        (when (> (length ids) 1) (control-fail "Multiple owned X11 windows match"))
        (when ids
          (let* ((id (first ids)) (geometry (e2e-x11-window-geometry context id))
                 (window (list :pid pid :id id :class name :client (list 0 0 (third geometry) (fourth geometry))
                               :global geometry :scale 1 :mapped t :evidence
                               (if verify-owner (funcall verify-owner context id pid) '(:identity :pid-and-class)))))
            (setf (e2e-context-value context :window) window)
            (when (and observe-events (not (e2e-context-value context :xgeometry-planned)))
              (setf (e2e-context-value context :x11-event-buffer) ""
                    (e2e-context-value context :x11-events)
                    (e2e-launch-owned-program (list "stdbuf" "-oL" "xev" "-id" id "-event" "structure")
                                             :output :stream :error-output :stream)))
            (return window))))
      (unless (plusp (seconds-until deadline)) (control-fail "Owned X11 window discovery timed out"))
      (sleep 0.02))))

(defun e2e-x11-rectangle (context width height &optional geometry)
  (let* ((inset (e2e-context-value context :x11-inset 0))
         (spare (e2e-context-value context :x11-spare 0))
         (old (e2e-context-value context :text-rectangle))
         (zoom (e2e-context-value context :x11-font-change))
         (rows (first (or geometry (e2e-context-value context :geometry) '(24 80))))
         (cols (second (or geometry (e2e-context-value context :geometry) '(24 80))))
         (text-width (- width (* 2 inset) spare))
         (top (e2e-context-value context :x11-top 0))
         (text-height (- height (* 2 inset) spare top))
         (cw (if (and old (not zoom)) (getf old :cell-width) (/ text-width cols)))
         (ch (if (and old (not zoom)) (getf old :cell-height) (/ text-height rows))))
    ;; A terminal that resizes around the same grid on a font shortcut
    ;; may adjust its cell metrics by one step in the requested direction.
    (when zoom
      (let ((direction (car zoom)) (origin (cdr zoom)))
        (unless (and (integerp cw) (integerp ch)
                     (<= 0 (* direction (- cw (getf origin :cell-width))) 2)
                     (<= 0 (* direction (- ch (getf origin :cell-height))) 4))
          (control-fail "Unexpected X11 client size during font adjustment: ~Dx~D" width height))))
    (unless (and (integerp cw) (integerp ch) (plusp cw) (plusp ch)
                 (zerop (mod text-width cw)) (zerop (mod text-height ch)))
      (control-fail "Nonintegral X11 text grid"))
    (list :x inset :y (+ inset top) :width text-width :height text-height :cell-width cw :cell-height ch)))

(defun e2e-x11-text-child (context width height &optional (cell-height 1))
  ;; Require a full client at startup. During a resize only the same
  ;; borderless child may leave less than a cell below its last row.
  (let ((parent (getf (e2e-context-value context :window) :id))
        (id (e2e-context-value context :x11-text-child))
        (deadline (deadline-after 0.25)))
    (loop for child = (e2e-x11-request-form context (list "text-child" parent))
          do (unless (and (recognized-plist-p child '(:id :width :height :client-width :client-height))
                          (typep (getf child :id) '(integer 1))
                          (or (null id) (eql id (getf child :id)))
                          (eql width (getf child :client-width))
                          (eql height (getf child :client-height))
                          (typep (getf child :width) '(integer 1))
                          (typep (getf child :height) '(integer 1)))
               (control-fail "X11 text child disagrees with its client or startup identity"))
             (when (and (= width (getf child :width))
                        (<= 0 (- height (getf child :height)) (1- cell-height)))
               (return child))
             ;; The terminal sees the parent ConfigureNotify before it
             ;; resizes the child, particularly on external restoration.
             (unless (and id (e2e-context-value context :geometry-token) (plusp (seconds-until deadline)))
               (control-fail "X11 text child did not settle inside its client"))
             (sleep 0.005))))

(defun e2e-x11-size-observation (context width height &key live)
  (let* ((ch (getf (e2e-context-value context :text-rectangle) :cell-height))
         (child (and (e2e-context-value context :x11-text-child)
                     (or live (and (e2e-context-value context :geometry-token)
                                   (not (zerop (mod height ch)))))
                     (e2e-x11-text-child context width height ch)))
         (rect (e2e-x11-rectangle context width (if child (getf child :height) height)))
         (geometry (list (/ (getf rect :height) (getf rect :cell-height))
                         (/ (getf rect :width) (getf rect :cell-width)))))
    (list* :geometry geometry :rectangle rect :client (list 0 0 width height)
           (when child (list :text-child child)))))

(defun e2e-x11-measure-geometry (adapter context)
  (declare (ignore adapter))
  (let* ((id (e2e-x11-check-window context)) (g (e2e-x11-window-geometry context id)))
    (e2e-x11-size-observation context (third g) (fourth g) :live t)))

(defun e2e-x11-observe-events (context)
  (let ((process (e2e-context-value context :x11-events)))
    (when process
      (unless (uiop:process-alive-p process) (control-fail "X11 geometry observer exited"))
      (let* ((stream (uiop:process-info-output process))
             (text (concatenate 'string (e2e-context-value context :x11-event-buffer "")
                                (with-output-to-string (out)
                                  (loop while (listen stream) for c = (read-char stream nil nil)
                                        while c do (write-char c out)))))
             (end (position #\Newline text :from-end t)))
        (when end
          (dolist (line (e2e-x11-lines (subseq text 0 (1+ end))))
            (let ((w (search "width " line)) (h (search "height " line)))
              (when (and w h (e2e-context-value context :text-rectangle))
                (let ((observation (e2e-x11-size-observation
                                    context (parse-integer line :start (+ w 6) :junk-allowed t)
                                    (parse-integer line :start (+ h 7) :junk-allowed t))))
                  (e2e-observe-geometry context (getf observation :geometry)
                                        (getf observation :rectangle) (getf observation :client))))))
          (setf text (subseq text (1+ end))))
        (setf (e2e-context-value context :x11-event-buffer) text)))))

(defun e2e-x11-text-rectangle (context probe)
  (let* ((g (e2e-x11-window-geometry context (getf (e2e-context-value context :window) :id)))
         (rect (e2e-x11-rectangle context (third g) (fourth g) (getf probe :geometry))))
    (e2e-validate-rectangle rect (list 0 0 (third g) (fourth g))
                            (first (getf probe :geometry)) (second (getf probe :geometry)))))

(defun e2e-x11-device (context kind name down)
  (let* ((key (if (eq kind :key) :x11-held-keys :x11-held-buttons))
         (held (e2e-context-value context key)))
    (when down
      (pushnew name held :test #'equal)
      (setf (e2e-context-value context key) held))
    (e2e-x11-mutate context (cond ((integerp name) "keycode") ((eq kind :key) "key") (t "button")) (if down "down" "up") name)
    (unless down
      (setf (e2e-context-value context key) (remove name held :test #'equal)))))

(defun e2e-x11-focused-p (context)
  (equal (getf (e2e-context-value context :window) :id)
         (e2e-x11-request context '("focus-get"))))

(defun e2e-x11-release-clipboard (context)
  (let ((process (e2e-context-value context :x11-clipboard)))
    (when process (e2e-stop-process process)
          (setf (e2e-context-value context :x11-clipboard) nil))))

(defun e2e-x11-release-all (context)
  (when (e2e-context-value context :x11-held-keys)
    (e2e-x11-call-with-preserved-locks
     context (lambda ()
               (dolist (key (copy-list (e2e-context-value context :x11-held-keys)))
                 (e2e-x11-device context :key key nil)))))
  (dolist (button (copy-list (e2e-context-value context :x11-held-buttons)))
    (e2e-x11-device context :button button nil))
  (e2e-x11-release-clipboard context)
  (when (e2e-context-value (e2e-x11-owner context) :x11-fixture)
    (e2e-x11-restore-fixture context)))

(defun e2e-x11-mouse-position (context at)
  (let* ((rect (e2e-context-value context :text-rectangle))
         (cw (getf rect :cell-width)) (ch (getf rect :cell-height))
         (cell (eq (first at) :cell))
         (x (if cell (+ (* (1- (third at)) cw) (floor cw 2)) (second at)))
         (y (if cell (+ (* (1- (second at)) ch) (floor ch 2)) (third at))))
    (unless (and (integerp x) (integerp y) (<= 0 x) (< x (getf rect :width))
                 (<= 0 y) (< y (getf rect :height))) (control-fail "Mouse coordinate outside text"))
    (let* ((id (getf (e2e-context-value context :window) :id))
           (global (e2e-x11-window-geometry context id))
           (target-x (+ (first global) x (getf rect :x)))
           (target-y (+ (second global) y (getf rect :y))))
      (e2e-x11-mutate context "mousemove" id (+ x (getf rect :x)) (+ y (getf rect :y)))
      (e2e-calibration-wait
       (lambda () (equal (list target-x target-y)
                         (mapcar #'parse-integer (uiop:split-string (e2e-x11-request context '("mouseloc")))))) 2))))

(defun e2e-x11-resize (context rows cols)
  (e2e-check-display-fit context rows cols)
  (let* ((rect (e2e-context-value context :text-rectangle))
         (inset (e2e-context-value context :x11-inset 0))
         (spare (e2e-context-value context :x11-spare 0))
         (width (+ (* cols (getf rect :cell-width)) (* 2 inset) spare))
         (height (+ (* rows (getf rect :cell-height)) (* 2 inset) spare (e2e-context-value context :x11-top 0)))
         (token (getf (e2e-geometry-begin context "external-resize"
                                          (e2e-context-value context :geometry-epoch 0)
                                          (list (list rows cols))) :token))
         (deadline (deadline-after 5)))
    (unwind-protect
         (progn
           (e2e-x11-mutate context "windowsize" (e2e-x11-check-window context) width height)
           (loop for observation = (e2e-x11-measure-geometry nil context)
                 when (equal (getf observation :geometry) (list rows cols)) do
                   (e2e-observe-geometry context (getf observation :geometry)
                                         (getf observation :rectangle) (getf observation :client))
                   (return (list :geometry (list rows cols)
                                 :pixels (list (getf (getf observation :rectangle) :height)
                                               (getf (getf observation :rectangle) :width))
                                 :geometry-epoch (e2e-context-value context :geometry-epoch)))
                 do (unless (plusp (seconds-until deadline)) (control-fail "External resize timed out"))
                    (sleep 0.01)))
      (when (equal token (getf (e2e-context-value context :geometry-token) :token))
        (when (e2e-context-value context :xgeometry-process)
          (e2e-xgeometry-boundary context nil))
        (setf (e2e-context-value context :geometry-token) nil)))))

(defun e2e-x11-lock-state (&optional context)
  (let* ((*read-eval* nil)
         (state (read-from-string (if context (e2e-x11-request context '("locks"))
                                     (e2e-x11-command '("ttest-e2e-xevent" "--locks"))))))
    (unless (and (recognized-plist-p state '(:locked-mods :locked-group))
                 (typep (getf state :locked-mods) '(integer 0 255))
                 (typep (getf state :locked-group) '(integer 0 3)))
      (control-fail "Invalid independent XKB lock state"))
    state))

(defun e2e-x11-call-with-preserved-locks (context function)
  (let ((before (e2e-x11-lock-state context))
        (pending (e2e-context-value context :pending-lock-restore)))
    (unless pending (setf (e2e-context-value context :pending-lock-restore) before))
    (unwind-protect (funcall function)
      (e2e-x11-mutate context "restore-locks" (getf before :locked-mods) (getf before :locked-group))
      (let ((after (e2e-x11-lock-state context)))
        (unless (equal before after) (control-fail "XKB locks changed after input: ~S -> ~S" before after))
        (setf (e2e-context-value context :pending-lock-restore) pending
              (e2e-context-value context :x11-lock-restoration) (list :before before :after after))))))

;; Bound by adapters whose keyboard is scanned by firmware.
(defvar *e2e-x11-tap-hold-ms* nil)
(defvar *e2e-x11-modifier-settle-ms* nil)

(defun e2e-x11-action (adapter context action)
  (when (member (getf action :kind) '(:press :mouse :paste :focus :resize :keyboard-fixture))
    (incf (e2e-context-value (e2e-x11-owner context) :x11-action-ordinal 0)))
  (handler-case
      (if (member (getf action :kind) '(:press :mouse :paste))
          (e2e-x11-call-with-preserved-locks context
                                          (lambda () (e2e-x11-perform-action adapter context action)))
          (e2e-x11-perform-action adapter context action))
    (error (condition)
      (ignore-errors (e2e-x11-release-all context))
      (list :status :error :observed nil :reason (princ-to-string condition)))))

(defun e2e-x11-shortcut-p (action modifiers)
  (and (eq :press (getf action :kind)) (eq :tap (getf action :event))
       (null (getf action :locks))
       (= (length modifiers) (length (getf action :mods)))
       (subsetp modifiers (getf action :mods))))

(defun e2e-x11-claim-selection (context selection)
  ;; The private display has no clipboard manager. Require a change
  ;; of ownership on every read, even when selecting an empty screen.
  (let* ((name (control-enum-name selection))
         (marker (print-nonce))
         (deadline (deadline-after 1))
         (owner (e2e-launch-owned-program (list "xclip" "-quiet" "-selection" name "-in")
                                          :input :stream :output nil :error-output :stream)))
    (setf (e2e-context-value context :x11-clipboard) owner)
    (write-string marker (uiop:process-info-input owner))
    (close (uiop:process-info-input owner))
    (loop for reply = (e2e-primary-command (list "xclip" "-selection" name "-out") deadline owner)
          until (and (eql 0 (getf reply :status)) (equal marker (getf reply :stdout)))
          do (unless (and (uiop:process-alive-p owner) (plusp (seconds-until deadline)))
               (control-fail "Could not acquire the screen selection")))
    (let ((id (getf (e2e-x11-input-state) selection)))
      (unless (and (plusp id) (uiop:process-alive-p owner)) (control-fail "Lost screen selection marker"))
      id)))

(defun e2e-x11-selection-click (context)
  ;; Alacritty 0.17 and Rio 0.5 classify presses less than 400 and
  ;; 300 ms apart, respectively, as multi-clicks even across the window.
  ;; They use application dispatch times. Leave room for X11 and render
  ;; latency or a Ctrl+double-click can silently skip block selection.
  (let ((after (e2e-context-value context :selection-click-after)))
    (when after (sleep (seconds-until after))))
  (e2e-x11-device context :button "1" t)
  (setf (e2e-context-value context :selection-click-after) (deadline-after 0.55)))

(defun e2e-x11-selection-modifier (context key event)
  ;; Verify each modifier transition, including release before Copy.
  ;; XRecord reports device and delivery events on separate streams.
  (let* ((ack (e2e-x11-press context (list :kind :press :key key :event event)))
         (observed (getf ack :observed)))
    (unless (and (eq :ok (getf ack :status)) (getf observed :focus)
                 (getf (getf observed :delivery) :proved))
      (control-fail "Could not verify ~A ~A during screen selection" key event))))

(defgeneric e2e-x11-selection-keys (adapter)
  (:documentation "Return the held keys for a rectangular drag and the modifiers for Copy."))

(defmethod e2e-x11-selection-keys (adapter)
  (declare (ignore adapter))
  (values '(:control-left) '(:control :shift)))

(defun e2e-x11-select-rectangle (context rect adapter)
  (e2e-x11-mouse-position context '(:pixel 1 5))
  (labels ((drag (keys)
             (if keys
                 (unwind-protect
                      (progn
                        (e2e-x11-selection-modifier context (first keys) :down)
                        (drag (rest keys)))
                   (e2e-x11-selection-modifier context (first keys) :up))
                 (progn
                   (e2e-x11-selection-click context)
                   (unwind-protect
                        (progn
                          (sleep 0.05)
                          (e2e-x11-mouse-position context '(:cell 12 40))
                          (sleep 0.05)
                          (e2e-x11-mouse-position context (list :pixel (- (getf rect :width) 2)
                                                               (- (getf rect :height) 5)))
                          (sleep 0.05))
                     (e2e-x11-device context :button "1" nil))))))
    (drag (e2e-x11-selection-keys adapter))))

(defun e2e-x11-screen-selection (adapter context &optional target)
  (let* ((caps (e2e-context-value context :admitted-capabilities))
         (selection :clipboard)
         (rect (e2e-context-value context :text-rectangle))
         (copy nil) (raw nil) (marker nil))
    (unless (and (selection-text-adapter-p adapter)
                 (e2e-context-value context :admitted) (e2e-context-value context :native-text)
                 (native-text-profile-p adapter (e2e-context-value context :render-profile))
                 (getf caps :key) (getf caps :mouse-pixel)
                 (not (e2e-context-value context :xinput-owner))
                 (not (e2e-x11-active-fixture context)))
      (control-fail "No admitted rectangular text selection"))
    (flet ((check-window ()
             (let ((measurement (e2e-x11-measure-geometry adapter context)))
               (unless (and (equal '(24 80) (getf measurement :geometry))
                            (equal rect (getf measurement :rectangle)) (e2e-x11-focused-p context))
                 (control-fail "Window changed during screen selection")))))
      (check-window)
      (e2e-x11-assert-input-released)
      (unwind-protect
           (progn
             (setf marker (e2e-x11-claim-selection context selection))
             (e2e-x11-select-rectangle context rect adapter)
             ;; PRIMARY need not change when the selected rows are blank.
             ;; Use the explicit Copy binding and prove its delivery.
             (let* ((mods (nth-value 1 (e2e-x11-selection-keys adapter)))
                    (ack (e2e-x11-action adapter context
                                         (list :kind :press :key :c :mods mods :event :tap))))
               (setf copy (getf ack :observed))
               (unless (and (eq :ok (getf ack :status)) (getf copy :focus) (getf (getf copy :delivery) :proved))
                 (control-fail "Could not prove delivery of Copy to ~A" adapter)))
             (let* ((owner (e2e-calibration-wait
                            (lambda () (let ((id (getf (e2e-x11-input-state) selection)))
                                         (and (plusp id) (/= id marker) id))) 1))
                    ;; Preserve the exact bytes. Only the calibrated
                    ;; reader can decode the admitted UTF-8 repertoire.
                    (text (e2e-x11-command (append (list "xclip" "-selection" (control-enum-name selection) "-out")
                                                  (when target (list "-target" target)))
                                           :external-format :latin-1)))
               (unless (= owner (getf (e2e-x11-input-state) selection))
                 (control-fail "Selection owner changed during screen copy"))
               (setf raw (map 'octet-vector #'char-code text))))
        (e2e-x11-release-clipboard context)
        (check-window)
        ;; Dismiss the highlight before the test continues or takes a picture.
        (e2e-x11-mouse-position context '(:cell 12 40))
        (e2e-x11-selection-click context)
        (e2e-x11-device context :button "1" nil)
        ;; The terminal may own both selections after copying to CLIPBOARD.
        (dolist (key '(:primary :clipboard))
          (when (plusp (getf (e2e-x11-input-state) key))
            (unwind-protect (e2e-x11-claim-selection context key)
              (e2e-x11-release-clipboard context))))
        (e2e-x11-assert-input-released))
      (check-window)
      (list :status :ok
            :observed (list* :selection selection :released t :bytes raw
                             :window (list :id (e2e-x11-window-number context) :pid (e2e-context-value context :pid))
                             (append (when target (list :target target)) copy))))))

(defun e2e-x11-link-key (adapter context key &optional row col)
  (let ((rect (e2e-context-value context :text-rectangle))
        (caps (e2e-context-value context :admitted-capabilities))
        (raw nil) (copy nil))
    (unless (and (e2e-context-value context :copy-hyperlink)
                 (case adapter
                   (:contour (and (eq :f8 key) (copy-link-cell-p row col) (getf caps :mouse-pixel)))
                   (:rio (and (not row) (not col) (member key '(:f8 :a :b :c :escape)))))
                 (eq :m3-static (e2e-context-value context :render-profile))
                 (e2e-context-value context :admitted) (getf caps :key)
                 (not (e2e-context-value context :xinput-owner)) (not (e2e-x11-active-fixture context)))
      (control-fail "No admitted hyperlink copy action"))
    (flet ((check-window ()
             (e2e-x11-check-window context)
             (let ((measurement (e2e-x11-measure-geometry adapter context)))
               (unless (and (equal '(24 80) (getf measurement :geometry))
                            (equal rect (getf measurement :rectangle)) (e2e-x11-focused-p context))
                 (control-fail "Window changed during hyperlink copy")))
             (e2e-x11-assert-input-released)))
      (check-window)
      (unwind-protect
           (let ((marker (e2e-x11-claim-selection context :clipboard)))
             (when row
               (e2e-x11-mouse-position context (list :cell row col))
               (sleep 0.08))
             (let ((ack (e2e-x11-action adapter context (list :kind :press :key key :mods nil :event :tap))))
               (setf copy (getf ack :observed))
               (unless (and (eq :ok (getf ack :status)) (getf copy :focus) (getf (getf copy :delivery) :proved))
                 (control-fail "Could not prove delivery of the hyperlink key")))
             ;; Give the asynchronous clipboard post time to arrive. A
             ;; slow post without a key reply cannot prove a missing link.
             (sleep 0.2)
             (let ((owner (getf (e2e-x11-input-state) :clipboard)))
               (unless (plusp owner) (control-fail "Lost private clipboard during hyperlink copy"))
               (if (= owner marker)
                   (setf raw (octet-vector-of))
                   (let ((text (e2e-x11-command '("xclip" "-selection" "clipboard" "-out") :external-format :latin-1)))
                     (unless (<= 1 (length text) 256) (control-fail "Invalid hyperlink copy length"))
                     (setf raw (map 'octet-vector #'char-code text))))
               (unless (= owner (getf (e2e-x11-input-state) :clipboard))
                 (control-fail "Clipboard owner changed during hyperlink copy"))))
        (e2e-x11-release-clipboard context)
        (when (plusp (getf (e2e-x11-input-state) :clipboard))
          (unwind-protect (e2e-x11-claim-selection context :clipboard)
            (e2e-x11-release-clipboard context)))
        (when row (e2e-x11-mouse-position context '(:cell 12 40)))
        (check-window))
      (list :status :ok
            :observed (list* :selection :clipboard :released t :bytes raw
                             :window (list :id (e2e-x11-window-number context) :pid (e2e-context-value context :pid))
                             copy)))))

(defun e2e-x11-shortcut-action (adapter context action)
  ;; Keep the terminal's bindings active while measuring the key. Undo
  ;; local UI changes only after all input assertions finish, before the
  ;; normal keyboard state, focus, geometry and CPR reset checks.
  (when (eq :finish-case (getf action :kind))
    (dolist (restore (e2e-context-value context :shortcut-restores))
      (let* ((ack (e2e-x11-action adapter context restore))
             (delivery (getf (getf ack :observed) :delivery)))
        (unless (and (eq :ok (getf ack :status)) (getf delivery :proved))
          (control-fail "Could not verify ~A shortcut cleanup" adapter))))
    (setf (e2e-context-value context :shortcut-restores) nil))
  (multiple-value-bind (restore refusal) (e2e-shortcut-restore adapter action)
    (when (and refusal (member (e2e-shortcut-policy (e2e-context-value context :isolated-shortcut))
                               '(:foreground-witness :editor-witness))
               (eq (getf action :key) (e2e-context-value context :isolated-shortcut))
               (e2e-x11-shortcut-p action '(:control :shift)))
      (return-from e2e-x11-shortcut-action (e2e-x11-child-action adapter context action)))
    (if refusal
        (list :status :unavailable :observed nil :reason refusal)
        (let ((ack (e2e-x11-action adapter context action)))
          (when (and restore (eq :ok (getf ack :status))
                     (getf (getf (getf ack :observed) :delivery) :proved))
            (pushnew restore (e2e-context-value context :shortcut-restores) :test #'equal))
          ack))))

(defun e2e-x11-perform-action (adapter context action)
  (handler-case
      (let ((kind (getf action :kind)))
        (e2e-x11-check-window context)
        (case kind
          (:screen-selection
           (return-from e2e-x11-perform-action (e2e-x11-screen-selection adapter context (getf action :target))))
          (:release-all (e2e-x11-release-all context))
          (:finish-input (e2e-x11-release-clipboard context))
          (:finish-case
           (e2e-x11-release-all context)
           (e2e-x11-restore-fixture context)
           (setf (e2e-context-value (e2e-x11-owner context) :x11-action-ordinal) 0)
           (let ((baseline (e2e-context-value (e2e-x11-owner context) :x11-keyboard-baseline)))
             (when baseline
               (let ((state (e2e-x11-keyboard-state context)))
                 (unless (equal state baseline)
                   (control-fail "Keyboard state or locks were not restored after the case: ~S -> ~S" baseline state)))))
           (unless (equal (e2e-context-value context :geometry) (e2e-context-value context :startup-geometry))
             (apply #'e2e-x11-resize context (e2e-context-value context :startup-geometry)))
           (e2e-x11-mutate context "focus-set" (getf (e2e-context-value context :window) :id)))
          (:focus
           (let ((id (if (eq (getf action :target) :terminal)
                         (getf (e2e-context-value context :window) :id)
                         (e2e-context-value context :x11-focus-sink))))
             (unless id (return-from e2e-x11-perform-action '(:status :unavailable :observed nil :reason "No admitted owned focus sink")))
             (e2e-x11-mutate context "focus-set" id)
             (unless (equal id (e2e-x11-request context '("focus-get")))
               (control-fail "X11 focus did not change"))))
          (:resize (return-from e2e-x11-perform-action (list :status :ok :observed
                                                   (e2e-x11-resize context (getf action :rows) (getf action :cols)))))
          (:keyboard-fixture
           (return-from e2e-x11-perform-action (e2e-x11-install-fixture context (getf action :name))))
          ((:press :mouse :paste)
           (unless (e2e-x11-focused-p context) (control-fail "Input target is not focused"))
           (when (eq kind :press)
             (return-from e2e-x11-perform-action (e2e-x11-press context action)))
           (let ((mods (mapcar (lambda (mod) (e2e-x11-modifier-keycode context mod)) (getf action :mods))))
             (unwind-protect
                  (progn
                    (dolist (mod mods) (e2e-x11-device context :key mod t))
                    (case kind
                      (:mouse
                       (e2e-x11-mouse-position context (getf action :at))
                       (let* ((event (getf action :event))
                              (button (case event (:wheel-up "4") (:wheel-down "5")
                                            (otherwise (case (getf action :button) (:left "1") (:middle "2") (:right "3"))))))
                         (unless (eq event :move)
                           (unless button (control-fail "Invalid X11 button"))
                           (unless (eq event :up) (e2e-x11-device context :button button t))
                           (unless (eq event :down) (e2e-x11-device context :button button nil)))))
                      (:paste
                       (unless (eq (getf action :selection :primary) :primary)
                         (return-from e2e-x11-perform-action '(:status :unavailable :observed nil :reason "Clipboard paste not admitted")))
                       (e2e-x11-release-clipboard context)
                       (let ((process (e2e-launch-owned-program '("xclip" "-quiet" "-selection" "primary" "-in")
                                                           :input :stream :output nil :error-output :stream)))
                         (setf (e2e-context-value context :x11-clipboard) process)
                         (write-string (getf action :text) (uiop:process-info-input process))
                         (close (uiop:process-info-input process))
                         (e2e-x11-acquire-primary context process (getf action :text))
                         (if (eq (e2e-context-value context :x11-paste) :middle)
                             (progn (e2e-x11-mouse-position context '(:cell 2 4))
                                    (e2e-x11-device context :button "2" t)
                                    (e2e-x11-device context :button "2" nil))
                             (let ((shift (e2e-x11-named-keycode context :shift-left))
                                   (insert (e2e-x11-named-keycode context :insert)))
                               (e2e-x11-device context :key shift t)
                               (unwind-protect (progn (e2e-x11-device context :key insert t)
                                                      (e2e-x11-device context :key insert nil))
                                 (e2e-x11-device context :key shift nil))))))))
               (dolist (mod mods) (e2e-x11-device context :key mod nil)))))
          (otherwise (return-from e2e-x11-perform-action '(:status :unavailable :observed nil :reason "Unknown X11 action"))))
        (list :status :ok :observed (list :focus (e2e-x11-focused-p context))))
    (error (condition)
      (ignore-errors (e2e-x11-release-all context))
      (list :status :error :observed nil :reason (princ-to-string condition)))))

(defun e2e-x11-animation (context request)
  (e2e-admitted-animation context request
                          (lambda (crop)
                            (declare (ignore crop))
                            (list "--window" (e2e-x11-check-window context)))
                          (lambda () (e2e-x11-check-window context))))

(defun e2e-x11-capture-frame (context id crop deadline)
  (let ((digest (e2e-x11-request context (list* "capture" id crop) deadline)))
    (unless (sha256-string-p digest) (control-fail "Invalid capture helper reply"))
    digest))

(defun e2e-x11-capture-stable (context id crop deadline name)
  (let* ((budget (floor (* 1000 (seconds-until deadline))))
         (window (e2e-context-value context :window))
         ;; Calibration charts contain a fresh nonce on each launch.
         ;; This hint affects PNG storage only. Both commands use the
         ;; same stability test and return a digest of the RGBA samples.
         (command (if (search "-cursor-grid-" name) "capture-compact" "capture-stable"))
         (args (append (list command id) crop (list budget (getf window :pid) (getf window :class))))
         (reply (uiop:split-string (e2e-x11-request context args deadline)))
         (frames (and (= 2 (length reply)) (plusp (length (second reply))) (every #'digit-char-p (second reply))
                     (parse-integer (second reply)))))
    (unless frames (control-fail "Invalid capture helper reply"))
    (cond ((sha256-string-p (first reply))
           (unless (>= frames 3) (control-fail "Invalid capture helper reply"))
           (values (first reply) frames))
          ((equal "window" (first reply))
           (e2e-x11-check-window context)
           (control-fail "Owned X11 window changed during capture"))
          ((equal "unstable" (first reply))
           (e2e-x11-check-window context)
           (control-fail "X11 capture did not stabilize"))
          (t (control-fail "Invalid capture helper reply")))))

(defun e2e-x11-capture (context request &optional phase)
  (when (getf request :animation) (return-from e2e-x11-capture (e2e-x11-animation context request)))
  (let* ((name (e2e-x11-safe-name (getf request :name)))
         (relative (format nil "captures/~A.png" name))
         (path (merge-pathnames relative (e2e-context-value context :work-directory)))
         (sample (merge-pathnames ".xinput-frame" (uiop:pathname-directory-pathname path)))
         (rect (e2e-context-value context :text-rectangle))
         (crop (list (getf rect :x) (getf rect :y) (getf rect :width) (getf rect :height)))
         (deadline (deadline-after 2)) (attempts 1) (hash nil)
         (start (get-internal-real-time)))
    (ensure-directories-exist path)
    (when (probe-file path) (control-fail "Capture name already exists"))
    (let ((id (e2e-x11-check-window context)))
      (if (eq (getf request :settle) :immediate)
          (setf hash (e2e-x11-capture-frame context id crop deadline))
          ;; The flat VT100 has a firmware clock. For a scene requesting
          ;; a particular cursor phase, retain an actual stable capture
          ;; from that phase. Never edit the image or relax stability.
          (loop for index from 1
                do (multiple-value-bind (digest frames)
                       (e2e-x11-capture-stable context id crop deadline name)
                     (setf hash digest)
                     (incf attempts (if (= index 1) (1- frames) frames)))
                   (handler-case (e2e-x11-check-window context)
                     (error (condition) (delete-file sample) (error condition)))
                   (when (or (not phase) (= 4 index) (< (seconds-until deadline) 0.55)
                             (funcall phase (load-pixel-image sample)))
                     (return))
                   (delete-file sample))))
    (rename-file sample path)
    (e2e-register-capture-file context relative)
    (list :path relative :crop crop :geometry-epoch (e2e-context-value context :geometry-epoch 0)
          :sha256 (e2e-sha256-file path) :rgba-sha256 hash
          :capture (list :elapsed-ms (round (* 1000 (/ (- (get-internal-real-time) start)
                                                        internal-time-units-per-second)))
                         :retry-count (1- attempts) :crop crop))))

(defun e2e-x11-release-at-stop (context)
  (let ((locks (e2e-context-value context :pending-lock-restore)))
    (with-e2e-cleanup-attempts (attempt)
      (when (and (null locks) (e2e-context-value context :x11-held-keys))
        (attempt (setf locks (e2e-x11-lock-state))))
      (dolist (entry '((:x11-held-keys "keyup") (:x11-held-buttons "mouseup")))
        (destructuring-bind (slot operation) entry
          (dolist (name (e2e-context-value context slot))
            (attempt
              (if (integerp name)
                  (e2e-x11-release-keycodes (list name))
                  (e2e-x11-command (list "xdotool" operation name)))
              (setf (e2e-context-value context slot) (remove name (e2e-context-value context slot) :test #'equal))))))
      (when locks
        (attempt
          (e2e-x11-command (list "ttest-e2e-xevent" "--restore-locks" (princ-to-string (getf locks :locked-mods))
                                 (princ-to-string (getf locks :locked-group))))
          (unless (equal locks (e2e-x11-lock-state)) (control-fail "XKB locks survived rollback incorrectly"))
          (setf (e2e-context-value context :pending-lock-restore) nil)))
      (attempt (e2e-x11-release-clipboard context)))))

(defun e2e-x11-stop (context)
  (let ((process (e2e-context-value context :xinput-process)))
    (with-e2e-cleanup-attempts (attempt)
      (attempt
        (when (or (e2e-context-value context :xinput-failure) (and process (not (uiop:process-alive-p process))))
          (control-fail "Instance lost its X11 helper~@[: ~A~]" (e2e-context-value context :xinput-failure))))
      (when (e2e-context-value context :x11-fixture)
        (attempt (e2e-x11-restore-fixture context)))
      (attempt (e2e-x11-stop-helper context))
      (attempt (e2e-x11-release-at-stop context))
      (attempt (e2e-x11-stop-record context))
      (dolist (key '(:xgeometry-process :x11-events :x11-focus-sink-process))
        (attempt (e2e-stop-process (e2e-context-value context key))
                 (setf (e2e-context-value context key) nil))))))

(defun e2e-xterm-printer (context action)
  (let ((path (e2e-context-value context :xterm-printer)))
    (unless path
      (return-from e2e-xterm-printer '(:status :unavailable :observed nil :reason "No private printer sink")))
    (with-open-file (in path :element-type '(unsigned-byte 8))
      (when (eq (getf action :kind) :printer-mark)
        (return-from e2e-xterm-printer (list :status :ok :observed (list :offset (file-length in))))))
    (let ((offset (getf action :offset)) (maximum (getf action :max-bytes 65536))
          (deadline (deadline-after (/ (getf action :timeout-ms 1000) 1000)))
          (previous nil) (quiet nil))
      (loop
        (let ((size (with-open-file (in path :element-type '(unsigned-byte 8)) (file-length in))))
          (unless (and (integerp offset) (<= 0 offset size) (<= (- size offset) maximum))
            (control-fail "Invalid printer offset or printer overflow"))
          (if (eql previous size)
              (when (and (> size offset) quiet (<= quiet deadline) (zerop (seconds-until quiet))) (return))
              (setf previous size quiet (deadline-after 0.1)))
          (when (zerop (seconds-until deadline))
            (unless (and quiet (<= quiet deadline) (zerop (seconds-until quiet)))
              (control-fail "Printer deadline expired before quiet tail"))
            (return))
          (sleep (min 0.01 (seconds-until deadline)))))
      (with-open-file (in path :element-type '(unsigned-byte 8))
        (let* ((size (file-length in))
               (bytes (progn
                        (unless (and (= size previous) (<= offset size (+ offset maximum)))
                          (control-fail "Printer suffix changed after quiet tail"))
                        (make-array (- size offset) :element-type '(unsigned-byte 8)))))
          (file-position in offset)
          (unless (= (length bytes) (read-sequence bytes in))
            (control-fail "Truncated printer suffix"))
          (list :status :ok :observed (list :bytes bytes :offset size)))))))

(defun e2e-printer-action (adapter context action)
  (declare (ignore adapter))
  (e2e-x11-check-window context)
  (e2e-xterm-printer context action))

(defun e2e-printer-helper-path ()
  (merge-pathnames "scripts/e2e-printer.sh" (system-root)))

(defun e2e-make-printer-sink (context)
  (let ((sink (merge-pathnames "printer/sink" (e2e-context-value context :work-directory))))
    (ensure-directories-exist sink)
    (with-open-file (out sink :direction :output :if-exists :error) (finish-output out))
    (setf (e2e-context-value context :xterm-printer) sink)
    sink))

(defun e2e-printer-command-resource (adapter context)
  (format nil "~A: bash ~A ~A" (ecase adapter (:xterm "*printerCommand") (:urxvt "URxvt.print-pipe"))
          (uiop:escape-sh-token (namestring (e2e-printer-helper-path)))
          (uiop:escape-sh-token (namestring (e2e-context-value context :xterm-printer)))))

(defun e2e-xterm-subject-resources (config)
  (let ((resources (getf config :xrm)) (names nil))
    (dolist (resource resources)
      (let* ((colon (and (stringp resource) (position #\: resource)))
             (name (and colon (subseq resource 0 colon)))
             (value (and colon (string-trim " " (subseq resource (1+ colon))))))
        (unless (and name (not (member name names :test #'string=))
                     (cond
                       ((member name '("*c132" "*showBlinkAsBold" "*cursorBlink" "*alwaysHighlight"
                                       "*allowWindowOps") :test #'string=)
                        (member value '("true" "false") :test #'string-equal))
                       ((string= name "*allowSendEvents") (string-equal value "false"))
                       ((string= name "*keyboardType") (string= value "vt220"))
                       ((string= name "*modifyKeyboard") (string= value "0"))
                       ((string= name "*keyboardDialect") (member value '("A" "B" "K") :test #'string=))
                       ((string= name "*utf8") (member value '("0" "1" "2" "3") :test #'string=))
                       ((string= name "*decTerminalID")
                        (member value '("100" "102" "220" "320" "420" "520" "525") :test #'string=))
                       ((string= name "*checksumExtension")
                        (and (plusp (length value)) (every #'digit-char-p value)))))
          (control-fail "Unclassified or invalid xterm subject resource: ~S" resource))
        (push name names)))
    resources))

(defun e2e-xterm-effective-subject-resources (config)
  (remove-if (lambda (resource) (uiop:string-prefix-p "*cursorBlink:" resource))
             (e2e-xterm-subject-resources config)))

(defun e2e-xterm-resources (subject context)
  (let* ((config (and subject (subject-config subject)))
         (subject-resources (e2e-xterm-effective-subject-resources config))
         (profile (e2e-policy-value context :render-profile
                                    (e2e-context-value context :render-profile :m3-static)))
         (identity (or (getf config :identity-standard) :dec-vt420))
         (id (cdr (assoc identity '((:dec-vt100 . 100) (:dec-vt102 . 102) (:dec-vt220 . 220)
                                    (:dec-vt320 . 320) (:dec-vt420 . 420) (:dec-vt520 . 525)))))
         (resources (list "*faceName: DejaVu Sans Mono"
                          (format nil "*faceSize: ~D" (e2e-policy-value context :font-size 12)) "*renderFont: true"
                          "*borderWidth: 0" "*internalBorder: 0" "*utf8: 2" "*allowWindowOps: true"
                          "*allowSendEvents: false" "*numLock: false" "*c132: true"
                          (format nil "*foreground: #~A" (e2e-policy-value context :foreground "ffffff"))
                          (format nil "*background: #~A" (e2e-policy-value context :background "000000"))
                          "*showBlinkAsBold: false" "*alwaysHighlight: true"
                          (format nil "*cursorBlink: ~A" (ecase profile ((:m3-static :m4-glyph) "false") (:m3-blink "true")))
                          (format nil "*decTerminalID: ~D" (or id 420)))))
    (loop for color in (e2e-policy-value context :palette *e2e-x11-palette*) for n from 0 do
      (push (format nil "*color~D: #~A" n color) resources))
    (e2e-make-printer-sink context)
    (push (e2e-printer-command-resource :xterm context) resources)
    (push "*printAttributes: 1" resources)
    (push "*printerFormFeed: false" resources)
    (push "*printerExtent: true" resources)
    (push "*printRawChars: true" resources)
    (glyph-scaled-launch-resources
     (append resources (when (eq profile :m4-glyph) (list "*forceBoxChars: false" "*fontDoublesize: true"))
             subject-resources))))

(register-e2e-adapter :xterm)

(defmethod e2e-launch-spec ((adapter (eql :xterm)) subject context runner-argv)
  (e2e-x11-spec adapter context
                (append (list "xterm" "-class" (e2e-x11-safe-name (e2e-context-value context :window-class))
                              "-name" (e2e-context-value context :window-class) "-geometry" (e2e-x11-policy-geometry context))
                        (loop for resource in (e2e-xterm-resources subject context) append (list "-xrm" resource))
                        '("-e") runner-argv)))

(defmethod e2e-discover-window ((adapter (eql :xterm)) context)
  (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :xterm)) context probe)
  (e2e-x11-text-rectangle context probe))
(defmethod e2e-action ((adapter (eql :xterm)) context action)
  (if (member (getf action :kind) '(:printer-mark :printer-read))
      (e2e-printer-action adapter context action)
      (e2e-x11-action adapter context action)))
(defmethod e2e-capture ((adapter (eql :xterm)) context request)
  (e2e-x11-capture context request))

(defmethod e2e-prepare-instance :after (adapter subject context)
  (declare (ignore adapter subject))
  (setf (e2e-context-value context :admitted) nil
        (e2e-context-value context :admitted-capabilities) nil)
  (when (e2e-context-value context :admission)
    (setf (e2e-context-value context :admitted-capabilities) (e2e-ready-capabilities context)
          (e2e-context-value context :environment) (getf (e2e-context-value context :admission) :environment)
          (e2e-context-value context :admitted) t)))

(defun e2e-xevent-records (file &optional (offset 0))
  (when (probe-file file)
    (let* ((text (with-open-file (in file)
                   (unless (file-position in offset) (control-fail "Invalid receiver event offset"))
                   (uiop:slurp-stream-string in)))
           (end (position #\Newline text :from-end t))
           (*read-eval* nil))
      (when end
        (mapcar #'read-from-string (e2e-x11-lines (subseq text 0 (1+ end))))))))

(defun e2e-xevent-calibrate (context &optional (delivery-proof #'e2e-x11-delivery-proof))
  (let* ((work (merge-pathnames "receiver/" (e2e-context-value context :work-directory)))
         (scope *e2e-display-scope*)
         (prior (and scope (e2e-context-value scope :receiver)))
         (log (merge-pathnames "events.lisp" (if scope (e2e-context-value scope :work-directory) work)))
         (name (if prior (getf prior :class) (concatenate 'string (e2e-context-value context :window-class) "Receiver")))
         (receiver (make-e2e-context :xinput-owner context :work-directory work :window-class name
                                    :x11-paste (e2e-context-value context :x11-paste)
                                    :geometry '(24 80) :startup-geometry '(24 80)))
         (process nil) (proofs (and prior (copy-tree (e2e-context-value scope :base-proofs))))
         (mark (if prior (with-open-file (in log) (file-length in)) 0)))
    (ensure-directories-exist work)
    (ensure-directories-exist log)
    (unwind-protect
         (progn
           (when scope
             (e2e-verify-display-scope)
             (e2e-scope-pin :receiver-paste-policy (lambda () (e2e-context-value context :x11-paste))))
           (if prior
               (progn
                 (setf (e2e-context-value receiver :pid) (getf prior :pid)
                       (e2e-context-value receiver :window) prior)
                 (e2e-x11-command (list "xdotool" "windowraise" (getf prior :id))))
               (progn
                 (setf process (apply #'e2e-launch-owned-program
                                      (list* "ttest-e2e-xevent" name (when scope '("--until-eof")))
                                      :context receiver :output log
                                      :error-output (merge-pathnames "stderr.log" (uiop:pathname-directory-pathname log))
                                      (when scope '(:input :stream))))
                 (e2e-x11-discover receiver :observe-events nil)))
           (setf (e2e-context-value receiver :text-rectangle)
                 (e2e-x11-text-rectangle receiver '(:geometry (24 80)))
                 (e2e-context-value receiver :x11-focus-sink)
                 (getf (e2e-context-value context :window) :id))
           (e2e-xgeometry-start receiver)
           (flet ((action (value)
                    (let ((ack (e2e-x11-action nil receiver value)))
                      (unless (eq :ok (getf ack :status)) (control-fail "Receiver action failed: ~S" ack))
                      (when (and (eq :press (getf value :kind))
                                 (not (getf (getf (getf ack :observed) :delivery) :proved)))
                        (control-fail "Receiver key delivery was not passively proved: ~S" ack))
                      ack))
                  (observed (kind predicate)
                    (e2e-calibration-wait
                     (lambda () (find-if (lambda (event) (and (eq kind (first event))
                                                             (not (getf (rest event) :synthetic))
                                                             (funcall predicate (rest event))))
                                        (e2e-xevent-records log mark))) 5)))
             (action '(:kind :focus :target :terminal))
             (when prior (action '(:kind :mouse :event :move :at (:pixel 35 28) :mods ())))
             (unless prior
               (let* ((ack (action '(:kind :press :key :a :mods () :event :tap)))
                      (down (observed :key (lambda (event) (and (eq :down (getf event :event)) (= 97 (getf event :keysym))))))
                      (up (observed :key (lambda (event) (and (eq :up (getf event :event)) (= 97 (getf event :keysym)))))))
                 (setf (getf proofs :key) (list down up (list :delivery (getf (getf ack :observed) :delivery)))))
               (dolist (probe '((:kp-1 65436 nil) (:kp-enter 65421 nil) (:f6 65475 (:shift))))
                 (destructuring-bind (key keysym mods) probe
                   (action (list :kind :press :key key :mods mods :event :tap))
                   (let ((events
                           (loop for direction in '(:down :up) collect
                             (observed :key (lambda (event)
                                              (and (eq direction (getf event :event))
                                                   (= keysym (getf event :keysym))
                                                   (= (if mods 1 0) (getf event :state))))))))
                     (setf (getf proofs :key)
                           (append (getf proofs :key)
                                   (list (list :gesture key :mods mods :events events
                                               :locks (e2e-context-value receiver :x11-lock-restoration))))))))
               (action '(:kind :mouse :event :click :button :left :at (:pixel 35 28) :mods ()))
               (let ((motion (observed :motion (lambda (event) (and (= 35 (getf event :x)) (= 28 (getf event :y))))))
                     (down (observed :button (lambda (event) (and (= 1 (getf event :button)) (eq :down (getf event :event))))))
                     (up (observed :button (lambda (event) (and (= 1 (getf event :button)) (eq :up (getf event :event)))))))
                 (setf (getf proofs :mouse) (list motion down up)
                       (getf proofs :mouse-pixel) (list motion down up)))
               (action '(:kind :paste :text "calibration-primary" :selection :primary))
               (setf (getf proofs :paste-primary)
                     (list (observed :selection (lambda (event)
                                                  (equal (getf event :hex)
                                                         (ironclad:byte-array-to-hex-string
                                                          (sb-ext:string-to-octets "calibration-primary" :external-format :utf-8)))))))
               (action '(:kind :finish-input))
               (action '(:kind :resize :rows 24 :cols 81))
               (let ((changed (observed :configure (lambda (event) (= 810 (getf event :width))))))
                 (action '(:kind :resize :rows 24 :cols 80))
                 (setf (getf proofs :resize)
                       (list changed (observed :configure (lambda (event) (= 800 (getf event :width)))))))
               (when scope (setf (e2e-context-value scope :base-proofs) (copy-tree proofs))))
             (action '(:kind :focus :target :sink))
             (let ((out (observed :focus (lambda (event) (eq :out (getf event :event))))))
               (action '(:kind :focus :target :terminal))
               (setf (getf proofs :focus)
                     (list out (observed :focus (lambda (event) (eq :in (getf event :event)))))))
             (setf (getf proofs :key)
                   (append (getf proofs :key)
                           (list (list :calibration (e2e-x11-calibrate-case-keys receiver log)))))
             (when (e2e-context-value context :escape-hold)
               (setf (getf proofs :escape-hold)
                     (loop for event in '(:hold-off :hold-on) collect
                       (e2e-x11-held-escape receiver (list :kind :press :key :escape :event event) :paired t))))
             (action '(:kind :focus :target :sink))
             (setf (getf proofs :key)
                   (append (getf proofs :key)
                           (list (funcall delivery-proof context receiver #'action)))))
           (setf (e2e-context-value context :x11-focus-sink) (getf (e2e-context-value receiver :window) :id))
           (unless prior
             (setf (e2e-context-value (or scope context) :x11-focus-sink-process) process process nil)
             (when scope
               (setf (e2e-context-value scope :receiver) (e2e-context-value receiver :window))
               (e2e-scope-pin :receiver (lambda () (e2e-scope-program-id "ttest-e2e-xevent"
                                                                         (e2e-context-value receiver :pid))))
               (e2e-scope-pin :receiver-window
                              (lambda () (let ((id (e2e-x11-check-window receiver)))
                                           (cons id (e2e-x11-window-geometry receiver id)))))))
           (when scope
             (unless prior
               (let ((file (merge-pathnames "base.lisp" (e2e-context-value scope :work-directory))))
                 (write-data-forms (list (list :scope :display :window (getf (e2e-context-value scope :receiver) :id)
                                               :pins (loop for key being the hash-keys of (e2e-context-value scope :pins)
                                                           using (hash-value entry) collect (list key (cdr entry)))
                                               :proofs (e2e-context-value scope :base-proofs))) file :if-exists :error)
                 (setf (e2e-context-value scope :base-hash) (e2e-scope-pin :base-record (lambda () (media-sha256 file))))))
             (setf (e2e-context-value context :display-proof)
                   (list :scope :display :base-sha256 (e2e-context-value scope :base-hash)
                         :receiver (e2e-context-value context :x11-focus-sink) :receiver-log-start mark
                         :instance-window (getf (e2e-context-value context :window) :id))))
           (e2e-capability-records proofs))
      (with-e2e-cleanup-attempts (attempt)
        (attempt (when (e2e-context-value receiver :xgeometry-process)
                   (e2e-xgeometry-boundary receiver nil)))
        (attempt (write-data-forms (list (reverse (e2e-context-value receiver :xgeometry-records)))
                                   (merge-pathnames "geometry-events.lisp" work) :if-exists :error))
        (attempt (e2e-x11-stop receiver))
        (attempt (e2e-stop-receiver process))))))

(defun e2e-program-path (program)
  (or (loop for directory in (uiop:split-string (uiop:getenv "PATH") :separator ":")
            for path = (merge-pathnames program (uiop:ensure-directory-pathname directory))
            when (probe-file path) return (truename path))
      (control-fail "Missing calibration helper ~A" program)))

(defun e2e-display-helper-pin (program)
  (if *e2e-display-scope*
      (let ((id (e2e-scope-pin (list :program program) (lambda () (e2e-scope-file-id (e2e-program-path program))))))
        (e2e-file-program-pin program (first id) id))
      (e2e-program-pin program)))

(defun e2e-program-pin (program)
  (e2e-file-program-pin program (e2e-program-path program) nil))

(defun e2e-file-program-pin (program path id)
  (let* ((text (namestring path))
         (end (and (uiop:string-prefix-p "/nix/store/" text) (position #\/ text :start 11)))
         (store (and end (subseq text 0 end))))
    (unless store (control-fail "Helper is not store pinned: ~A" program))
    (list :program program :file text :store store :package (subseq store 44)
          :sha256 (if id (e2e-display-value (list :store id) (lambda () (e2e-store-sha256 path id)))
                      (e2e-store-sha256 path)))))

(defun e2e-read-pinned-sha256 (id)
  (with-open-file (stream (first id) :element-type '(unsigned-byte 8))
    (flet ((check-id ()
             (let ((stat (sb-posix:fstat (sb-sys:fd-stream-fd stream))))
               (unless (equal (rest id) (list (sb-posix:stat-dev stat) (sb-posix:stat-ino stat) (sb-posix:stat-size stat)))
                 (control-fail "File identity changed while pinning ~A" (first id))))))
      (check-id)
      (multiple-value-prog1 (ironclad:byte-array-to-hex-string (ironclad:digest-stream :sha256 stream))
        (check-id)))))

(defun e2e-store-sha256 (path &optional display-id)
  (let ((id (or display-id (and *e2e-store-hashes* (e2e-scope-file-id path)))))
    (cond ((not (and id (uiop:string-prefix-p "/nix/store/" (first id)))) (media-sha256 path))
          ((null *e2e-store-hashes*) (e2e-read-pinned-sha256 id))
          (t (or (gethash id *e2e-store-hashes*)
                 (setf (gethash id *e2e-store-hashes*) (e2e-read-pinned-sha256 id)))))))

(defun e2e-probe-fonts (adapter context)
  (let* ((command (list "fc-list" "-f" (format nil "%{file}~%")))
         (output (if (eq adapter :foot) (e2e-wayland-run context command) (e2e-x11-command command)))
         (files (sort (remove-duplicates (e2e-x11-lines output) :test #'equal)
                      #'string< :key #'file-namestring))
         (names (mapcar #'file-namestring files)))
    (unless (equal names '("DejaVuSansMono-Bold.ttf" "DejaVuSansMono-BoldOblique.ttf"
                           "DejaVuSansMono-Oblique.ttf" "DejaVuSansMono.ttf"))
      (control-fail "Fontconfig exposes other than the four pinned faces: ~S" names))
    (flet ((pin (path)
             (let ((id (when *e2e-display-scope*
                         (e2e-scope-pin (list :font path) (lambda () (e2e-scope-file-id path))))))
               (when (and id (not (uiop:string-prefix-p "/nix/store/" (first id))))
                 (control-fail "Display-scoped font is not immutable: ~A" path))
               (list (file-namestring path) (e2e-store-sha256 path id)))))
      (list (mapcar #'pin files) files))))

(defun e2e-closed-fontconfig-p ()
  (let ((fonts (uiop:getenv "TTEST_E2E_FONT_DIR")) (file (truename (uiop:getenv "FONTCONFIG_FILE"))))
    (and fonts (uiop:string-prefix-p "/nix/store/" (namestring (truename fonts)))
         (not (uiop:getenv "FONTCONFIG_SYSROOT"))
         (or (some (lambda (name)
                     (let ((path (uiop:getenv name)))
                       (and path (uiop:string-prefix-p "/nix/store/" (namestring file)) (equal file (truename path)))))
                   '("TTEST_E2E_FONTCONFIG" "TTEST_E2E_GLYPH_FONTCONFIG"))
             (string= (uiop:read-file-string file)
                      (format nil "<?xml version=\"1.0\"?><!DOCTYPE fontconfig SYSTEM \"urn:fontconfig:fonts.dtd\"><fontconfig><dir>~A</dir><cachedir>~A</cachedir></fontconfig>"
                              (xml-escape fonts) (xml-escape (namestring (merge-pathnames "font-cache/" (uiop:pathname-directory-pathname file))))))))))

(defun e2e-observed-fonts (adapter context)
  (when (and *e2e-display-scope* (eq adapter :foot))
    (control-fail "A new Wayland compositor cannot use an X11 admission"))
  (values-list (if (and *e2e-display-scope* (e2e-closed-fontconfig-p))
                   (copy-tree (e2e-display-value :fonts (lambda () (e2e-probe-fonts adapter context))))
                   (e2e-probe-fonts adapter context))))

(defun e2e-glxinfo ()
  (when *e2e-display-scope*
    (e2e-scope-pin :driver (lambda () (e2e-scope-file-id "/run/opengl-driver/"))))
  (e2e-display-value :glxinfo (lambda () (e2e-x11-command '("glxinfo" "-B")))))

(defun e2e-display-flake-lock ()
  (let ((path (merge-pathnames "flake.lock" (system-root))))
    (when *e2e-display-scope*
      (e2e-scope-pin :flake-lock (lambda () (media-sha256 path))))
    (e2e-display-value :flake-lock (lambda () (com.inuoe.jzon:parse path)))))

(defun e2e-semantic-launch (adapter context)
  (let ((argv (copy-list (e2e-context-value context :launch-prefix)))
        (class-options (cdr (assoc adapter '((:xterm "-class" "-name") (:urxvt "-name" "-title")
                                            (:st "-c" "-T") (:kitty "--class" "--name")
                                            (:alacritty "--class" "--title") (:wezterm "--class")
                                            (:rio "--app-id") (:contour "class")))))
        (result nil))
    (loop while argv for arg = (pop argv) do
      (cond
        ((member arg class-options :test #'equal)
         (unless (equal (pop argv) (e2e-context-value context :window-class))
           (control-fail "Unexpected identity field"))
         (push (list arg :window-class) result))
        ((or (member arg '("--config-file" "--config") :test #'equal)
             (and (eq adapter :contour) (equal arg "config")))
         (push (list arg :generated-config (file-namestring (pop argv))) result))
        ((uiop:string-prefix-p "--config-file=" arg)
         (push (list "--config-file" :generated-config (file-namestring (subseq arg 14))) result))
        ((and (eq adapter :foot) (uiop:string-prefix-p "--config=" arg))
         (push (list "--config" :generated-config (file-namestring (subseq arg 9))) result))
        ((and (eq adapter :foot) (uiop:string-prefix-p "--app-id=" arg))
         (unless (equal (subseq arg 9) (foot-e2e-app-id context)) (control-fail "Unknown foot identity"))
         (push (list "--app-id" :app-id) result))
        ((and (member adapter '(:xterm :urxvt)) (equal arg "-xrm"))
         (let ((resource (pop argv)))
           (if (or (uiop:string-prefix-p "*printerCommand:" resource) (uiop:string-prefix-p "URxvt.print-pipe:" resource))
               (progn
                 (unless (equal (e2e-printer-command-resource adapter context) resource)
                   (control-fail "Unknown printer command"))
                 (push (list "-xrm" :printer-helper (media-sha256 (e2e-printer-helper-path)) :printer-sink) result))
               (push (list "-xrm" resource) result))))
        ((and (eq adapter :urxvt) (equal arg "-perl-lib"))
         (unless (and (e2e-context-value context :native-text)
                      (equal (pop argv) (namestring (e2e-context-value context :config-directory))))
           (control-fail "Unexpected rxvt-unicode extension directory"))
         (push (list "-perl-lib" :generated-config) result))
        ((and (eq adapter :st) (equal arg "-o"))
         (unless (equal (pop argv) (namestring (e2e-context-value context :xterm-printer)))
           (control-fail "Unknown printer sink"))
         (push (list "-o" :printer-sink) result))
        (t (push arg result))))
    (nreverse result)))

(defun e2e-semantic-files (adapter context)
  (loop for file in (getf (e2e-context-value context :launch-spec) :config-files)
        collect
        (list (file-namestring file)
              (if (member adapter '(:ghostty :foot))
                  (let ((prefix (if (eq adapter :foot) "app-id=" "class = "))
                        (identity (if (eq adapter :foot) (foot-e2e-app-id context) (e2e-context-value context :x11-class))))
                    (loop for line in (e2e-x11-lines (uiop:read-file-string file)) collect
                      (if (uiop:string-prefix-p prefix line)
                          (progn
                            (unless (equal line (concatenate 'string prefix identity))
                              (control-fail "Unknown generated identity setting"))
                            (list (if (eq adapter :foot) :app-id :window-class)))
                          line)))
                  (uiop:read-file-string file)))))

(defun e2e-mapped-render-library (context name)
  (let* ((maps (uiop:read-file-string (format nil "/proc/~D/maps" (e2e-context-value context :pid))))
         (paths (remove-duplicates
                 (loop for line in (e2e-x11-lines maps)
                       for start = (search "/nix/store/" line)
                       when (and start (search name line)) collect (subseq line start)) :test #'equal)))
    (unless (= 1 (length paths)) (control-fail "Renderer library ~A not uniquely observed" name))
    (list :file (first paths) :sha256 (media-sha256 (first paths)))))

(defparameter *e2e-xterm-printer-policy*
  '(:enabled t :attributes 1 :form-feed nil :extent t :raw-chars t))

(defparameter *e2e-printer-policies*
  (list :xterm *e2e-xterm-printer-policy*
        :st '(:enabled t :sink :io-file :dump :text)
        :urxvt '(:enabled t :sink :print-pipe :dump :text)))

(defun e2e-x11-printer-policy (adapter)
  (or (getf *e2e-printer-policies* adapter) '(:enabled nil)))

(defun e2e-printer-adapter-p (adapter)
  (getf (e2e-x11-printer-policy adapter) :enabled))

(defun e2e-x11-printer-helper (adapter)
  (when (member adapter '(:xterm :urxvt))
    (media-sha256 (e2e-printer-helper-path))))

(defun e2e-x11-template-policy (adapter subject)
  (ecase adapter
    (:xterm (list :identity (or (and subject (getf (subject-config subject) :identity-standard)) :dec-vt420)
                  :resources (e2e-xterm-effective-subject-resources (and subject (subject-config subject)))
                  :render-font t :borders '(0 0) :utf8 2 :window-ops t :send-events nil
                  :num-lock nil :columns-132 t :blink-as-bold nil :highlight t :cursor-blink-owner :render-profile))
    (:alacritty '(:ipc nil :padding (0 0) :dynamic-padding nil :decorations :none :history 0 :cursor :steady))
    (:urxvt '(:perl-extensions nil :borders (0 0) :scrollbar nil :cursor :steady))
    (:st '(:package-defaults t :insets (2 2 2 2) :cursor :preflight-steady))
    (:kitty '(:remember-window-size nil :padding 0 :border 0 :display :x11 :audio-bell nil
              :shell-integration nil :remote-control nil :cursor :steady :spare-pixels 1))
    (:ghostty '(:default-config-files nil :padding (0 0) :decoration nil :shell-integration nil
                :checksum-report t :confirm-close nil :single-instance nil :resize-overlay nil :scrollbar nil :cursor :steady))
    (:wezterm (append '(:tab-bar nil :decorations :none :wayland nil :front-end :opengl :updates nil
                        :always-new-process t :padding (0 0 0 0) :cursor :steady)
                      (wezterm-config-options subject)))
    (:rio '(:confirm-quit nil :shell-integration nil :scroll-bar nil :history 0 :margin 0 :panel (0 0 0) :top-padding 2 :origin (0 0) :decorations :disabled
            :navigation :plain :backend :vulkan :audio-bell nil :cursor :steady
            :terminfo :package-output :confined-state t))
    (:contour '(:platform :xcb :backend :opengl :early-exit 0 :live-config nil :gui-config-locked t :tab-bar nil
                :title-bar :native :status-line nil :scrollbar nil :history 0 :margins (1 1) :inset 1 :gutter nil
                :transitions nil :blink :classic :bell nil :cursor :steady
                :terminfo :package-output :confined-state t))))

(defun e2e-x11-renderer-policy (adapter)
  (case adapter
    ((:kitty :ghostty :wezterm :alacritty :contour) '(:api :opengl :software t :driver :llvmpipe))
    (:rio '(:api :vulkan :software t :driver :lavapipe))
    (otherwise '(:api :xft))))

(defun e2e-x11-paste-policy (adapter)
  (if (member adapter '(:xterm :urxvt :st :contour)) :middle :shift-insert))

(defun e2e-x11-terminal-flags (adapter subject context)
  (let ((flags (copy-list (e2e-x11-template-policy adapter subject))))
    (let ((policy (e2e-shortcut-policy (e2e-context-value context :isolated-shortcut))))
      (when policy
        (when (and (eq adapter :ghostty) (eq policy :foreground-witness))
          (setf (getf flags :tab-bar) :never))
        (setf (getf flags (if (eq policy :check-mapping) :shortcut-window :shortcut-child)) policy)))
    (when (and (eq adapter :kitty) (e2e-context-value context :native-readback))
      (setf (getf flags :remote-control) :socket-only))
    (when (and (eq adapter :urxvt) (e2e-context-value context :native-text))
      (setf (getf flags :perl-extensions) '(:ttest-attributes)))
    (when (and (eq adapter :alacritty) (e2e-context-value context :reference-grid))
      (setf (getf flags :reference-grid) :on-exit))
    (when (and (eq adapter :contour) (e2e-context-value context :copy-hyperlink))
      (setf (getf flags :copy-hyperlink) :f8))
    (when (and (eq adapter :rio) (e2e-context-value context :copy-hyperlink))
      (setf (getf flags :copy-hyperlink) :f8-hints))
    flags))

(defparameter *e2e-confined-homes*
  '("HOME" "TMPDIR" "XDG_CONFIG_HOME" "XDG_DATA_HOME" "XDG_STATE_HOME" "XDG_RUNTIME_DIR"))

(defun e2e-confined-environment (context)
  (let* ((work (uiop:ensure-directory-pathname (e2e-context-value context :work-directory)))
         (owned (e2e-owned-environment context))
         (extra (loop for (name directory) in '(("XDG_DATA_HOME" "data/") ("XDG_STATE_HOME" "state/")
                                                 ("TMPDIR" "runtime/"))
                      for path = (merge-pathnames directory work)
                      do (ensure-directories-exist path)
                      collect (cons name (namestring path)))))
    (append owned extra)))

(defun e2e-package-terminfo (variable)
  (let* ((root (uiop:getenv variable))
         (resolved (and root (uiop:string-prefix-p "/nix/store/" root)
                        (probe-file (uiop:ensure-directory-pathname root)))))
    (unless (and resolved (uiop:subpathp resolved #p"/nix/store/")
                 (not (equal resolved #p"/nix/store/")))
      (control-fail "Pinned terminfo output ~A is missing" variable))
    (string-right-trim "/" (namestring resolved))))

(defun e2e-environ-pairs (bytes)
  (loop with start = 0
        for end = (position 0 bytes :start start)
        while end
        for entry = (sb-ext:octets-to-string bytes :start start :end end :external-format :latin-1)
        for equals = (position #\= entry)
        when equals collect (cons (subseq entry 0 equals) (subseq entry (1+ equals)))
        do (setf start (1+ end))))

(defun e2e-unconfined-homes (pairs work)
  (let ((root (truename (uiop:ensure-directory-pathname work))))
    (loop for name in *e2e-confined-homes*
          for value = (cdr (assoc name pairs :test #'string=))
          for resolved = (and value (plusp (length value)) (char= #\/ (char value 0))
                              (probe-file (uiop:ensure-directory-pathname value)))
          unless (and resolved (uiop:subpathp resolved root)) collect name)))

(defun e2e-confined-executable-p (pin exe)
  (let ((leaf (cdr (assoc (getf pin :program) '(("rio" . "/bin/rio") ("contour" . "/bin/.contour-wrapped"))
                          :test #'equal))))
    (and leaf (equal exe (concatenate 'string (getf pin :store) leaf)))))

(defun e2e-check-confined-terminal (context)
  (let* ((pid (e2e-context-value context :pid))
         (pin (e2e-program-pin (first (e2e-context-value context :launch-prefix))))
         (exe (namestring (truename (format nil "/proc/~D/exe" pid))))
         (environ (with-open-file (in (format nil "/proc/~D/environ" pid) :element-type '(unsigned-byte 8))
                    (let ((bytes (make-array 65536 :element-type '(unsigned-byte 8) :fill-pointer 0 :adjustable t)))
                      (loop for byte = (read-byte in nil nil) while byte do (vector-push-extend byte bytes))
                      (coerce bytes '(simple-array (unsigned-byte 8) (*))))))
         (leaked (e2e-unconfined-homes (e2e-environ-pairs environ) (e2e-context-value context :work-directory))))
    (unless (e2e-confined-executable-p pin exe)
      (control-fail "Owned process ~D is not the pinned terminal: ~A" pid exe))
    (when leaked
      (control-fail "Terminal may write outside its work directory through ~{~A~^, ~}" leaked))
    (unless (equal (truename (format nil "/proc/~D/cwd/" pid)) (truename (e2e-context-value context :work-directory)))
      (control-fail "Terminal working directory is not its instance directory"))
    (setf (e2e-context-value context :confined-environment)
          (list :executable exe :working-directory :instance :checked *e2e-confined-homes*))
    exe))

(defun e2e-x11-render-profile-p (adapter profile)
  (not (null (member profile (adapter-render-profiles adapter)))))

(defun e2e-glyph-profile-p (context)
  (eq :m4-glyph (e2e-context-value context :render-profile)))

(defun e2e-glyph-xft-suffix (context)
  (if (e2e-glyph-profile-p context) ":antialias=false:hintstyle=hintfull" ""))

(defun e2e-glyph-fontconfig-hash (path)
  (unless (and path (probe-file path)) (control-fail "Missing glyph fontconfig"))
  (let ((settings (uiop:run-program
                   (list "env" (format nil "FONTCONFIG_FILE=~A" path) "fc-match" "-f"
                         "%{family}|%{style}|%{dpi}|%{antialias}|%{hinting}|%{hintstyle}|%{rgba}|%{lcdfilter}|%{embeddedbitmap}"
                         "DejaVu Sans Mono:style=Book:size=12")
                   :output :string)))
    (unless (equal settings "DejaVu Sans Mono|Book|96|False|True|3|5|0|False")
      (control-fail "Glyph fontconfig did not deliver the mono profile: ~S" settings)))
  (media-sha256 path))

(defun e2e-pin-glyph-profile (data context)
  (when (e2e-glyph-profile-p context)
    (let* ((profile (glyph-atlas-profile (getf data :font-files)))
           (atlas (canonical-fingerprint profile))
           (path (or (e2e-context-value context :fontconfig) (uiop:getenv "FONTCONFIG_FILE")))
           (config (e2e-glyph-fontconfig-hash path)))
      (setf (e2e-context-value context :glyph-raster-profile) profile
            (getf data :glyph-profile-sha256) (canonical-fingerprint
                                               (list :atlas atlas :fontconfig config
                                                     :raster-helper (e2e-display-helper-pin "ttest-e2e-glyph-raster"))))))
  data)

(defun e2e-glyph-environment (adapter context policy)
  (let* ((profile (e2e-context-value context :glyph-raster-profile))
         (resources (getf (getf policy :terminal-flags) :resources))
         (eight-bit (some (lambda (resource)
                            (and (uiop:string-prefix-p "*utf8:" resource)
                                 (string= "0" (string-trim " " (subseq resource 6)))))
                          resources))
         (box-resource (loop with effective
                             for (flag value) on (e2e-context-value context :launch-prefix)
                             when (and (equal flag "-xrm") (uiop:string-prefix-p "*forceBoxChars:" value))
                               do (setf effective (string-trim " " (subseq value (length "*forceBoxChars:"))))
                             finally (return effective))))
    (list :antialias (getf profile :antialias) :hintstyle (getf profile :hintstyle)
          :freetype-version (getf profile :freetype-version)
          :reference-encoding (if eight-bit :8-bit :utf-8)
          :box-drawing (case adapter
                         (:xterm (cond ((or eight-bit (string-equal "true" box-resource)) :builtin)
                                       ((string-equal "false" box-resource) :font)
                                       (t :unknown)))
                         ((:kitty :ghostty :alacritty :foot :wezterm) :builtin)
                         (otherwise :unknown))
          :buffer-scale (e2e-context-value context :observed-buffer-scale)
          :color-class (e2e-context-value context :glyph-calibration-color-class))))

(defun e2e-x11-policy-sources (adapter)
  (loop for relative in (remove-duplicates
           (append (when (member adapter '(:kitty :ghostty :wezterm :rio :contour))
                     '("scripts/e2e-shortcut.py" "src/e2e/keyboard.lisp"))
                   (when (member adapter '(:kitty :wezterm :xterm :st :urxvt :alacritty :rio :tmux :contour :ghostty))
                     '("src/link-readback.lisp" "src/cursor-readback.lisp"))
                   (when (eq adapter :xterm) '("src/xterm-print.lisp"))
                   (when (member adapter '(:st :rio)) '("src/native-sgr.lisp" "src/style-chart.lisp"))
                   (when (eq adapter :urxvt) '("src/e2e/adapters/urxvt-attributes.pl"))
                   (when (eq adapter :alacritty) '("src/e2e/alacritty-grid.lisp"))
                   (when (member adapter '(:kitty :wezterm :urxvt))
                     '("src/native-sgr.lisp" "src/tmux-pane.lisp"))
                   (list "src/e2e/adapter.lisp" "src/e2e/adapters/xterm.lisp"
                 "src/e2e/preflight.lisp" "src/e2e/protocol.lisp" "src/e2e/display.lisp"
                 "src/e2e/harness.lisp" "src/terminal-adapters.lisp" "src/control.lisp" "src/cli.lisp"
                 (format nil "src/e2e/adapters/~(~A~).lisp" adapter)
                 "scripts/e2e-display.sh" "scripts/e2e-bus.sh"
                 "scripts/e2e-child.sh" "scripts/e2e-supervisor.c" "scripts/e2e-dispatch.py"
                 "scripts/e2e-xevent.c" "scripts/e2e-xgeometry.c" "scripts/e2e-xinput.c"
                 "src/e2e/x11-input.lisp" "scripts/e2e-xrecord.c" "scripts/xkb/symbols/ttest"
                 "scripts/xkb/keymap/hyper-meta.xkb" "scripts/xkb/keymap/extended-keys.xkb"
                 "scripts/xkb/keymap/second-group.xkb"
                 "scripts/capture-animation.sh")) :test #'equal)
        collect (list relative (media-sha256 (merge-pathnames relative (system-root))))))

(defun e2e-x11-helper-pins ()
  (mapcar #'e2e-display-helper-pin
          '("Xvfb" "xvfb-run" "xauth" "dbus-daemon" "ttest-e2e-supervisor"
            "xdotool" "xclip" "import" "magick" "fc-list" "ttest-e2e-xevent"
            "ttest-e2e-xgeometry" "ttest-e2e-xinput" "ttest-e2e-xrecord" "xkbcomp" "setxkbmap"
            "xev" "xprop" "xwininfo" "glxinfo" "bash" "python3")))

(defmethod e2e-build-x11-policy (adapter subject context)
  (when (eq adapter :vt100) (return-from e2e-build-x11-policy (e2e-build-vt100-policy context)))
  (when (or (e2e-context-value context :launch-spec) (e2e-context-value context :render-policy))
    (control-fail "Render policy must be built exactly once before configuration"))
  (unless (e2e-x11-render-profile-p adapter (e2e-context-value context :render-profile :m3-static))
    (control-fail "Unsupported X11 render profile for ~S" adapter))
  (multiple-value-bind (fonts paths) (e2e-observed-fonts adapter context)
    (declare (ignore paths))
    (let* ((sources (e2e-x11-policy-sources adapter))
           (revision (canonical-fingerprint sources))
           (helpers (e2e-x11-helper-pins))
           (data (list :schema 1 :terminal adapter :adapter-rev revision :template-rev revision
                       :font-files fonts :font-faces '("Book" "Bold" "Oblique" "Bold Oblique")
                       :font-features (if (member adapter '(:kitty :ghostty :wezterm)) '(:ligatures nil) '(:package-defaults t))
                       :font-size 12 :dpi 96 :scale 1 :palette (copy-list *e2e-x11-palette*)
                       :foreground (if (eq adapter :st) "e5e5e5" "ffffff") :background "000000"
                       :geometry '(24 80) :locale "C.UTF-8" :keyboard-layout "us"
                       :render-profile (e2e-context-value context :render-profile :m3-static)
                       :terminal-flags (e2e-x11-terminal-flags adapter subject context)
                       :render-policy (list :font-family "DejaVu Sans Mono" :sources sources
                                            :terminal-package (e2e-program-pin (string-downcase (symbol-name adapter)))
                                            :renderer (e2e-x11-renderer-policy adapter)
                                            :display '(:server :xvfb :screen (1920 1200 24) :dpi 96 :tcp nil
                                                       :authentication :private-cookie :reset nil :lease :exclusive)
                                            :bus '(:scope :private-session :activation nil :address :abstract))
                       :input-policy (list :paste (e2e-x11-paste-policy adapter)
                                           :repeat nil :layout :us :caps-lock nil :num-lock nil)
                       :printer-policy (e2e-x11-printer-policy adapter)
                       :printer-helper (e2e-x11-printer-helper adapter)
                       :helper-pins helpers)))
      (setf data (e2e-portable-policy-data (e2e-pin-glyph-profile data context))
            (e2e-context-value context :render-policy)
            (%make-e2e-render-policy (copy-tree data) (semantic-config-fingerprint data)))
      (write-data-forms (list (canonical-semantic-config data))
                        (merge-pathnames "render-policy.lisp" (e2e-context-value context :work-directory)) :if-exists :error)
      (e2e-context-value context :render-policy))))

(defun e2e-policy-pin-p (pin)
  (and (recognized-plist-p pin '(:program :file :store :package :sha256))
       (every (lambda (key) (let ((value (getf pin key))) (and (stringp value) (plusp (length value)))))
              '(:program :file :store :package))
       (sha256-string-p (getf pin :sha256))
       (uiop:string-prefix-p "/nix/store/" (getf pin :store))
       (uiop:string-prefix-p (concatenate 'string (getf pin :store) "/") (getf pin :file))))

(defmethod e2e-validate-x11-policy (adapter subject context)
  (when (eq adapter :vt100) (return-from e2e-validate-x11-policy (e2e-validate-vt100-policy context)))
  (let* ((data (e2e-policy-data context))
         (render (getf data :render-policy))
         (printer (getf data :printer-policy)))
    (unless (and (eql 1 (getf data :schema)) (eq adapter (getf data :terminal))
                 (every (lambda (field) (member field data))
                        (set-difference *semantic-config-fields* *semantic-transient-fields*))
                 (sha256-string-p (getf data :adapter-rev)) (sha256-string-p (getf data :template-rev))
                 (equal (getf data :terminal-flags) (e2e-x11-terminal-flags adapter subject context))
                 (equal (getf data :font-faces) '("Book" "Bold" "Oblique" "Bold Oblique"))
                 (typep (getf data :font-size) '(integer 1 96))
                 (eql 96 (getf data :dpi)) (eql 1 (getf data :scale))
                 (equal "C.UTF-8" (getf data :locale)) (equal "us" (getf data :keyboard-layout))
                 (e2e-x11-render-profile-p adapter (getf data :render-profile))
                 (eq (e2e-context-value context :render-profile :m3-static) (getf data :render-profile))
                 (equal '(24 80) (getf data :geometry))
                 (equal (getf data :font-features)
                        (if (member adapter '(:kitty :ghostty :wezterm)) '(:ligatures nil) '(:package-defaults t)))
                 (equal (getf data :input-policy)
                        (list :paste (e2e-x11-paste-policy adapter)
                              :repeat nil :layout :us :caps-lock nil :num-lock nil))
                 (recognized-plist-p render '(:font-family :sources :terminal-package :renderer :display :bus))
                 (equal "DejaVu Sans Mono" (getf render :font-family))
                 (let ((sources (e2e-x11-policy-sources adapter)))
                   (and (equal sources (getf render :sources))
                        (equal (canonical-fingerprint sources) (getf data :adapter-rev))
                        (equal (getf data :adapter-rev) (getf data :template-rev))))
                 (e2e-policy-pin-p (getf render :terminal-package))
                 (let ((pins (getf data :helper-pins)))
                   (and (equal pins (e2e-x11-helper-pins)) (every #'e2e-policy-pin-p pins)))
                 (equal (getf render :renderer) (e2e-x11-renderer-policy adapter))
                 (equal (getf render :display) '(:server :xvfb :screen (1920 1200 24) :dpi 96 :tcp nil
                                                :authentication :private-cookie :reset nil :lease :exclusive))
                 (equal (getf render :bus) '(:scope :private-session :activation nil :address :abstract))
                 (equal printer (e2e-x11-printer-policy adapter))
                 (if (e2e-x11-printer-helper adapter)
                     (sha256-string-p (getf data :printer-helper))
                     (null (getf data :printer-helper))))
      (control-fail "Unsupported or incomplete typed X11 policy"))
    (let ((palette (getf data :palette)) (fonts (getf data :font-files)))
      (unless (and (proper-list-p palette) (= 16 (length palette))
                   (every (lambda (color) (and (stringp color) (= 6 (length color))
                                               (every (lambda (c) (digit-char-p c 16)) color)))
                          (append palette (list (getf data :foreground) (getf data :background))))
                   (proper-list-p fonts) (= 4 (length fonts))
                   (equal (mapcar #'first fonts) '("DejaVuSansMono-Bold.ttf" "DejaVuSansMono-BoldOblique.ttf"
                                                  "DejaVuSansMono-Oblique.ttf" "DejaVuSansMono.ttf"))
                   (every (lambda (entry) (and (proper-list-p entry) (= 2 (length entry)) (sha256-string-p (second entry)))) fonts))
        (control-fail "Invalid policy font or colour values"))
      (when (eq adapter :st)
        (unless (and (equal palette *e2e-x11-palette*) (equal "e5e5e5" (getf data :foreground))
                     (equal "000000" (getf data :background)))
          (control-fail "Stock st cannot render an overridden palette policy")))))
  t)

(defun e2e-x11-policy-geometry (context)
  (destructuring-bind (rows cols) (e2e-policy-value context :geometry '(24 80))
    (format nil "~Dx~D" cols rows)))

(defmethod e2e-observed-environment (adapter context)
  (when (eq adapter :vt100) (return-from e2e-observed-environment (e2e-vt100-observed-environment context)))
  (multiple-value-bind (fonts font-paths) (e2e-observed-fonts adapter context)
    (let* ((work (e2e-context-value context :work-directory))
           (rect (e2e-context-value context :text-rectangle))
           (terminal (e2e-program-pin (first (e2e-context-value context :launch-prefix))))
           (wayland (eq adapter :foot))
           (server (e2e-display-helper-pin (if wayland "sway" "Xvfb")))
           (api (getf (e2e-x11-renderer-policy adapter) :api))
           (gpu (eq api :opengl))
           (render-library (unless gpu (e2e-mapped-render-library context (cond (wayland "libpixman-1.so")
                                                                                ((eq api :vulkan) "libvulkan_lvp.so")
                                                                                (t "libXft.so")))))
           (renderer (if gpu
                         (format nil "~{~A~^; ~}"
                                 (remove-if-not (lambda (line)
                                                  (or (uiop:string-prefix-p "OpenGL renderer string:" line)
                                                      (uiop:string-prefix-p "OpenGL version string:" line)))
                                                (e2e-x11-lines (e2e-glxinfo))))
                         (format nil "~A; mapped ~A; sha256 ~A"
                                 (cond (wayland "CPU pixman") ((eq api :vulkan) "Vulkan lavapipe") (t "X11 Xft"))
                                 (getf render-library :file) (getf render-library :sha256))))
           (driver (if gpu (namestring (truename "/run/opengl-driver/"))
                       (subseq (getf render-library :file) 0 (position #\/ (getf render-library :file) :start 11))))
           (sources (loop for relative in (remove-duplicates
                                          (list "src/e2e/adapter.lisp" "src/e2e/adapters/xterm.lisp"
                                                (format nil "src/e2e/adapters/~(~A~).lisp" adapter)
                                                "scripts/e2e-xevent.c") :test #'equal)
                          collect (list relative (media-sha256 (merge-pathnames relative (system-root))))))
           (policy (when (e2e-context-value context :render-policy) (e2e-policy-data context)))
           (revision (if policy (getf policy :adapter-rev) (canonical-fingerprint sources)))
           (helpers (mapcar #'e2e-display-helper-pin
                            (if wayland '("ttest-e2e-wayland-seat" "wl-copy" "wl-paste" "grim" "swaymsg" "fc-list" "bash")
                                '("xdotool" "xclip" "import" "fc-list" "ttest-e2e-xevent" "bash"))))
           (palette (e2e-context-value context :observed-palette))
           (semantic (or policy (list :schema 1 :terminal adapter :adapter-rev revision :template-rev revision
                           :font-files fonts :font-faces '("Book" "Bold" "Oblique" "Bold Oblique")
                           :font-size 12 :dpi 96 :scale 1 :palette palette :geometry '(24 80)
                           :locale "C.UTF-8" :keyboard-layout "us"
                              :render-profile (e2e-context-value context :render-profile :m3-static)
                           :terminal-flags (e2e-semantic-launch adapter context)
                           :render-policy (list :files (e2e-semantic-files adapter context)
                                                :insets (e2e-context-value context :insets))
                           :input-policy (list :paste (if wayland :shift-insert (e2e-context-value context :x11-paste)) :repeat nil)
                           :printer-policy (e2e-x11-printer-policy adapter)
                           :printer-helper (e2e-x11-printer-helper adapter)
                           :helper-pins helpers :window-class (e2e-context-value context :window-class)
                           :work-root (namestring work))))
           (lock (e2e-display-flake-lock))
           (environment (list :schema 1 :terminal adapter :version (getf terminal :package)
                              :package-store (getf terminal :store)
                              :nixpkgs (gethash "rev" (gethash "locked" (gethash "nixpkgs" (gethash "nodes" lock))))
                              :adapter-rev revision :semantic-config-sha256 (semantic-config-fingerprint semantic)
                              :display (if wayland :sway :xvfb) :display-version (getf server :package) :renderer renderer :driver-store driver
                              :font-files fonts :font-size 12 :dpi 96 :scale 1 :palette palette
                              :locale "C.UTF-8" :keyboard-layout "us"
                              :render-profile (e2e-context-value context :render-profile :m3-static)
                              :cell-size (list (getf rect :cell-width) (getf rect :cell-height)) :geometry '(24 80)
                              :crop (list (getf rect :x) (getf rect :y) (getf rect :width) (getf rect :height))))
           (raw-launch (merge-pathnames "raw-launch.lisp" work)))
      (when (e2e-glyph-profile-p context)
        (setf environment (append environment (e2e-glyph-environment adapter context policy))))
      (when policy
        (setf environment (e2e-portable-policy-data environment))
        (unless (and (equal fonts (getf policy :font-files)) (equal palette (getf policy :palette)))
          (control-fail "Observed fonts or palette disagree with pre-render policy")))
      (unless (environment-p environment) (control-fail "Observed environment is incomplete"))
      (write-data-forms (list (e2e-context-value context :launch-prefix)) raw-launch :if-exists :error)
      (write-data-forms (list (append (list :terminal terminal :display server :sources sources :font-paths font-paths
                                           :renderer-probe renderer :driver driver
                                           :process-executable (namestring (truename (format nil "/proc/~D/exe" (e2e-context-value context :pid)))))
                                     (let ((confined (e2e-context-value context :confined-environment)))
                                       (when confined (list :confinement confined)))))
                        (merge-pathnames "observations.lisp" work) :if-exists :error)
      (write-data-forms (list (canonical-semantic-config semantic)) (merge-pathnames "semantic-config.lisp" work) :if-exists :error)
      (values environment (canonical-semantic-config semantic)
              (loop for file in (cons raw-launch (getf (e2e-context-value context :launch-spec) :config-files))
                    collect (list (file-namestring file) (media-sha256 file)))))))

(defun e2e-check-calibration-images (context)
  (when (e2e-context-value context :vt100-calibration-captures)
    (return-from e2e-check-calibration-images (e2e-vt100-check-calibration-images context)))
  (let* ((work (e2e-context-value context :work-directory))
         (blank (load-pixel-image (merge-pathnames "captures/blank.png" work)))
         (ruler (load-pixel-image (merge-pathnames "captures/ruler.png" work)))
         (rect (e2e-context-value context :text-rectangle))
         (cw (getf rect :cell-width)) (ch (getf rect :cell-height)))
    (dolist (image (list blank ruler))
      (unless (and (= (pixel-image-width image) (* 80 cw)) (= (pixel-image-height image) (* 24 ch)))
        (control-fail "Calibration crop dimensions disagree")))
    (when (pixel-image-nonblank-p blank '(0 0 0 255)) (control-fail "Blank calibration contains foreground pixels"))
    (labels ((cell (row col white)
               (when (pixel-image-nonblank-p ruler (if white '(255 255 255 255) '(0 0 0 255))
                                             (list (* (1- col) cw) (* (1- row) ch) cw ch))
                 (control-fail "Ruler cell ~D,~D disagrees with measured crop" row col))))
      (dolist (row '(1 24)) (loop for col from 1 to 80 do (cell row col (oddp col))))
      (loop for row from 2 below 24 do (dolist (col '(1 80)) (cell row col (oddp row)))))
    (unless (pixel-image-nonblank-p ruler '(0 0 0 255) (list (* 2 cw) (* 2 ch) (* 20 cw) ch))
      (control-fail "Calibration text token is blank"))
    (when (e2e-glyph-profile-p context)
      (setf (e2e-context-value context :glyph-calibration-color-class)
            (e2e-glyph-ruler-color-class ruler)))
    (list :blank (pixels-fingerprint blank) :ruler (pixels-fingerprint ruler)
          :cell-size (list cw ch) :crop (list (getf rect :x) (getf rect :y) (* 80 cw) (* 24 ch)))))

(defun e2e-calibration-child-argv (context)
  (let ((work (e2e-context-value context :work-directory))
        (root (system-root)))
    (append (list "bash" (namestring (merge-pathnames "scripts/e2e-child.sh" root))
                  (namestring (merge-pathnames "child.exit" work))
                  (namestring (merge-pathnames "child.stderr" work)) "--")
            (if *core-helper-store*
                (list (concatenate 'string *core-helper-store* "/bin/ttest-core")
                      (namestring root) "--calibration-child")
                (list "sbcl" "--noinform" "--non-interactive" "--eval" "(require :asdf)"
                      "--eval" (format nil "(asdf:load-asd ~S)" (merge-pathnames "ttest.asd" root))
                      "--eval" "(asdf:load-system :ttest/e2e)" "--eval" "(ttest::e2e-calibration-child)")))))

(defun e2e-serve-calibration (adapter context process independent)
  (let ((work (e2e-context-value context :work-directory))
        (captures nil) (geometry nil) (record nil))
    (loop for number from 0
          for request = (merge-pathnames (format nil "request-~D.lisp" number) work)
          for response = (merge-pathnames (format nil "response-~D.lisp" number) work)
          do (e2e-calibration-wait
              (lambda ()
                (unless (uiop:process-alive-p process) (control-fail "Calibration terminal exited"))
                (probe-file request)))
             (let* ((data (e2e-calibration-read request))
                    (stage (getf data :stage))
                    (ack (case stage
                           (:geometry
                            (setf geometry (e2e-admit-geometry adapter context (getf data :probe) (getf data :winsize)
                                                               (e2e-context-value context :text-rectangle)
                                                               (getf (e2e-context-value context :window) :client)))
                            '(:status :ok))
                           (:input (e2e-action adapter context (getf data :action)))
                           (:release-input (e2e-action adapter context '(:kind :finish-input)))
                           (:resize (e2e-action adapter context (list :kind :resize :rows (first (getf data :geometry))
                                                                     :cols (second (getf data :geometry)))))
                           (:palette
                            (setf (e2e-context-value context :observed-palette) (getf data :palette))
                            '(:status :ok))
                           (:capture
                            (push (e2e-capture adapter context
                                               (list :name (getf data :name) :settle :stable
                                                     :geometry-epoch (e2e-context-value context :geometry-epoch))) captures)
                            '(:status :ok))
                           (:finished
                            (let* ((images (e2e-check-calibration-images context))
                                   (proofs (loop for item in independent
                                                 when (eq :proved (getf item :status)) append
                                                   (list (getf item :capability) (getf item :evidence)))))
                              (setf (getf proofs :screenshot) images)
                              (multiple-value-bind (environment semantic raw) (e2e-observed-environment adapter context)
                                (setf record
                                      (list :schema 1 :adapter adapter :status :partial :environment environment
                                            :semantic-config semantic :raw-config-hashes raw
                                            :capabilities (e2e-capability-records proofs)
                                            :calibration (append images (list :geometry geometry :ascii (getf data :checks)
                                                                             :independent-input independent
                                                                             :controller-preflight nil :geometry-events nil))
                                            :captures (reverse captures)
                                            :limitations (append '("Calibration child is not the selected-case preflight handshake"
                                                                   "Geometry events are drained on requests, not continuously attributed")
                                                                 (unless (e2e-context-value context :render-policy)
                                                                   '("Recipe canonicalization retains generated settings after rendering"))
                                                                 '("Renderer probe describes the display route, not a terminal GPU attestation"))))))
                            '(:status :ok))
                           (otherwise (control-fail "Unknown calibration stage")))))
               (write-data-forms (list ack) response :if-exists :error)
               (unless (eq :ok (getf ack :status)) (control-fail "Calibration request failed: ~S" ack))
               (when (eq stage :finished) (return record))))))

(defun e2e-x11-calibration-instance (adapter work instance)
  (let* ((context (make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                    :window-class instance :render-profile :m3-static))
         (process nil) (record nil))
    (unwind-protect
         (progn
           (e2e-build-x11-policy adapter nil context)
           (let ((spec (e2e-launch-spec adapter nil context (e2e-calibration-child-argv context))))
             (let ((portable (copy-list spec)))
               (setf (getf portable :config-files) (mapcar #'namestring (getf spec :config-files)))
               (write-data-forms (list portable) (merge-pathnames "launch.lisp" work) :if-exists :error))
             (setf process
                   (e2e-launch-owned-program
                    (append (list "env" (format nil "TTEST_CALIBRATION_ADAPTER=~(~A~)" adapter)
                                  (format nil "TTEST_CALIBRATION_WORK=~A" work))
                            (loop for (key . value) in (getf spec :env) collect (format nil "~A=~A" key value))
                            (getf spec :argv))
                    :context context :output (merge-pathnames "stdout.log" work) :error-output (merge-pathnames "stderr.log" work))))
           (e2e-discover-window adapter context)
           (e2e-x11-start-record context)
           (e2e-x11-check-keyboard-baseline context)
           (setf (e2e-context-value context :text-rectangle) (e2e-text-rectangle adapter context '(:geometry (24 80)))
                 (e2e-context-value context :geometry) '(24 80)
                 (e2e-context-value context :startup-geometry) '(24 80))
           (let ((independent (e2e-xevent-calibrate context)))
             (write-data-forms (list independent) (merge-pathnames "independent-input.lisp" work) :if-exists :error)
             (setf record (e2e-serve-calibration adapter context process independent)))
           (e2e-calibration-wait (lambda () (not (uiop:process-alive-p process))))
           (setf (getf record :terminal-exit) (uiop:wait-process process)
                 (getf record :child-exit) (parse-integer (string-trim '(#\Newline)
                                                          (uiop:read-file-string (merge-pathnames "child.exit" work)))))
           (unless (zerop (getf record :child-exit)) (control-fail "Calibration child failed"))
           (unless (zerop (getf record :terminal-exit))
             (push "Terminal exited nonzero after successful calibration child" (getf record :limitations))))
      (unwind-protect (e2e-x11-stop context)
        (unwind-protect (when process (e2e-stop-process process))
          (e2e-cleanup-adapter adapter context))))
    (setf (getf record :cleanup) :verified)
    (write-data-forms (list record) (merge-pathnames "admission.lisp" work) :if-exists :error)
    record))

(defun e2e-semantic-mutation-checks (record)
  (let ((original (getf record :semantic-config))
        (environment (getf record :environment)))
    (loop for field in '(:font-size :palette :printer-policy) collect
      (let ((changed (copy-tree original)) (mutated (copy-tree environment)))
        (setf (getf changed field)
              (ecase field (:font-size 13) (:palette (cons "010101" (rest (getf original :palette))))
                     (:printer-policy '(:enabled t :attributes 0 :form-feed t :extent nil :raw-chars nil))))
        (setf (getf mutated :semantic-config-sha256) (semantic-config-fingerprint changed))
        (assert (not (equal (environment-fingerprint environment) (environment-fingerprint mutated))))
        (list :field field :fingerprint (environment-fingerprint mutated))))))

(defun e2e-run-admission-fixture (root adapters)
  (let ((records nil))
    (dolist (adapter adapters)
      (handler-case
          (let* ((launch (if (eq adapter :foot)
                             (lambda (work instance) (foot-e2e-calibration-instance work instance))
                             (lambda (work instance) (e2e-x11-calibration-instance adapter work instance))))
                 (first (funcall launch (merge-pathnames (format nil "~(~A~)-0/" adapter) root)
                                 (format nil "TtestCalibration~A0" adapter)))
                 (second (funcall launch (merge-pathnames (format nil "~(~A~)-1/" adapter) root)
                                  (format nil "TtestCalibration~A1" adapter)))
                 (equal-environments (equal (environment-fingerprint (getf first :environment))
                                            (environment-fingerprint (getf second :environment))))
                 (different-raw (not (equal (getf first :raw-config-hashes) (getf second :raw-config-hashes))))
                 (equal-pixels (and (equal (getf (getf first :calibration) :blank) (getf (getf second :calibration) :blank))
                                    (equal (getf (getf first :calibration) :ruler) (getf (getf second :calibration) :ruler)))))
            (unless (and equal-environments different-raw) (control-fail "Cold-start semantic/raw hashes violated contract"))
            (let ((production (e2e-admission-generation adapter (merge-pathnames (format nil "~(~A~)-production/" adapter) root))))
              (push (list :adapter adapter :status (if equal-pixels :admitted :partial) :instances (list first second)
                          :production production :equal-semantic equal-environments :different-raw different-raw
                          :equal-pixels equal-pixels :nondeterministic (not equal-pixels)
                          :semantic-mutations (e2e-semantic-mutation-checks first)
                          :fail-closed-checks (e2e-admission-negative-checks first)) records))
            (format t "~&CALIBRATION ~A semantic-equal=~S raw-different=~S pixels-equal=~S; production preflights completed~%"
                    adapter equal-environments different-raw equal-pixels))
        (error (condition)
          (push (list :adapter adapter :status :partial :reason (princ-to-string condition)) records)
          (format t "~&CALIBRATION ~A INCOMPLETE: ~A~%" adapter condition))))
    (let ((admitted (and records (every (lambda (record) (eq :admitted (getf record :status))) records))))
      (write-data-forms (list (list :fixture :adapter-admission :status (if admitted :done :partial) :adapters (reverse records)))
                        (merge-pathnames "result.lisp" root) :if-exists :error)
      (if admitted 0 69))))
