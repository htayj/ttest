(in-package #:ttest)

(register-e2e-adapter :tmux)

(defmethod e2e-adapter-isolation ((adapter (eql :tmux)) case)
  (or (call-next-method)
      (when (some (lambda (stimulus)
                    (and (eq :b (first stimulus)) (member :control (second stimulus))))
                  (case-key-stimuli case))
        :tmux-prefix)))

(defparameter *e2e-tmux-subject-id* "tmux-in-xterm")
(defparameter *e2e-tmux-subject-path* "subjects/tmux-in-xterm.lisp")
(defparameter *e2e-tmux-host-path* "subjects/xterm-102.lisp")
(defparameter *e2e-tmux-conf-path* "subjects/tmux-in-xterm.conf")

(defun e2e-tmux-read-subject-config (relative expected-id expected-program)
  (let* ((path (merge-pathnames relative (system-root)))
         (forms (read-data-file path))
         (subject (and (= 1 (length forms)) (parse-data-form (first forms) path))))
    (unless (and (subject-p subject)
                 (string-equal expected-id (subject-id subject))
                 (equal expected-program (subject-program subject)))
      (control-fail "Invalid ~A subject definition in ~A" expected-id relative))
    (subject-config subject)))

(defun e2e-tmux-subject-config ()
  (let ((config (e2e-tmux-read-subject-config *e2e-tmux-subject-path* :tmux-in-xterm "tmux")))
    (unless (and (eq :xterm-102 (getf config :host))
                 (equal *e2e-tmux-conf-path* (getf config :tmux-conf))
                 (eq :tmux-capture-pane (getf config :grid-observer)))
      (control-fail "Unexpected tmux-in-xterm subject configuration"))
    config))

(defun e2e-tmux-host-config ()
  (let ((config (e2e-tmux-read-subject-config *e2e-tmux-host-path* :xterm-102 "xterm")))
    (unless (eq :dec-vt102 (getf config :identity-standard))
      (control-fail "Unexpected xterm-102 host identity standard"))
    (e2e-xterm-effective-subject-resources config)
    config))

(defmethod e2e-subject-program-p ((adapter (eql :tmux)) subject)
  (let ((config (and subject (subject-config subject))))
    (and subject (equal (subject-id subject) *e2e-tmux-subject-id*)
         (equal (subject-program subject) "tmux")
         (eq :xterm-102 (getf config :host))
         (equal *e2e-tmux-conf-path* (getf config :tmux-conf))
         (eq :tmux-capture-pane (getf config :grid-observer)))))

(defun e2e-tmux-check-subject (subject)
  (e2e-tmux-subject-config)
  (e2e-tmux-host-config)
  (when (and subject (not (e2e-subject-program-p :tmux subject)))
    (control-fail "The :tmux E2E adapter admits only the exact tmux-in-xterm subject"))
  t)

(defun e2e-tmux-conf-pin ()
  (let ((path (merge-pathnames *e2e-tmux-conf-path* (system-root))))
    (unless (probe-file path)
      (control-fail "Missing tmux configuration ~A" *e2e-tmux-conf-path*))
    (list :path *e2e-tmux-conf-path* :sha256 (media-sha256 path))))

(defun e2e-tmux-policy-sources ()
  (let ((base (e2e-x11-policy-sources :tmux))
        (extra (list "src/tmux-pane.lisp"
                     *e2e-tmux-conf-path*
                     *e2e-tmux-subject-path*
                     *e2e-tmux-host-path*)))
    (append base
            (loop for relative in extra
                  unless (assoc relative base :test #'equal)
                    collect (list relative (media-sha256 (merge-pathnames relative (system-root))))))))

(defun e2e-tmux-terminal-flags (subject)
  (e2e-tmux-check-subject subject)
  (let ((host-config (e2e-tmux-host-config))
        (conf (e2e-tmux-conf-pin)))
    (list :route :tmux
          :subject :tmux-in-xterm
          :host :xterm-102
          :host-identity (or (getf host-config :identity-standard) :dec-vt102)
          :host-resources (e2e-xterm-effective-subject-resources host-config)
          :render-font t :borders '(0 0) :utf8 2 :window-ops t :send-events nil
          :num-lock nil :columns-132 t :blink-as-bold nil :highlight t
          :cursor-blink-owner :render-profile
          :tmux-conf (getf conf :path)
          :tmux-conf-sha256 (getf conf :sha256)
          :tmux-socket :private-per-instance
          :tmux-server :new-private
          :grid-observer :tmux-capture-pane
          :input-injection :x11-only
          :send-keys nil)))

(defun e2e-tmux-render-policy ()
  (list :font-family "DejaVu Sans Mono"
        :route :tmux
        :sources (e2e-tmux-policy-sources)
        :terminal-package (e2e-program-pin "tmux")
        :host-package (e2e-program-pin "xterm")
        :tmux-conf (e2e-tmux-conf-pin)
        :renderer '(:api :xft)
        :display '(:server :xvfb :screen (1920 1200 24) :dpi 96 :tcp nil
                   :authentication :private-cookie :reset nil :lease :exclusive)
        :bus '(:scope :private-session :activation nil :address :abstract)))

(defmethod e2e-build-x11-policy ((adapter (eql :tmux)) subject context)
  (when (or (e2e-context-value context :launch-spec) (e2e-context-value context :render-policy))
    (control-fail "Render policy must be built exactly once before configuration"))
  (e2e-tmux-check-subject subject)
  (unless (eq :m3-static (e2e-context-value context :render-profile :m3-static))
    (control-fail "The :tmux adapter supports only the m3-static render profile"))
  (multiple-value-bind (fonts paths) (e2e-observed-fonts adapter context)
    (declare (ignore paths))
    (let* ((render (e2e-tmux-render-policy))
           (revision (canonical-fingerprint (getf render :sources)))
           (helpers (e2e-x11-helper-pins))
           (data (list :schema 1 :terminal :tmux :adapter-rev revision :template-rev revision
                       :font-files fonts :font-faces '("Book" "Bold" "Oblique" "Bold Oblique")
                       :font-features '(:package-defaults t)
                       :font-size 12 :dpi 96 :scale 1 :palette (copy-list *e2e-x11-palette*)
                       :foreground "ffffff" :background "000000"
                       :geometry '(24 80) :locale "C.UTF-8" :keyboard-layout "us"
                       :render-profile :m3-static
                       :terminal-flags (e2e-tmux-terminal-flags subject)
                       :render-policy render
                       :input-policy '(:paste :shift-insert :repeat nil :layout :us :caps-lock nil :num-lock nil)
                       :printer-policy '(:enabled nil)
                       :printer-helper nil
                       :helper-pins helpers)))
      (setf data (e2e-portable-policy-data data)
            (e2e-context-value context :render-policy)
            (%make-e2e-render-policy (copy-tree data) (semantic-config-fingerprint data)))
      (write-data-forms (list (canonical-semantic-config data))
                        (merge-pathnames "render-policy.lisp" (e2e-context-value context :work-directory))
                        :if-exists :error)
      (e2e-context-value context :render-policy))))

(defmethod e2e-validate-x11-policy ((adapter (eql :tmux)) subject context)
  (e2e-tmux-check-subject subject)
  (let* ((data (e2e-policy-data context))
         (render (getf data :render-policy))
         (expected-sources (e2e-tmux-policy-sources))
         (expected-tmux (e2e-program-pin "tmux"))
         (expected-xterm (e2e-program-pin "xterm"))
         (expected-conf (e2e-tmux-conf-pin)))
    (unless (and (eql 1 (getf data :schema)) (eq :tmux (getf data :terminal))
                 (every (lambda (field) (member field data))
                        (set-difference *semantic-config-fields* *semantic-transient-fields*))
                 (sha256-string-p (getf data :adapter-rev)) (sha256-string-p (getf data :template-rev))
                 (equal (getf data :terminal-flags) (e2e-tmux-terminal-flags subject))
                 (equal (getf data :font-faces) '("Book" "Bold" "Oblique" "Bold Oblique"))
                 (typep (getf data :font-size) '(integer 1 96))
                 (eql 96 (getf data :dpi)) (eql 1 (getf data :scale))
                 (equal "C.UTF-8" (getf data :locale)) (equal "us" (getf data :keyboard-layout))
                 (eq :m3-static (getf data :render-profile))
                 (eq :m3-static (e2e-context-value context :render-profile :m3-static))
                 (equal '(24 80) (getf data :geometry))
                 (equal (getf data :font-features) '(:package-defaults t))
                 (equal (getf data :input-policy)
                        '(:paste :shift-insert :repeat nil :layout :us :caps-lock nil :num-lock nil))
                 (recognized-plist-p render
                                     '(:font-family :route :sources :terminal-package :host-package
                                       :tmux-conf :renderer :display :bus))
                 (equal "DejaVu Sans Mono" (getf render :font-family))
                 (eq :tmux (getf render :route))
                 (equal expected-sources (getf render :sources))
                 (equal (canonical-fingerprint expected-sources) (getf data :adapter-rev))
                 (equal (getf data :adapter-rev) (getf data :template-rev))
                 (e2e-policy-pin-p (getf render :terminal-package))
                 (equal "tmux" (getf (getf render :terminal-package) :program))
                 (equal expected-tmux (getf render :terminal-package))
                 (e2e-policy-pin-p (getf render :host-package))
                 (equal "xterm" (getf (getf render :host-package) :program))
                 (equal expected-xterm (getf render :host-package))
                 (equal expected-conf (getf render :tmux-conf))
                 (let ((pins (getf data :helper-pins)))
                   (and (equal pins (e2e-x11-helper-pins)) (every #'e2e-policy-pin-p pins)))
                 (equal (getf render :renderer) '(:api :xft))
                 (equal (getf render :display)
                        '(:server :xvfb :screen (1920 1200 24) :dpi 96 :tcp nil
                          :authentication :private-cookie :reset nil :lease :exclusive))
                 (equal (getf render :bus) '(:scope :private-session :activation nil :address :abstract))
                 (equal (getf data :printer-policy) '(:enabled nil))
                 (null (getf data :printer-helper)))
      (control-fail "Unsupported or incomplete typed tmux policy"))
    (let ((palette (getf data :palette)) (fonts (getf data :font-files)))
      (unless (and (proper-list-p palette) (= 16 (length palette))
                   (every (lambda (color) (and (stringp color) (= 6 (length color))
                                               (every (lambda (c) (digit-char-p c 16)) color)))
                          (append palette (list (getf data :foreground) (getf data :background))))
                   (proper-list-p fonts) (= 4 (length fonts))
                   (equal (mapcar #'first fonts) '("DejaVuSansMono-Bold.ttf" "DejaVuSansMono-BoldOblique.ttf"
                                                  "DejaVuSansMono-Oblique.ttf" "DejaVuSansMono.ttf"))
                   (every (lambda (entry) (and (proper-list-p entry) (= 2 (length entry))
                                               (sha256-string-p (second entry)))) fonts))
        (control-fail "Invalid tmux policy font or colour values"))))
  t)

(defun e2e-tmux-xterm-resources (context)
  (let* ((host-config (e2e-tmux-host-config))
         (subject-resources (e2e-xterm-effective-subject-resources host-config))
         (profile (e2e-policy-value context :render-profile
                                    (e2e-context-value context :render-profile :m3-static)))
         (resources (list "*faceName: DejaVu Sans Mono"
                          (format nil "*faceSize: ~D" (e2e-policy-value context :font-size 12))
                          "*renderFont: true"
                          "*borderWidth: 0" "*internalBorder: 0" "*utf8: 2"
                          "*allowWindowOps: true" "*allowSendEvents: false"
                          "*numLock: false" "*c132: true"
                          (format nil "*foreground: #~A" (e2e-policy-value context :foreground "ffffff"))
                          (format nil "*background: #~A" (e2e-policy-value context :background "000000"))
                          "*showBlinkAsBold: false" "*alwaysHighlight: true"
                          "*cursorBlink: false"
                          "*decTerminalID: 102")))
    (unless (eq profile :m3-static)
      (control-fail "The :tmux adapter supports only the m3-static render profile"))
    (loop for color in (e2e-policy-value context :palette *e2e-x11-palette*) for n from 0 do
      (push (format nil "*color~D: #~A" n color) resources))
    (append resources subject-resources)))

(defun e2e-tmux-allocate-socket (context)
  (let* ((lease (uiop:getenvp "NAMESPACE"))
         (path (if lease
                   (progn
                     (e2e-private-directory-stat lease)
                     (format nil "~A/tmux-~A.sock" (string-right-trim "/" lease)
                             (subseq (e2e-random-nonce) 0 16)))
                   (let* ((work (uiop:ensure-directory-pathname (e2e-context-value context :work-directory)))
                          (runtime (merge-pathnames "runtime/" work))
                          (runtime-path (string-right-trim "/" (namestring runtime))))
                     (ensure-directories-exist runtime)
                     (sb-posix:chmod runtime-path #o700)
                     (e2e-private-directory-stat runtime-path)
                     (namestring (merge-pathnames "tmux.sock" (truename runtime)))))))
    (unless (and (plusp (length path))
                 (< (length (sb-ext:string-to-octets path :external-format :utf-8)) 104))
      (control-fail "Private tmux socket path exceeds Unix socket length limit: ~A" path))
    (when (handler-case (progn (sb-posix:lstat path) t)
            (sb-posix:syscall-error (condition)
              (unless (= (sb-posix:syscall-errno condition) sb-posix:enoent) (error condition))
              nil))
      (control-fail "Private tmux socket already exists: ~A" path))
    (setf (e2e-context-value context :tmux-socket) path)
    path))

(defun e2e-tmux-socket-active-p (path)
  (let ((socket (make-instance 'sb-bsd-sockets:local-socket :type :stream)))
    (unwind-protect
         (handler-case
             (sb-ext:with-timeout 1
               (sb-bsd-sockets:socket-connect socket path)
               t)
           (sb-ext:timeout () t)
           (sb-bsd-sockets:connection-refused-error () nil)
           (sb-bsd-sockets:operation-in-progress () t)
           (sb-bsd-sockets:interrupted-error () t)
           (sb-bsd-sockets:socket-error (condition)
             (if (handler-case (progn (sb-posix:lstat path) nil)
                   (sb-posix:syscall-error (stat-error)
                     (= (sb-posix:syscall-errno stat-error) sb-posix:enoent)))
                 :absent
                 (error condition))))
      (ignore-errors (sb-bsd-sockets:socket-close socket)))))

(defun e2e-tmux-cleanup-socket (context)
  (let ((path (e2e-context-value context :tmux-socket)))
    (when path
      (unwind-protect
           (let ((present (handler-case (progn (e2e-owned-socket-stat path) t)
                            (sb-posix:syscall-error (condition)
                              (unless (= (sb-posix:syscall-errno condition) sb-posix:enoent) (error condition))
                              nil))))
             (when present
               (let ((active (e2e-tmux-socket-active-p path)))
                 (when (eq active t)
                   (control-fail "Private tmux server survived supervisor cleanup: ~A" path))
                 (when (null active)
                   (sb-posix:unlink path)))))
        (setf (e2e-context-value context :tmux-socket) nil))))
  t)

(defmethod e2e-cleanup-adapter ((adapter (eql :tmux)) context)
  (e2e-tmux-cleanup-socket context))

(defun e2e-tmux-host-executable-p (host-pin exe)
  (let ((store (getf host-pin :store)))
    (and (stringp store) (stringp exe)
         (or (equal exe (getf host-pin :file))
             (equal exe (concatenate 'string store "/bin/.xterm-wrapped"))))))

(defmethod e2e-launch-spec ((adapter (eql :tmux)) subject context runner-argv)
  (e2e-tmux-check-subject subject)
  (let* ((policy (e2e-policy-data context))
         (render (getf policy :render-policy))
         (host-pin (getf render :host-package))
         (tmux-pin (getf render :terminal-package))
         (conf-pin (getf render :tmux-conf))
         (conf-file (truename (merge-pathnames *e2e-tmux-conf-path* (system-root))))
         (class-name (e2e-x11-safe-name (e2e-context-value context :window-class)))
         (socket (e2e-tmux-allocate-socket context)))
    (unless (equal (getf conf-pin :sha256) (media-sha256 conf-file))
      (control-fail "Pinned tmux configuration changed before launch"))
    (let* ((argv (append (list (getf host-pin :file)
                               "-class" class-name
                               "-name" class-name
                               "-geometry" (e2e-x11-policy-geometry context))
                         (loop for resource in (e2e-tmux-xterm-resources context)
                               append (list "-xrm" resource))
                         (list "-e" "env" "-u" "TMUX" "-u" "TMUX_PANE" "-u" "TMUX_TMPDIR" "-u" "TTEST_CAPTURE_CMD"
                               (getf tmux-pin :file)
                               "-S" socket
                               "-f" (namestring conf-file)
                               "new-session" "-s" "ttest" "--")
                         runner-argv))
           ;; tmux can consume Button2 for its own paste buffer. Shift+Insert
           ;; pastes the independently verified PRIMARY selection via xterm.
           (spec (e2e-x11-spec adapter context argv :files (list conf-file)
                               :paste (e2e-x11-paste-policy adapter)))
           (runtime (namestring (merge-pathnames "runtime/" (uiop:ensure-directory-pathname
                                                             (e2e-context-value context :work-directory))))))
      (setf (getf spec :env) (append (getf spec :env) (list (cons "TMPDIR" runtime))))
      spec)))

(defmethod e2e-discover-window ((adapter (eql :tmux)) context)
  (let* ((window (e2e-x11-discover context))
         (policy (e2e-policy-data context))
         (host-pin (getf (getf policy :render-policy) :host-package))
         (exe (namestring (truename (format nil "/proc/~D/exe" (e2e-context-value context :pid))))))
    (unless (e2e-tmux-host-executable-p host-pin exe)
      (control-fail "Owned X11 window process ~D is not the pinned xterm host: ~A"
                    (e2e-context-value context :pid) exe))
    window))

(defmethod e2e-text-rectangle ((adapter (eql :tmux)) context probe)
  (e2e-x11-text-rectangle context probe))

(defmethod e2e-action ((adapter (eql :tmux)) context action)
  (if (member (getf action :kind) '(:printer-mark :printer-read))
      '(:status :unavailable :observed nil :reason "tmux adapter has no printer route")
      (e2e-x11-action adapter context action)))

(defmethod e2e-capture ((adapter (eql :tmux)) context request)
  (e2e-x11-capture context request))

(defmethod e2e-preflight-palette ((adapter (eql :tmux)) session)
  ;; Avoid tmux's asynchronous OSC 4 forwarding race with DA1 by rendering
  ;; all 16 ANSI background swatches through tmux -> xterm-102 and measuring
  ;; the actual X11 pixels on the controller side.
  (session-send session '(:csi "0" #\m) '(:csi "?25" #\l) '(:csi "2" #\J) '(:csi "1;1" #\H))
  (loop for index below 16 do
    (session-send session
                  (list :csi (format nil "~D" (if (< index 8) (+ 40 index) (+ 92 index))) #\m)
                  '(:text " ")))
  (session-send session '(:csi "0" #\m) '(:csi "2;1" #\H))
  (unless (session-cpr session)
    (control-fail "Preflight tmux palette swatches did not settle"))
  ;; All measurements come from the controller's capture of the swatches.
  (control-json-object))

(defun e2e-tmux-read-swatch-palette (rect image)
  (let ((cw (getf rect :cell-width))
        (ch (getf rect :cell-height))
        (width (pixel-image-width image))
        (height (pixel-image-height image))
        (rgba (pixel-image-rgba image)))
    (unless (and (integerp cw) (integerp ch) (plusp cw) (plusp ch)
                 (= width (* 80 cw)) (= height (* 24 ch)))
      (control-fail "Tmux palette swatch dimensions disagree with measured crop"))
    (loop for index below 16
          for x = (* index cw)
          for sample-x = (+ x (floor cw 2))
          for sample-y = (floor ch 2)
          for offset = (* 4 (+ (* sample-y width) sample-x))
          for pixel = (list (aref rgba offset) (aref rgba (+ offset 1))
                            (aref rgba (+ offset 2)) (aref rgba (+ offset 3)))
          do (unless (= 255 (fourth pixel))
               (control-fail "Nonopaque tmux palette swatch ~D" index))
             (when (pixel-image-nonblank-p image pixel (list x 0 cw ch))
               (control-fail "Nonuniform tmux palette swatch ~D" index))
          collect (format nil "~(~2,'0X~2,'0X~2,'0X~)" (first pixel) (second pixel) (third pixel)))))

(defmethod e2e-preflight-observe-palette ((adapter (eql :tmux)) context data)
  (control-json-keys data nil nil)
  (let* ((receipt (e2e-x11-capture context (list :name "swatches" :settle :stable
                                                 :geometry-epoch (e2e-context-value context :geometry-epoch))))
         (work (e2e-context-value context :work-directory))
         (image (load-pixel-image (e2e-owned-file work (getf receipt :path))))
         (palette (e2e-tmux-read-swatch-palette (e2e-context-value context :text-rectangle) image)))
    (setf (e2e-context-value context :observed-palette) palette)
    receipt))

(defmethod e2e-observed-environment ((adapter (eql :tmux)) context)
  (e2e-validate-x11-policy :tmux nil context)
  (multiple-value-bind (fonts font-paths) (e2e-observed-fonts adapter context)
    (let* ((policy (e2e-policy-data context))
           (render (getf policy :render-policy))
           (work (e2e-context-value context :work-directory))
           (rect (e2e-context-value context :text-rectangle))
           (tmux-pin (e2e-program-pin "tmux"))
           (host-pin (e2e-program-pin "xterm"))
           (exe (namestring (truename (format nil "/proc/~D/exe" (e2e-context-value context :pid)))))
           (server (e2e-display-helper-pin "Xvfb"))
           (render-library (e2e-mapped-render-library context "libXft.so"))
           (renderer (format nil "X11 Xft; mapped ~A; sha256 ~A"
                             (getf render-library :file) (getf render-library :sha256)))
           (driver (subseq (getf render-library :file) 0 (position #\/ (getf render-library :file) :start 11)))
           (palette (e2e-context-value context :observed-palette))
           (lock (e2e-display-flake-lock))
           (environment (e2e-portable-policy-data
                         (list :schema 1 :terminal :tmux
                               :version (getf tmux-pin :package)
                               :package-store (getf tmux-pin :store)
                               :nixpkgs (gethash "rev" (gethash "locked" (gethash "nixpkgs" (gethash "nodes" lock))))
                               :adapter-rev (getf policy :adapter-rev)
                               :semantic-config-sha256 (semantic-config-fingerprint policy)
                               :display :xvfb :display-version (getf server :package)
                               :renderer renderer :driver-store driver
                               :font-files fonts :font-size 12 :dpi 96 :scale 1 :palette palette
                               :locale "C.UTF-8" :keyboard-layout "us"
                               :render-profile :m3-static
                               :cell-size (list (getf rect :cell-width) (getf rect :cell-height))
                               :geometry '(24 80)
                               :crop (list (getf rect :x) (getf rect :y) (getf rect :width) (getf rect :height)))))
           (raw-launch (merge-pathnames "raw-launch.lisp" work)))
      (unless (and (equal tmux-pin (getf render :terminal-package))
                   (equal host-pin (getf render :host-package))
                   (e2e-tmux-host-executable-p host-pin exe))
        (control-fail "Observed tmux or xterm host binary disagrees with pre-render policy"))
      (unless (and (equal fonts (getf policy :font-files))
                   (equal palette (getf policy :palette)))
        (control-fail "Observed fonts or palette disagree with pre-render policy"))
      (unless (environment-p environment)
        (control-fail "Observed tmux environment is incomplete"))
      (write-data-forms (list (e2e-context-value context :launch-prefix)) raw-launch :if-exists :error)
      (write-data-forms (list (list :terminal tmux-pin :host-terminal host-pin
                                    :tmux-conf (getf render :tmux-conf)
                                    :display server :sources (getf render :sources)
                                    :font-paths font-paths :renderer-probe renderer
                                    :driver driver :process-executable exe))
                        (merge-pathnames "observations.lisp" work) :if-exists :error)
      (write-data-forms (list (canonical-semantic-config policy))
                        (merge-pathnames "semantic-config.lisp" work) :if-exists :error)
      (values environment (canonical-semantic-config policy)
              (loop for file in (cons raw-launch (getf (e2e-context-value context :launch-spec) :config-files))
                    collect (list (file-namestring file) (media-sha256 file)))))))
