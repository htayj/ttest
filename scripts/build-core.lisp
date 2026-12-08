(require :asdf)
(asdf:load-asd (truename "ttest.asd"))
(asdf:load-system "ttest/e2e")

(in-package #:ttest)

(defun core-source-hash (root)
  (e2e-data-hash
   (loop for relative in (append '("ttest.asd" "flake.lock" "flake.nix" "bin/ttest" "scripts/build-core.lisp")
                                 (mapcar (lambda (path) (enough-namestring path root))
                                         (sorted-files root "src/**/*.lisp")))
         collect (list relative (e2e-sha256-file (merge-pathnames relative root))))))

(defun core-unicode-relative-root ()
  (format nil "third_party/unicode/~A/" +unicode-width-version+))

(defun core-unicode-source-hash (root)
  (let ((ucd (core-unicode-relative-root)))
    (e2e-data-hash
     (loop for relative in (cons (concatenate 'string ucd "manifest.lisp")
                                 (mapcar (lambda (path) (enough-namestring path root))
                                         (sorted-files root (concatenate 'string ucd "**/*.txt"))))
           collect (list relative (e2e-sha256-file (merge-pathnames relative root)))))))

(defparameter *core-source-hash* (core-source-hash (system-root)))
(defparameter *core-unicode-source-hash* (core-unicode-source-hash (system-root)))
(defparameter *core-unicode-width-tables*
  (load-unicode-width-tables (merge-pathnames (core-unicode-relative-root) (system-root))))

(defun core-unicode-width-tables ()
  (unless (equal *core-unicode-source-hash* (core-unicode-source-hash *core-source-root*))
    (format *error-output* "ttest-core: Unicode source hash mismatch; rebuild the core~%")
    (finish-output *error-output*)
    (sb-ext:exit :code 1 :abort t))
  (setf (unicode-width-tables-root *core-unicode-width-tables*)
        (merge-pathnames (core-unicode-relative-root) *core-source-root*))
  *core-unicode-width-tables*)

(defun core-main ()
  (uiop:call-image-restore-hook)
  (setf *default-pathname-defaults* (uiop:getcwd))
  (destructuring-bind (root &rest args) (rest sb-ext:*posix-argv*)
    (setf *core-source-root* (truename root))
    (unless (equal *core-source-hash* (core-source-hash *core-source-root*))
      (format *error-output* "ttest-core: source hash mismatch; rebuild the core~%")
      (sb-ext:exit :code 1))
    (setf *unicode-width-tables* nil
          *unicode-width-tables-loader* 'core-unicode-width-tables)
    (if (equal args '("--calibration-child"))
        (progn (e2e-calibration-child) (sb-ext:exit :code 0))
        (sb-ext:exit :code (script-main args)))))

(setf *core-helper-store* (uiop:getenv "out"))
(map nil (function asdf:register-immutable-system) (asdf:already-loaded-systems))
(asdf:clear-output-translations)
(sb-ext:save-lisp-and-die (concatenate 'string *core-helper-store* "/bin/ttest-core")
                          :executable t :toplevel #'core-main :save-runtime-options t)
