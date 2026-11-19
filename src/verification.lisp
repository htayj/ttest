(in-package #:ttest)

(defparameter *emulator-agreement-verifies* '("dec-vt102" "dec-vt220"))

(defparameter *audit-results* '(:confirmed :tightened :not-in-source :contradicted))

(defparameter *audit-passing-results* '(:confirmed :tightened))

(defparameter *agreements* '(t nil :not-covered :resolved))

(defstruct verification-record
  (behaviour "" :type string)
  (standard "" :type string)
  source-audit
  (cross-suite '() :type list)
  (reference '() :type list)
  status
  notes
  file)

(defun parse-audit (audit file form)
  (when audit
    (check-plist audit '(:date :agent :result :notes) file form)
    (unless (member (getf audit :result) *audit-results*)
      (data-fail file form ":source-audit :result must be one of ~{~(~S~)~^ ~}, not ~S"
                 *audit-results* (getf audit :result)))
    (unless (stringp (getf audit :date))
      (data-fail file form ":source-audit needs :date \"YYYY-MM-DD\""))
    audit))

(defun parse-cross-suite-entry (entry file form)
  (check-plist entry '(:suite :where :agrees :notes) file form)
  (unless (keywordp (getf entry :suite))
    (data-fail file form "a :cross-suite entry needs :suite KEYWORD (:vttest, :esctest2, :libvterm …)"))
  (unless (member (getf entry :agrees) *agreements*)
    (data-fail file form ":agrees must be t, nil, :not-covered or :resolved, not ~S" (getf entry :agrees)))
  (when (and (eq :resolved (getf entry :agrees)) (not (stringp (getf entry :notes))))
    (data-fail file form ":agrees :resolved needs :notes saying how the disagreement was resolved"))
  entry)

(defun parse-reference-entry (entry file form)
  (check-plist entry '(:subject :run :max-level :outcome :tier :notes) file form)
  (unless (getf entry :subject)
    (data-fail file form "a :reference entry needs :subject"))
  (unless (stringp (getf entry :run))
    (data-fail file form "a :reference entry needs :run, the run file's name"))
  (unless (member (getf entry :outcome) *outcomes*)
    (data-fail file form ":outcome ~S is not a result outcome" (getf entry :outcome)))
  (unless (typep (getf entry :tier) '(integer 0))
    (data-fail file form "a :reference entry needs :tier, a non-negative integer"))
  (unless (typep (getf entry :max-level) '(or null (integer 1 5)))
    (data-fail file form ":max-level ~S is not a DEC level from 1 to 5" (getf entry :max-level)))
  (list* :subject (data-id (getf entry :subject) file form)
         (remove-plist-key entry :subject)))

(defun parse-verification (plist standard-id file form)
  (check-plist plist '(:behaviour :source-audit :cross-suite :reference :status :notes) file form)
  (require-keys plist '(:behaviour :status) file form)
  (let ((status (getf plist :status)))
    (unless (member status *behaviour-statuses*)
      (data-fail file form ":status ~S is not a behaviour status" status))
    (make-verification-record
     :behaviour (data-id (getf plist :behaviour) file form)
     :standard standard-id
     :source-audit (parse-audit (getf plist :source-audit) file form)
     :cross-suite (mapcar (lambda (entry) (parse-cross-suite-entry entry file form))
                          (data-list (getf plist :cross-suite) file form ":cross-suite"))
     :reference (mapcar (lambda (entry) (parse-reference-entry entry file form))
                        (data-list (getf plist :reference) file form ":reference"))
     :status status
     :notes (getf plist :notes)
     :file file)))

(defun parse-verification-form (form standard-id file)
  (unless (and (consp form) (symbolp (car form)) (car form) (proper-list-p form)
               (string= "VERIFICATION" (symbol-name (car form))))
    (data-fail file form "a verification.lisp holds only (verification …) forms"))
  (parse-verification (cdr form) standard-id file form))

(defun load-verification-file (catalog pathname)
  (let ((standard-id (directory-standard-id pathname 1)))
    (dolist (form (read-data-file pathname))
      (setf (catalog-verifications catalog)
            (append (catalog-verifications catalog)
                    (list (parse-verification-form form standard-id pathname)))))))

(defun status-rank (status)
  (case status
    (:verified 2)
    (:verified-provisional 1)
    (t 0)))

(defun record-override-p (catalog record)
  (let ((behaviour (gethash (verification-record-behaviour record) (catalog-behaviours catalog))))
    (and behaviour (string/= (behaviour-home behaviour) (verification-record-standard record)))))

(defun xterm-subject-p (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (and subject (equal "xterm" (subject-program subject)))))

(defun reference-outcomes (record subject-test)
  (loop for entry in (verification-record-reference record)
        when (funcall subject-test (getf entry :subject))
          collect entry))

(defun passing-entry-p (entry)
  (and (eq :pass (getf entry :outcome)) (<= (getf entry :tier) 2)))

(defun emulator-agreement-p (catalog record)
  (let ((xterm (reference-outcomes record (lambda (id) (xterm-subject-p catalog id))))
        (ghostty (reference-outcomes record (lambda (id) (string= id "ghostty-vt")))))
    (flet ((outcome-in (entries outcome)
             (some (lambda (entry) (eq outcome (getf entry :outcome))) entries)))
      (let ((both-pass (and (some #'passing-entry-p xterm) (some #'passing-entry-p ghostty))))
        (values (or both-pass
                    (and (some #'passing-entry-p xterm) (outcome-in ghostty :unobservable))
                    (and (outcome-in xterm :unobservable) (some #'passing-entry-p ghostty)))
                both-pass)))))

(defun record-reference-subjects (catalog record)
  (let* ((standard (gethash (verification-record-standard record) (catalog-standards catalog)))
         (behaviour (gethash (verification-record-behaviour record) (catalog-behaviours catalog)))
         (plan (and standard (reference-plan standard)))
         (planned (and standard (reference-subject-ids standard)))
         (exemplar (and behaviour (behaviour-exemplar behaviour)))
         (exemplar-system (exemplar-system exemplar))
         (exemplar-subject (and exemplar-system (gethash exemplar-system (catalog-subjects catalog)))))
    (when behaviour
      (let ((origin (behaviour-origin behaviour)))
        (cond ((and (equal (behaviour-home behaviour) "xterm-mouse") (equal origin "rxvt-unicode"))
               (return-from record-reference-subjects (values '("urxvt") nil)))
              ((and (member (behaviour-home behaviour) '("xterm-title" "xterm-winops" "xterm-extended-sgr-color") :test #'equal)
                    (member origin '("dtterm" "sunview-shelltool" "konsole") :test #'equal))
               (return-from record-reference-subjects (values nil planned))))))
    (values (append (and (not (getf plan :stand-in)) planned)
                    (and (not (getf plan :unavailable-reference)) exemplar-subject
                         (subject-reference exemplar-subject)
                         (not (exemplar-stand-in exemplar))
                         (null planned)
                         (list exemplar-system)))
            (when (getf plan :stand-in)
              (remove-duplicates (append planned (when (and exemplar-subject (exemplar-stand-in exemplar)
                                                            (xterm-subject-p catalog exemplar-system))
                                                   (list exemplar-system))) :test #'equal)))))

(defun record-supported-status (catalog record)
  (let* ((audit (verification-record-source-audit record))
         (audit-ok (and audit (member (getf audit :result) *audit-passing-results*)))
         (disputes (remove-if-not (lambda (entry) (null (getf entry :agrees)))
                                  (verification-record-cross-suite record)))
         (standard-id (verification-record-standard record)))
    (multiple-value-bind (references stand-ins) (record-reference-subjects catalog record)
      (let ((real-pass (some (lambda (entry)
                               (and (member (getf entry :subject) references :test #'string=)
                                    (passing-entry-p entry)))
                             (verification-record-reference record)))
            (stand-in-pass (some (lambda (entry)
                                   (and (member (getf entry :subject) stand-ins :test #'string=)
                                        (passing-entry-p entry)))
                                 (verification-record-reference record)))
            (agreement nil)
            (both-pass nil))
        (multiple-value-setq (agreement both-pass) (emulator-agreement-p catalog record))
        (cond ((not audit-ok)
               (values :draft (list (if audit
                                        (format nil "the source audit says ~(~S~)" (getf audit :result))
                                        "no source audit"))))
              (disputes
               (values :disputed (list (format nil "~{~(~S~)~^, ~} disagree~:[s~;~]"
                                               (mapcar (lambda (entry) (getf entry :suite)) disputes)
                                               (rest disputes)))))
              ((or real-pass
                   (and both-pass
                        (not (getf (reference-plan (find-standard catalog standard-id)) :unavailable-reference))
                        (member standard-id *emulator-agreement-verifies* :test #'string=)))
               (values :verified '()))
              ((or stand-in-pass agreement)
               (values :verified-provisional
                       (list (if references
                                 (format nil "no pass at tier 2 or better on the reference ~{~A~^ or ~}"
                                         references)
                                 (format nil "~A has no real reference; a stand-in or emulator agreement is the best evidence (Q1)"
                                         standard-id)))))
              (t (values :draft (list "no passing reference run on a reference subject, a stand-in, or xterm with ghostty-vt"))))))))

(defun records-for (catalog behaviour-id)
  (remove behaviour-id (catalog-verifications catalog)
          :key #'verification-record-behaviour :test #'string/=))

(defun home-record (catalog behaviour)
  (find (behaviour-home behaviour) (records-for catalog (behaviour-id behaviour))
        :key #'verification-record-standard :test #'string=))

(defun verification-problems (catalog)
  (let ((problems '())
        (seen (make-id-table)))
    (labels ((report (severity where control &rest arguments)
               (push (make-problem :severity severity :where where
                                   :message (apply #'format nil control arguments))
                     problems))
             (error-at (where control &rest arguments)
               (apply #'report :error where control arguments)))
      (dolist (record (catalog-verifications catalog))
        (let* ((id (verification-record-behaviour record))
               (standard-id (verification-record-standard record))
               (where (format nil "verification of ~A in ~A" id standard-id))
               (behaviour (gethash id (catalog-behaviours catalog)))
               (key (format nil "~A ~A" id standard-id)))
          (if (gethash key seen)
              (error-at where "a second record for the same behaviour")
              (setf (gethash key seen) t))
          (dolist (entry (verification-record-reference record))
            (unless (gethash (getf entry :subject) (catalog-subjects catalog))
              (error-at where ":reference subject ~A is not in subjects/" (getf entry :subject))))
          (cond ((null behaviour)
                 (error-at where "no behaviour ~A" id))
                ((and (record-override-p catalog record)
                      (not (find id (gethash standard-id (catalog-overrides catalog))
                                 :key #'override-of :test #'string=)))
                 (error-at where "standards/~A/verification.lisp may only verify ~A's own behaviours or its overrides"
                           standard-id standard-id))
                (t
                 (multiple-value-bind (supported reasons) (record-supported-status catalog record)
                   (let ((claimed (verification-record-status record)))
                     (when (> (status-rank claimed) (status-rank supported))
                       (error-at where ":status ~(~S~) exceeds what the record supports (~(~S~)): ~{~A~^; ~}"
                                 claimed supported reasons))
                     (unless (record-override-p catalog record)
                       (unless (eq claimed (behaviour-status behaviour))
                         (error-at where "the record says ~(~S~) but the behaviour says ~(~S~)"
                                   claimed (behaviour-status behaviour)))))))))))
    (dolist (behaviour (all-behaviours catalog))
      (when (and (plusp (status-rank (behaviour-status behaviour)))
                 (null (home-record catalog behaviour)))
        (when *registry-strict*
          (push (make-problem :severity :error :where (behaviour-id behaviour)
                              :message (format nil ":status ~(~S~) needs a record in standards/~A/verification.lisp"
                                               (behaviour-status behaviour) (behaviour-home behaviour)))
                problems))))
    (nreverse problems)))

(defun behaviour-tier (results)
  (reduce #'max results :key #'result-tier :initial-value 0))

(defun reference-entries-from-run (run run-name)
  (let ((grouped '()))
    (dolist (result (run-results run))
      (let ((entry (assoc (result-behaviour-id result) grouped :test #'string=)))
        (if entry
            (push result (cdr entry))
            (push (list (result-behaviour-id result) result) grouped))))
    (loop for (behaviour-id . results) in (nreverse grouped)
          for conformance = (remove-if-not
                             (lambda (result)
                               (member (result-conformance-outcome result)
                                       (cons :not-applicable *outcome-severity*)))
                             results)
          collect (list behaviour-id
                        (append (list :subject (data-keyword (run-subject run))
                                      :run run-name)
                                (let ((level (getf (run-probe run) :max-level)))
                                  (and level (list :max-level level)))
                                (if conformance
                                    (list :outcome (combined-conformance-outcome conformance)
                                          :tier (reduce #'max conformance :key #'result-conformance-tier))
                                    (list :outcome
                                          (or (combined-visual-outcome
                                               (loop for result in results
                                                     append (or (result-visual result)
                                                                (when (member (result-outcome result)
                                                                              '(:visual-match :visual-mismatch
                                                                                :visual-unconfirmed))
                                                                  (list (list :outcome (result-outcome result)))))))
                                              :unobservable)
                                          :tier 4)))))))

(defun reference-run-name (pathname subject root)
  (let* ((base (merge-pathnames (format nil "results/~A/" subject) root))
         (rel (uiop:subpathp pathname base)))
    (if rel (uiop:unix-namestring (make-pathname :type nil :defaults rel)) (pathname-name pathname))))

(defun print-reference-entries (run-pathnames stream)
  (let ((by-behaviour '()))
    (dolist (pathname run-pathnames)
      (let ((run (read-run pathname)))
        (format stream ";; ~A: subject ~A, standard ~A~@[, max-level ~D~]~%"
                (pathname-name pathname) (run-subject run) (run-standard-id run)
                (getf (run-probe run) :max-level))
        (loop for (behaviour-id entry) in (reference-entries-from-run run (reference-run-name pathname (run-subject run) (system-root)))
              do (let ((existing (assoc behaviour-id by-behaviour :test #'string=)))
                   (if existing
                       (setf (cdr existing) (append (cdr existing) (list entry)))
                       (push (list behaviour-id entry) by-behaviour))))))
    (call-with-data-printing
     (lambda ()
       (loop for (behaviour-id . entries) in (nreverse by-behaviour)
             do (format stream "(:behaviour ~A~%  :reference (~{~S~^~%              ~}))~%"
                        behaviour-id entries))))
    (length by-behaviour)))

(defun run-file-for (root entry)
  (let ((subject (getf entry :subject)) (name (getf entry :run)))
    (when (and (control-basename-p subject) (e2e-safe-relative-path-p name))
      (probe-file (merge-pathnames (format nil "results/~A/~A.lisp" subject name) root)))))

(defun file-write-time (pathname)
  (and pathname (probe-file pathname) (file-write-date pathname)))

(defun stale-reason (root behaviour-file entry)
  (let ((run-file (run-file-for root entry)))
    (if (null run-file)
        (format nil "run ~A of ~A is not under results/" (getf entry :run) (getf entry :subject))
        (let* ((revision (ignore-errors (run-catalog-rev (read-run run-file))))
               (relative (root-relative behaviour-file root))
               (dirty (let ((status (git-output root "status" "--porcelain" "--" relative)))
                        (and status (string/= status ""))))
               (last-commit (git-output root "log" "-1" "--format=%H" "--" relative))
               (newer-file (let ((run-time (file-write-time run-file))
                                 (file-time (file-write-time behaviour-file)))
                             (and run-time file-time (< run-time file-time)))))
          (cond ((and (or dirty (equal revision "uncommitted") (null revision)) newer-file)
                 (format nil "~A changed after run ~A" relative (getf entry :run)))
                ((and revision (string/= revision "uncommitted") last-commit
                      (not (git-ancestor-p root last-commit revision)))
                 (format nil "~A changed in ~A, after catalog ~A of run ~A"
                         relative (subseq last-commit 0 (min 12 (length last-commit)))
                         (subseq revision 0 (min 12 (length revision))) (getf entry :run))))))))

(defun git-ancestor-p (root ancestor descendant)
  (handler-case
      (zerop (nth-value 2 (uiop:run-program (list "git" "-C" (namestring root) "merge-base"
                                                   "--is-ancestor" ancestor descendant)
                                             :output nil :error-output nil :ignore-error-status t)))
    (error () t)))

(defun stale-records (catalog root)
  (loop for record in (catalog-verifications catalog)
        for behaviour = (gethash (verification-record-behaviour record) (catalog-behaviours catalog))
        for file = (and behaviour (gethash (behaviour-id behaviour) (catalog-locations catalog)))
        append (and file
                    (loop for entry in (verification-record-reference record)
                          for reason = (stale-reason root file entry)
                          when reason
                            collect (list (verification-record-behaviour record)
                                          (verification-record-standard record)
                                          reason)))))

(defun verification-rows (catalog)
  (append
   (loop for record in (catalog-verifications catalog)
         collect (multiple-value-bind (supported reasons) (record-supported-status catalog record)
                   (list :behaviour (verification-record-behaviour record)
                         :standard (verification-record-standard record)
                         :status (verification-record-status record)
                         :supported supported
                         :reasons reasons)))
   (loop for behaviour in (all-behaviours catalog)
         unless (or (eq :stub (behaviour-status behaviour)) (home-record catalog behaviour))
           collect (list :behaviour (behaviour-id behaviour)
                         :standard (behaviour-home behaviour)
                         :status (behaviour-status behaviour)
                         :supported :draft
                         :reasons (list "no verification record")))))

(defun print-verification-rows (rows stream)
  (dolist (row rows)
    (format stream "~A~@[ in ~A~]  ~(~A~)~:[ (supported: ~(~A~))~;~*~]~@[  ~{~A~^; ~}~]~%"
            (getf row :behaviour)
            (let ((standard (getf row :standard))
                  (home (subseq (getf row :behaviour) 0 (position #\/ (getf row :behaviour)))))
              (and (string/= standard home) standard))
            (getf row :status)
            (eq (getf row :status) (getf row :supported))
            (getf row :supported)
            (getf row :reasons)))
  (let ((by-status '()))
    (dolist (row rows)
      (incf (getf by-status (getf row :status) 0)))
    (format stream "~D behaviour~:P and override~:P:~{ ~(~A~) ~D~^,~}; ~D without a record~%"
            (length rows) by-status
            (count "no verification record" rows
                   :key (lambda (row) (first (getf row :reasons))) :test #'equal))))
