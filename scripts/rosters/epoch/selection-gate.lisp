(require :asdf)
(asdf:load-asd (truename "ttest.asd"))
(asdf:load-system :ttest)
(in-package #:ttest)

(defparameter *placement* "kitty-graphics-protocol/graphics/opaque-rgb-placement")

(defun placement-case-hash (run role)
  (let* ((id (concatenate 'string *placement* "#" role))
         (matches (remove id (getf (run-e2e run) :instances)
                          :test-not #'equal :key (lambda (item) (getf item :case)))))
    (assert (= 1 (length matches)) () "Expected exactly one sealed instance for ~A" id)
    (or (getf (getf (first matches) :e2e) :source-hash)
        (error "Missing sealed source hash for ~A" id))))

(defun placement-reference-rows (catalog root out)
  (let* ((record (find *placement* (catalog-verifications catalog)
                       :key #'verification-record-behaviour :test #'equal))
         (entries (verification-record-reference record))
         (file (gethash *placement* (catalog-locations catalog)))
         (behaviour (gethash *placement* (catalog-behaviours catalog)))
         (superseded (superseded-results catalog root)))
    (assert (and file behaviour (= 8 (length entries))
                 (= 6 (count-if (lambda (entry) (getf entry :superseded-by)) entries))))
    (call-with-reference-readers root
      (lambda (read-reference hash-file)
        (dolist (entry entries)
          (let ((subject (getf entry :subject)) (run (getf entry :run))
                (replacement (getf entry :superseded-by)))
            (if replacement
                (let ((problem (reference-replacement-problem root file *placement* entry entries
                                                              read-reference hash-file behaviour)))
                  (assert (null problem) () "~A ~A: ~A" subject run problem)
                  (assert (gethash (list *placement* (scored-run-key (run-file-for root entry))) superseded))
                  (format out "historical~C~A~C~A~C~A~%" #\Tab subject #\Tab run #\Tab replacement))
                (let* ((problem (stale-reason root file *placement* entry read-reference hash-file))
                       (observed (second (assoc *placement*
                                                (reference-entries-from-run
                                                 (funcall read-reference (run-file-for root entry)) run)
                                                :test #'equal))))
                  (assert (null problem) () "~A ~A: ~A" subject run problem)
                  (assert (and (eq (getf entry :outcome) (getf observed :outcome))
                               (eql (getf entry :tier) (getf observed :tier))))
                  (format out "active~C~A~C~A~%" #\Tab subject #\Tab run))))))
      catalog)))

(destructuring-bind (selection-file reference-file) (uiop:command-line-arguments)
  (with-read-memo
    (let* ((root (system-root)) (catalog (load-catalog root))
           (groups (current-result-groups catalog root)) (rows nil))
      (loop for (subject standard) being the hash-keys of groups using (hash-value behaviours)
            do (loop for (id current) in (current-selections behaviours)
                     when (equal id *placement*)
                       do (let* ((path (getf current :path))
                                 (run (read-run path)))
                            (push (format nil "~A~C~A~C~A~C~A~C~A"
                                          subject #\Tab standard #\Tab
                                          (root-relative path root) #\Tab
                                          (placement-case-hash run "scored") #\Tab
                                          (placement-case-hash run "demo")) rows))))
      (with-open-file (out selection-file :direction :output :if-exists :supersede)
        (format out "subject~Cstandard~Cselected~Cscored_hash~Cdemo_hash~%" #\Tab #\Tab #\Tab #\Tab)
        (dolist (row (sort rows #'string<)) (write-line row out)))
      (with-open-file (out reference-file :direction :output :if-exists :supersede)
        (placement-reference-rows catalog root out)))))
