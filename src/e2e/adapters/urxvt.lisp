(in-package #:ttest)

(register-e2e-adapter :urxvt)

(defmethod e2e-launch-spec ((adapter (eql :urxvt)) subject context runner-argv)
  (declare (ignore subject))
  (e2e-x11-spec adapter context
                (append (list "urxvt" "-name" (e2e-x11-safe-name (e2e-context-value context :window-class))
                              "-title" (e2e-context-value context :window-class) "-pe" "" "-geometry" "80x24"
                              "-fn" "xft:DejaVu Sans Mono:style=Book:size=12:dpi=96"
                              "-fb" "xft:DejaVu Sans Mono:style=Bold:size=12:dpi=96"
                              "-fi" "xft:DejaVu Sans Mono:style=Oblique:size=12:dpi=96"
                              "-fbi" "xft:DejaVu Sans Mono:style=Bold Oblique:size=12:dpi=96"
                              "-internalBorder" "0" "-externalBorder" "0" "-perl-ext-common" "" "-perl-ext" ""
                              "-background" "#000000" "-foreground" "#ffffff" "+sb" "+bc")
                        (loop for color in *e2e-x11-palette* for n from 0 append
                          (list (format nil "-color~D" n) (concatenate 'string "#" color)))
                        '("-e") runner-argv)))

(defmethod e2e-discover-window ((adapter (eql :urxvt)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :urxvt)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-action ((adapter (eql :urxvt)) context action) (e2e-x11-action adapter context action))
(defmethod e2e-capture ((adapter (eql :urxvt)) context request) (e2e-x11-capture context request))
