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
  draft-reason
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
  (check-plist entry '(:subject :run :max-level :outcome :tier :notes :superseded-by :glyph-anchor :historical-only) file form)
  (multiple-value-bind (key reason) (get-properties entry '(:historical-only))
    (when (and key (not (and (stringp reason) (plusp (length (string-trim '(#\Space #\Tab #\Newline #\Return) reason))))))
      (data-fail file form ":historical-only needs a reviewed reason")))
  (let ((replacement (getf entry :superseded-by)))
    (when (and replacement
               (not (and (stringp replacement) (e2e-safe-relative-path-p replacement)
                         (not (equal replacement (getf entry :run))))))
      (data-fail file form ":superseded-by must name a different subject-relative run")))
  (unless (getf entry :subject)
    (data-fail file form "a :reference entry needs :subject"))
  (unless (stringp (getf entry :run))
    (data-fail file form "a :reference entry needs :run, the run file's name"))
  (unless (member (getf entry :outcome) *outcomes*)
    (data-fail file form ":outcome ~S is not a result outcome" (getf entry :outcome)))
  (when (and (member :glyph-anchor entry)
             (not (and (eq t (getf entry :glyph-anchor)) (eql 4 (getf entry :tier))
                       (eq :pass (getf entry :outcome))
                       (glyph-scoring-subject-p (data-id (getf entry :subject) file form)))))
    (data-fail file form "invalid anchored glyph verification entry"))
  (unless (typep (getf entry :tier) '(integer 0))
    (data-fail file form "a :reference entry needs :tier, a non-negative integer"))
  (unless (typep (getf entry :max-level) '(or null (integer 1 5)))
    (data-fail file form ":max-level ~S is not a DEC level from 1 to 5" (getf entry :max-level)))
  (list* :subject (data-id (getf entry :subject) file form)
         (remove-plist-key entry :subject)))

(defun parse-verification (plist standard-id file form)
  (check-plist plist '(:behaviour :source-audit :cross-suite :reference :status :notes :draft-reason) file form)
  (require-keys plist '(:behaviour :status) file form)
  (let ((status (getf plist :status)))
    (unless (member status *behaviour-statuses*)
      (data-fail file form ":status ~S is not a behaviour status" status))
    (when (member :draft-reason plist)
      (unless (and (eq status :draft) (stringp (getf plist :draft-reason))
                   (plusp (length (string-trim '(#\Space #\Tab #\Newline) (getf plist :draft-reason)))))
        (data-fail file form ":draft-reason needs a draft record and a nonempty explanation")))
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
     :draft-reason (getf plist :draft-reason)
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

(defun active-reference-entry-p (entry)
  (not (or (getf entry :superseded-by) (getf entry :historical-only))))

(defun reference-outcomes (record subject-test)
  (loop for entry in (verification-record-reference record)
        when (and (active-reference-entry-p entry) (funcall subject-test (getf entry :subject)))
          collect entry))

(defun passing-entry-p (entry &optional catalog record)
  (and (active-reference-entry-p entry) (eq :pass (getf entry :outcome))
       (or (<= (getf entry :tier) 2)
           (and catalog record (getf entry :glyph-anchor)
                (let* ((path (run-file-for (catalog-root catalog) entry))
                       (run (and path (read-reference-run path)))
                       (derived (and run (second (assoc (verification-record-behaviour record)
                                                        (reference-entries-from-run run (getf entry :run)) :test #'equal)))))
                  (and (getf derived :glyph-anchor) (equal (run-subject run) (getf entry :subject))
                       (equal (run-standard-id run) (verification-record-standard record))))))))

(defun emulator-agreement-p (catalog record)
  (let ((xterm (reference-outcomes record (lambda (id) (xterm-subject-p catalog id))))
        (ghostty (reference-outcomes record (lambda (id) (string= id "ghostty-vt")))))
    (flet ((passing (entry) (passing-entry-p entry catalog record))
           (outcome-in (entries outcome)
             (some (lambda (entry) (eq outcome (getf entry :outcome))) entries)))
      (let ((both-pass (and (some #'passing xterm) (some #'passing ghostty))))
        (values (or both-pass
                    (and (some #'passing xterm) (outcome-in ghostty :unobservable))
                    (and (outcome-in xterm :unobservable) (some #'passing ghostty)))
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

(defun complete-family-reference-p (root behaviour entry standard read-reference &key (require-match t))
  (let* ((path (run-file-for root entry)) (run (and path (funcall read-reference path))))
    (when (and run (equal standard (run-standard-id run)) (equal (getf entry :subject) (run-subject run)))
      (let* ((repeat-p (getf (run-e2e run) :paired-run))
             (name (namestring path)) (suffix ".repeat.lisp")
             (peer-path (if repeat-p
                            (when (uiop:string-suffix-p name suffix)
                              (pathname (subseq name 0 (- (length name) (length suffix)))))
                            (sibling-pathname path suffix)))
             (peer (and peer-path (probe-file peer-path) (funcall read-reference peer-path))))
        (and peer (row-family-pair-p behaviour (if repeat-p peer run) (if repeat-p run peer) :require-match require-match))))))

(defun result-corpus-absent-p (catalog)
  (let ((root (catalog-root catalog)))
    (and root (not (probe-file (merge-pathnames "results/" root))))))

(defun record-supported-status (catalog record &optional (read-reference #'read-reference-run))
  (let* ((audit (verification-record-source-audit record))
         (audit-ok (and audit (member (getf audit :result) *audit-passing-results*)))
         (disputes (remove-if-not (lambda (entry) (null (getf entry :agrees)))
                                  (verification-record-cross-suite record)))
         (standard-id (verification-record-standard record))
         (behaviour (gethash (verification-record-behaviour record) (catalog-behaviours catalog))))
    (multiple-value-bind (planned planned-stand-ins) (record-reference-subjects catalog record)
      (let* ((references (remove-if (lambda (id) (emulation-only-evidence-p catalog id behaviour)) planned))
             (stand-ins (remove-if (lambda (id) (emulation-only-evidence-p catalog id behaviour)) planned-stand-ins))
             (real-pass (some (lambda (entry)
                               (and (member (getf entry :subject) references :test #'string=)
                                    (passing-entry-p entry catalog record)))
                             (verification-record-reference record)))
            (stand-in-pass (some (lambda (entry)
                                   (and (member (getf entry :subject) stand-ins :test #'string=)
                                        (passing-entry-p entry catalog record)))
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
              ((and behaviour (behaviour-required-rows behaviour))
               (if (some (lambda (entry)
                           (and (member (getf entry :subject) references :test #'equal)
                                (passing-entry-p entry catalog record)
                                (or (result-corpus-absent-p catalog)
                                    (complete-family-reference-p (catalog-root catalog) behaviour entry standard-id read-reference))))
                         (verification-record-reference record))
                   (values :verified nil)
                   (values :draft '("required rows lack a complete agreeing cold pair on the reference subject"))))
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
      (with-read-memo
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
                (error-at where ":reference subject ~A is not in subjects/" (getf entry :subject)))
              (when (engine-only-subject-p catalog (getf entry :subject))
                (error-at where ":reference subject ~A is an engine-only subject; engine results never verify a behaviour"
                          (getf entry :subject)))
              (when (emulation-only-evidence-p catalog (getf entry :subject) behaviour)
                (error-at where ":reference subject ~A only emulates ~A; an emulation never verifies a ~A behaviour"
                          (getf entry :subject) (emulated-standard catalog (getf entry :subject))
                          (emulated-standard catalog (getf entry :subject)))))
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
                                     claimed (behaviour-status behaviour))))))))))))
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
    (dolist (result (reduction-results (run-results run)))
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
                                (when (and conformance (eq :pass (combined-conformance-outcome conformance))
                                           (some (lambda (r) (anchored-glyph-pass-p r (run-subject run))) conformance)
                                           (every (lambda (r) (or (<= (result-conformance-tier r) 2)
                                                                  (anchored-glyph-pass-p r (run-subject run))))
                                                  conformance))
                                  '(:glyph-anchor t))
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
      (let ((run (refuse-dev-run (read-run pathname) (uiop:native-namestring pathname))))
        (when (eq :common-term-engine (run-backend run))
          (error 'ttest-error
                 :message (format nil "~A is a common-term engine run; engine results are never reference evidence"
                                  (uiop:native-namestring pathname))))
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
  (check-materialized-results root)
  (let ((subject (getf entry :subject)) (name (getf entry :run)))
    (when (and (control-basename-p subject) (e2e-safe-relative-path-p name))
      (probe-file (merge-pathnames (format nil "results/~A/~A.lisp" subject name) root)))))

(defun reference-revision-blob (root relative revision)
  (when (and (stringp revision) (<= 7 (length revision) 64)
             (every (lambda (digit) (digit-char-p digit 16)) revision))
    (or (witnessed-revision-blob revision relative)
        (let ((commit (git-output root "rev-parse" "--verify" (concatenate 'string revision "^{commit}"))))
          (when commit
            (git-output root "rev-parse" "--verify" (format nil "~A:~A" commit relative)))))))

(defun reference-source-state (root relative run hash-file)
  (let ((pins (getf (getf (run-e2e run) :pins) :catalog)))
    (cond (pins
           (let ((pin (second (assoc relative pins :test #'equal))))
             (cond ((not (sha256-string-p pin)) :unpinned)
                   ((equal pin (funcall hash-file relative :sha256)) :current)
                   (t :changed))))
          (t
           (let ((blob (reference-revision-blob root relative (run-catalog-rev run))))
             (cond ((not blob) :unpinned)
                   ((equal blob (funcall hash-file relative :git)) :current)
                   (t :changed)))))))

(defvar *reference-scope-reader* (constantly :unproven))

(defun stale-reason (root behaviour-file behaviour entry read-reference hash-file)
  (let* ((path (run-file-for root entry))
         (run (and path (funcall read-reference path)))
         (subject (getf entry :subject))
         (name (getf entry :run))
         (relative (root-relative behaviour-file root)))
    (cond ((null path) (format nil "~A run ~A is not under results/" subject name))
          ((null run) (format nil "~A run ~A is unreadable" subject name))
          ((not (and (equal subject (run-subject run))
                     (find behaviour (run-results run) :key #'result-behaviour-id :test #'equal)))
           (format nil "~A run ~A does not contain this subject and behaviour" subject name))
          (t
           (case (reference-source-state root relative run hash-file)
             (:current
              (let ((state (funcall *reference-scope-reader* run behaviour)))
                (when state
                  (format nil "~A run ~A: ~A in ~A" subject name
                          (ecase state
                            (:unproven "no verifiable effective declaration")
                            (:not-selected "behaviour no longer selected")
                            (:binding "subject claim binding changed")
                            (:override "effective override or include context changed"))
                          (run-standard-id run)))))
             (:changed (format nil "~A differs from the source recorded by ~A run ~A" relative subject name))
             (:unpinned (format nil "~A has no verifiable source pin in ~A run ~A" relative subject name)))))))

(defun reference-case-ids (run behaviour)
  (loop for result in (run-results run)
        when (equal behaviour (result-behaviour-id result)) collect (result-test-id result)))

(defun run-level (run)
  (or (run-max-level run) (getf (run-probe run) :max-level)))

(defun recorded-draft-scope (run)
  (if (run-e2e run)
      (getf (getf (run-e2e run) :pins) :include-draft :unrecorded)
      (run-include-draft run)))

(defun reference-replacement-covers-p (original replacement behaviour)
  (let ((cases (reference-case-ids original behaviour))
        (draft-scope (recorded-draft-scope original)))
    (and cases (equal (run-subject original) (run-subject replacement))
         (equal (run-standard-id original) (run-standard-id replacement))
         (equal (run-level original) (run-level replacement))
         (typep draft-scope 'boolean) (eq draft-scope (recorded-draft-scope replacement))
         (subsetp cases (reference-case-ids replacement behaviour) :test #'equal))))

(defun reference-replacement-problem (root file id entry entries read-reference hash-file &optional behaviour)
  (let* ((name (getf entry :superseded-by))
         (subject (getf entry :subject))
         (replacement (find-if (lambda (other)
                                 (and (equal subject (getf other :subject))
                                      (equal name (getf other :run))
                                      (not (getf other :superseded-by))))
                               entries))
         (old (run-file-for root entry))
         (original (and old (funcall read-reference old))))
    (cond ((not original) (format nil "historical ~A run ~A is missing or unreadable" subject (getf entry :run)))
          ((not replacement) (format nil "supersession of ~A run ~A lacks active replacement ~A"
                                     subject (getf entry :run) name))
          ((stale-reason root file id replacement read-reference hash-file))
          ((getf replacement :historical-only)
           (format nil "~A run ~A is historical-only and cannot supersede ~A" subject name (getf entry :run)))
          (t
           (let* ((new (funcall read-reference (run-file-for root replacement)))
                  (derived (second (assoc id (reference-entries-from-run new name) :test #'equal)))
                  (unexercised (find-if (lambda (r) (and (equal id (result-behaviour-id r))
                                                         (not (case-execution-evidence-p r))))
                                        (run-results new))))
             (cond ((not (and (equal subject (run-subject original))
                              (reference-replacement-covers-p original new id)))
                    (format nil "~A run ~A does not cover the original scope of run ~A"
                            subject name (getf entry :run)))
                   ((and behaviour (behaviour-required-rows behaviour)
                         (not (complete-family-reference-p root behaviour replacement (run-standard-id original) read-reference :require-match nil)))
                    (format nil "~A run ~A lacks complete required-row pair evidence; cannot supersede ~A"
                            subject name (getf entry :run)))
                   (unexercised
                    (format nil "~A run ~A lacks case execution evidence for ~A; cannot supersede ~A"
                            subject name (result-test-id unexercised) (getf entry :run)))
                   ((not (every (lambda (key) (equal (getf replacement key) (getf derived key)))
                                '(:outcome :tier :max-level :glyph-anchor)))
                    (format nil "~A run ~A does not support the recorded replacement verdict" subject name))))))))

(defun call-with-reference-readers (root function &optional catalog)
  (with-read-memo
    (let ((*reference-trees* (reference-trees root))
          (runs (make-hash-table :test #'equal))
          (hashes (make-hash-table :test #'equal)))
      (labels ((read-reference (path)
                 (multiple-value-bind (run presentp) (gethash path runs)
                   (if presentp run (setf (gethash path runs) (read-reference-run path)))))
               (hash-file (relative method)
                 (let ((key (list relative method)))
                   (or (gethash key hashes)
                       (setf (gethash key hashes)
                             (ecase method
                               (:sha256 (e2e-sha256-file (merge-pathnames relative root)))
                               (:git (git-object-id :blob (read-octets (merge-pathnames relative root))))))))))
        (let ((*reference-scope-reader* (make-scope-reader (or catalog (and root (load-catalog root))) root #'hash-file)))
          (funcall function #'read-reference #'hash-file))))))

(defun stale-records (catalog root)
  (call-with-reference-readers root
    (lambda (read-reference hash-file)
      (let ((stale nil) (historical nil) (disposed 0))
        (loop for record in (catalog-verifications catalog)
              for id = (verification-record-behaviour record)
              for file = (gethash id (catalog-locations catalog))
              for entries = (verification-record-reference record)
              when file do
                (dolist (entry entries)
                  (let* ((replacement (getf entry :superseded-by))
                         (reason (if replacement
                                     (reference-replacement-problem root file id entry entries read-reference hash-file
                                                                    (gethash id (catalog-behaviours catalog)))
                                     (stale-reason root file id entry read-reference hash-file)))
                         (standard (verification-record-standard record))
                         (disposition (getf entry :historical-only)))
                    (cond (disposition
                           (incf disposed)
                           (push (list id standard
                                       (format nil "historical-only ~A run ~A: ~A~@[; stale gate: ~A~]"
                                               (getf entry :subject) (getf entry :run) disposition reason))
                                 stale))
                          (reason (push (list id standard reason) stale))
                          (replacement
                           (push (list id standard (format nil "historical ~A run ~A; superseded by ~A"
                                                          (getf entry :subject) (getf entry :run) replacement))
                                 historical))))))
        (values (nreverse stale) (nreverse historical) disposed)))
    catalog))

(defun current-reference-p (root file id entry entries read-reference hash-file behaviour)
  (and file (active-reference-entry-p entry)
       (not (stale-reason root file id entry read-reference hash-file))
       (let* ((name (getf entry :run))
              (run (funcall read-reference (run-file-for root entry)))
              (results (remove id (run-results run) :key #'result-behaviour-id :test-not #'equal))
              (derived (second (assoc id (reference-entries-from-run run name) :test #'equal))))
         (and results (every #'case-execution-evidence-p results)
              (every (lambda (key) (equal (getf entry key) (getf derived key))) '(:outcome :tier :glyph-anchor))
              (notany (lambda (old)
                        (and (equal name (getf old :superseded-by))
                             (equal (getf entry :subject) (getf old :subject))
                             (reference-replacement-problem root file id old entries read-reference hash-file behaviour)))
                      entries)))))

(defun compute-current-support (catalog)
  (let ((root (catalog-root catalog)) (support (make-hash-table :test 'equal)))
    (call-with-reference-readers root
      (lambda (read-reference hash-file)
        (dolist (record (catalog-verifications catalog))
          (let* ((id (verification-record-behaviour record))
                 (file (gethash id (catalog-locations catalog)))
                 (entries (verification-record-reference record))
                 (current (copy-verification-record record)))
            (setf (verification-record-reference current)
                  (remove-if-not (lambda (entry)
                                   (current-reference-p root file id entry entries read-reference hash-file
                                                        (gethash id (catalog-behaviours catalog))))
                                 entries)
                  (gethash (list id (verification-record-standard record)) support)
                  (record-supported-status catalog current read-reference)))))
      catalog)
    support))

(defun current-ceiling (catalog id standard)
  (gethash (list id standard) (or (catalog-current-support catalog)
                                  (setf (catalog-current-support catalog) (compute-current-support catalog)))
           :draft))

(defun effective-claim (recorded supported)
  (if (> (status-rank recorded) (status-rank supported)) :awaiting-reverification recorded))

(defun effective-status (catalog behaviour &optional overridden-in)
  (let* ((id (behaviour-id behaviour))
         (record (and overridden-in (find overridden-in (records-for catalog id)
                                          :key #'verification-record-standard :test #'equal)))
         (recorded (if record (verification-record-status record) (behaviour-status behaviour))))
    (values (if (plusp (status-rank recorded))
                (effective-claim recorded (current-ceiling catalog id (or overridden-in (behaviour-home behaviour))))
                recorded)
            recorded)))

(defun status-label (status &optional recorded)
  (if (eq status :awaiting-reverification)
      (format nil "Awaiting re-verification~@[ (recorded: ~(~A~))~]" recorded)
      (string-downcase status)))

(defun behaviour-status-label (catalog behaviour &optional overridden-in)
  (multiple-value-call #'status-label (effective-status catalog behaviour overridden-in)))

(defun unrecorded-verification-row (catalog behaviour standard)
  (let ((id (behaviour-id behaviour)) (status (behaviour-status behaviour)))
    (unless (or (eq status :stub)
                (find standard (records-for catalog id) :key #'verification-record-standard :test #'string=))
      (list :behaviour id :standard standard :status status
            :effective (effective-claim status :draft) :supported :draft
            :reasons (list "no verification record")))))

(defun verification-rows (catalog)
  (append
   (loop for record in (catalog-verifications catalog)
         collect (multiple-value-bind (supported reasons) (record-supported-status catalog record)
                   (list :behaviour (verification-record-behaviour record)
                         :standard (verification-record-standard record)
                         :status (verification-record-status record)
                         :effective (effective-claim (verification-record-status record)
                                                    (current-ceiling catalog (verification-record-behaviour record)
                                                                     (verification-record-standard record)))
                         :supported supported
                         :reasons reasons)))
   (loop for behaviour in (all-behaviours catalog)
         for row = (unrecorded-verification-row catalog behaviour (behaviour-home behaviour))
         when row collect row)
   (loop for override in (all-overrides catalog)
         for behaviour = (find-behaviour catalog (override-of override))
         for row = (unrecorded-verification-row catalog behaviour (override-in override))
         when row collect row)))

(defun print-verification-rows (rows stream)
  (dolist (row rows)
    (format stream "~A~@[ in ~A~]  ~A~:[ (declared support: ~(~A~))~;~*~]~@[  ~{~A~^; ~}~]~%"
            (getf row :behaviour)
            (let ((standard (getf row :standard))
                  (home (subseq (getf row :behaviour) 0 (position #\/ (getf row :behaviour)))))
              (and (string/= standard home) standard))
            (status-label (getf row :effective) (getf row :status))
            (eq (getf row :status) (getf row :supported))
            (getf row :supported)
            (getf row :reasons)))
  (let ((by-status '()))
    (dolist (row rows)
      (incf (getf by-status (getf row :effective) 0)))
    (format stream "~D behaviour~:P and override~:P:~{ ~A ~D~^,~}; ~D without a record~%"
            (length rows) (loop for (key n) on by-status by #'cddr append (list (status-label key) n))
            (count "no verification record" rows
                   :key (lambda (row) (first (getf row :reasons))) :test #'equal))))
