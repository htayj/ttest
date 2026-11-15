(in-package #:ttest)

(defstruct known
  subject
  version
  (entries '() :type list))

(defstruct known-entry
  (test-id "" :type string)
  (outcome :pass :type keyword)
  since
  note)

(defun make-run-id ()
  (multiple-value-bind (second minute hour day month year) (decode-universal-time (get-universal-time) 0)
    (format nil "~4,'0D-~2,'0D-~2,'0DT~2,'0D~2,'0D~2,'0DZ-~(~4,'0x~)"
            year month day hour minute second
            (random #x10000 (make-random-state t)))))

(defun json-string-after (text key start)
  (let* ((key-position (search (format nil "~S" key) text :start2 start))
         (colon (and key-position (position #\: text :start key-position)))
         (open (and colon (position #\" text :start (1+ colon))))
         (close (and open (position #\" text :start (1+ open)))))
    (and close (subseq text (1+ open) close))))

(defun locked-nixpkgs-revision (root)
  (let ((lock (and root (probe-file (merge-pathnames "flake.lock" root)))))
    (when lock
      (let* ((text (uiop:read-file-string lock))
             (node (search "\"nixpkgs\": {" text)))
        (and node (json-string-after text "rev" node))))))

(defun git-output (root &rest arguments)
  (handler-case
      (multiple-value-bind (output error-output status)
          (uiop:run-program (list* "git" "-C" (namestring root) arguments)
                            :output :string :error-output nil :ignore-error-status t)
        (declare (ignore error-output))
        (and (zerop status) (string-trim '(#\Newline #\Space) output)))
    (error () nil)))

(defparameter *catalog-revision-variable* "TTEST_CATALOG_REV")

(defun catalog-revision (root)
  (let ((given (uiop:getenv *catalog-revision-variable*)))
    (if (and given (plusp (length given)))
        given
        (let ((changes (and root (git-output root "status" "--porcelain" "--" "standards" "subjects"))))
          (or (and changes
                   (string= changes "")
                   (git-output root "rev-parse" "HEAD"))
              "uncommitted")))))

(defun default-run-pathname (root subject-id run-id)
  (merge-pathnames (make-pathname :directory (list :relative "results" subject-id)
                                  :name run-id :type "lisp")
                   root))

(defun data-keyword (id)
  (and id (intern (string-upcase id) '#:keyword)))

(defun call-with-data-printing (function)
  (with-standard-io-syntax
    (let ((*package* (find-package '#:ttest))
          (*print-case* :downcase)
          (*print-readably* nil)
          (*print-pretty* nil))
      (funcall function))))

(defun check-data-object (object)
  (typecase object
    (cons (check-data-object (car object))
          (check-data-object (cdr object)))
    ((or string symbol number character) object)
    (vector (map nil #'check-data-object object))
    (t (error 'ttest-error
              :message (format nil "~S cannot be written to a data file" object)))))

(defun write-data-forms (forms pathname)
  (ensure-directories-exist pathname)
  (with-open-file (stream pathname :direction :output :if-exists :supersede
                                   :external-format :utf-8)
    (call-with-data-printing
     (lambda ()
       (dolist (form forms)
         (check-data-object form)
         (prin1 form stream)
         (terpri stream)))))
  pathname)

(defun run-form (run)
  `(run :id ,(run-id run)
        :subject ,(data-keyword (run-subject run))
        :version ,(run-version run)
        :nixpkgs ,(run-nixpkgs run)
        :catalog-rev ,(run-catalog-rev run)
        ,@(and (run-max-level run) (list :max-level (run-max-level run)))
        ,@(and (run-routes run) (list :routes (run-routes run)))
        :backend ,(run-backend run)
        ,@(and (run-capture-command run) (list :capture-command (run-capture-command run)))
        :probe ,(run-probe run)
        :standard ,(data-keyword (run-standard-id run))))

(defun result-form (result)
  `(result :test ,(result-test-id result)
           :behaviour ,(result-behaviour-id result)
           :subject ,(data-keyword (result-subject result))
           :run ,(result-run-id result)
           :outcome ,(result-outcome result)
           :tier ,(result-tier result)
           :observed ,(result-observed result)
           :expected ,(result-expected result)
           :transcript ,(coerce (result-transcript result) 'simple-vector)
           :ms ,(result-ms result)
           :judge ,(result-judge result)
           ,@(and (result-evidence result) (list :evidence (result-evidence result)))
           ,@(and (result-note result) (list :note (result-note result)))
           ,@(and (result-leaked result) (list :leaked t))))

(defun write-run (run pathname)
  (write-data-forms (cons (run-form run) (mapcar #'result-form (run-results run))) pathname))

(defun data-form-plist (form head file)
  (unless (and (consp form)
               (symbolp (car form))
               (car form)
               (string= (symbol-name (car form)) head))
    (data-fail file form "expected a (~(~A~) …) form" head))
  (cdr form))

(defun optional-data-id (x file form)
  (and x (data-id x file form)))

(defun parse-transcript (x file form)
  (unless (and (vectorp x) (every (lambda (octet) (typep octet 'octet)) x))
    (data-fail file form ":transcript must be a vector of octets"))
  (coerce x 'octet-vector))

(defun parse-evidence (x file form)
  (unless (and (proper-list-p x) (every #'evidence-item-p x))
    (data-fail file form ":evidence must be a list of (:kind ~{~(~S~)~^|~} :path \"PATH\"), not ~S"
               *evidence-kinds* x))
  x)

(defun parse-outcome (x file form)
  (unless (member x *outcomes*)
    (data-fail file form "unknown outcome ~S" x))
  x)

(defun parse-run-header (form file)
  (let ((plist (data-form-plist form "RUN" file)))
    (check-plist plist '(:id :subject :version :nixpkgs :catalog-rev :max-level :routes :backend
                         :capture-command :probe :standard)
                 file form)
    (require-keys plist '(:id :subject :standard) file form)
    (make-run :id (getf plist :id)
              :subject (data-id (getf plist :subject) file form)
              :version (getf plist :version)
              :nixpkgs (getf plist :nixpkgs)
              :catalog-rev (getf plist :catalog-rev)
              :max-level (getf plist :max-level)
              :routes (getf plist :routes)
              :backend (getf plist :backend)
              :capture-command (getf plist :capture-command)
              :probe (getf plist :probe)
              :standard-id (data-id (getf plist :standard) file form))))

(defun parse-result (form file)
  (let ((plist (data-form-plist form "RESULT" file)))
    (check-plist plist '(:test :behaviour :subject :run :outcome :tier :observed :expected
                         :transcript :ms :judge :evidence :note :leaked)
                 file form)
    (require-keys plist '(:test :behaviour :outcome) file form)
    (make-result :test-id (getf plist :test)
                 :behaviour-id (getf plist :behaviour)
                 :subject (optional-data-id (getf plist :subject) file form)
                 :run-id (getf plist :run)
                 :outcome (parse-outcome (getf plist :outcome) file form)
                 :tier (getf plist :tier 1)
                 :observed (getf plist :observed)
                 :expected (getf plist :expected)
                 :transcript (parse-transcript (getf plist :transcript #()) file form)
                 :ms (getf plist :ms 0)
                 :judge (getf plist :judge)
                 :note (getf plist :note)
                 :leaked (and (getf plist :leaked) t)
                 :evidence (parse-evidence (getf plist :evidence) file form))))

(defun read-run (pathname)
  (let ((forms (read-data-file pathname)))
    (unless forms
      (data-fail pathname nil "empty run file"))
    (let ((run (parse-run-header (first forms) pathname)))
      (setf (run-results run)
            (mapcar (lambda (form) (parse-result form pathname)) (rest forms)))
      run)))

(defun parse-known-entry (entry file form)
  (unless (and (consp entry)
               (well-formed-list-p entry)
               (stringp (first entry))
               (oddp (length (rest entry))))
    (data-fail file form "a known entry must be (\"test-id\" OUTCOME &key since note), not ~S"
               entry))
  (destructuring-bind (test-id outcome &rest options) entry
    (check-plist options '(:since :note) file form)
    (make-known-entry :test-id test-id
                      :outcome (parse-outcome outcome file form)
                      :since (getf options :since)
                      :note (getf options :note))))

(defun parse-known (form file)
  (let ((plist (data-form-plist form "KNOWN" file)))
    (check-plist plist '(:subject :version :entries) file form)
    (require-keys plist '(:subject) file form)
    (make-known :subject (data-id (getf plist :subject) file form)
                :version (getf plist :version)
                :entries (mapcar (lambda (entry) (parse-known-entry entry file form))
                                 (data-list (getf plist :entries) file form ":entries")))))

(defun read-known (pathname)
  (let ((forms (read-data-file pathname)))
    (unless (= 1 (length forms))
      (data-fail pathname nil "a known file holds exactly one (known …) form"))
    (parse-known (first forms) pathname)))

(defun known-entry-form (entry)
  `(,(known-entry-test-id entry) ,(known-entry-outcome entry)
    ,@(and (known-entry-since entry) (list :since (known-entry-since entry)))
    ,@(and (known-entry-note entry) (list :note (known-entry-note entry)))))

(defun write-known (known pathname)
  (ensure-directories-exist pathname)
  (with-open-file (stream pathname :direction :output :if-exists :supersede
                                   :external-format :utf-8)
    (call-with-data-printing
     (lambda ()
       (format stream "(known :subject ~S :version ~S~%       :entries (~{~S~^~%                 ~}))~%"
               (data-keyword (known-subject known))
               (known-version known)
               (mapcar #'known-entry-form (known-entries known))))))
  pathname)

(defun find-known-entry (known test-id)
  (find test-id (known-entries known) :key #'known-entry-test-id :test #'string=))

(defun compare-known (run known)
  (unless (equal (run-subject run) (known-subject known))
    (error 'ttest-error
           :message (format nil "the known file is for ~A but the run is for ~A"
                            (known-subject known) (run-subject run))))
  (append
   (loop for result in (run-results run)
         for entry = (find-known-entry known (result-test-id result))
         for expected = (if entry (known-entry-outcome entry) :pass)
         unless (eq expected (result-outcome result))
           collect (list (result-test-id result) expected (result-outcome result)))
   (loop for entry in (known-entries known)
         unless (find (known-entry-test-id entry) (run-results run)
                      :key #'result-test-id :test #'string=)
           collect (list (known-entry-test-id entry) (known-entry-outcome entry) :missing))))

(defun known-from-run (run &optional previous)
  (make-known
   :subject (run-subject run)
   :version (run-version run)
   :entries (loop for result in (run-results run)
                  for outcome = (result-outcome result)
                  for earlier = (and previous (find-known-entry previous (result-test-id result)))
                  for unchanged = (and earlier (eq outcome (known-entry-outcome earlier)))
                  unless (eq outcome :pass)
                    collect (make-known-entry
                             :test-id (result-test-id result)
                             :outcome outcome
                             :since (if unchanged (known-entry-since earlier) (run-id run))
                             :note (if unchanged
                                       (known-entry-note earlier)
                                       (result-note-or-observation result))))))

(defun result-note-or-observation (result)
  (or (result-note result)
      (and (result-observed result)
           (call-with-data-printing
            (lambda ()
              (format nil "observed ~S, expected ~S"
                      (result-observed result) (result-expected result)))))))
