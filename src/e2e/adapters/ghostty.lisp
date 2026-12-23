(in-package #:ttest)

(register-e2e-adapter :ghostty)

(defmethod e2e-x11-selection-keys ((adapter (eql :ghostty)))
  (values '(:control-left :alt-left) '(:control :shift)))

(defmethod e2e-launch-spec ((adapter (eql :ghostty)) subject context runner-argv)
  (declare (ignore subject))
  (setf (e2e-context-value context :x11-class)
        (format nil "group.ttest.~A" (e2e-x11-safe-name (e2e-context-value context :window-class))))
  (let ((file (e2e-x11-config-file context "ghostty.conf"
                (with-output-to-string (out)
                  (let ((child (e2e-shortcut-child-command context)))
                    ;; Keep the original grid fixed across a real tab open
                    ;; and close. The GTK tab strip otherwise takes a row.
                    (when child
                      (format out "command = direct:~{~A~^ ~}~%window-show-tab-bar = never~%" child)))
                  (format out "font-family = DejaVu Sans Mono~%font-family-bold = DejaVu Sans Mono~%font-family-italic = DejaVu Sans Mono~%font-family-bold-italic = DejaVu Sans Mono~%font-size = ~D~%font-feature = -calt~%font-feature = -liga~%font-feature = -clig~%cursor-style-blink = false~%window-width = ~D~%window-height = ~D~%window-padding-x = 0~%window-padding-y = 0~%window-decoration = false~%shell-integration = none~%keybind = ctrl+shift+i=unbind~%vt-xt-checksum-report = true~%confirm-close-surface = false~%gtk-single-instance = false~%resize-overlay = never~%scrollbar = never~%background = #~A~%foreground = #~A~%class = ~A~%"
                          (e2e-policy-value context :font-size 12)
                          (second (e2e-policy-value context :geometry '(24 80)))
                          (first (e2e-policy-value context :geometry '(24 80)))
                          (e2e-policy-value context :background "000000")
                          (e2e-policy-value context :foreground "ffffff")
                          (e2e-context-value context :x11-class))
                  (loop for color in (e2e-policy-value context :palette *e2e-x11-palette*) for n from 0 do (format out "palette = ~D=#~A~%" n color))))))
    (e2e-x11-spec adapter context
                  (append (list "ghostty" "--config-default-files=false"
                                (format nil "--config-file=~A" file) "-e") runner-argv)
                  :files (list file) :paste :shift-insert)))

(defmethod e2e-discover-window ((adapter (eql :ghostty)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :ghostty)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-shortcut-restore ((adapter (eql :ghostty)) action)
  ;; ghostty +list-keybinds --default, with inspector unbound above.
  (let ((key (getf action :key)))
    (cond ((and (eq key :f4) (e2e-x11-shortcut-p action '(:alt)))
           (values nil "Ghostty binds Alt+F4 to closing the measured window"))
          ((and (member key '(:minus :equal)) (e2e-x11-shortcut-p action '(:control)))
           '(:kind :press :key :digit-0 :mods (:control) :event :tap))
          ((e2e-x11-shortcut-p action '(:control :shift))
           (case key
             ((:e :n :o :t) (values nil "Ghostty binds this shortcut to launching another terminal child"))
             ((:q :w) (values nil "Ghostty binds this shortcut to closing the measured terminal"))
             ;; Dismiss search, the command palette or GTK Unicode input.
             ((:f :p :u) '(:kind :press :key :escape :mods nil :event :tap)))))))

(defmethod e2e-action ((adapter (eql :ghostty)) context action)
  (e2e-x11-shortcut-action adapter context action))
(defmethod e2e-capture ((adapter (eql :ghostty)) context request) (e2e-x11-capture context request))
