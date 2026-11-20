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

(defparameter *core-source-hash* (core-source-hash (system-root)))

(defun core-main ()
  (uiop:call-image-restore-hook)
  (setf *default-pathname-defaults* (uiop:getcwd))
  (destructuring-bind (root &rest args) (rest sb-ext:*posix-argv*)
    (setf *core-source-root* (truename root))
    (unless (equal *core-source-hash* (core-source-hash *core-source-root*))
      (format *error-output* "ttest-core: source hash mismatch; rebuild the core~%")
      (sb-ext:exit :code 1))
    (sb-ext:exit :code (script-main args))))

(setf *core-helper-store* (uiop:getenv "out"))
(map nil (function asdf:register-immutable-system) (asdf:already-loaded-systems))
(asdf:clear-output-translations)
(sb-ext:save-lisp-and-die (concatenate 'string *core-helper-store* "/bin/ttest-core")
                          :executable t :toplevel #'core-main)
