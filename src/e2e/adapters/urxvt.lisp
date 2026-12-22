(in-package #:ttest)

(register-e2e-adapter :urxvt :session-class 'pipe-print-session)

(defun e2e-urxvt-color (color)
  (format nil "#~{~A~}" (loop for start from 0 below 6 by 2 for pair = (subseq color start (+ start 2))
                             append (list pair pair))))

(defmethod e2e-launch-spec ((adapter (eql :urxvt)) subject context runner-argv)
  (declare (ignore subject))
  (e2e-make-printer-sink context)
  (let ((reader (when (e2e-context-value context :native-text)
                  (e2e-x11-config-file
                   context "ttest-attributes"
                   (uiop:read-file-string (merge-pathnames "src/e2e/adapters/urxvt-attributes.pl" (system-root)))))))
    (e2e-x11-spec adapter context
                (append (list "urxvt" "-name" (e2e-x11-safe-name (e2e-context-value context :window-class))
                              "-title" (e2e-context-value context :window-class) "-pe" "" "-geometry" (e2e-x11-policy-geometry context)
                              "-fn" (format nil "xft:DejaVu Sans Mono:style=Book:size=~D:dpi=~D~A"
                                            (e2e-policy-value context :font-size 12) (e2e-policy-value context :dpi 96) (e2e-glyph-xft-suffix context))
                              "-fb" (format nil "xft:DejaVu Sans Mono:style=Bold:size=~D:dpi=~D~A"
                                            (e2e-policy-value context :font-size 12) (e2e-policy-value context :dpi 96) (e2e-glyph-xft-suffix context))
                              "-fi" (format nil "xft:DejaVu Sans Mono:style=Oblique:size=~D:dpi=~D~A"
                                            (e2e-policy-value context :font-size 12) (e2e-policy-value context :dpi 96) (e2e-glyph-xft-suffix context))
                              "-fbi" (format nil "xft:DejaVu Sans Mono:style=Bold Oblique:size=~D:dpi=~D~A"
                                            (e2e-policy-value context :font-size 12) (e2e-policy-value context :dpi 96) (e2e-glyph-xft-suffix context))
                              "-internalBorder" "0" "-externalBorder" "0" "-perl-ext-common" "")
                        (if reader
                            (list "-perl-lib" (namestring (e2e-context-value context :config-directory))
                                  "-perl-ext" (file-namestring reader))
                            '("-perl-ext" ""))
                        (list "-xrm" (e2e-printer-command-resource :urxvt context)
                              "-background" (e2e-urxvt-color (e2e-policy-value context :background "000000"))
                              "-foreground" (e2e-urxvt-color (e2e-policy-value context :foreground "ffffff")) "+sb" "+bc")
                        (loop for color in (e2e-policy-value context :palette *e2e-x11-palette*) for n from 0 append
                          (list (format nil "-color~D" n) (e2e-urxvt-color color)))
                        '("-e") runner-argv)
                    :files (when reader (list reader)))))

(defmethod e2e-discover-window ((adapter (eql :urxvt)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :urxvt)) context probe)
  ;; rxvt_term::window_calc keeps the VT window at a whole number of
  ;; cells even when the outer window grows to the full display height.
  (let* ((rect (e2e-x11-text-rectangle context probe))
         (child (e2e-x11-text-child context (getf rect :width) (getf rect :height))))
    (setf (e2e-context-value context :x11-text-child) (getf child :id))
    rect))
(defmethod e2e-action ((adapter (eql :urxvt)) context action)
  (if (member (getf action :kind) '(:printer-mark :printer-read))
      (e2e-printer-action adapter context action)
      (e2e-x11-action adapter context action)))
(defmethod e2e-capture ((adapter (eql :urxvt)) context request) (e2e-x11-capture context request))
