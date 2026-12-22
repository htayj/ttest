(in-package #:ttest)

(register-e2e-adapter :foot :display :wayland)

(defparameter *foot-e2e-palette*
  '("000000" "cd0000" "00cd00" "cdcd00" "0000ee" "cd00cd" "00cdcd" "e5e5e5"
    "7f7f7f" "ff0000" "00ff00" "ffff00" "5c5cff" "ff00ff" "00ffff" "ffffff"))

(defun foot-e2e-app-id (context)
  (let ((name (e2e-context-value context :window-class)))
    (unless (and (stringp name) (plusp (length name))
                 (every (lambda (char) (or (alphanumericp char) (find char "-_"))) name))
      (control-fail "Foot requires a safe unique window class"))
    (concatenate 'string "ttest-" name)))

(defun foot-e2e-semantic-config ()
  (list :adapter :foot :revision 1 :app-id :app-id :font "DejaVu Sans Mono"
        :font-faces '("Book" "Bold" "Oblique" "Bold Oblique") :font-size 12 :dpi 96
        :font-features '("liga=0" "clig=0") :scale 1 :geometry '(24 80)
        :pad '(0 0) :resize-by-cells t :decorations nil :cursor-blink nil
        :foreground "ffffff" :background "000000" :palette (copy-list *foot-e2e-palette*)
        :keyboard-layout "us" :repeat nil :paste :shift-insert-primary
        :renderer :pixman :mouse :virtual-pointer))

(defun foot-e2e-build-policy (context)
  (when (or (e2e-context-value context :launch-spec) (e2e-context-value context :render-policy))
    (control-fail "Foot policy must precede rendering and be built once"))
  (unless (member (e2e-context-value context :render-profile :m3-static) (adapter-render-profiles :foot))
    (control-fail "Foot production policy supports only static rendering"))
  (multiple-value-bind (fonts paths) (e2e-observed-fonts :foot context)
    (declare (ignore paths))
    (let* ((sources (loop for relative in '("src/e2e/adapter.lisp" "src/e2e/wayland.lisp"
                                           "src/e2e/preflight.lisp" "src/e2e/protocol.lisp" "src/e2e/display.lisp"
                                           "src/e2e/harness.lisp" "src/terminal-adapters.lisp" "src/control.lisp" "src/cli.lisp"
                                           "src/e2e/adapters/foot.lisp" "src/link-readback.lisp" "src/cursor-readback.lisp"
                                           "src/native-sgr.lisp" "src/style-chart.lisp" "scripts/e2e-wayland-receiver.c"
                                           "scripts/e2e-wayland-seat.c" "scripts/e2e-foot-text.py" "scripts/xkb/symbols/ttest"
                                           "scripts/e2e-child.sh" "scripts/e2e-supervisor.c" "scripts/e2e-dispatch.py"
                                           "scripts/capture-animation.sh")
                          collect (list relative (media-sha256 (merge-pathnames relative (system-root))))))
           (revision (canonical-fingerprint sources))
           (data (list :schema 1 :terminal :foot :adapter-rev revision :template-rev revision
                       :font-files fonts :font-faces '("Book" "Bold" "Oblique" "Bold Oblique")
                       :font-features '("liga=0" "clig=0") :font-size 12 :dpi 96 :scale 1
                       :foreground "ffffff" :background "000000" :palette (copy-list *foot-e2e-palette*)
                       :geometry '(24 80) :locale "C.UTF-8" :keyboard-layout "us"
                       :render-profile (e2e-context-value context :render-profile :m3-static)
                       :terminal-flags (append '(:standalone t :pad (0 0) :resize-by-cells t :decorations nil :cursor-blink nil :dpi-aware nil)
                                               (when (e2e-context-value context :copy-hyperlink)
                                                 '(:copy-hyperlink :f8-osc8-only))
                                               (when (e2e-context-value context :native-text)
                                                 '(:text-reader :pipe-visible)))
                       :render-policy (list :font-family "DejaVu Sans Mono" :sources sources :renderer :pixman
                                            :terminal-package (e2e-program-pin "foot")
                                            :display '(:server :sway :backend :headless :screen (1920 1200) :scale 1 :xwayland nil)
                                            :environment '(:scope :owned :operator-display nil :operator-bus nil))
                       :input-policy '(:paste :shift-insert-primary :repeat nil :holds nil :keyboard :virtual-keyboard
                                       :fixtures (:hyper-meta :second-group :extended-keys) :pointer :virtual-pointer :layout :us)
                       :printer-policy '(:enabled nil) :printer-helper nil
                       :helper-pins (mapcar #'e2e-program-pin
                                           '("sway" "swaymsg" "wl-copy" "wl-paste" "grim" "magick" "python3"
                                             "fc-list" "bash" "ttest-e2e-supervisor" "ttest-e2e-wayland-receiver"
                                             "ttest-e2e-wayland-seat")))))
      (setf data (e2e-portable-policy-data (e2e-pin-glyph-profile data context))
            (e2e-context-value context :render-policy)
            (%make-e2e-render-policy (copy-tree data) (semantic-config-fingerprint data)))
      (write-data-forms (list (canonical-semantic-config data))
                        (merge-pathnames "render-policy.lisp" (e2e-context-value context :work-directory)) :if-exists :error)
      (e2e-context-value context :render-policy))))

(defmethod e2e-launch-spec ((adapter (eql :foot)) subject context runner-argv)
  (declare (ignore adapter subject))
  (when (and (e2e-context-value context :wayland-process) (not (e2e-context-value context :render-policy)))
    (foot-e2e-build-policy context))
  (let ((config (merge-pathnames "config/foot.ini" (e2e-context-value context :work-directory)))
        (geometry (e2e-policy-value context :geometry '(24 80)))
        (features (e2e-policy-value context :font-features '("liga=0" "clig=0"))))
    (ensure-directories-exist config)
    (with-open-file (stream config :direction :output :if-exists :supersede)
      (format stream "[main]~%app-id=~A~%font=DejaVu Sans Mono:size=~D~{:fontfeatures=~A~}~%dpi-aware=no~%initial-window-size-chars=~Dx~D~%pad=0x0~%resize-by-cells=yes~%[csd]~%preferred=none~%[cursor]~%blink=no~%[colors-dark]~%foreground=~A~%background=~A~%"
              (foot-e2e-app-id context) (e2e-policy-value context :font-size 12) features
              (second geometry) (first geometry)
              (e2e-policy-value context :foreground "ffffff") (e2e-policy-value context :background "000000"))
      (loop for color in (e2e-policy-value context :palette *foot-e2e-palette*) for index from 0
            do (format stream "~A~D=~A~%" (if (< index 8) "regular" "bright") (mod index 8) color))
      (when (e2e-context-value context :copy-hyperlink)
        ;; The demo prints an ordinary URL in its caption. Restrict the
        ;; text matcher to a literal absent from every stimulus and marker.
        (format stream "~%[url]~%label-letters=abcdefg~%style=single~%regex=^(ttest-no-auto-url)$~%"))
      (when (or (e2e-context-value context :copy-hyperlink) (e2e-context-value context :native-text))
        (format stream "~%[key-bindings]~%"))
      (when (e2e-context-value context :copy-hyperlink)
        (format stream "show-urls-copy=F8~%"))
      (when (e2e-context-value context :native-text)
        (let* ((pin (find "python3" (getf (e2e-policy-data context) :helper-pins)
                          :key (lambda (item) (getf item :program)) :test #'equal))
               (helper (namestring (merge-pathnames "scripts/e2e-foot-text.py" (system-root)))))
          (unless (and pin (not (find-if (lambda (c) (or (< (char-code c) 32) (find c "\"\\[]"))) helper)))
            (control-fail "Foot visible text helper path unavailable"))
          (format stream "pipe-visible=[~A -IB \"~A\"] Control+Shift+F35~%"
                  (getf pin :file) helper))))
    (setf (e2e-context-value context :foot-semantic-config) (foot-e2e-semantic-config)
          (e2e-context-value context :measure-geometry) #'foot-e2e-measure-geometry)
    (list :argv (append (list "foot" (format nil "--config=~A" config)
                             (format nil "--app-id=~A" (foot-e2e-app-id context))) runner-argv)
          :env (e2e-wayland-environment context) :config-files (list config)
          :discovery (list :app-id (foot-e2e-app-id context) :pid-required t)
          :capabilities (e2e-ready-capabilities context))))

(defun foot-e2e-find-node (context)
  (let* ((app (foot-e2e-app-id context))
         (pid (e2e-context-value context :pid))
         (matches (remove-if-not (lambda (node) (and (equal (gethash "app_id" node) app)
                                                     (eql (gethash "pid" node) pid)))
                                 (e2e-wayland-tree context))))
    (unless (= (length matches) 1) (control-fail "Foot window identity is absent or ambiguous"))
    (first matches)))

(defmethod e2e-discover-window ((adapter (eql :foot)) context)
  (declare (ignore adapter))
  (let* ((node (foot-e2e-find-node context))
         (rect (e2e-wayland-rectangle (gethash "rect" node)))
         (descriptor (list :pid (gethash "pid" node) :id (gethash "id" node)
                           :class (foot-e2e-app-id context) :client (list 0 0 (third rect) (fourth rect))
                           :global rect :scale 1 :mapped (gethash "visible" node)
                           :evidence (list :app-id-and-pid t))))
    (unless (getf descriptor :mapped) (control-fail "Foot window is not visible"))
    (setf (e2e-context-value context :window) descriptor)))

(defmethod e2e-text-rectangle ((adapter (eql :foot)) context probe)
  (let* ((window (e2e-discover-window adapter context))
         (client (getf window :client))
         (geometry (getf probe :geometry))
         (rows (first geometry)) (cols (second geometry)))
    (unless (and rows cols (plusp rows) (plusp cols)
                 (zerop (mod (third client) cols)) (zerop (mod (fourth client) rows)))
      (control-fail "Foot client does not have integral cell dimensions"))
    (list :x 0 :y 0 :width (third client) :height (fourth client)
          :cell-width (/ (third client) cols) :cell-height (/ (fourth client) rows))))

(defun foot-e2e-measure-geometry (adapter context)
  (let* ((window (e2e-discover-window adapter context))
         (client (getf window :client))
         (metrics (e2e-context-value context :text-rectangle))
         (cw (getf metrics :cell-width)) (ch (getf metrics :cell-height))
         (original (e2e-context-value context :foot-zoom-origin)))
    ;; With resize-by-cells, a local font shortcut resizes the client
    ;; around the existing grid. Accept only integral, one-step font
    ;; changes during this input case. Reset and recheck before reuse.
    (when original
      (destructuring-bind (rows cols) (e2e-context-value context :geometry)
        (setf cw (/ (third client) cols) ch (/ (fourth client) rows))
        (unless (and (integerp cw) (integerp ch)
                     (<= (abs (- cw (getf original :cell-width))) 1)
                     (<= (abs (- ch (getf original :cell-height))) 2))
          (control-fail "Unexpected Foot client size during font adjustment"))))
    (unless (and cw ch (zerop (mod (third client) cw)) (zerop (mod (fourth client) ch)))
      (control-fail "Foot measured geometry is not cell aligned"))
    (list :geometry (list (/ (fourth client) ch) (/ (third client) cw))
          :rectangle (list :x 0 :y 0 :width (third client) :height (fourth client)
                           :cell-width cw :cell-height ch) :client client)))

(defun foot-e2e-key-name (key)
  (or (second (assoc key *control-xkb-key-symbols*))
      ;; The navigation names designate the same physical keypad keys
      ;; with Num Lock off.
      (cdr (assoc key '((:kp-up . "KP_Up") (:kp-down . "KP_Down")
                        (:kp-left . "KP_Left") (:kp-right . "KP_Right")
                        (:kp-page-up . "KP_Prior") (:kp-page-down . "KP_Next")
                        (:kp-home . "KP_Home") (:kp-end . "KP_End")
                        (:kp-insert . "KP_Insert") (:kp-delete . "KP_Delete")
                        (:kp-begin . "KP_Begin"))))))

(defun foot-e2e-modifier-name (mod)
  (foot-e2e-key-name (second (assoc mod *control-xkb-chord-keys*))))

(defmethod e2e-extended-key-mapped-p ((adapter (eql :foot)) key modifiers)
  (and (foot-e2e-key-name key) (every #'foot-e2e-modifier-name modifiers) t))

(defmethod e2e-press-problem ((adapter (eql :foot)) action)
  (let ((key (getf action :key)) (mods (getf action :mods)))
    (cond ((not (eq (getf action :event :tap) :tap))
           "Persistent keyboard holds and repeat are not admitted")
          ((not (e2e-extended-key-mapped-p adapter key mods))
           (format nil "No physical Foot key mapping for ~S with ~S" key mods))
          ((and (eq key :n) (= (length mods) 2) (subsetp '(:control :shift) mods)
                (null (getf action :locks)))
           "Foot binds this shortcut to spawning another terminal")
          ((member (foot-e2e-key-name key) (mapcar #'foot-e2e-modifier-name mods) :test #'equal)
           "A key cannot be pressed while already held")
          ((not (subsetp (getf action :locks) '(:caps-lock :num-lock)))
           "Only Caps Lock and Num Lock are supported"))))

(defun foot-e2e-key-gesture (key mods locks fixture)
  ;; The seat validates every transition before injecting any event.
  (let ((events nil))
    (flet ((emit (sign name)
             (unless name (control-fail "No XKB mapping for a Foot gesture"))
             (push (concatenate 'string sign name) events)))
      (dolist (lock locks)
        (emit "+" (foot-e2e-key-name lock)) (emit "-" (foot-e2e-key-name lock)))
      (dolist (mod mods) (emit "+" (foot-e2e-modifier-name mod)))
      (emit "+" (foot-e2e-key-name key)) (emit "-" (foot-e2e-key-name key))
      (dolist (mod (reverse mods)) (emit "-" (foot-e2e-modifier-name mod)))
      (dolist (lock (reverse locks))
        (emit "+" (foot-e2e-key-name lock)) (emit "-" (foot-e2e-key-name lock))))
    (list* "keys" (if (eq fixture :second-group) 1 0) (nreverse events))))

(defun foot-e2e-type (context key mods &optional locks (fixture (e2e-context-value context :foot-fixture)))
  (let ((reply (e2e-wayland-seat-request context (foot-e2e-key-gesture key mods locks fixture))))
    (unless (equal "ok" reply) (control-fail "Invalid Wayland keyboard reply: ~S" reply))))

(defun foot-e2e-note-shortcut (context action)
  (let ((key (getf action :key)) (mods (getf action :mods)))
    (unless (or (getf action :locks) (e2e-context-value context :foot-fixture))
      (cond ((and (equal mods '(:control)) (member key '(:equal :minus :kp-add :kp-subtract)))
             (unless (e2e-context-value context :foot-zoom-origin)
               (setf (e2e-context-value context :foot-zoom-origin)
                     (e2e-context-value context :text-rectangle))))
            ((and (member key '(:r :u)) (= 2 (length mods)) (subsetp '(:control :shift) mods))
             (setf (e2e-context-value context :foot-local-mode) t))))))

(defun foot-e2e-restore-shortcuts (context)
  ;; A consumed shortcut must remain observable throughout the input
  ;; assertion. Only perform cleanup when the child finishes the case.
  (when (e2e-context-value context :foot-local-mode)
    (foot-e2e-type context :escape nil)
    (setf (e2e-context-value context :foot-local-mode) nil))
  (let ((original (e2e-context-value context :foot-zoom-origin)))
    (when original
      (foot-e2e-type context :digit-0 '(:control))
      (let ((deadline (deadline-after 2)))
        (loop for measurement = (foot-e2e-measure-geometry :foot context)
              until (equal (getf measurement :rectangle) original)
              do (unless (plusp (seconds-until deadline)) (control-fail "Foot did not restore the font size"))
                 (sleep 0.02)))
      (setf (e2e-context-value context :text-rectangle) original
            (e2e-context-value context :foot-zoom-origin) nil))))

(defun foot-e2e-release-clipboard (context)
  (let ((process (e2e-context-value context :foot-clipboard)))
    (when process (e2e-stop-process process))
    (setf (e2e-context-value context :foot-clipboard) nil)))

(defun foot-e2e-mouse-target (adapter context at)
  (let* ((rect (e2e-context-value context :text-rectangle))
         (cw (getf rect :cell-width)) (ch (getf rect :cell-height))
         (width (getf rect :width)) (height (getf rect :height))
         (kind (and (consp at) (first at)))
         (lx (case kind
               (:cell (and cw (integerp (third at)) (+ (* (1- (third at)) cw) (floor cw 2))))
               (:pixel (and (integerp (second at)) (second at)))))
         (ly (case kind
               (:cell (and ch (integerp (second at)) (+ (* (1- (second at)) ch) (floor ch 2))))
               (:pixel (and (integerp (third at)) (third at))))))
    (unless (and (integerp lx) (integerp ly) (<= 0 lx) (< lx width) (<= 0 ly) (< ly height))
      (control-fail "Foot mouse coordinate outside text: ~S" at))
    (let* ((window (e2e-discover-window adapter context))
           (crop (foot-e2e-capture-metadata-crop window))
           (global (getf window :global))
           (gx (+ (first global) lx))
           (gy (+ (second global) ly)))
      (unless (and (eql 1 (getf window :scale)) (getf window :mapped)
                   (equal crop (list (getf rect :x) (getf rect :y) width height))
                   (<= 0 gx) (< gx 1920) (<= 0 gy) (< gy 1200))
        (control-fail "Foot window geometry invalid for pointer target"))
      (values gx gy window))))

(defun foot-e2e-mouse (adapter context action)
  (unless (and context (e2e-context-value context :wayland-seat-process))
    (return-from foot-e2e-mouse
      '(:status :unavailable :observed nil :reason "No owned Wayland pointer")))
  (when (getf action :mods)
    (return-from foot-e2e-mouse
      '(:status :unavailable :observed nil
        :reason "Foot pointer actions with keyboard modifiers are not admitted")))
  (handler-case
      (let ((node (foot-e2e-find-node context)))
        (unless (gethash "focused" node)
          (return-from foot-e2e-mouse '(:status :error :observed nil :reason "Foot is not focused")))
        (multiple-value-bind (gx gy window)
            (foot-e2e-mouse-target adapter context (getf action :at))
          (let ((event (getf action :event))
                (button (getf action :button)))
            (e2e-wayland-pointer-move context gx gy)
            (case event
              (:move nil)
              (:down (e2e-wayland-pointer-button context button t))
              (:up (e2e-wayland-pointer-button context button nil))
              (:click
               (e2e-wayland-pointer-button context button t)
               (e2e-wayland-pointer-button context button nil))
              ((:wheel-up :wheel-down) (e2e-wayland-pointer-wheel context event))
              (otherwise (control-fail "Unsupported Foot pointer event: ~S" event)))
            (let ((after (e2e-discover-window adapter context))
                  (state (e2e-wayland-pointer-state context)))
              (unless (and (gethash "focused" (foot-e2e-find-node context))
                           (loop for key in '(:id :pid :scale :mapped :global :client)
                                 always (equal (getf window key) (getf after key)))
                           (eql gx (getf state :x)) (eql gy (getf state :y))
                           (eql (getf state :held-mask)
                                (loop for held in (e2e-context-value context :wayland-held-buttons)
                                      sum (ecase held (:left 1) (:middle 2) (:right 4)))))
                (control-fail "Foot window, focus, or pointer state changed during pointer action"))
              ;; The helper reports its own state, not the client's receipt.
              ;; The terminal response is read separately from the PTY.
              '(:status :ok :observed (:focus t))))))
    (error (condition)
      (ignore-errors (e2e-wayland-pointer-release-all context))
      (list :status :error :observed nil :reason (princ-to-string condition)))))

(defun foot-link-key (context key)
  ;; Uppercase completion in show-urls-copy copies the target and also
  ;; sends it to the raw PTY child. The child checks the bytes separately.
  (let* ((window (e2e-context-value context :window))
         (select (member key '(:a :b :c :d)))
         (marker (print-nonce)) (raw (octet-vector-of)))
    (unless (and (or select (member key '(:f8 :escape)))
                 (e2e-context-value context :copy-hyperlink)
                 (eq :m3-static (e2e-context-value context :render-profile))
                 (e2e-context-value context :admitted) (e2e-context-value context :wayland-seat-process)
                 (getf (e2e-context-value context :admitted-capabilities) :key)
                 (not (e2e-context-value context :foot-fixture)))
      (control-fail "No admitted Foot URL mode"))
    (flet ((check-window ()
             (let ((node (foot-e2e-find-node context)))
               (unless (and (gethash "focused" node) (gethash "visible" node)
                            (eql (getf window :id) (gethash "id" node))
                            (equal (getf window :global) (e2e-wayland-rectangle (gethash "rect" node))))
                 (control-fail "Foot window changed during URL copy"))))
           (clipboard () (e2e-wayland-run context '("wl-paste" "--no-newline"))))
      (check-window)
      (unwind-protect
           (progn
             (when select
               (foot-e2e-release-clipboard context)
               (setf (e2e-context-value context :foot-clipboard)
                     (e2e-launch-owned-program (e2e-wayland-command context '("wl-copy" "--foreground"))
                                               :input (make-string-input-stream marker)
                                               :output nil :error-output nil))
               (e2e-calibration-wait (lambda () (equal marker (ignore-errors (clipboard)))) 2))
             (foot-e2e-type context key (when select '(:shift)))
             (when select
               (let ((text (e2e-calibration-wait
                            (lambda () (let ((value (ignore-errors (clipboard))))
                                         (and value (not (equal value marker)) value))) 2)))
                 (unless (and (<= 1 (length text) 256) (equal text (clipboard)))
                   (control-fail "Unstable Foot URL copy"))
                 (setf raw (map 'octet-vector #'char-code text)))))
        (when select
          (foot-e2e-release-clipboard context)
          (e2e-wayland-run context '("wl-copy" "--clear")))
        (check-window))
      (list :status :ok :observed
            (list :focus t :released t :selection :clipboard :bytes raw :input-source :gui
                  :window (list :id (getf window :id) :pid (getf window :pid)))))))

(defmethod e2e-action ((adapter (eql :foot)) context action)
  (case (getf action :kind)
    (:link-hint (foot-link-key context (getf action :key)))
    (:finish-input
     (foot-e2e-release-clipboard context)
     '(:status :ok :observed nil))
    (:release-all
     (setf (e2e-context-value context :foot-fixture) nil)
     (e2e-wayland-pointer-release-all context)
     (foot-e2e-release-clipboard context)
     (e2e-stop-process (e2e-context-value context :foot-focus-sink-process))
     (setf (e2e-context-value context :foot-focus-sink-process) nil)
     '(:status :ok :observed nil))
    (:keyboard-fixture
     (let ((fixture (getf action :name)))
       (unless (and context (e2e-context-value context :wayland-seat-process)
                    (member fixture '(:second-group :hyper-meta :extended-keys)))
         (return-from e2e-action
           '(:status :unavailable :observed nil :reason "No admitted Foot keyboard fixture")))
       (setf (e2e-context-value context :foot-fixture) fixture)
       '(:status :ok :observed nil)))
    (:press
     (unless (and context (e2e-context-value context :wayland-seat-process))
       (return-from e2e-action '(:status :unavailable :observed nil :reason "No owned Wayland keyboard")))
     (let ((reason (e2e-press-problem adapter action)))
       (when reason
         (return-from e2e-action (list :status :unavailable :observed nil :reason reason))))
     (unless (gethash "focused" (foot-e2e-find-node context))
       (return-from e2e-action '(:status :error :observed nil :reason "Foot is not focused")))
     (foot-e2e-type context (getf action :key) (getf action :mods) (getf action :locks))
     (foot-e2e-note-shortcut context action)
     (unless (gethash "focused" (foot-e2e-find-node context))
       (control-fail "Foot lost focus during keyboard input"))
     '(:status :ok :observed (:focus t)))
    (:paste
     (unless (eq (getf action :selection :primary) :primary)
       (return-from e2e-action '(:status :unavailable :observed nil :reason "Only PRIMARY paste is admitted")))
     (unless (gethash "focused" (foot-e2e-find-node context))
       (return-from e2e-action '(:status :error :observed nil :reason "Foot is not focused")))
     (foot-e2e-release-clipboard context)
     (setf (e2e-context-value context :foot-clipboard)
           (e2e-launch-owned-program (e2e-wayland-command context '("wl-copy" "--foreground" "--primary"))
                                :input (make-string-input-stream (getf action :text))
                                :output nil :error-output nil))
     (let ((deadline (deadline-after 2)))
       (loop until (equal (getf action :text)
                          (ignore-errors (e2e-wayland-run context '("wl-paste" "--primary" "--no-newline"))))
             do (unless (plusp (seconds-until deadline)) (control-fail "PRIMARY ownership timed out"))
                (sleep 0.01)))
     (foot-e2e-type context :insert '(:shift))
     '(:status :ok :observed (:selection :primary)))
    (:focus
     (let* ((target (getf action :target))
            (node (if (eq target :terminal) (foot-e2e-find-node context)
                      (let ((sink (e2e-context-value context :foot-focus-sink)))
                        (unless sink
                          (return-from e2e-action '(:status :unavailable :observed nil :reason "No admitted owned focus sink")))
                        (let ((candidate (find sink (e2e-wayland-tree context)
                                               :key (lambda (n) (gethash "id" n)))))
                          (or (and candidate
                                   (eql (gethash "pid" candidate) (e2e-context-value context :foot-focus-sink-pid))
                                   candidate)
                              (control-fail "Owned focus sink is unavailable")))))))
       (e2e-wayland-sway context (format nil "[con_id=~D] focus" (gethash "id" node)))
       (unless (gethash "focused" (find (gethash "id" node) (e2e-wayland-tree context)
                                        :key (lambda (n) (gethash "id" n))))
         (control-fail "Compositor did not confirm focus"))
       '(:status :ok :observed (:focus t))))
    (:resize
     (e2e-check-display-fit context (getf action :rows) (getf action :cols))
     (let* ((node (foot-e2e-find-node context)) (rect (e2e-context-value context :text-rectangle))
            (width (* (getf action :cols) (getf rect :cell-width)))
            (height (* (getf action :rows) (getf rect :cell-height)))
            (token (getf (e2e-geometry-begin context "external-resize"
                                           (e2e-context-value context :geometry-epoch 0)
                                           (list (list (getf action :rows) (getf action :cols)))) :token)))
       (unwind-protect
            (progn
              (e2e-wayland-sway context (format nil "[con_id=~D] resize set width ~D px height ~D px"
                                               (gethash "id" node) width height))
              (let ((deadline (deadline-after 2)))
                (loop for measurement = (foot-e2e-measure-geometry adapter context)
                      when (equal (getf measurement :geometry) (list (getf action :rows) (getf action :cols)))
                        do (e2e-observe-geometry context (getf measurement :geometry)
                                                 (getf measurement :rectangle) (getf measurement :client))
                           (return (list :status :ok :observed
                                         (list :geometry (getf measurement :geometry) :pixels (list height width)
                                               :geometry-epoch (e2e-context-value context :geometry-epoch))))
                      do (unless (plusp (seconds-until deadline)) (control-fail "Foot resize was not observed"))
                         (sleep 0.02))))
         (when (equal token (getf (e2e-context-value context :geometry-token) :token))
           (setf (e2e-context-value context :geometry-token) nil)))))
    (:mouse
     (foot-e2e-mouse adapter context action))
    (:finish-case
     (setf (e2e-context-value context :foot-fixture) nil)
     (foot-e2e-restore-shortcuts context)
     (e2e-wayland-pointer-release-all context)
     (foot-e2e-release-clipboard context)
     (let ((startup-geometry (e2e-context-value context :startup-geometry)))
       (when (and startup-geometry (not (equal (e2e-context-value context :geometry) startup-geometry)))
         (e2e-action adapter context (list :kind :resize :rows (first startup-geometry) :cols (second startup-geometry)))))
     (e2e-action adapter context '(:kind :focus :target :terminal)))
    (otherwise '(:status :unavailable :observed nil :reason "Foot action observation channel is unavailable"))))

(defun foot-e2e-capture-metadata-crop (window)
  (let ((global (getf window :global)) (client (getf window :client)))
    (unless (and (equal '(0 0) (subseq client 0 2)) (equal (cddr client) (cddr global)))
      (control-fail "Foot capture is not the measured whole client"))
    client))

(defun foot-e2e-animation (adapter context request)
  (let (window events-before)
    (e2e-admitted-animation
     context request
     (lambda (crop)
       (unless (assoc "WAYLAND_DISPLAY" (e2e-context-value context :wayland-environment) :test #'equal)
         (control-fail "Foot animation requires an owned Wayland display"))
       (setf window (e2e-discover-window adapter context))
       (unless (and (eql 1 (getf window :scale)) (getf window :mapped)
                    (equal crop (foot-e2e-capture-metadata-crop window)))
         (control-fail "Foot geometry changed before animation"))
       (when (e2e-context-value context :wayland-event-process)
         (setf events-before (length (e2e-wayland-observe-events context :measure nil))))
       (list "--geometry" (format nil "~{~D~^,~}" (getf window :global))))
     (lambda ()
       (let ((after (e2e-discover-window adapter context)))
         (unless (loop for key in '(:id :pid :scale :mapped :global :client)
                       always (equal (getf window key) (getf after key)))
           (control-fail "Foot window or geometry changed during animation")))
       (when events-before
         (let ((events (e2e-wayland-observe-events context :measure nil)))
           (unless (and (<= events-before (length events))
                        (every (lambda (event) (equal (getf event :change) "title"))
                               (nthcdr events-before events)))
             (control-fail "Owned compositor state changed during Foot animation")))))
     (lambda (command) (e2e-wayland-command context command)))))

(defmethod e2e-capture ((adapter (eql :foot)) context request)
  (when (getf request :animation)
    (return-from e2e-capture (foot-e2e-animation adapter context request)))
  (let* ((name (getf request :name))
         (relative (and (stringp name) (plusp (length name))
                        (every (lambda (char) (or (alphanumericp char) (find char "-_"))) name)
                        (format nil "captures/~A.png" name)))
         (window (e2e-discover-window adapter context))
         (rect (getf window :global))
         (path (and relative (merge-pathnames relative (e2e-context-value context :work-directory))))
         (start (get-internal-real-time)) (previous nil) (matches 0))
    (unless path (control-fail "Unsafe foot screenshot name"))
    (unless (= (getf request :geometry-epoch) (e2e-context-value context :geometry-epoch 0))
      (control-fail "Stale foot capture geometry"))
    (loop
      (e2e-wayland-run context (list "grim" "-g" (format nil "~D,~D ~Dx~D" (first rect) (second rect)
                                                                       (third rect) (fourth rect))
                                    (namestring path)))
      (let* ((hash (pixels-fingerprint (load-pixel-image path)))
             (elapsed (/ (- (get-internal-real-time) start) internal-time-units-per-second)))
        (setf matches (if (equal hash previous) (1+ matches) 1) previous hash)
        (when (or (eq (getf request :settle) :immediate) (and (>= elapsed 0.2) (>= matches 3))) (return))
        (when (>= elapsed 2) (control-fail "Foot screenshot did not settle")))
      (sleep 0.05))
    (e2e-register-capture-file context relative)
    (list :path relative :crop (foot-e2e-capture-metadata-crop window)
          :sha256 (media-sha256 path) :rgba-sha256 previous
          :geometry-epoch (e2e-context-value context :geometry-epoch 0))))

(defmethod e2e-prepare-instance ((adapter (eql :foot)) subject context)
  (declare (ignore subject))
  (e2e-calibration-wait (lambda () (ignore-errors (e2e-discover-window adapter context))))
  (setf (e2e-context-value context :text-rectangle) (e2e-text-rectangle adapter context '(:geometry (24 80)))
        (e2e-context-value context :geometry) '(24 80)
        (e2e-context-value context :startup-geometry) '(24 80)
        (e2e-context-value context :geometry-epoch) 0
        (e2e-context-value context :independent-input) (e2e-wayland-calibrate-input context))
  (let* ((work (e2e-context-value context :work-directory))
         (sink (make-e2e-context :work-directory (merge-pathnames "focus-sink/" work)))
         (name (concatenate 'string (foot-e2e-app-id context) "-sink")))
    (ensure-directories-exist (merge-pathnames "focus-sink/identity" work))
    (setf (e2e-context-value context :foot-focus-sink-process)
          (e2e-launch-owned-program
           (e2e-wayland-command context (list "ttest-e2e-wayland-receiver" name))
           :context sink :input nil :output (merge-pathnames "logs/focus-sink.log" work)
           :error-output (merge-pathnames "logs/focus-sink.stderr" work)))
    (let ((node (e2e-calibration-wait
                 (lambda () (find-if (lambda (node) (and (equal (gethash "app_id" node) name)
                                                         (eql (gethash "pid" node) (e2e-context-value sink :pid))))
                                     (e2e-wayland-tree context))))))
      (setf (e2e-context-value context :foot-focus-sink) (gethash "id" node)
            (e2e-context-value context :foot-focus-sink-pid) (gethash "pid" node))))
  (e2e-action adapter context '(:kind :focus :target :terminal))
  (e2e-wayland-observe-events context)
  nil)

(defun foot-e2e-calibration-instance (work instance)
  (let* ((context (make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                    :window-class instance :render-profile :m3-static :insets '(0 0 0 0)
                                    :fontconfig (pathname (uiop:getenv "TTEST_E2E_FONTCONFIG"))))
         (process nil) (record nil))
    (call-with-e2e-wayland
     context
     (lambda (owned)
       (declare (ignore owned))
       (unwind-protect
            (let ((spec (e2e-launch-spec :foot nil context (e2e-calibration-child-argv context))))
              (let ((portable (copy-list spec)))
                (setf (getf portable :config-files) (mapcar #'namestring (getf spec :config-files)))
                (write-data-forms (list portable) (merge-pathnames "launch.lisp" work) :if-exists :error))
              (setf process
                    (e2e-launch-owned-program
                     (e2e-wayland-command context
                       (append (list "env" "TTEST_CALIBRATION_ADAPTER=foot" (format nil "TTEST_CALIBRATION_WORK=~A" work))
                               (getf spec :argv)))
                     :context context :output (merge-pathnames "stdout.log" work) :error-output (merge-pathnames "stderr.log" work)))
              (e2e-calibration-wait (lambda () (ignore-errors (e2e-discover-window :foot context))))
              (setf (e2e-context-value context :text-rectangle) (e2e-text-rectangle :foot context '(:geometry (24 80)))
                    (e2e-context-value context :geometry) '(24 80)
                    (e2e-context-value context :startup-geometry) '(24 80))
              (let ((independent (e2e-wayland-calibrate-input context)))
                (e2e-action :foot context '(:kind :focus :target :terminal))
                (setf record (e2e-serve-calibration :foot context process independent)))
              (e2e-wayland-observe-events context :measure nil)
              (setf (getf (getf record :calibration) :geometry-events)
                    (list :native (e2e-context-value context :wayland-geometry-proof)
                          :sway-events (reverse (e2e-context-value context :wayland-events))
                          :attribution :sampled :continuous-server-fence nil))
              (push "Persistent key holds/repeat and modifier-chorded pointer gestures remain unavailable" (getf record :limitations))
              (e2e-calibration-wait (lambda () (not (uiop:process-alive-p process))))
              (setf (getf record :terminal-exit) (uiop:wait-process process)
                    (getf record :child-exit) (parse-integer (string-trim '(#\Newline)
                                                             (uiop:read-file-string (merge-pathnames "child.exit" work)))))
              (unless (and (zerop (getf record :terminal-exit)) (zerop (getf record :child-exit)))
                (control-fail "Foot calibration process exited nonzero")))
         (foot-e2e-release-clipboard context)
         (when process (e2e-stop-process process)))))
    (setf (getf record :cleanup) :verified)
    (write-data-forms (list record) (merge-pathnames "admission.lisp" work) :if-exists :error)
    record))
