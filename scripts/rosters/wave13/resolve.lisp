(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:getcwd)))
(asdf:load-system :ttest/e2e)
(in-package :ttest)

(defun w13-fields (line) (uiop:split-string line :separator '(#\Tab)))

(defun w13-cap (text) (if (string= text "nil") nil (parse-integer text)))

(defun w13-draft (text) (string= text "t"))

(defun w13-animated-p (case)
  (loop for step in (append (ttest-case-setup case) (ttest-case-steps case))
          thereis (and (eq (first step) :snapshot) (getf (rest step) :animation) t)))

(defun w13-case-table (catalog standard subject draft cap)
  (let ((table (make-hash-table :test #'equal)))
    (dolist (entry (effective-behaviours catalog standard :bindings (and subject (subject-claim-bindings subject standard))) table)
      (when (and (runnable-p (resolved-behaviour entry) draft)
                 (or (null cap) (null (behaviour-level (resolved-behaviour entry)))
                     (<= (behaviour-level (resolved-behaviour entry)) cap)))
        (dolist (case (resolved-tests entry))
          (setf (gethash (ttest-case-id case) table) case))))))

(defun w13-requests (path)
  (with-open-file (in path)
    (read-line in)
    (loop for line = (read-line in nil) while line
          collect (w13-fields line))))

(defun w13-scopes (catalog in out)
  (with-open-file (s out :direction :output :if-exists :supersede)
    (format s "scope	case	behaviour	level	draft_status	animated	assumes	override_in~%")
    (loop for (scope subject-id standard cap draft) in (w13-requests in)
          for subject = (find-subject catalog subject-id)
          for overrides = (overriding-standards catalog standard)
          for table = (w13-case-table catalog standard subject (w13-draft draft) (w13-cap cap))
          do (handler-case
                 (dolist (case (e2e-resolve-cases catalog standard :subject subject :include-draft (w13-draft draft)
                                                                   :max-level (w13-cap cap)))
                   (let ((behaviour (gethash (getf case :behaviour) (catalog-behaviours catalog))))
                     (format s "~A	~A	~A	~A	~(~A~)	~:[nil~;t~]	~{~A~^;~}	~(~A~)~%" scope (getf case :id) (getf case :behaviour)
                             (or (and behaviour (behaviour-level behaviour)) "nil")
                             (and behaviour (behaviour-status behaviour))
                             (let ((object (gethash (getf case :id) table))) (and object (w13-animated-p object)))
                             (getf case :assumes) (cdr (assoc (getf case :behaviour) overrides :test #'equal)))))
               (ttest-error (condition)
                 (format s "~A	ERROR	~A	nil	nil	nil	~%" scope
                         (substitute #\Space #\Tab (princ-to-string condition))))))))

(defun w13-plan (catalog in out)
  (with-open-file (s out :direction :output :if-exists :supersede)
    (format s "generation	ordinal	case	behaviour	role	source_hash~%")
    (loop for (generation subject-id standard cap draft roots) in (w13-requests in)
          for subject = (find-subject catalog subject-id)
          for selected = (uiop:split-string roots :separator '(#\;))
          do (handler-case
                 (let* ((cases (e2e-resolve-cases catalog standard :subject subject :include-draft (w13-draft draft)
                                                                   :max-level (w13-cap cap) :selected selected))
                        (ordered (e2e-selected-cases cases selected)))
                   (loop for case in ordered for ordinal from 1
                         do (format s "~A	~D	~A	~A	~A	~A~%" generation ordinal (getf case :id) (getf case :behaviour)
                                    (if (member (getf case :id) selected :test #'equal) "root" "prerequisite")
                                    (getf case :source-hash))))
               (ttest-error (condition)
                 (format s "~A	0	ERROR	~A	error	nil~%" generation
                         (substitute #\Space #\Tab (princ-to-string condition))))))))

(destructuring-bind (command in out) (rest sb-ext:*posix-argv*)
  (let ((catalog (load-catalog (uiop:getcwd))))
    (cond ((string= command "scopes") (w13-scopes catalog in out))
          ((string= command "plan") (w13-plan catalog in out))
          (t (error "unknown command ~A" command)))))
