(in-package #:ttest)

(register-e2e-adapter :rio)

(defparameter *rio-e2e-colour-names*
  '("black" "red" "green" "yellow" "blue" "magenta" "cyan" "white"))

(defun rio-e2e-config (context)
  (destructuring-bind (rows cols) (e2e-policy-value context :geometry '(24 80))
    (let ((palette (e2e-policy-value context :palette *e2e-x11-palette*)))
      (with-output-to-string (out)
        (format out "confirm-before-quit = false~%shell-integration = false~%enable-scroll-bar = false~%")
        (format out "scrollback-history-limit = 0~%margin = [0]~%")
        (when (eq :comma (e2e-context-value context :isolated-shortcut))
          (let ((child (e2e-shortcut-child-command context)))
            (format out "[editor]~%program = ~S~%args = [~{~S~^, ~}]~%"
                    (first child) (append (rest child) '("--editor" "rio")))))
        (format out "[window]~%columns = ~D~%rows = ~D~%mode = \"Windowed\"~%decorations = \"Disabled\"~%" cols rows)
        (format out "[navigation]~%mode = \"Plain\"~%[renderer]~%backend = \"Vulkan\"~%[bell]~%audio = false~%")
        (format out "[panel]~%margin = [0]~%padding = [0]~%border-width = 0~%")
        (format out "[cursor]~%shape = \"block\"~%blinking = false~%")
        (when (e2e-context-value context :copy-hyperlink)
          ;; No regular expression and no URL launcher. The label selects
          ;; the URI that Rio obtained from the stored OSC 8 span.
          (format out "[hints]~%alphabet = \"abcdefg\"~%[[hints.rules]]~%")
          (format out "action = \"Copy\"~%hyperlinks = true~%post-processing = false~%persist = false~%")
          (format out "binding = { key = \"F8\" }~%"))
        (format out "[fonts]~%size = ~D~%family = \"DejaVu Sans Mono\"~%" (e2e-policy-value context :font-size 12))
        (format out "[colors]~%background = '#~A'~%foreground = '#~A'~%"
                (e2e-policy-value context :background "000000") (e2e-policy-value context :foreground "ffffff"))
        (loop for name in *rio-e2e-colour-names* for color in (subseq palette 0 8)
              do (format out "~A = '#~A'~%" name color))
        (loop for name in *rio-e2e-colour-names* for color in (subseq palette 8 16)
              do (format out "light-~A = '#~A'~%" name color))))))

(defun rio-e2e-environment (context)
  (let ((terminfo (e2e-package-terminfo "TTEST_TERMINFO_RIO")))
    (append (e2e-confined-environment context)
            (list (cons "RIO_CONFIG_HOME" (namestring (merge-pathnames "rio/" (e2e-context-value context :config-directory))))
                  (cons "TERMINFO" terminfo) (cons "TERMINFO_DIRS" terminfo)
                  (cons "VK_ICD_FILENAMES" "/run/opengl-driver/share/vulkan/icd.d/lvp_icd.x86_64.json")))))

(defmethod e2e-launch-spec ((adapter (eql :rio)) subject context runner-argv)
  (declare (ignore subject))
  (let* ((file (e2e-x11-config-file context "rio/config.toml" (rio-e2e-config context)))
         (spec (e2e-x11-spec adapter context
                             (append (list "rio" "--app-id" (e2e-x11-safe-name (e2e-context-value context :window-class)) "-e")
                                     runner-argv)
                             :files (list file) :top 2 :paste :shift-insert)))
    (setf (getf spec :env) (rio-e2e-environment context)
          (getf spec :working-directory) (e2e-context-value context :work-directory))
    spec))

(defun rio-e2e-integral-p (context geometry)
  (handler-case (progn (e2e-x11-rectangle context (third geometry) (fourth geometry)) t)
    (protocol-error () nil)))

(defun rio-e2e-await-geometry (context id predicate description)
  (let ((deadline (deadline-after 5)) (last nil) (stable 0))
    (loop
      (let ((geometry (e2e-x11-window-geometry context id)))
        (setf stable (if (equal geometry last) (1+ stable) 0) last geometry)
        (when (and (>= stable 10) (funcall predicate geometry)) (return geometry)))
      (unless (plusp (seconds-until deadline)) (control-fail "Rio window did not settle: ~A" description))
      (sleep 0.01))))

(defun rio-e2e-park-window (context id)
  (let ((settled (rio-e2e-await-geometry context id (lambda (g) (rio-e2e-integral-p context g)) "configured size")))
    (e2e-x11-command (list "xdotool" "windowmove" id "0" "0"))
    (rio-e2e-await-geometry context id
                            (lambda (g) (and (eql 0 (first g)) (eql 0 (second g)) (equal (cddr g) (cddr settled))))
                            "display origin")))

(defmethod e2e-discover-window ((adapter (eql :rio)) context)
  (rio-e2e-park-window context (getf (e2e-x11-discover context :observe-events nil) :id))
  (prog1 (e2e-x11-discover context) (e2e-check-confined-terminal context)))
(defmethod e2e-text-rectangle ((adapter (eql :rio)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-shortcut-restore ((adapter (eql :rio)) action)
  ;; Rio 0.5.28 Linux default bindings (frontends/rioterm/src/bindings).
  (let ((key (getf action :key)))
    (cond ((and (member key '(:minus :equal)) (e2e-x11-shortcut-p action '(:control)))
           '(:kind :press :key :digit-0 :mods (:control) :event :tap))
          ((e2e-x11-shortcut-p action '(:control :shift))
           (case key
             ((:d :r) (values nil "Rio binds this shortcut to splitting the measured pane"))
             (:comma (values nil "Rio binds this shortcut to opening the configuration editor")))))))

(defmethod e2e-action ((adapter (eql :rio)) context action)
  (if (eq :link-hint (getf action :kind))
      (e2e-x11-link-key adapter context (getf action :key))
      (e2e-x11-shortcut-action adapter context action)))
(defmethod e2e-capture ((adapter (eql :rio)) context request) (e2e-x11-capture context request))
