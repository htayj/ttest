(in-package #:ttest)

(defparameter *outcomes*
  '(:pass :fail :deviant :unsupported :refused-by-policy :unobservable :not-applicable :error))

(defparameter *outcome-severity*
  '(:pass :unobservable :refused-by-policy :unsupported :deviant :fail :error))

(defparameter *runnable-statuses* '(:verified :verified-provisional))

(defstruct result
  (test-id "" :type string)
  (behaviour-id "" :type string)
  subject
  run-id
  (outcome :error :type keyword)
  (tier 1)
  observed
  expected
  (transcript (empty-octets))
  (ms 0)
  judge
  note
  leaked
  (evidence '() :type list))

(defstruct run
  id
  subject
  version
  nixpkgs
  catalog-rev
  (backend :tty)
  capture-command
  probe
  standard-id
  (results '() :type list))

(defun worse-outcome (left right)
  (if (> (position left *outcome-severity*) (position right *outcome-severity*))
      left
      right))

(defun combined-outcome (outcomes)
  (let ((applicable (remove :not-applicable outcomes)))
    (cond ((null outcomes) nil)
          ((null applicable) :not-applicable)
          (t (reduce #'worse-outcome applicable)))))

(defun case-behaviour-id (case)
  (let ((id (ttest-case-id case)))
    (subseq id 0 (position #\# id))))

(defun elapsed-ms (start)
  (round (* 1000 (- (get-internal-real-time) start)) internal-time-units-per-second))

(defun step-fail (control &rest arguments)
  (apply #'protocol-fail control arguments))

(defun resolve-position (spec geometry)
  (cond ((integerp spec) spec)
        ((and (consp spec)
              (member (first spec) '(:rows :cols))
              (typep (rest spec) '(or null (cons integer null))))
         (when geometry
           (+ (if (eq (first spec) :rows) (first geometry) (second geometry))
              (or (second spec) 0))))
        (t (step-fail "~S is not a cursor position (an integer, (:rows [N]) or (:cols [N]))"
                      spec))))

(defun reply-observation (replies)
  (cons :reply (mapcar #'control-string replies)))

(defun expect-cursor (session arguments geometry)
  (unless (= 2 (length arguments))
    (step-fail ":expect-cursor takes ROW and COL, not ~S" arguments))
  (let ((row (resolve-position (first arguments) geometry))
        (col (resolve-position (second arguments) geometry)))
    (if (not (and row col))
        (values :unobservable nil (list :cursor (first arguments) (second arguments))
                "the probe found no geometry to resolve the expected position")
        (let ((expected (list :cursor row col)))
          (multiple-value-bind (actual-row actual-col) (session-cpr session)
            (cond ((null actual-row)
                   (values :unobservable nil expected "no CPR reply"))
                  ((and (= row actual-row) (= col actual-col))
                   (values :pass expected expected))
                  (t
                   (values :fail (list :cursor actual-row actual-col) expected))))))))

(defun expect-reply (session arguments required)
  (unless (= 1 (length arguments))
    (step-fail ":expect-reply takes one pattern, not ~S" arguments))
  (let ((pattern (first arguments)))
    (check-pattern pattern)
    (multiple-value-bind (replies sentinel-seen)
        (session-query session '() :sentinel (sentinel-avoiding pattern))
      (let ((expected (list :reply pattern))
            (matching (match-any pattern replies)))
        (cond (matching
               (values :pass (reply-observation (list matching)) expected))
              (replies
               (values :fail (reply-observation replies) expected))
              ((not sentinel-seen)
               (values :unobservable (reply-observation replies) expected
                       "the sentinel was not answered"))
              (t
               (values (if (eq required t) :unsupported :not-applicable)
                       (list :no-reply) expected "no reply before the sentinel")))))))

(defun expect-no-reply (session arguments)
  (when arguments
    (step-fail ":expect-no-reply takes no arguments, not ~S" arguments))
  (multiple-value-bind (replies sentinel-seen) (session-query session '())
    (cond (replies
           (values :fail (reply-observation replies) (list :no-reply)))
          ((not sentinel-seen)
           (values :unobservable nil (list :no-reply) "the sentinel was not answered"))
          (t
           (values :pass (list :no-reply) (list :no-reply))))))

(defun resolve-grid-clause (clause geometry)
  (destructuring-bind (kind &rest arguments) clause
    (ecase kind
      (:row (list :row
                  (resolve-position (first arguments) geometry)
                  (string-right-trim " " (second arguments))))
      (:cell (list :cell
                   (resolve-position (first arguments) geometry)
                   (resolve-position (second arguments) geometry)
                   (third arguments)))
      (:cursor (list :cursor
                     (resolve-position (first arguments) geometry)
                     (resolve-position (second arguments) geometry))))))

(defun grid-clause-resolved-p (clause)
  (every #'identity (rest clause)))

(defun observe-grid-clause (grid clause)
  (destructuring-bind (kind row &rest arguments) clause
    (ecase kind
      (:row (list :row row (grid-row-text grid row)))
      (:cell (list :cell row (first arguments) (grid-cell grid row (first arguments))))
      (:cursor (cons :cursor (grid-cursor grid))))))

(defun expect-grid (session arguments geometry)
  (unless (and arguments (every #'grid-clause-p arguments))
    (step-fail ":expect-grid takes (:row R TEXT), (:cell R C TEXT) or (:cursor R C) clauses, not ~S"
               arguments))
  (let ((grid (transport-grid (session-transport session)))
        (clauses (mapcar (lambda (clause) (resolve-grid-clause clause geometry)) arguments)))
    (cond ((null grid)
           (values :no-grid nil nil "grid assertions skipped: the backend has no grid readback"))
          ((notevery #'grid-clause-resolved-p clauses)
           (values :unobservable nil (cons :grid arguments)
                   "the probe found no geometry to resolve the expected positions"))
          (t
           (let ((observed (mapcar (lambda (clause) (observe-grid-clause grid clause)) clauses)))
             (values (if (equal observed clauses) :pass :fail)
                     (cons :grid observed)
                     (cons :grid clauses)))))))

(defun perform-step (session test-step geometry required)
  (unless (and (consp test-step) (keywordp (first test-step)) (well-formed-list-p test-step))
    (step-fail "~S is not a test step" test-step))
  (destructuring-bind (kind &rest arguments) test-step
    (case kind
      (:send (apply #'session-send session arguments) :pass)
      (:expect-cursor (expect-cursor session arguments geometry))
      (:expect-reply (expect-reply session arguments required))
      (:expect-no-reply (expect-no-reply session arguments))
      (:expect-grid (expect-grid session arguments geometry))
      (t (step-fail "unknown test step ~S" kind)))))

(defun step-tier (test-step)
  (if (eq (first test-step) :expect-grid) 2 1))

(defun step-options-p (arguments keys)
  (and (well-formed-list-p arguments)
       (evenp (length arguments))
       (loop for key in arguments by #'cddr
             always (member key keys))))

(defun show-observation-arguments-p (arguments)
  (and (step-options-p arguments '(:at :label))
       (destructuring-bind (&key at (label "")) arguments
         (and (consp at) (well-formed-list-p at) (= 2 (length at)) (stringp label)))))

(defparameter *not-checked-observation* "(not checked: an earlier step failed)")

(defun show-observation (session arguments shown geometry)
  (unless (show-observation-arguments-p arguments)
    (step-fail ":show-observation takes :at (ROW COL) and :label TEXT, not ~S" arguments))
  (destructuring-bind (&key at (label "")) arguments
    (let ((row (resolve-position (first at) geometry))
          (col (resolve-position (second at) geometry)))
      (when (and row col)
        (session-send session
                      (list :csi (format nil "~D;~D" row col) #\H)
                      (list :text (concatenate 'string label
                                               (if (eq shown :not-checked)
                                                   *not-checked-observation*
                                                   (human-observation shown)))))))))

(defun perform-snapshot (session arguments case)
  (unless (step-options-p arguments '(:name :video))
    (step-fail ":snapshot takes :name STRING and :video MS, not ~S" arguments))
  (destructuring-bind (&key name video) arguments
    (unless (and (typep name '(or null string)) (typep video '(or null (integer 1))))
      (step-fail ":snapshot takes :name STRING and :video MS, not ~S" arguments))
    (take-snapshot session (and case (ttest-case-id case)) :name name :video video)))

(defun snapshot-ahead-p (steps)
  (find :snapshot steps :key (lambda (test-step) (and (consp test-step) (first test-step)))))

(defun join-notes (notes)
  (let ((present (remove nil notes)))
    (and present (format nil "~{~A~^; ~}" present))))

(defun perform-steps (session steps geometry required &optional case)
  (let ((outcome :pass) (tier 1) observed expected note skipped evidence capture-notes decided shown)
    (loop for (test-step . later) on steps
          for kind = (and (consp test-step) (first test-step))
          do (cond ((eq kind :show-observation)
                    (show-observation session (rest test-step) shown geometry))
                   ((eq kind :snapshot)
                    (multiple-value-bind (items capture-note)
                        (perform-snapshot session (rest test-step) case)
                      (setf evidence (append evidence items))
                      (when capture-note
                        (push capture-note capture-notes))))
                   ((not decided)
                    (multiple-value-bind (step-outcome step-observed step-expected step-note)
                        (perform-step session test-step geometry required)
                      (cond ((eq step-outcome :no-grid)
                             (setf skipped step-note))
                            (t
                             (when step-expected
                               (setf observed step-observed
                                     expected step-expected
                                     shown step-observed)
                               (when (member step-outcome '(:pass :fail))
                                 (setf tier (max tier (step-tier test-step)))))
                             (unless (eq step-outcome :pass)
                               (setf outcome step-outcome
                                     note step-note
                                     decided t))))))
                   ((eq kind :send)
                    (perform-step session test-step geometry required))
                   (t (setf shown :not-checked)))
          until (and decided (not (snapshot-ahead-p later))))
    (let ((capture-note (join-notes (reverse capture-notes))))
      (if (and skipped (eq outcome :pass) (null expected))
          (values :unobservable nil nil (join-notes (list skipped capture-note)) tier evidence)
          (values outcome observed expected
                  (join-notes (list (if decided note skipped) capture-note))
                  tier evidence)))))

(defun case-geometry (case probe)
  (let ((declared (ttest-case-geometry case))
        (probed (getf probe :geometry)))
    (cond ((equal declared '(:probe)) probed)
          ((or (null probed) (equal declared probed)) declared)
          (t (step-fail "the test needs geometry ~{~D×~D~} but the probe found ~{~D×~D~}"
                        declared probed)))))

(defun perform-case (session case probe required context)
  (let ((geometry (case-geometry case probe))
        (enter (and context (edge-enter context)))
        (exit (and context (edge-exit context))))
    (when enter
      (session-send session enter))
    (multiple-value-prog1
        (perform-steps session
                       (append (ttest-case-setup case) (ttest-case-steps case))
                       geometry
                       required
                       case)
      (when exit
        (session-send session exit)))))

(defun run-case (session case probe &key (required t) context)
  (let ((start (get-internal-real-time)))
    (session-clear-transcript session)
    (multiple-value-bind (outcome observed expected note tier evidence)
        (handler-case (perform-case session case probe required context)
          (ttest-error (condition)
            (values :error nil nil (ttest-error-message condition) 1 '())))
      (make-result :test-id (ttest-case-id case)
                   :behaviour-id (case-behaviour-id case)
                   :outcome outcome
                   :tier tier
                   :observed observed
                   :expected expected
                   :transcript (session-transcript-octets session)
                   :ms (elapsed-ms start)
                   :note note
                   :evidence evidence))))

(defun skipped-results (tests outcome note)
  (mapcar (lambda (case)
            (make-result :test-id (ttest-case-id case)
                         :behaviour-id (case-behaviour-id case)
                         :outcome outcome
                         :note note))
          tests))

(defun reset-then-run-case (session case probe required context)
  (session-clear-transcript session)
  (multiple-value-bind (ok detail)
      (handler-case (session-reset session probe)
        (ttest-error (condition)
          (values nil (ttest-error-message condition))))
    (if ok
        (run-case session case probe :required required :context context)
        (make-result :test-id (ttest-case-id case)
                     :behaviour-id (case-behaviour-id case)
                     :outcome :error
                     :leaked t
                     :transcript (session-transcript-octets session)
                     :note (format nil "reset failed: ~A" detail)))))

(defun order-by-assumptions (entries)
  (let ((by-id (make-hash-table :test 'equal))
        (state (make-hash-table :test 'equal))
        (order '()))
    (dolist (entry entries)
      (setf (gethash (behaviour-id (resolved-behaviour entry)) by-id) entry))
    (labels ((visit (entry)
               (let ((id (behaviour-id (resolved-behaviour entry))))
                 (unless (gethash id state)
                   (setf (gethash id state) :visiting)
                   (dolist (assumed (behaviour-assumes (resolved-behaviour entry)))
                     (let ((prerequisite (gethash assumed by-id)))
                       (when prerequisite
                         (visit prerequisite))))
                   (setf (gethash id state) :placed)
                   (push entry order)))))
      (mapc #'visit entries))
    (nreverse order)))

(defun unmet-assumption (behaviour outcomes)
  (dolist (assumed (behaviour-assumes behaviour))
    (let ((outcome (gethash assumed outcomes)))
      (unless (eq outcome :pass)
        (return (values assumed outcome))))))

(defun below-min-version-p (behaviour version)
  (let ((minimum (behaviour-min-version behaviour)))
    (and minimum version (minusp (version-compare version minimum)))))

(defun demo-case-p (case)
  (snapshot-ahead-p (append (ttest-case-setup case) (ttest-case-steps case))))

(defun picture-only-result (result note)
  (setf (result-outcome result) :unobservable
        (result-tier result) 1
        (result-observed result) nil
        (result-expected result) nil
        (result-note result) (join-notes (list note "the demo ran only to capture the screen"
                                               (result-note result))))
  result)

(defun run-unobservable-behaviour (session entry probe note)
  (let ((behaviour (resolved-behaviour entry)))
    (mapcar (lambda (case)
              (if (demo-case-p case)
                  (picture-only-result (reset-then-run-case session case probe
                                                            (behaviour-required behaviour)
                                                            (resolved-context entry))
                                       note)
                  (first (skipped-results (list case) :unobservable note))))
            (resolved-tests entry))))

(defparameter *assumption-note-prefix* "assumes ")

(defun assumption-note (assumed outcome)
  (format nil "~A~A, which ~:[was not run~;came out ~:*~(~A~)~]" *assumption-note-prefix* assumed outcome))

(defun assumption-note-p (note)
  (and (stringp note)
       (>= (length note) (length *assumption-note-prefix*))
       (string= *assumption-note-prefix* note :end2 (length *assumption-note-prefix*))))

(defun run-behaviour (session entry probe outcomes version)
  (let* ((behaviour (resolved-behaviour entry))
         (tests (resolved-tests entry)))
    (multiple-value-bind (assumed assumed-outcome) (unmet-assumption behaviour outcomes)
      (cond (assumed
             (run-unobservable-behaviour
              session entry probe
              (assumption-note assumed assumed-outcome)))
            ((below-min-version-p behaviour version)
             (skipped-results tests :not-applicable
                              (format nil "subject version ~A is below :min-version ~A"
                                      version (behaviour-min-version behaviour))))
            (t
             (mapcar (lambda (case)
                       (reset-then-run-case session case probe
                                            (behaviour-required behaviour)
                                            (resolved-context entry)))
                     tests))))))

(defun runnable-p (behaviour include-draft)
  (let ((status (behaviour-status behaviour)))
    (or (member status *runnable-statuses*)
        (and include-draft (eq status :draft)))))

(defun run-standard (catalog subject-id standard-id session
                     &key include-draft no-probe (run-id (make-run-id))
                       (nixpkgs (locked-nixpkgs-revision (catalog-root catalog)))
                       (catalog-rev (catalog-revision (catalog-root catalog))))
  (let* ((subject (find-subject catalog subject-id))
         (standard (find-standard catalog standard-id))
         (entries (remove-if-not (lambda (entry)
                                   (runnable-p (resolved-behaviour entry) include-draft))
                                 (effective-behaviours catalog (standard-id standard))))
         (version (resolve-subject-version catalog subject))
         (probe (if (or no-probe (subject-no-probe subject))
                    '()
                    (session-probe session)))
         (outcomes (make-hash-table :test 'equal))
         (results '()))
    (dolist (entry (order-by-assumptions entries))
      (let ((behaviour-results (run-behaviour session entry probe outcomes version)))
        (setf (gethash (behaviour-id (resolved-behaviour entry)) outcomes)
              (combined-outcome (mapcar #'result-outcome behaviour-results)))
        (dolist (result behaviour-results)
          (setf (result-subject result) (subject-id subject)
                (result-run-id result) run-id)
          (push result results))))
    (session-settle session)
    (make-run :id run-id
              :subject (subject-id subject)
              :version version
              :nixpkgs nixpkgs
              :catalog-rev catalog-rev
              :probe (remove-plist-key probe :da1-control)
              :standard-id (standard-id standard)
              :results (nreverse results))))

(defun remove-plist-key (plist key)
  (loop for (k v) on plist by #'cddr
        unless (eq k key)
          append (list k v)))

(defun behaviour-outcomes (run)
  (let ((grouped '()))
    (dolist (result (run-results run))
      (let ((entry (assoc (result-behaviour-id result) grouped :test #'string=)))
        (if entry
            (push (result-outcome result) (cdr entry))
            (push (list (result-behaviour-id result) (result-outcome result)) grouped))))
    (mapcar (lambda (entry) (cons (car entry) (combined-outcome (cdr entry))))
            (nreverse grouped))))
