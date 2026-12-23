(in-package #:ttest)

(register-e2e-adapter :vt100 :geometry-policy :cpr-and-winsize)

(defmethod e2e-adapter-isolation ((adapter (eql :vt100)) case)
  ;; The simulator uses its own keyboard, independent of X11 keymaps.
  (cond ((direct-status-case-p case) :status-request)
        ((loop for (nil nil nil event) in (case-key-stimuli case) thereis (member event '(:hold-on :hold-off)))
         :escape-hold)
        ((loop for (key mods) in (case-key-stimuli case) thereis (vt100-flow-key-p key mods))
         :serial-flow-control)))

(defparameter *e2e-vt100-inset* 5)

(defparameter *e2e-vt100-template*
  '(:simulator :terminal-simulator-flat :firmware ("23-061E2-00" "23-032E2-00" "23-033E2-00" "23-034E2-00")
    :character-rom "23-018E2-00" :avo nil :presentation :flat-nearest-neighbour :inset (5 5 5 5)
    :cursor :firmware-blink :nvr :fresh-per-instance :flow-control :tty-ixon :line-rate 9600
    :vt100-xonxoff "1"))

(defparameter *e2e-vt100-input-policy*
  '(:focus :x11 :mouse :x11 :paste nil :repeat nil :layout :us :caps-lock nil :num-lock nil
    :tap-hold-ms 100 :altmode-ms 50 :modifier-settle-ms 50))

(defun e2e-vt100-input-policy (context)
  (let ((policy (copy-list *e2e-vt100-input-policy*)))
    (when (e2e-context-value context :escape-hold)
      (setf (getf policy :repeat) '(:key :escape :observer :xrecord)))
    policy))

(defun e2e-vt100-flags (context)
  (append (copy-tree *e2e-vt100-template*)
          (when (e2e-context-value context :native-text) '(:text-reader :video-line))))

;; terminal-simulator 0fe6abf, vt100/keyboard.c:keymap and common/sdl.c:special_key.
;; F7 is Line Feed, F9 enters SET-UP and F11 is handled by the simulator
;; (Ctrl+F11 exits it). Scroll Lock toggles NO SCROLL. Never send these
;; as ordinary function keys. Ctrl+Q/S require a separate raw input check.
(defun e2e-vt100-key-problem (key mods)
  (cond ((not (subsetp mods '(:shift :control :alt :super)))
         "The VT100 simulator has no mapping for this modifier")
        ((and (vt100-flow-key-p key mods)
              (not (vt100-flow-tap-byte (list :kind :press :key key :mods mods :event :tap))))
         "The VT100 serial line reserves Ctrl+S and Ctrl+Q for flow control")
        ((not (or (assoc key *kitty-us-text-keys*)
                  (member key '(:space :backspace :tab :enter :escape :delete
                                :left :right :up :down :f1 :f2 :f3 :f4
                                :kp-0 :kp-1 :kp-2 :kp-3 :kp-4 :kp-5 :kp-6 :kp-7 :kp-8 :kp-9
                                :kp-enter :kp-decimal :kp-subtract :kp-separator
                                :shift-left :shift-right :control-left :control-right
                                :alt-left :alt-right :super-left :super-right))))
         "No corresponding key on the admitted VT100 simulator keyboard")))

(defmethod e2e-extended-key-mapped-p ((adapter (eql :vt100)) key modifiers)
  (and (null (e2e-vt100-key-problem key modifiers)) (not (null (e2e-x11-key-designation key)))))

(defun e2e-vt100-binary ()
  (let* ((path (or (uiop:getenv "TTEST_E2E_VT100")
                   (control-fail "TTEST_E2E_VT100 must name bin/vt100 of the terminal-simulator-flat package")))
         (file (namestring (truename path)))
         (end (and (uiop:string-prefix-p "/nix/store/" file) (position #\/ file :start 11)))
         (store (and end (subseq file 0 end)))
         (package (and store (> (length store) 44) (subseq store 44)))
         (shader (and store (probe-file (concatenate 'string store "/share/terminal-simulator/crt.shader")))))
    (unless (and store (equal file (concatenate 'string store "/bin/vt100"))
                 (uiop:string-prefix-p "terminal-simulator-flat-" package)
                 shader (equal (media-sha256 shader)
                               (media-sha256 (merge-pathnames "nix/terminal-simulator-flat.shader" (system-root)))))
      (control-fail "TTEST_E2E_VT100 is not the flat terminal-simulator package"))
    (values (list :program "vt100" :file file :store store :package package :sha256 (media-sha256 file))
            (media-sha256 shader))))

(defun e2e-vt100-chart-fingerprint ()
  (car (last (pathname-directory (vt100-chart-check (merge-pathnames "goldens/vt100-chart/" (system-root)))))))

(defun e2e-vt100-sources ()
  (loop for relative in '("src/e2e/adapter.lisp" "src/e2e/adapters/xterm.lisp" "src/e2e/adapters/vt100.lisp"
                          "src/e2e/preflight.lisp" "src/e2e/protocol.lisp" "src/e2e/display.lisp"
                          "src/e2e/harness.lisp" "src/terminal-adapters.lisp" "src/control.lisp" "src/cli.lisp" "src/vt100-chart.lisp"
                          "goldens/vt100-chart/chart.lisp" "nix/terminal-simulator-flat.shader"
                          "nix/terminal-simulator.nix" "nix/vt100-text.h" "src/link-readback.lisp" "src/cursor-readback.lisp"
                          "scripts/e2e-display.sh" "scripts/e2e-bus.sh" "scripts/e2e-child.sh" "scripts/e2e-supervisor.c" "scripts/e2e-dispatch.py"
                          "scripts/e2e-xevent.c" "scripts/e2e-xgeometry.c" "scripts/e2e-xinput.c"
                          "src/e2e/x11-input.lisp" "scripts/e2e-xrecord.c" "scripts/xkb/symbols/ttest"
                          "scripts/xkb/keymap/hyper-meta.xkb" "scripts/xkb/keymap/extended-keys.xkb"
                          "scripts/xkb/keymap/second-group.xkb")
        collect (list relative (media-sha256 (merge-pathnames relative (system-root))))))

(defun e2e-vt100-render-policy (pin shader)
  (list :sources (e2e-vt100-sources) :terminal-package pin :shader-sha256 shader
        :renderer '(:api :opengl :software t :driver :llvmpipe :shader :flat)
        :display '(:server :xvfb :screen (1920 1200 24) :dpi 96 :tcp nil
                   :authentication :private-cookie :reset nil :lease :exclusive)
        :bus '(:scope :private-session :activation nil :address :abstract)))

(defun e2e-vt100-helper-pins ()
  (mapcar #'e2e-display-helper-pin
          '("Xvfb" "xvfb-run" "xauth" "dbus-daemon" "ttest-e2e-supervisor"
            "xdotool" "xclip" "import" "magick" "ttest-e2e-xevent"
            "ttest-e2e-xgeometry" "ttest-e2e-xinput" "ttest-e2e-xrecord" "xkbcomp" "setxkbmap"
            "xev" "xprop" "xwininfo" "glxinfo" "bash" "python3")))

(defun e2e-build-vt100-policy (context)
  (when (or (e2e-context-value context :launch-spec) (e2e-context-value context :render-policy))
    (control-fail "Render policy must be built exactly once before configuration"))
  (unless (eq :m4-glyph (e2e-context-value context :render-profile :m3-static))
    (control-fail "The VT100 simulator adapter supports only the m4-glyph render profile"))
  (multiple-value-bind (pin shader) (e2e-vt100-binary)
    (let* ((render (e2e-portable-policy-data (e2e-vt100-render-policy pin shader)))
           (revision (canonical-fingerprint (getf render :sources)))
           (helpers (e2e-vt100-helper-pins))
           (data (list :schema 1 :terminal :vt100 :adapter-rev revision :template-rev revision
                       :font-files (list (list "vt100" (getf pin :sha256))) :font-faces '("23-018E2-00")
                       :font-features '(:package-defaults t) :font-size 10 :dpi 96 :scale 1 :palette nil
                       :foreground "bdbdbd" :background "000000" :geometry '(24 80) :locale "C.UTF-8"
                       :keyboard-layout "us" :render-profile :m4-glyph :terminal-flags (e2e-vt100-flags context)
                       :render-policy render :input-policy (e2e-vt100-input-policy context)
                       :printer-policy '(:enabled nil) :printer-helper nil :helper-pins helpers
                       :glyph-profile-sha256 (vt100-glyph-profile-sha256 (e2e-vt100-chart-fingerprint) shader))))
      (setf data (e2e-portable-policy-data data)
            (e2e-context-value context :render-policy)
            (%make-e2e-render-policy (copy-tree data) (semantic-config-fingerprint data)))
      (write-data-forms (list (canonical-semantic-config data))
                        (merge-pathnames "render-policy.lisp" (e2e-context-value context :work-directory)) :if-exists :error)
      (e2e-context-value context :render-policy))))

(defun e2e-validate-vt100-policy (context)
  (let* ((data (e2e-policy-data context)) (render (getf data :render-policy)) (pin (getf render :terminal-package)))
    (multiple-value-bind (current shader) (e2e-vt100-binary)
      (unless (and (eql 1 (getf data :schema)) (eq :vt100 (getf data :terminal))
                   (every (lambda (field) (member field data))
                          (set-difference *semantic-config-fields* *semantic-transient-fields*))
                   (sha256-string-p (getf data :adapter-rev)) (equal (getf data :adapter-rev) (getf data :template-rev))
                   (equal (getf data :terminal-flags) (e2e-vt100-flags context))
                   (equal (getf data :input-policy) (e2e-vt100-input-policy context))
                   (equal (getf data :font-files) (list (list "vt100" (getf current :sha256))))
                   (equal (getf data :font-faces) '("23-018E2-00")) (equal (getf data :font-features) '(:package-defaults t))
                   (vt100-profile-metrics-p data) (null (getf data :palette))
                   (equal "bdbdbd" (getf data :foreground)) (equal "000000" (getf data :background))
                   (equal '(24 80) (getf data :geometry)) (equal "C.UTF-8" (getf data :locale))
                   (equal "us" (getf data :keyboard-layout)) (eq :m4-glyph (getf data :render-profile))
                   (eq :m4-glyph (e2e-context-value context :render-profile :m3-static))
                   (e2e-policy-pin-p pin) (equal pin current)
                   (equal render (e2e-vt100-render-policy current shader))
                   (equal (getf data :adapter-rev) (canonical-fingerprint (getf render :sources)))
                   (let ((pins (getf data :helper-pins))) (and (equal pins (e2e-vt100-helper-pins)) (every #'e2e-policy-pin-p pins)))
                   (equal '(:enabled nil) (getf data :printer-policy)) (null (getf data :printer-helper))
                   (equal (getf data :glyph-profile-sha256)
                          (vt100-glyph-profile-sha256 (e2e-vt100-chart-fingerprint) shader)))
        (control-fail "Unsupported or incomplete VT100 simulator policy"))))
  t)

(defun e2e-vt100-root-visual ()
  (let ((line (find-if (lambda (line) (search "Visual: 0x" line))
                       (e2e-x11-lines (e2e-x11-command '("xwininfo" "-root"))))))
    (unless (and line (search "Visual Class: TrueColor" (e2e-x11-command '("xwininfo" "-root"))))
      (control-fail "The owned display has no TrueColor root visual"))
    (string-trim " " (subseq line (+ 2 (position #\: line))))))

(defmethod e2e-launch-spec ((adapter (eql :vt100)) subject context runner-argv)
  (declare (ignore subject))
  (let* ((pin (getf (getf (e2e-policy-data context) :render-policy) :terminal-package))
         (state (merge-pathnames "nvr/" (e2e-context-value context :work-directory)))
         (spec (e2e-x11-spec adapter context (append (list (getf pin :file) "--") runner-argv)
                             :inset *e2e-vt100-inset*)))
    (ensure-directories-exist state)
    (setf (getf spec :env)
          (append (getf spec :env)
                  (when (eq :video-line (getf (e2e-policy-value context :terminal-flags nil) :text-reader))
                    (list (cons "TTEST_VT100_TEXT" "1")))
                  (list (cons "SDL_VIDEODRIVER" "x11") (cons "SDL_VIDEO_X11_WINDOW_VISUALID" (e2e-vt100-root-visual)) (cons "SDL_AUDIODRIVER" "dummy")
                        ;; Keep firmware flow control during the child's tty transitions.
                        (cons "VT100_XONXOFF" (getf (e2e-policy-value context :terminal-flags nil) :vt100-xonxoff))
                        (cons "XDG_STATE_HOME" (namestring state))
                        (cons "SDL_VIDEO_X11_WMCLASS" (e2e-x11-safe-name (e2e-context-value context :window-class))))))
    spec))

(defun e2e-vt100-window-origin-p (id)
  (let ((lines (e2e-x11-lines (e2e-x11-command (list "xwininfo" "-id" id) :ignore-error-status t))))
    (flet ((field (label)
             (let ((line (find-if (lambda (line) (search label line)) lines)))
               (and line (parse-integer line :start (+ (search label line) (length label)) :junk-allowed t)))))
      (and (eql 0 (field "Absolute upper-left X:")) (eql 0 (field "Absolute upper-left Y:"))))))

(defun e2e-vt100-visible-windows (context)
  (e2e-x11-lines (e2e-x11-command (list "xdotool" "search" "--onlyvisible" "--pid"
                                        (princ-to-string (e2e-context-value context :pid)))
                                  :ignore-error-status t)))

(defmethod e2e-discover-window ((adapter (eql :vt100)) context)
  (let ((deadline (deadline-after 15)) (candidate nil) (since nil))
    (loop
      (let ((ids (e2e-vt100-visible-windows context)))
        (cond ((/= 1 (length ids)) (setf candidate nil))
              ((not (equal ids (list candidate))) (setf candidate (first ids) since (get-internal-real-time)))
              ((>= (- (get-internal-real-time) since) internal-time-units-per-second)
               (e2e-x11-command (list "xdotool" "windowmove" candidate "0" "0") :ignore-error-status t)
               (sleep 0.2)
               (when (and (e2e-vt100-window-origin-p candidate) (equal (list candidate) (e2e-vt100-visible-windows context)))
                 (let ((window (e2e-x11-discover context)))
                   (unless (equal candidate (getf window :id)) (control-fail "The VT100 simulator window changed while placed"))
                   (return window))))))
      (unless (plusp (seconds-until deadline))
        (control-fail "The VT100 simulator window could not be placed clear of the input receiver"))
      (sleep 0.05))))

(defmethod e2e-text-rectangle ((adapter (eql :vt100)) context probe) (e2e-x11-text-rectangle context probe))
(defun e2e-vt100-cursor-phase (name)
  ;; The base board ignores DECTCEM. Wait for the inactive phase just
  ;; beyond a word, including both cells on a wide line. For the cursor
  ;; visibility test, request the active phase on both sides of DECTCEM.
  ;; If the phase never arrives the last unmodified capture is retained.
  (labels ((target (row col width &optional phase)
             (lambda (frame)
               (let ((band (list (* 10 (1- col)) (* 20 (1- row)) (* 10 width) 20))
                     (lit (case phase
                            (:background (equal '(189 189 189 255) (pixel-rgba frame 0 460)))
                            (:visible t))))
                 (if lit
                     (glyph-lit-region-p frame band '(189 189 189 255) '(0 0 0 255) t)
                     (background-only-p frame '(0 0 0 255) band)))))
           (scene (id label) (equal name (file-name-safe (evidence-stem id label)))))
    (when (search "-rendering-" name)
      (dolist (slug '("#demo" "#scored" "#glyph" "#ed-two" "#ed-zero-from-above"))
        (flet ((match (base label) (scene (concatenate 'string base slug) label)))
          (let ((wide "dec-vt100/rendering/decdwl-doubles-glyph-width")
                (tall "dec-vt100/rendering/decdhl-draws-two-halves")
                (single "dec-vt100/rendering/decswl-draws-single-width-again")
                (erase "dec-vt100/rendering/erase-draws-single-width-again")
                (hide "dec-vt220/rendering/dectcem-hides-cursor"))
            (when (or (match hide "appearance") (match hide *cursor-hide-control-name*))
              (return (target 8 17 1 :visible)))
            (when (match "dec-vt100/rendering/decscnm-reverses-screen" "appearance")
              (return (target 6 15 1 :background)))
            (when (match "dec-vt220/rendering/decdld-loads-custom-glyph" "custom-glyph")
              (return (target 10 19 1)))
            (when (match single *wide-line-control-name*) (return (target 5 7 2)))
            (when (match erase *wide-line-control-name*) (return (target 5 9 2)))
            (when (some (lambda (id) (match id *letter-check-name*)) (list wide tall single erase))
              (return (target 24 1 1)))
            (dolist (label (list "appearance" *letter-scene-name*))
              (cond ((match wide label) (return-from e2e-vt100-cursor-phase (target 8 17 2)))
                    ((match tall label) (return-from e2e-vt100-cursor-phase (target 9 17 2)))
                    ((or (match single label) (match erase label))
                     (return-from e2e-vt100-cursor-phase (target 5 31 1)))))))))))

(defmethod e2e-capture ((adapter (eql :vt100)) context request)
  (e2e-x11-capture context request
                   (and (eq :stable (getf request :settle))
                        (e2e-vt100-cursor-phase (getf request :name)))))

(defparameter *vt100-serial-refusal* "The VT100 serial tap is not in this case")

(defun e2e-vt100-serial-key (case)
  ;; A partial selection must not grant access to a serial control key.
  (let* ((stimuli (getf case :key-stimuli)) (key (caar stimuli))
         (id (getf case :id)))
    (when (member key '(:q :s))
      (flet ((matches (name modifiers)
               (and (equal id (format nil "kitty-keyboard-protocol/keyboard/~A#~(~A~)" name key))
                    (equal stimuli (loop for mods in modifiers collect (list key mods nil))))))
        (when (or (matches "legacy-ctrl-ascii-map" '((:control)))
                  (matches "legacy-text-modifier-matrix"
                           '((:shift) (:alt) (:control) (:shift :alt) (:control :alt) (:control :shift))))
          key)))))

(defmethod e2e-press-problem ((adapter (eql :vt100)) action)
  (or (e2e-vt100-key-problem (getf action :key) (getf action :mods))
      ;; vt100/main.c sets Caps Lock to 0x7e unless -C is requested.
      ;; keyboard.c maps KP_COMMA to 0x61. No scan code maps Num Lock.
      (cond ((and (vt100-flow-key-p (getf action :key) (getf action :mods))
                  (not (vt100-flow-tap-byte action)))
             "Only an isolated Ctrl+Q or Ctrl+S tap can use the serial input check")
            ((not (eq :tap (getf action :event :tap)))
             "The VT100 simulator admits only key taps")
            ((member :num-lock (getf action :locks))
             "The VT100 simulator keyboard has no Num Lock key")
            ((and (getf action :locks) (not (equal '(:caps-lock) (getf action :locks))))
             "The VT100 simulator has no mapping for this lock gesture"))))

(defun e2e-vt100-finish-input (context action)
  (let ((resume (e2e-context-value context :vt100-resume))
        (ack (e2e-x11-action :vt100 context action)))
    (setf (e2e-context-value context :vt100-resume) nil)
    (if (and resume (eq :ok (getf ack :status)))
        ;; The firmware still remembers Ctrl+S. Resume it before the
        ;; resynchronization and reset traffic. This cleanup belongs to
        ;; the preceding tap, with its own XRecord proof and the same
        ;; ordinal. It is never a stimulus for the next assertion.
        (let ((*e2e-x11-modifier-settle-ms* (getf *e2e-vt100-input-policy* :modifier-settle-ms))
              (*e2e-x11-tap-hold-ms* (getf *e2e-vt100-input-policy* :tap-hold-ms)))
          (e2e-x11-call-with-preserved-locks
           context (lambda () (e2e-x11-perform-action :vt100 context *vt100-resume-action*))))
        ack)))

(defmethod e2e-action ((adapter (eql :vt100)) context action)
  (case (getf action :kind)
    ((:finish-input :release-all) (e2e-vt100-finish-input context action))
    ((:paste :resize :keyboard-fixture)
     '(:status :unavailable :observed nil :reason "The VT100 simulator has no admitted route for this action"))
    (:mouse
     (if (and context (getf (e2e-ready-capabilities context) (input-action-capability action)))
         (e2e-x11-action adapter context action)
         '(:status :unavailable :observed nil :reason "No calibrated X11 pointer for the VT100 simulator")))
    (:press
     (let ((mods (getf action :mods))
           (problem (e2e-press-problem adapter action)))
       ;; VT100 Technical Manual 4.4.9.5 excludes Escape from firmware
       ;; repeat. XRecord counts the key events delivered to the SDL
       ;; window. common/sdl.c drops repeat keydowns before the ROM.
       (when (and (eq :escape (getf action :key)) (null mods) (null (getf action :locks))
                  (member (getf action :event) '(:hold-on :hold-off))
                  context (e2e-context-value context :escape-hold)
                  (member (list :escape nil nil (getf action :event))
                          (e2e-context-value context :x11-case-stimuli) :test #'equal))
         (setf problem nil))
       (when (and (vt100-flow-key-p (getf action :key) mods)
                  (not (and context (eq (getf action :key) (e2e-context-value context :vt100-serial-key))
                            (member (list (getf action :key) mods nil)
                                    (e2e-context-value context :x11-case-stimuli) :test #'equal))))
         (setf problem *vt100-serial-refusal*))
       (if problem
           (list :status :unavailable :observed nil :reason problem)
           ;; SDL sends its own Escape prefix for Alt or GUI and waits
           ;; 50 ms before reporting the main key to the firmware.
           ;; keyboard.c scans character keys before Control and Shift.
           ;; Give those modifiers time to register before the tap and keep
           ;; them down through the scan that observes the key release.
           (let ((*e2e-x11-modifier-settle-ms*
                   (when (or (getf action :locks) (intersection mods '(:control :shift)))
                     (getf *e2e-vt100-input-policy* :modifier-settle-ms)))
                 (*e2e-x11-tap-hold-ms*
                   (+ (getf *e2e-vt100-input-policy* :tap-hold-ms)
                      (if (intersection mods '(:alt :super))
                          (getf *e2e-vt100-input-policy* :altmode-ms) 0))))
             (let ((ack (e2e-x11-action adapter context action)))
               (when (and (eql #x13 (vt100-flow-tap-byte action)) (eq :ok (getf ack :status)))
                 (setf (e2e-context-value context :vt100-resume) t))
               ack)))))
    (otherwise (e2e-x11-action adapter context action))))

(defun e2e-vt100-colors ()
  (values (glyph-rgba-color "bdbdbd") (glyph-rgba-color "000000")))

(defun e2e-vt100-preflight-capture (adapter context stem)
  (let* ((rect (e2e-context-value context :text-rectangle))
         (size (list (getf rect :cell-width) (getf rect :cell-height)))
         (work (e2e-context-value context :work-directory))
         (records nil) (serial 0))
    (multiple-value-bind (fg bg) (e2e-vt100-colors)
      (let ((dark (glyph-blink-frames
                   (lambda ()
                     (let ((record (e2e-capture adapter context
                                                (list :name (format nil "~A-~D" stem (incf serial)) :settle :stable
                                                      :geometry-epoch (e2e-context-value context :geometry-epoch)))))
                       (push record records)
                       (load-pixel-image (merge-pathnames (getf record :path) work))))
                   *glyph-vt100-calibration-cursor* size fg bg)))
        (let ((chosen (find-if (lambda (record)
                                 (pixel-images-equal-p dark (load-pixel-image (merge-pathnames (getf record :path) work))))
                               (reverse records))))
          (setf (getf (gethash :vt100-calibration-captures context) (intern (string-upcase stem) :keyword))
                (getf chosen :path))
          (reverse records))))))

(defun e2e-vt100-check-calibration-images (context)
  (let* ((work (e2e-context-value context :work-directory))
         (paths (e2e-context-value context :vt100-calibration-captures))
         (blank (load-pixel-image (merge-pathnames (getf paths :blank) work)))
         (ruler (load-pixel-image (merge-pathnames (getf paths :ruler) work)))
         (rect (e2e-context-value context :text-rectangle))
         (cw (getf rect :cell-width)) (ch (getf rect :cell-height)) (size (list cw ch)))
    (multiple-value-bind (fg bg) (e2e-vt100-colors)
      (dolist (image (list blank ruler))
        (unless (and (= (pixel-image-width image) (* 80 cw)) (= (pixel-image-height image) (* 24 ch)))
          (control-fail "Calibration crop dimensions disagree")))
      (unless (background-only-p blank bg) (control-fail "Blank calibration contains foreground pixels"))
      (flet ((cell (row col lit)
               (unless (if lit
                           (glyph-lit-cell-p ruler (list row col) size fg bg t)
                           (glyph-window-blank-p ruler (glyph-cell-window (list row col)) size bg))
                 (control-fail "Ruler cell ~D,~D disagrees with measured crop" row col))))
        (dolist (row '(1 24)) (loop for col from 1 to 80 do (cell row col (oddp col))))
        (loop for row from 2 below 24 do (dolist (col '(1 80)) (cell row col (oddp row)))))
      (unless (pixel-image-nonblank-p ruler bg (list (* 2 cw) (* 2 ch) (* 20 cw) ch))
        (control-fail "Calibration text token is blank"))
      (setf (e2e-context-value context :glyph-calibration-color-class)
            (if (two-level-p ruler fg bg) :two-level :multilevel))
      (list :blank (pixels-fingerprint blank) :ruler (pixels-fingerprint ruler)
            :cell-size size :crop (list (getf rect :x) (getf rect :y) (* 80 cw) (* 24 ch))))))

(defun e2e-vt100-observed-environment (context)
  (let* ((work (e2e-context-value context :work-directory))
         (rect (e2e-context-value context :text-rectangle))
         (policy (e2e-policy-data context))
         (pin (getf (getf policy :render-policy) :terminal-package))
         (executable (namestring (truename (format nil "/proc/~D/exe" (e2e-context-value context :pid)))))
         (server (e2e-display-helper-pin "Xvfb"))
         (renderer (format nil "~{~A~^; ~}"
                           (remove-if-not (lambda (line)
                                            (or (uiop:string-prefix-p "OpenGL renderer string:" line)
                                                (uiop:string-prefix-p "OpenGL version string:" line)))
                                          (e2e-x11-lines (e2e-glxinfo)))))
         (driver (namestring (truename "/run/opengl-driver/")))
         (lock (e2e-display-flake-lock))
         (environment (list :schema 1 :terminal :vt100 :version (getf pin :package) :package-store (getf pin :store)
                            :nixpkgs (gethash "rev" (gethash "locked" (gethash "nixpkgs" (gethash "nodes" lock))))
                            :adapter-rev (getf policy :adapter-rev) :semantic-config-sha256 (semantic-config-fingerprint policy)
                            :display :xvfb :display-version (getf server :package) :renderer renderer :driver-store driver
                            :font-files (getf policy :font-files) :font-size 10 :dpi 96 :scale 1 :palette nil
                            :locale "C.UTF-8" :keyboard-layout "us" :render-profile :m4-glyph
                            :cell-size (list (getf rect :cell-width) (getf rect :cell-height)) :geometry '(24 80)
                            :crop (list (getf rect :x) (getf rect :y) (getf rect :width) (getf rect :height))
                            :antialias nil :hintstyle nil :freetype-version nil :box-drawing :rom
                            :reference-encoding :dec-vt100 :buffer-scale nil
                            :color-class (e2e-context-value context :glyph-calibration-color-class)))
         (raw-launch (merge-pathnames "raw-launch.lisp" work)))
    (unless (equal executable (getf pin :file)) (control-fail "The terminal process is not the pinned flat simulator"))
    (unless (and (plusp (length renderer)) (equal (list (getf rect :x) (getf rect :y)) (list *e2e-vt100-inset* *e2e-vt100-inset*)))
      (control-fail "VT100 simulator renderer or inset was not observed"))
    (setf environment (e2e-portable-policy-data environment))
    (unless (environment-p environment) (control-fail "Observed environment is incomplete"))
    (write-data-forms (list (e2e-context-value context :launch-prefix)) raw-launch :if-exists :error)
    (write-data-forms (list (list :terminal pin :display server :sources (getf (getf policy :render-policy) :sources)
                                 :renderer-probe renderer :driver driver :process-executable executable))
                      (merge-pathnames "observations.lisp" work) :if-exists :error)
    (write-data-forms (list (canonical-semantic-config policy)) (merge-pathnames "semantic-config.lisp" work) :if-exists :error)
    (values environment (canonical-semantic-config policy)
            (loop for file in (cons raw-launch (getf (e2e-context-value context :launch-spec) :config-files))
                  collect (list (file-namestring file) (media-sha256 file))))))
