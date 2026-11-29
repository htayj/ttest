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
                  :files (list file) :paste :shift-insert) context runner-argv)))

(defmethod e2e-discover-window ((adapter (eql :wezterm)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :wezterm)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-action ((adapter (eql :wezterm)) context action) (e2e-x11-action adapter context action))
(defmethod e2e-capture ((adapter (eql :wezterm)) context request) (e2e-x11-capture context request))
