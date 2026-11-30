(in-package #:ttest)

(register-e2e-adapter :st :geometry-policy :cpr-and-winsize :session-class 'iofile-print-session)

(defmethod e2e-launch-spec ((adapter (eql :st)) subject context runner-argv)
  (declare (ignore subject))
  (let ((spec (e2e-x11-spec adapter context
                           (append (list "st" "-c" (e2e-x11-safe-name (e2e-context-value context :window-class))
                                         "-T" (e2e-context-value context :window-class) "-g" (e2e-x11-policy-geometry context)
                                         "-f" (format nil "DejaVu Sans Mono:size=~D:dpi=~D~A"
                                                      (e2e-policy-value context :font-size 12) (e2e-policy-value context :dpi 96) (e2e-glyph-xft-suffix context))
                                         "-o" (namestring (e2e-make-printer-sink context)) "-e") runner-argv)
                           :inset 2)))
    (setf (getf (e2e-context-value context :x11-render-settings) :palette) :package-default
          (getf (e2e-context-value context :x11-render-settings) :foreground) :package-default
          (getf (e2e-context-value context :x11-render-settings) :background) :package-default)
    spec))

(defmethod e2e-discover-window ((adapter (eql :st)) context) (e2e-x11-discover context))
(defmethod e2e-text-rectangle ((adapter (eql :st)) context probe) (e2e-x11-text-rectangle context probe))
(defmethod e2e-action ((adapter (eql :st)) context action)
  (if (member (getf action :kind) '(:printer-mark :printer-read))
      (e2e-printer-action adapter context action)
      (e2e-x11-action adapter context action)))
(defmethod e2e-capture ((adapter (eql :st)) context request) (e2e-x11-capture context request))
