(in-package #:ttest)

(defparameter *bitmap-cpu-palette*
  '("000000" "aa0000" "00aa00" "aa5500" "0000aa" "aa00aa" "00aaaa" "aaaaaa"
    "555555" "ff5555" "55ff55" "ffff55" "5555ff" "ff55ff" "55ffff" "ffffff"))

(defparameter *bitmap-cpu-font-sha256* "0d11d8ed0889a412fb6903710804643ad85858cc56905286cedae392a57255ca")

(defvar *bitmap-cpu-locked-outputs* (make-hash-table :test #'equal))

(defun bitmap-cpu-locked-output ()
  (let* ((root (system-root))
         (key (cons (namestring root)
                    (loop for file in '("flake.lock" "flake.nix" "nix/common-term.nix" "nix/common-term-link-dump.lisp" "nix/common-term-launch.sh"
                                        "scripts/check-common-term-pin.sh") collect (media-sha256 (merge-pathnames file root))))))
    (or (gethash key *bitmap-cpu-locked-outputs*)
        (setf (gethash key *bitmap-cpu-locked-outputs*)
              (nix-locked-output-path root "packages.x86_64-linux.common-term.outPath")))))

(defun bitmap-cpu-locked-program-pin ()
  (let* ((store (bitmap-cpu-locked-output))
         (pin (e2e-display-helper-pin "common-term")))
    (unless (and (equal store (getf pin :store)) (equal (format nil "~A/bin/common-term" store) (getf pin :file)))
      (control-fail "PATH does not resolve common-term to the locked flake output ~A" store))
    pin))

(defun bitmap-cpu-package ()
  (let* ((pin (bitmap-cpu-locked-program-pin))
         (root (uiop:ensure-directory-pathname (getf pin :store)))
         (info (com.inuoe.jzon:parse (merge-pathnames "share/common-term/provenance.json" root)))
         (deps (engine-json-field info "runtime" "deps"))
         (font (format nil "~A/share/fonts/terminus/ter-u16n.otb" deps))
         (hash (engine-json-field info "runtime" "fontSha256")))
    (unless (and (e2e-policy-pin-p pin) (not (engine-pin-mismatches info (locked-common-term (system-root))))
                 (every (lambda (path) (equal (engine-json-field info "wrapper" path)
                                               (media-sha256 (merge-pathnames path (system-root)))))
                        '("nix/common-term.nix" "nix/common-term-link-dump.lisp" "nix/common-term-launch.sh"))
                 (equal "core" (engine-json-field info "runtime" "launchArtefact"))
                 (uiop:string-prefix-p "/nix/store/" deps) (equal hash *bitmap-cpu-font-sha256*) (equal hash (media-sha256 font)))
      (control-fail "Bitmap renderer does not match the pinned core package"))
    (values pin font hash)))

(defun bitmap-cpu-policy-template (terminal font-hash sources helpers)
  (let ((revision (canonical-fingerprint sources)))
    (list :schema 1 :terminal :common-term :adapter-rev revision :template-rev revision
          :font-files (list (list "ter-u16n.otb" font-hash)) :font-faces '("Terminus 16 regular bitmap")
          :font-features '(:bitmap t) :font-size 16 :dpi 96 :scale 1 :palette (copy-list *bitmap-cpu-palette*)
          :foreground "aaaaaa" :background "000000" :geometry '(24 80) :locale "C.UTF-8" :keyboard-layout "us"
          :render-profile :m3-static :terminal-flags '(:backend :x11 :renderer :cpu :insets (0 0 0 0) :spare 0)
          :render-policy (list :class :bitmap-cpu :font-family "Terminus" :sources sources :terminal-package terminal
                               :renderer '(:api :cpu-putimage)
                               :display '(:server :xvfb :screen (1920 1200 24) :dpi 96 :tcp nil
                                          :authentication :private-cookie :reset nil :lease :exclusive)
                               :bus '(:scope :private-session :activation nil :address :abstract))
          :input-policy '(:key-selection :core-press-only :paste :shift-insert :repeat nil :layout :us :caps-lock nil :num-lock nil)
          :printer-policy '(:enabled nil) :printer-helper nil :helper-pins helpers)))

(defun bitmap-cpu-expected-policy ()
  (multiple-value-bind (terminal font hash) (bitmap-cpu-package)
    (let* ((sources (loop for path in '("src/e2e/bitmap-cpu.lisp" "src/input.lisp" "src/runner.lisp" "src/e2e/adapter.lisp" "src/e2e/adapters/xterm.lisp"
                                        "src/e2e/adapters/common-term.lisp" "src/link-readback.lisp" "src/cursor-readback.lisp"
                                        "src/e2e/preflight.lisp" "src/e2e/protocol.lisp" "src/e2e/display.lisp"
                                        "src/e2e/harness.lisp" "src/terminal-adapters.lisp" "src/control.lisp" "src/cli.lisp" "src/pixels.lisp" "src/rgb-placement.lisp"
                                        "src/common-term-engine.lisp" "src/native-sgr.lisp" "src/tmux-pane.lisp"
                                        "scripts/e2e-display.sh" "scripts/e2e-bus.sh" "scripts/e2e-child.sh"
                                        "scripts/e2e-supervisor.c" "scripts/e2e-dispatch.py" "scripts/e2e-xevent.c" "scripts/e2e-xgeometry.c"
                                        "scripts/e2e-xinput.c" "src/e2e/x11-input.lisp" "scripts/e2e-xrecord.c"
                                        "scripts/xkb/symbols/ttest" "scripts/xkb/keymap/hyper-meta.xkb"
                                        "scripts/xkb/keymap/extended-keys.xkb"
                                        "scripts/xkb/keymap/second-group.xkb" "scripts/e2e-xres.c" "scripts/capture-animation.sh")
                          collect (list path (media-sha256 (merge-pathnames path (system-root))))))
           (helpers (mapcar #'e2e-display-helper-pin '("Xvfb" "xvfb-run" "xauth" "dbus-daemon" "ttest-e2e-supervisor"
                                                "xdotool" "xclip" "import" "magick" "ttest-e2e-xevent"
                                                "ttest-e2e-xgeometry" "ttest-e2e-xinput" "ttest-e2e-xrecord" "xkbcomp" "setxkbmap"
                                                "ttest-e2e-xres" "xev" "xprop" "xwininfo"
                                                "bash" "python3"))))
      (values (e2e-portable-policy-data (bitmap-cpu-policy-template terminal hash sources helpers)) font))))

(defun bitmap-cpu-evidence-directory (context)
  (merge-pathnames "font-evidence/" (e2e-context-value context :work-directory)))

(defun bitmap-cpu-directory-id (directory)
  (let ((stat (ignore-errors (sb-posix:lstat (string-right-trim "/" (namestring directory))))))
    (when (and stat (sb-posix:s-isdir (sb-posix:stat-mode stat)))
      (list (sb-posix:stat-dev stat) (sb-posix:stat-ino stat)))))

(defun bitmap-cpu-prepare-evidence (context)
  (let ((dir (bitmap-cpu-evidence-directory context)))
    (handler-case (sb-posix:mkdir dir #o700)
      (sb-posix:syscall-error () (control-fail "Cannot create fresh bitmap evidence directory")))
    (setf (e2e-context-value context :font-evidence-id)
          (or (bitmap-cpu-directory-id dir) (control-fail "Missing bitmap evidence directory")))))

(defun bitmap-cpu-instance-policy (context)
  (multiple-value-bind (data font) (bitmap-cpu-expected-policy)
    (when (e2e-context-value context :native-text)
      (setf (getf data :terminal-flags) (append (getf data :terminal-flags)
                                               (list :text-reader :feed-done
                                                     :text-graphics *native-text-graphics*))))
    (values data font)))

(defmethod e2e-build-x11-policy ((adapter (eql :common-term)) subject context)
  (when (or (e2e-context-value context :launch-spec) (e2e-context-value context :render-policy)
            (not (eq :m3-static (e2e-context-value context :render-profile :m3-static))))
    (control-fail "Bitmap/CPU policy must precede static rendering"))
  (let ((data (bitmap-cpu-instance-policy context)))
    (bitmap-cpu-prepare-evidence context)
    (write-data-forms (list (canonical-semantic-config data))
                      (merge-pathnames "render-policy.lisp" (e2e-context-value context :work-directory)) :if-exists :error)
    (setf (e2e-context-value context :render-policy)
          (%make-e2e-render-policy data (semantic-config-fingerprint data)))))

(defmethod e2e-validate-x11-policy ((adapter (eql :common-term)) subject context)
  (multiple-value-bind (expected font) (bitmap-cpu-instance-policy context)
    (unless (and (eq :m3-static (e2e-context-value context :render-profile :m3-static))
                 (equal (canonical-semantic-config expected) (canonical-semantic-config (e2e-policy-data context))))
      (control-fail "Unsupported bitmap/CPU policy"))
    (values expected font)))

(defun bitmap-cpu-proc-fields (pid file)
  (uiop:split-string (uiop:read-file-string (format nil "/proc/~D/~A" pid file) :external-format :latin-1)
                     :separator '(#\Nul)))

(defun bitmap-cpu-check-maps (maps core)
  (unless (some (lambda (line)
                  (equal (list core) (nthcdr 5 (remove "" (uiop:split-string line :separator '(#\Space)) :test #'equal))))
                (uiop:split-string maps :separator '(#\Newline)))
    (control-fail "Bitmap/CPU renderer maps lack the pinned core"))
  (when (some (lambda (library) (search library maps)) '("/libEGL" "/libgbm" "/libGLESv2"))
    (control-fail "Bitmap/CPU renderer maps contain a GPU library")))

(defun bitmap-cpu-check-font-environment (context font env)
  (dolist (pair (list (cons "COMTERM_FONT=" font) (cons "LISPTERM_FONT=" font)
                      (cons "LISPTERM_FONT_EVIDENCE=" (namestring (bitmap-cpu-evidence-directory context)))))
    (unless (equal (list (concatenate 'string (car pair) (cdr pair)))
                   (remove-if-not (lambda (s) (uiop:string-prefix-p (car pair) s)) env))
      (control-fail "Bitmap font environment mismatch: ~A" (car pair)))))

(defun bitmap-cpu-loaded-font (context font expected-hash)
  (let* ((dir (bitmap-cpu-evidence-directory context)) (octets (merge-pathnames "load-1.octets" dir))
         (sexp (merge-pathnames "load-1.sexp" dir)))
    (unless (and (e2e-context-value context :font-evidence-id)
                 (equal (e2e-context-value context :font-evidence-id) (bitmap-cpu-directory-id dir))
                 (equal (sort (directory-entry-names (namestring dir)) #'string<) '("load-1.octets" "load-1.sexp"))
                 (every (lambda (path)
                          (let ((stat (sb-posix:lstat path)))
                            (and (sb-posix:s-isreg (sb-posix:stat-mode stat)) (= 1 (sb-posix:stat-nlink stat)))))
                        (list sexp octets)))
      (control-fail "Missing or duplicate bitmap font evidence"))
    (unless (and (<= (sb-posix:stat-size (sb-posix:stat sexp)) 8192)
                 (= (sb-posix:stat-size (sb-posix:stat octets)) (sb-posix:stat-size (sb-posix:stat font))))
      (control-fail "Loaded bitmap font evidence size mismatch"))
    (let ((record (e2e-read-object sexp)))
      (unless (and (recognized-plist-p record '(:kind :version :sequence :title :configured :path :truename
                                                :length :width :height :ascent))
                   (eq :lispterm-loaded-font (getf record :kind)) (eql 1 (getf record :version))
                   (eql 1 (getf record :sequence)) (equal font (getf record :configured)) (equal font (getf record :path))
                   (equal (namestring (truename font)) (getf record :truename))
                   (equal (e2e-context-value context :window-class) (getf record :title))
                   (eql (sb-posix:stat-size (sb-posix:stat octets)) (getf record :length))
                   (equal '(8 16 12) (mapcar (lambda (k) (getf record k)) '(:width :height :ascent)))
                   (equal expected-hash (media-sha256 octets)))
        (control-fail "Loaded bitmap font evidence mismatch"))
      record)))

(defun bitmap-cpu-flags (context &optional (renderer "cpu"))
  (let ((identity (e2e-context-value context :window-class)))
    (list "--backend" "x11" "--renderer" renderer "--display" (uiop:getenv "DISPLAY") "--rows" "24" "--columns" "80"
          "--title" identity "--class" identity "--")))

(defun bitmap-cpu-check-argv (context args executable core)
  (let ((prefix (append (list executable "--dynamic-space-size" "3000" "--core" core "--no-userinit" "--no-sysinit"
                              "--non-interactive" "--eval" "(common-term:main (uiop:command-line-arguments))"
                              "--end-toplevel-options")
                        (bitmap-cpu-flags context))))
    (unless (and (uiop:string-prefix-p "/nix/store/" executable) (uiop:string-suffix-p executable "/bin/sbcl")
                 (> (length args) (length prefix)) (equal prefix (subseq args 0 (length prefix)))
                 (plusp (length (nth (length prefix) args))))
      (control-fail "Running core or renderer flags disagree with bitmap policy"))))

(defun bitmap-cpu-check-process (context policy font)
  (let* ((pid (e2e-context-value context :pid))
         (store (getf (getf (getf policy :render-policy) :terminal-package) :store))
         (core (concatenate 'string store "/lib/common-term/launcher.core")))
    (bitmap-cpu-check-maps (uiop:read-file-string (format nil "/proc/~D/maps" pid)) core)
    (bitmap-cpu-check-argv context (bitmap-cpu-proc-fields pid "cmdline") (namestring (truename (format nil "/proc/~D/exe" pid))) core)
    (bitmap-cpu-check-font-environment context font (bitmap-cpu-proc-fields pid "environ"))
    (bitmap-cpu-loaded-font context font (second (first (getf policy :font-files))))))

(defun bitmap-cpu-draw-swatches (session)
  (session-send session '(:csi "?25" #\l) '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "" #\H))
  (dotimes (index 16)
    (session-send session (list :csi (write-to-string (+ (if (< index 8) 40 92) index)) #\m) '(:text " ")))
  (session-send session '(:csi "0;7" #\m) '(:text " ") '(:csi "0" #\m) '(:text " "))
  (unless (session-cpr session) (control-fail "Bitmap swatch write did not settle")))

(defun bitmap-cpu-wire-color (session code)
  (let* ((prefix (format nil "~D;rgb:" code))
         (reply (query-first-match session (list :osc (format nil "~D;?" code))
                                   (list :osc :payload (list :prefix prefix))))
         (parts (and reply (uiop:split-string (subseq (control-payload reply) (length prefix)) :separator "/"))))
    (unless (and (= 3 (length parts))
                 (every (lambda (s) (and (<= 1 (length s) 4) (every (lambda (c) (digit-char-p c 16)) s))) parts))
      (control-fail "Missing or invalid OSC ~D colour reply" code))
    (format nil "~(~{~2,'0X~}~)" (loop for s in parts collect
                                    (round (* 255 (parse-integer s :radix 16)) (1- (expt 16 (length s))))))))

(defun bitmap-cpu-wire-palette (session)
  (list :palette (e2e-calibration-palette session) :foreground (bitmap-cpu-wire-color session 10)
        :background (bitmap-cpu-wire-color session 11)))

(defmethod e2e-preflight-palette ((adapter (eql :common-term)) session)
  (let ((wire (bitmap-cpu-wire-palette session)))
    (bitmap-cpu-draw-swatches session)
    (control-json-object "wire_palette" (control-plist-json wire))))

(defun bitmap-cpu-observe-swatches (policy rect image)
  (unless (and (equal '(0 0 640 384 8 16) (loop for key in '(:x :y :width :height :cell-width :cell-height)
                                                 collect (getf rect key)))
               (= 640 (pixel-image-width image)) (= 384 (pixel-image-height image)))
    (control-fail "Bitmap geometry disagrees with 80x24 8x16 cells"))
  (let* ((rgba (pixel-image-rgba image))
         (samples (loop for col below 18 for offset = (* 4 (+ (* 8 640) (* 8 col) 4))
                        unless (= 255 (aref rgba (+ offset 3))) do (control-fail "Nonopaque bitmap swatch")
                        collect (octets-hex (subseq rgba offset (+ 3 offset))))))
    (unless (equal samples (append (getf policy :palette) (list (getf policy :foreground) (getf policy :background))))
      (control-fail "Bitmap raster swatches disagree with policy: ~S" samples))
    (list :palette (subseq samples 0 16) :foreground (nth 16 samples) :background (nth 17 samples))))

(defmethod e2e-preflight-observe-palette ((adapter (eql :common-term)) context data)
  (control-json-keys data '("wire_palette") nil)
  (let* ((payload (gethash "wire_palette" data))
         (wire (list :palette (coerce (gethash "palette" payload) 'list) :foreground (gethash "foreground" payload)
                     :background (gethash "background" payload)))
         (receipt (e2e-x11-capture context (list :name "swatches" :settle :stable
                                                :geometry-epoch (e2e-context-value context :geometry-epoch)))))
    (setf (e2e-context-value context :wire-palette) (copy-tree wire)
          (e2e-context-value context :swatch-receipt) receipt)))

(defun bitmap-cpu-swatch-image (context)
  (let* ((receipt (e2e-context-value context :swatch-receipt)) (relative "captures/swatches.png")
         (path (e2e-owned-file (e2e-context-value context :work-directory) relative))
         (hashes (e2e-context-value context :created-media-hashes)))
    (unless (and (equal relative (getf receipt :path)) hashes
                 (equal (getf receipt :geometry-epoch) (e2e-context-value context :geometry-epoch 0))
                 (equal (getf receipt :sha256) (gethash relative hashes))
                 (equal (getf receipt :sha256) (media-sha256 path)))
      (control-fail "Bitmap swatch capture is missing, stale or changed"))
    (let ((image (load-pixel-image path)))
      (unless (equal (getf receipt :rgba-sha256) (sha256-octets (pixel-image-rgba image)))
        (control-fail "Bitmap swatch pixels disagree with native capture"))
      image)))

(defmethod e2e-observed-environment ((adapter (eql :common-term)) context)
  (multiple-value-bind (policy font) (e2e-validate-x11-policy adapter nil context)
    (let* ((loaded (bitmap-cpu-check-process context policy font))
           (work (e2e-context-value context :work-directory))
           (rect (e2e-context-value context :text-rectangle))
           (raster (bitmap-cpu-observe-swatches policy rect (bitmap-cpu-swatch-image context)))
           (wire (e2e-context-value context :wire-palette))
           (terminal (getf (getf policy :render-policy) :terminal-package))
           (server (e2e-display-helper-pin "Xvfb"))
           (lock (e2e-display-flake-lock))
           (raw (merge-pathnames "raw-launch.lisp" work))
           (environment (e2e-portable-policy-data
                         (list :schema 1 :terminal :common-term :version (getf terminal :package)
                               :package-store (getf terminal :store) :nixpkgs (engine-json-field lock "nodes" "nixpkgs" "locked" "rev")
                               :adapter-rev (getf policy :adapter-rev) :semantic-config-sha256 (semantic-config-fingerprint policy)
                               :display :xvfb :display-version (getf server :package) :renderer "X11 CPU PutImage"
                               :driver-store (getf terminal :store) :font-files (getf policy :font-files) :font-size 16
                               :dpi 96 :scale 1 :palette (getf raster :palette) :wire-palette wire
                               :locale "C.UTF-8" :keyboard-layout "us" :render-profile :m3-static :cell-size '(8 16)
                               :geometry '(24 80) :crop '(0 0 640 384)))))
      (unless (environment-p environment) (control-fail "Incomplete bitmap environment"))
      (write-data-forms (list (e2e-context-value context :launch-prefix)) raw :if-exists :error)
      (write-data-forms (list (list :loaded-font loaded :raster raster :wire-palette wire :swatch-capture (e2e-context-value context :swatch-receipt)))
                        (merge-pathnames "observations.lisp" work) :if-exists :error)
      (write-data-forms (list (canonical-semantic-config policy)) (merge-pathnames "semantic-config.lisp" work) :if-exists :error)
      (values environment (canonical-semantic-config policy) (list (list (file-namestring raw) (media-sha256 raw)))))))
