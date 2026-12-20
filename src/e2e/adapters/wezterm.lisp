(in-package #:ttest)

(register-e2e-adapter :wezterm)

(defmethod e2e-launch-spec ((adapter (eql :wezterm)) subject context runner-argv)
  (let ((file (e2e-x11-config-file context "wezterm.lua"
                (with-output-to-string (out)
                  (format out "local w = require 'wezterm'~%return {font=w.font('DejaVu Sans Mono'),font_size=~D,dpi=~D,~%harfbuzz_features={'calt=0','liga=0','clig=0'},default_cursor_style='SteadyBlock',cursor_blink_rate=0,~%initial_cols=~D,initial_rows=~D,window_padding={left=0,right=0,top=0,bottom=0},~%enable_tab_bar=false,window_decorations='NONE',enable_wayland=false,front_end='OpenGL',check_for_updates=false,~%~:[~;enable_kitty_keyboard=true,~%~]colors={foreground='#~A',background='#~A',ansi={"
                          (e2e-policy-value context :font-size 12)
                          (e2e-policy-value context :dpi 96)
                          (second (e2e-policy-value context :geometry '(24 80)))
                          (first (e2e-policy-value context :geometry '(24 80)))
                          (getf (wezterm-config-options subject) :enable-kitty-keyboard)
                          (e2e-policy-value context :foreground "ffffff")
                          (e2e-policy-value context :background "000000"))
                  (loop for color in (subseq (e2e-policy-value context :palette *e2e-x11-palette*) 0 8) for n from 0 do
                    (format out "~A'#~A'" (if (zerop n) "" ",") color))
                  (write-string "},brights={" out)
                  (loop for color in (subseq (e2e-policy-value context :palette *e2e-x11-palette*) 8) for n from 0 do
                    (format out "~A'#~A'" (if (zerop n) "" ",") color))
                  (write-string "}}" out)
                  (when (e2e-glyph-profile-p context)
                    (write-string ",freetype_load_target='Mono'" out))
                  (format out "}~%")))))
    (e2e-native-dump-spec
     (e2e-x11-spec adapter context
                  (append (list "wezterm" "--config-file" (namestring file) "start" "--always-new-process"
                                "--class" (e2e-x11-safe-name (e2e-context-value context :window-class))) runner-argv)
                  :files (list file) :paste :shift-insert) context runner-argv
     (or (e2e-context-value context :native-text) (link-observer-argv-p runner-argv)))))

(defmethod e2e-discover-window ((adapter (eql :wezterm)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :wezterm)) context probe) (e2e-x11-text-rectangle context probe))
(defun wezterm-zoom-key-p (action)
  (and (member (getf action :key) '(:minus :equal))
       (or (e2e-x11-shortcut-p action '(:control))
           (e2e-x11-shortcut-p action '(:control :shift)))))

(defun wezterm-shortcut-restore (action)
  (cond ((wezterm-zoom-key-p action)
         '(:kind :press :key :digit-0 :mods (:control) :event :tap))
        ((e2e-x11-shortcut-p action '(:control :shift))
         (case (getf action :key)
           ((:n :t) (values nil "WezTerm binds this shortcut to launching another terminal child"))
           (:m (values nil "WezTerm binds this shortcut to hiding the measured window"))
           ;; Search, debug overlay, palette, character selector, close
           ;; confirmation, copy mode and Quick Select take local focus.
           ((:f :l :p :u :w :x :space) '(:kind :press :key :escape :mods nil :event :tap))))))

(defun wezterm-check-font-reset (context)
  (let* ((origin (cdr (e2e-context-value context :x11-font-change)))
         (deadline (deadline-after 2)))
    (loop do (e2e-xgeometry-boundary context nil)
             (when (and (equal origin (e2e-context-value context :text-rectangle))
                        (equal origin (getf (e2e-x11-measure-geometry :wezterm context) :rectangle)))
               (return))
             (unless (plusp (seconds-until deadline)) (control-fail "WezTerm did not restore the font size"))
             (sleep 0.02))
    (setf (e2e-context-value context :x11-font-change) nil)))

(defmethod e2e-action ((adapter (eql :wezterm)) context action)
  ;; WezTerm resizes the X window when its font changes. Drain the
  ;; observer before the key and check the exact starting rectangle
  ;; again after Ctrl+0. Ordinary resizes still need a geometry token.
  (when (and (wezterm-zoom-key-p action) (not (e2e-context-value context :x11-font-change)))
    (when (e2e-context-value context :geometry-token)
      (control-fail "Font shortcut during a geometry transition"))
    (e2e-xgeometry-boundary context nil)
    (setf (e2e-context-value context :x11-font-change)
          (cons (if (eq :minus (getf action :key)) -1 1)
                (e2e-context-value context :text-rectangle))))
  (prog1 (e2e-x11-shortcut-action adapter context action #'wezterm-shortcut-restore)
    (when (and (eq :finish-case (getf action :kind)) (e2e-context-value context :x11-font-change))
      (wezterm-check-font-reset context))))
(defmethod e2e-capture ((adapter (eql :wezterm)) context request) (e2e-x11-capture context request))
