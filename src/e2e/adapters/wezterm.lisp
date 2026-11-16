(in-package #:ttest)

(register-e2e-adapter :wezterm)

(defmethod e2e-launch-spec ((adapter (eql :wezterm)) subject context runner-argv)
  (declare (ignore subject))
  (let ((file (e2e-x11-config-file context "wezterm.lua"
                (with-output-to-string (out)
                  (format out "local w = require 'wezterm'~%return {font=w.font('DejaVu Sans Mono'),font_size=12,dpi=96,~%harfbuzz_features={'calt=0','liga=0','clig=0'},default_cursor_style='SteadyBlock',cursor_blink_rate=0,~%initial_cols=80,initial_rows=24,window_padding={left=0,right=0,top=0,bottom=0},~%enable_tab_bar=false,window_decorations='NONE',enable_wayland=false,front_end='OpenGL',check_for_updates=false,~%colors={foreground='#ffffff',background='#000000',ansi={")
                  (loop for color in (subseq *e2e-x11-palette* 0 8) for n from 0 do
                    (format out "~A'#~A'" (if (zerop n) "" ",") color))
                  (write-string "},brights={" out)
                  (loop for color in (subseq *e2e-x11-palette* 8) for n from 0 do
                    (format out "~A'#~A'" (if (zerop n) "" ",") color))
                  (format out "}}}~%")))))
    (e2e-x11-spec adapter context
                  (append (list "wezterm" "--config-file" (namestring file) "start" "--always-new-process"
                                "--class" (e2e-x11-safe-name (e2e-context-value context :window-class))) runner-argv)
                  :files (list file) :paste :shift-insert)))

(defmethod e2e-discover-window ((adapter (eql :wezterm)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :wezterm)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-action ((adapter (eql :wezterm)) context action) (e2e-x11-action adapter context action))
(defmethod e2e-capture ((adapter (eql :wezterm)) context request) (e2e-x11-capture context request))
