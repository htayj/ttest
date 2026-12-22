(in-package #:ttest)

(register-e2e-adapter :alacritty)

(defmethod e2e-launch-spec ((adapter (eql :alacritty)) subject context runner-argv)
  (declare (ignore subject))
  (let ((file (e2e-x11-config-file context "alacritty.toml"
                (with-output-to-string (out)
                  (format out "[general]~%ipc_socket = false~%[window]~%dimensions = { columns = ~D, lines = ~D }~%padding = { x = 0, y = 0 }~%dynamic_padding = false~%decorations = \"None\"~%[font]~%size = ~D~%normal = { family = \"DejaVu Sans Mono\", style = \"Book\" }~%bold = { family = \"DejaVu Sans Mono\", style = \"Bold\" }~%italic = { family = \"DejaVu Sans Mono\", style = \"Oblique\" }~%bold_italic = { family = \"DejaVu Sans Mono\", style = \"Bold Oblique\" }~%[cursor.style]~%blinking = \"Never\"~%[scrolling]~%history = 0~%[colors.primary]~%background = '#~A'~%foreground = '#~A'~%"
                          (second (e2e-policy-value context :geometry '(24 80)))
                          (first (e2e-policy-value context :geometry '(24 80)))
                          (e2e-policy-value context :font-size 12)
                          (e2e-policy-value context :background "000000")
                          (e2e-policy-value context :foreground "ffffff"))
                  (loop for section in '("normal" "bright") for offset in '(0 8) do
                    (format out "[colors.~A]~%" section)
                    (loop for name in '("black" "red" "green" "yellow" "blue" "magenta" "cyan" "white")
                          for color in (subseq (e2e-policy-value context :palette *e2e-x11-palette*) offset (+ offset 8)) do
                            (format out "~A = '#~A'~%" name color)))))))
    (let* ((grid (e2e-context-value context :reference-grid))
           (spec (e2e-x11-spec adapter context
                               (append (list "alacritty" "--config-file" (namestring file) "--class"
                                             (e2e-x11-safe-name (e2e-context-value context :window-class))
                                             "--title" (e2e-context-value context :window-class))
                                       (when grid '("--ref-test")) '("-e") runner-argv)
                               :files (list file) :paste :shift-insert)))
      ;; Alacritty looks for its own entry before choosing TERM. An
      ;; isolated display can lack the host's terminfo search path and
      ;; silently fall back to xterm-256color. Let the terminal choose,
      ;; then check the actual child's TERM and entry as usual.
      (when (e2e-context-value context :x11-case-stimuli)
        (let ((root (e2e-package-terminfo "TTEST_TERMINFO_ALACRITTY")))
          (setf (getf spec :env)
                (append (getf spec :env) (list (cons "TERMINFO" root) (cons "TERMINFO_DIRS" root))))))
      (when grid
        (let ((root (e2e-context-value context :work-directory)))
          (dolist (name '("alacritty.recording" "grid.json" "size.json" "config.json"))
            (when (probe-file (merge-pathnames name root)) (control-fail "Stale Alacritty export")))
          (setf (getf spec :working-directory) root)))
      spec)))

(defmethod e2e-discover-window ((adapter (eql :alacritty)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :alacritty)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-shortcut-restore ((adapter (eql :alacritty)) action)
  ;; Alacritty 0.17 alacritty-bindings(5). These shortcuts change the
  ;; dimensions reported by CPR without resizing the X11 window.
  (let ((key (getf action :key)))
    (cond ((and (member key '(:b :f)) (e2e-x11-shortcut-p action '(:control :shift)))
           '(:kind :press :key :escape :mods nil :event :tap))
          ((and (member key '(:minus :equal :kp-add :kp-subtract))
                (e2e-x11-shortcut-p action '(:control)))
           '(:kind :press :key :digit-0 :mods (:control) :event :tap)))))

(defmethod e2e-action ((adapter (eql :alacritty)) context action)
  (e2e-x11-shortcut-action adapter context action))
(defmethod e2e-capture ((adapter (eql :alacritty)) context request) (e2e-x11-capture context request))
