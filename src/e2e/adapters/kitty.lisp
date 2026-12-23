(in-package #:ttest)

(register-e2e-adapter :kitty)

(defmethod e2e-build-route-policy :before ((display (eql :x11)) (adapter (eql :kitty)) subject context job)
  (declare (ignore subject))
  (setf (e2e-context-value context :native-readback)
        (or (e2e-context-value context :native-text)
            (link-readback-standard-p (getf (getf job :options) :standard)))))

(defmethod e2e-launch-spec ((adapter (eql :kitty)) subject context runner-argv)
  (declare (ignore subject))
  (let* ((observer (e2e-context-value context :native-readback))
         (file (e2e-x11-config-file context "kitty.conf"
                (with-output-to-string (out)
                  (let ((child (e2e-shortcut-child-command context)))
                    (when child
                      (if (eq :f2 (e2e-context-value context :isolated-shortcut))
                          (format out "editor ~{~A~^ ~} --editor kitty~%" child)
                          (format out "shell ~{~A~^ ~}~%" child))))
                  (format out "font_family DejaVu Sans Mono~%bold_font DejaVu Sans Mono Bold~%italic_font DejaVu Sans Mono Oblique~%bold_italic_font DejaVu Sans Mono Bold Oblique~%font_size ~D~%disable_ligatures always~%cursor_blink_interval 0~%initial_window_width ~Dc~%initial_window_height ~Dc~%remember_window_size no~%window_padding_width 0~%window_border_width 0~%linux_display_server x11~%enable_audio_bell no~%shell_integration disabled~%allow_remote_control ~A~%~:[~;listen_on unix:${XDG_RUNTIME_DIR}/osc8-{kitty_pid}.sock~%~]background #~A~%foreground #~A~%"
                          (e2e-policy-value context :font-size 12)
                          (second (e2e-policy-value context :geometry '(24 80)))
                          (first (e2e-policy-value context :geometry '(24 80)))
                          (if observer "socket-only" "no") observer
                          (e2e-policy-value context :background "000000")
                          (e2e-policy-value context :foreground "ffffff"))
                  (loop for color in (e2e-policy-value context :palette *e2e-x11-palette*) for n from 0 do (format out "color~D #~A~%" n color))))))
    (when (and (link-observer-argv-p runner-argv) (not observer))
      (control-fail "Native readback case launched under a policy without remote control"))
    (e2e-native-dump-spec
     (e2e-x11-spec adapter context
                  (append (list "kitty" "--config" (namestring file) "--class"
                                (e2e-x11-safe-name (e2e-context-value context :window-class))
                                "--name" (e2e-context-value context :window-class)) runner-argv)
                  :files (list file) :spare 1 :paste :shift-insert) context runner-argv observer)))

(defmethod e2e-discover-window ((adapter (eql :kitty)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :kitty)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-shortcut-restore ((adapter (eql :kitty)) action)
  ;; Default kitty_mod shortcuts in kitty.conf. A second window or an
  ;; interactive kitten takes input away from the selected test child.
  (when (e2e-x11-shortcut-p action '(:control :shift))
    (case (getf action :key)
      ((:minus :equal) '(:kind :press :key :backspace :mods (:control :shift) :event :tap))
      ((:enter :escape :t :n :f2) (values nil "Kitty binds this shortcut to launching a new window, tab or editor"))
      (:w (values nil "Kitty binds this shortcut to closing the measured window")))))

(defun e2e-kitty-reset-case-p (case)
  ;; Ctrl+Shift+Delete resets this terminal in place. The original
  ;; child can still measure its input. Never reuse the instance.
  (loop for (key mods locks event) in (case-key-stimuli case)
        thereis (kitty-reset-action-p (list :kind :press :key key :mods mods :locks locks :event (or event :tap)))))

(defmethod e2e-action ((adapter (eql :kitty)) context action)
  (e2e-x11-shortcut-action adapter context action))
(defmethod e2e-capture ((adapter (eql :kitty)) context request) (e2e-x11-capture context request))
