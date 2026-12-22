(in-package #:ttest)

(register-e2e-adapter :contour)

(defmethod e2e-x11-selection-keys ((adapter (eql :contour)))
  (values '(:control-left) '(:control)))

(defparameter *contour-e2e-colour-names*
  '("black" "red" "green" "yellow" "blue" "magenta" "cyan" "white"))

(defun contour-e2e-config (context)
  (destructuring-bind (rows cols) (e2e-policy-value context :geometry '(24 80))
    (let ((palette (e2e-policy-value context :palette *e2e-x11-palette*)))
      (with-output-to-string (out)
        (format out "platform_plugin: xcb~%renderer:~%    backend: OpenGL~%early_exit_threshold: 0~%")
        (format out "spawn_new_process: false~%live_config: false~%gui_config_locked: true~%")
        (format out "remember_window_position: false~%snap_to_rows: false~%tab_bar_visibility: Never~%")
        (format out "folding:~%    show_markers: false~%gutter:~%    exit_status: false~%    user_marks: false~%")
        (when (e2e-context-value context :copy-hyperlink)
          ;; A custom table replaces the default mouse bindings too.
          ;; Preserve primary paste for the standard preflight challenge.
          (format out "input_mapping:~%    - { mods: [], key: F8, action: CopyHyperlink }~%")
          (format out "    - { mods: [], mouse: Middle, action: PasteSelection }~%"))
        (format out "default_profile: main~%profiles:~%    main:~%")
        (format out "        show_title_bar: true~%        size_indicator_on_resize: false~%")
        (format out "        bell:~%            sound: \"off\"~%            alert: false~%")
        (format out "        terminal_size:~%            columns: ~D~%            lines: ~D~%" cols rows)
        (format out "        margins:~%            horizontal: 1~%            vertical: 1~%")
        (format out "        history:~%            limit: 0~%")
        (format out "        scrollbar:~%            position: Hidden~%")
        (format out "        sticky_header:~%            mode: never~%            show_evicted: false~%")
        (format out "        font:~%            size: ~D~%            regular:~%                family: \"DejaVu Sans Mono\"~%"
                (e2e-policy-value context :font-size 12))
        (format out "        blink_style: classic~%        screen_transition: classic~%")
        (format out "        cursor_motion_animation_duration: 0~%        smooth_scrolling: false~%        momentum_scrolling: false~%")
        (format out "        cursor:~%            shape: block~%            blinking: false~%")
        (format out "        status_line:~%            display: none~%")
        (format out "        colors: ttest~%color_schemes:~%    ttest:~%        default:~%")
        (format out "            background: '#~A'~%            foreground: '#~A'~%"
                (e2e-policy-value context :background "000000") (e2e-policy-value context :foreground "ffffff"))
        (loop for section in '("normal" "bright") for offset in '(0 8) do
          (format out "        ~A:~%" section)
          (loop for name in *contour-e2e-colour-names* for color in (subseq palette offset (+ offset 8))
                do (format out "            ~A: '#~A'~%" name color)))))))

(defun contour-e2e-environment (context)
  (let ((terminfo (e2e-package-terminfo "TTEST_TERMINFO_CONTOUR")))
    (append (e2e-confined-environment context)
            (list (cons "QT_QPA_PLATFORM" "xcb") (cons "TERMINFO" terminfo) (cons "TERMINFO_DIRS" terminfo)))))

(defmethod e2e-launch-spec ((adapter (eql :contour)) subject context runner-argv)
  (declare (ignore subject))
  (let* ((file (e2e-x11-config-file context "contour.yml" (contour-e2e-config context)))
         (spec (e2e-x11-spec adapter context
                             (append (list "contour" "terminal" "config" (namestring file)
                                           "class" (e2e-x11-safe-name (e2e-context-value context :window-class)))
                                     runner-argv)
                             :files (list file) :inset 1 :paste :middle)))
    (setf (getf spec :env) (contour-e2e-environment context)
          (getf spec :working-directory) (e2e-context-value context :work-directory))
    spec))

(defmethod e2e-discover-window ((adapter (eql :contour)) context)
  (prog1 (e2e-x11-discover context) (e2e-check-confined-terminal context)))
(defmethod e2e-text-rectangle ((adapter (eql :contour)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-shortcut-restore ((adapter (eql :contour)) action)
  ;; Contour 0.8.0.9335 defaults from "contour generate config". Opening
  ;; a second pane launches another copy of the same selected-case child,
  ;; violating the one-child transport and receipt identity.
  (let ((key (getf action :key)))
    (cond ((e2e-x11-shortcut-p action '(:control :shift))
           (case key
             (:space '(:kind :press :key :i :mods nil :event :tap))
             (:u '(:kind :press :key :escape :mods nil :event :tap)) ; hint mode
             (:minus '(:kind :press :key :digit-0 :mods (:control) :event :tap))
             ((:q :x) (values nil "Contour binds this shortcut to closing the measured pane or application"))
             ((:e :o :n :t) (values nil "Contour binds this shortcut to launching another terminal child"))))
          ((and (eq key :period) (e2e-x11-shortcut-p action '(:control :alt)))
           '(:kind :press :key :period :mods (:control :alt) :event :tap)))))

(defmethod e2e-action ((adapter (eql :contour)) context action)
  (if (eq :copy-link (getf action :kind))
      ;; TerminalSession::operator()(CopyHyperlink) reads the hovered
      ;; cell and passes F8 through when there is no address.
      (e2e-x11-link-key adapter context :f8 (getf action :row) (getf action :col))
      (e2e-x11-shortcut-action adapter context action)))
(defmethod e2e-capture ((adapter (eql :contour)) context request) (e2e-x11-capture context request))
