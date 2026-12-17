(require :asdf)
(asdf:load-asd (truename "ttest.asd"))
(asdf:load-system :ttest)
(in-package :ttest)

(destructuring-bind (scopes out) (rest sb-ext:*posix-argv*)
  (with-read-memo
    (let* ((root (system-root))
           (groups (current-result-groups (load-catalog root) root))
           (profiles (make-hash-table :test #'equal)))
      (with-open-file (requests scopes)
        (with-open-file (s out :direction :output :if-exists :supersede)
          (format s "subject	standard	behaviour	selected	profile~%")
          (read-line requests)
          (loop for line = (read-line requests nil) while line
                for (scope subject standard) = (uiop:split-string line :separator '(#\Tab))
                for group = (gethash (list subject standard) groups)
                when group
                  do (loop for (id current) in (current-selections group)
                           for path = (getf current :path)
                           for profile = (or (gethash path profiles)
                                             (setf (gethash path profiles)
                                                   (or (getf (run-environment (read-run path)) :render-profile) :legacy)))
                           do (format s "~A	~A	~A	~A	~(~A~)~%"
                                      subject standard id (root-relative path root) profile))))))))
