(in-package #:ttest)

(defparameter *n-min* 10)

(defparameter *scaled-class-row-label* "scaled glyph class")

(defparameter *score-sets*
  '((:provisional "measured" (:verified :verified-provisional :awaiting-reverification :draft))
    (:headline "verified-only" (:verified))))

(defun score-set-statuses (set)
  (third (assoc set *score-sets*)))

(defparameter *tallied-outcomes*
  '(:pass :fail :deviant :unsupported :refused-by-policy :unobservable :needs-interaction :error))

(defun ratio-or-nil (numerator denominator)
  (and (plusp denominator) (/ numerator denominator)))

(defun score-row (label entries)
  (let ((counts (make-hash-table))
        (not-applicable 0)
        (determinable 0))
    (loop for (outcome required) in entries
          do (incf (gethash outcome counts 0))
             (case outcome
               ((:pass :fail :deviant) (incf determinable))
               (:unsupported (if (eq required t)
                                 (incf determinable)
                                 (incf not-applicable)))
               (:not-applicable (incf not-applicable))))
    (let ((n (length entries)))
      (append (list :label label
                    :n n
                    :not-applicable not-applicable
                    :determinable determinable
                    :det-score (ratio-or-nil (gethash :pass counts 0) determinable)
                    :coverage (ratio-or-nil determinable (- n not-applicable))
                    :reliable (>= determinable *n-min*))
              (loop for outcome in *tallied-outcomes*
                    append (list outcome (gethash outcome counts 0)))))))

(defun overriding-standards (catalog standard-id)
  (loop for entry in (effective-behaviours catalog standard-id)
        when (resolved-overridden-in entry)
          collect (cons (behaviour-id (resolved-behaviour entry)) (resolved-overridden-in entry))))

(defun find-override (catalog behaviour-id standard-id)
  (and standard-id
       (find behaviour-id (gethash standard-id (catalog-overrides catalog))
             :key #'override-of :test #'string=)))

(defun plain-fields (behaviour override)
  (flet ((pick (override-reader behaviour-reader)
           (or (and override (funcall override-reader override))
               (and behaviour (funcall behaviour-reader behaviour)))))
    (list :plain-title (or (pick #'override-plain-title #'behaviour-plain-title)
                           (and behaviour (behaviour-title behaviour)))
          :explain (or (pick #'override-explain #'behaviour-explain)
                       (pick #'override-description #'behaviour-description))
          :you-should-see (pick #'override-you-should-see #'behaviour-you-should-see)
          :exemplar (pick #'override-exemplar #'behaviour-exemplar))))

(defun behaviour-results (run id)
  (remove id (run-results run) :key #'result-behaviour-id :test-not #'string=))

(defun assumed-plain-title (catalog id overridden)
  (let ((behaviour (gethash id (catalog-behaviours catalog))))
    (getf (plain-fields behaviour
                        (find-override catalog id (cdr (assoc id overridden :test #'string=))))
          :plain-title)))

(defun unmet-assumptions (catalog behaviour outcomes overridden)
  (loop for assumed in (and behaviour (behaviour-assumes behaviour))
        for scored = (assoc assumed outcomes :test #'string=)
        when (and scored (not (eq (cdr scored) :pass)))
          collect (list :id assumed
                        :plain-title (or (assumed-plain-title catalog assumed overridden) assumed)
                        :outcome (cdr scored)
                        :scored (and scored t))))

(defun note-parts (note)
  (and note
       (loop for start = 0 then (+ end 2)
             for end = (search "; " note :start2 start)
             collect (subseq note start end)
             while end)))

(defun note-assumptions (note)
  (loop for part in (note-parts note)
        for detail = (and (assumption-note-p part) (subseq part (length *assumption-note-prefix*)))
        for comma = (and detail (search ", which " detail))
        for outcome = (and comma (subseq detail (+ comma (length ", which "))))
        when comma
          collect (cons (subseq detail 0 comma)
                        (and (uiop:string-prefix-p "came out " outcome)
                             (let ((name (subseq outcome (length "came out "))))
                               (or (find name (cons :not-applicable *outcome-severity*) :test #'string-equal)
                                   name))))))

(defun recorded-unmet-assumptions (catalog behaviour results outcomes overridden)
  (let ((recorded (remove-duplicates (loop for result in results
                                           for reason = (result-unobservable-reason result)
                                           for upstream = (and (eq (first reason) :blocked-by-prerequisite) (second reason))
                                           append (if upstream
                                                      (list (cons (car upstream) (unless (eq (cdr upstream) :not-run) (cdr upstream))))
                                                      (note-assumptions (result-note result))))
                                     :test #'equal :from-end t)))
    (if recorded
        (loop for (id . outcome) in recorded
              for current = (assoc id outcomes :test #'string=)
              collect (list :id id
                            :plain-title (or (assumed-plain-title catalog id overridden) id)
                            :outcome outcome
                            :current (cdr current)
                            :scored (and current t)))
        (loop for assumption in (unmet-assumptions catalog behaviour outcomes overridden)
              collect (list* :current (getf assumption :outcome) assumption)))))

(defun catalog-reading-rank (catalog id)
  (let* ((behaviour (gethash id (catalog-behaviours catalog)))
         (home (and behaviour (behaviour-home behaviour)))
         (order (catalog-standard-order catalog)))
    (list (or (and home (position home order :test #'string=)) (length order))
          (or (and home (position id (own-behaviours catalog home)
                                  :key #'behaviour-id :test #'string=))
              0))))

(defun reading-order< (left right)
  (loop for a in left
        for b in right
        when (< a b) return t
        when (> a b) return nil))

(defparameter *level-reference-standards*
  '((1 . "dec-vt102") (2 . "dec-vt220") (3 . "dec-vt320") (4 . "dec-vt420") (5 . "dec-vt520")))

(defun level-reference-standard (level)
  (cdr (assoc level *level-reference-standards*)))

(defun delta-levels (catalog)
  (let ((levels (make-hash-table :test #'equal)))
    (loop for (level . standard-id) in *level-reference-standards*
          when (gethash standard-id (catalog-standards catalog))
            do (dolist (entry (effective-behaviours catalog standard-id))
                 (let ((id (behaviour-id (resolved-behaviour entry))))
                   (unless (gethash id levels)
                     (setf (gethash id levels) level)))))
    levels))

(defun scoring-level (behaviour id deltas)
  (let ((declared (and behaviour (behaviour-level behaviour))))
    (if (typep declared '(integer 1 5))
        declared
        (and deltas (gethash id deltas)))))

(defun da1-pp-level (pp)
  (case pp
    ((1 6 12) 1)
    (62 2)
    (63 3)
    (64 4)
    (65 5)))

(defun wire-level (probe)
  (or (getf probe :level) (da1-pp-level (getf probe :da1-pp))))

(defun selected-behaviour-sources (source)
  (if (getf source :case-sources)
      (remove-duplicates (mapcar #'cdr (getf source :case-sources)) :from-end t)
      (list source)))

(defun case-source (entry result)
  (cdr (assoc (result-test-id result) (getf (getf entry :source) :case-sources) :test #'equal)))

(defun scored-behaviours (run catalog &optional deltas sources)
  (let* ((overridden (overriding-standards catalog (run-standard-id run)))
         (outcomes (behaviour-outcomes run))
         (prerequisite-outcomes (behaviour-outcomes run #'combined-conformance-outcome))
         (entries
           (loop for (id . outcome) in outcomes
                 for behaviour = (gethash id (catalog-behaviours catalog))
                 for overridden-in = (cdr (assoc id overridden :test #'string=))
                 for source = (cdr (assoc id sources :test #'equal))
                 for coverage = (when (and behaviour (behaviour-required-rows behaviour))
                                  (or (getf source :row-coverage)
                                      (row-family-coverage behaviour (or (getf source :run) run))))
                 for partial = (and coverage (not (getf source :row-coverage))
                                    (member id (getf source :incomplete-families) :test #'equal))
                 for (status recorded) = (when behaviour (multiple-value-list (effective-status catalog behaviour overridden-in)))
                 collect (list* :id id
                                :home (and behaviour (behaviour-home behaviour))
                                :level (scoring-level behaviour id deltas)
                                :overridden-in overridden-in
                                :row (or overridden-in (and behaviour (behaviour-home behaviour)))
                                :status (or status :unknown) :recorded-status recorded
                                :required (if behaviour (behaviour-required behaviour) t)
                                :outcome (if (and (eq :pass outcome)
                                                  (or (getf source :missing-cases)
                                                      (and coverage (or partial (< (getf coverage :matched)
                                                                                   (getf coverage :expected))))))
                                             :unobservable outcome)
                                :missing-cases (getf source :missing-cases)
                                :scaled-class (combined-outcome (remove nil (mapcar #'scaled-class-outcome (behaviour-results run id))))
                                :visual (combined-visual-outcome
                                         (loop for result in (behaviour-results run id)
                                               append (result-visual result)))
                                :row-coverage coverage
                                :partial-family partial
                                :decided-failure (and coverage (eq :fail outcome)
                                                      (member id (getf source :decided-failures) :test #'equal) t)
                                :row-notes (and coverage (getf source :row-notes))
                                :results (behaviour-results run id)
                                :subject (run-subject run)
                                :unmet-assumptions (recorded-unmet-assumptions catalog behaviour (behaviour-results run id)
                                                                      prerequisite-outcomes overridden)
                                (plain-fields behaviour (find-override catalog id overridden-in))))))
    (add-unobservable-states
     catalog overridden
     (stable-sort entries #'reading-order<
                  :key (lambda (entry) (catalog-reading-rank catalog (getf entry :id)))))))

(defparameter *settled-upstream-outcomes* '(:fail :deviant :unsupported :refused-by-policy :not-applicable))

(defun scorecard-result-subject (entry result)
  (or (result-subject result) (getf entry :subject)))

(defun scorecard-result-reason (entry result)
  (effective-unobservable-reason result (scorecard-result-subject entry result)))

(defun entry-unobservable-reasons (entry)
  (loop for result in (getf entry :results)
        when (unobservable-result-p result) collect (scorecard-result-reason entry result)))

(defun add-unobservable-states (catalog overridden entries)
  (let ((by-id (make-hash-table :test #'equal))
        (rank (make-hash-table :test #'equal))
        (states (make-hash-table :test #'equal)))
    (loop for entry in entries
          for index from 0
          do (setf (gethash (getf entry :id) by-id) entry
                   (gethash (getf entry :id) rank) index))
    (labels ((blocker (id outcome on-card)
               (list :id id :outcome outcome :on-card on-card
                     :plain-title (if on-card
                                      (entry-title (gethash id by-id))
                                      (or (assumed-plain-title catalog id overridden) id))))
             (root (reason visiting)
               (destructuring-bind (id . recorded) (second reason)
                 (let ((upstream (gethash id by-id)))
                   (cond ((null upstream)
                          (and (member recorded *settled-upstream-outcomes*) (blocker id recorded nil)))
                         ((member (getf upstream :outcome) *settled-upstream-outcomes*)
                          (blocker id (getf upstream :outcome) t))
                         ((member id visiting :test #'equal) nil)
                         (t (destructuring-bind (&optional upstream-state upstream-root) (state upstream visiting)
                              (case upstream-state
                                (:by-design (blocker id :unobservable t))
                                (:blocked upstream-root))))))))
             (classify (reasons visiting)
               (cond ((and reasons (every (lambda (reason) (eq :by-design (first reason))) reasons))
                      (list :by-design))
                     ((and reasons (every (lambda (reason) (eq :blocked-by-prerequisite (first reason))) reasons))
                      (let ((roots (mapcar (lambda (reason) (root reason visiting)) reasons)))
                        (if (every #'identity roots)
                            (list :blocked (first (stable-sort roots #'<
                                                               :key (lambda (root)
                                                                      (gethash (getf root :id) rank most-positive-fixnum)))))
                            (list :not-checked-yet))))
                     (t (list :not-checked-yet))))
             (state (entry visiting)
               (when (eq :unobservable (getf entry :outcome))
                 (multiple-value-bind (known found) (gethash (getf entry :id) states)
                   (if found
                       known
                       (setf (gethash (getf entry :id) states)
                             (classify (entry-unobservable-reasons entry) (cons (getf entry :id) visiting))))))))
      (dolist (entry entries)
        (state entry '()))
      (loop for entry in entries
            for (state root) = (gethash (getf entry :id) states)
            for row-marks = (loop for result in (getf entry :results)
                                  when (eq :unobservable (result-shown-outcome result))
                                    collect (cons result (first (classify (list (scorecard-result-reason entry result))
                                                                         (list (getf entry :id))))))
            collect (list* :unobservable-state state :blocked-by root :row-marks row-marks entry)))))

(defun subject-plain-fields (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (list :subject-title (or (and subject (subject-plain-title subject)) subject-id)
          :subject-explain (and subject (subject-explain subject)))))

(defun set-rows (standard-id order behaviours statuses &key hide-own-ratios)
  (let ((members (remove-if-not (lambda (entry) (member (getf entry :status) statuses))
                                behaviours)))
    (flet ((entries (selected &optional (key :outcome))
             (mapcar (lambda (entry) (list (getf entry key) (getf entry :required)))
                     selected)))
      (append (cons (score-row standard-id (entries members))
                    (loop for home in order
                          for own = (remove home members :key (lambda (entry) (getf entry :row))
                                                         :test-not #'equal)
                          when (or own (string= home standard-id))
                            collect (append (score-row (format nil "~A (own)" home) (entries own))
                                            (when hide-own-ratios (list :hide-ratios t)))))
              (let ((scaled (remove-if-not (lambda (entry) (getf entry :scaled-class)) members)))
                (when scaled
                  (list (append (score-row *scaled-class-row-label* (entries scaled :scaled-class)) (list :class :scaled-glyph)))))))))

(defun level-row-label (level wire)
  (format nil "L~D ~A~:[~; (not claimed on the wire)~]"
          level (level-reference-standard level) (and wire (> level wire))))

(defun level-rows (behaviours statuses top wire)
  (let ((members (remove-if-not (lambda (entry)
                                  (and (member (getf entry :status) statuses) (getf entry :level)))
                                behaviours)))
    (flet ((entries (selected)
             (mapcar (lambda (entry) (list (getf entry :outcome) (getf entry :required)))
                     selected)))
      (append
       (loop for level from 1 to top
             collect (append (score-row (level-row-label level wire)
                                        (entries (remove level members
                                                         :key (lambda (entry) (getf entry :level))
                                                         :test-not #'eql)))
                             (list :level level :claimed (and wire (<= level wire)))))
       (list (append (score-row (format nil "cumulative L1~:[–L~D~;~]" (= top 1) top) (entries members))
                     (list :level :cumulative)))))))

(defun spine-level-top (standard behaviours)
  (let ((level (standard-level standard)))
    (when (typep level '(integer 1 5))
      (reduce #'max behaviours :key (lambda (entry) (or (getf entry :level) 0))
                               :initial-value level))))

(defparameter *transport-validation-terminals* '(:plink :inetutils-telnet))

(defparameter *transport-validation-scope*
  "transport validation of a connection client. It records what the client sent over the connection; it is not evidence from the system the protocol came from and is never an exemplar.")

(defun transport-validation-run-p (run)
  (and (member (getf (run-environment run) :terminal) *transport-validation-terminals*) t))

(defparameter *firmware-evidence-labels* '((:mame-vt52 . "VT52 firmware under MAME")))

(defun firmware-evidence-label (run)
  (cdr (assoc (getf (run-environment run) :terminal) *firmware-evidence-labels*)))

(defun firmware-evidence-run-p (run)
  (and (firmware-evidence-label run) t))

(defun firmware-evidence-scope (label)
  (format nil "~A. The original terminal firmware ran inside the MAME emulator from ROM files supplied locally by whoever ran it; this is not an observation of original hardware, never an exemplar and never the reference vote." label))

(defun run-claim-role (run catalog)
  (when (run-e2e run)
    (let ((subject (gethash (run-subject run) (catalog-subjects catalog))))
      (if (and subject
               (or (persona-default-p (run-standard-id run) (run-subject run))
                   (some (lambda (claim) (member (run-standard-id run) (linearize catalog claim) :test #'equal))
                         (subject-declared-claims subject))))
          :declared :cross-check))))

(defun check-run-backend (run catalog)
  (let* ((subject (gethash (run-subject run) (catalog-subjects catalog)))
         (configured (and subject (getf (subject-config subject) :backend))))
    (when (and (or (eq :common-term-engine (run-backend run)) (eq :common-term-engine configured))
               (not (eq (run-backend run) configured)))
      (error 'ttest-error
             :message (format nil "run ~A of ~A was recorded on the ~(~A~) backend, but that subject runs on ~(~A~); an engine result is never filed under another subject"
                              (run-id run) (run-subject run) (run-backend run) configured)))))

(defun run-capture-info (run)
  (list :run-id (run-id run)
        :subject (run-subject run)
        :version (run-version run)
        :nixpkgs (run-nixpkgs run)
        :catalog-rev (run-catalog-rev run)
        :backend (run-backend run)
        :engine (run-engine run)
        :environment (run-environment run)
        :e2e (run-e2e run)
        :probe (let ((probe (run-probe run))
                     (level (run-level run)))
                 (if (and level (not (eql level (getf probe :max-level))))
                     (append (remove-plist-key probe :max-level) (list :max-level level))
                     probe))))

(defun entry-uncounted-reason (entry)
  (cond ((and (getf entry :missing-cases) (not (eq :fail (getf entry :outcome)))) :partial-family)
        ((and (getf entry :partial-family) (not (getf entry :decided-failure))) :partial-family)
        ((every #'uncounted-scaled-result-p (getf entry :results)) :observation)
        ((not (member (getf entry :status) (score-set-statuses :provisional))) :status)))

(defun counted-scorecard-entries (behaviours)
  (remove-if #'entry-uncounted-reason behaviours))

(defun counted-entry-outcome (entry)
  (if (entry-uncounted-reason entry) :unobservable (getf entry :outcome)))

(defun uncounted-note (reason)
  (case reason
    (:status (list :sub " · not counted: the rule itself is disputed or unsettled"))
    (:partial-family (list :sub " · not counted: the runs did not measure every required step"))
    (:observation (list :sub " · not counted: only an observation the card does not score"))))

(defun uncounted-reason-clause (reasons)
  (let ((partial (member :partial-family reasons))
        (observation (member :observation reasons)))
    (cond ((and partial observation)
           "the runs did not measure every required step or recorded only an observation that is not scored")
          (partial "the runs did not measure every required step")
          (observation "the runs recorded only an observation that is not scored"))))

(defun measurement-uncounted-sentence (reasons)
  (let ((partial (count :partial-family reasons))
        (observation (count :observation reasons)))
    (cond ((and (plusp partial) (plusp observation))
           (format nil "~D more are not counted: ~D ~:*~[were~;was~:;were~] measured only in part and ~D ~:*~[have~;has~:;have~] only an observation the card does not score."
                   (+ partial observation) partial observation))
          ((plusp partial)
           (format nil "~D more ~:*~[were~;was~:;were~] measured only in part and ~:*~[are~;is~:;are~] not counted." partial))
          ((plusp observation)
           (format nil "~D more ~:*~[have~;has~:;have~] only an observation the card does not score and ~:*~[are~;is~:;are~] not counted."
                   observation)))))

(defun uncounted-sentence (reasons)
  (let ((status (count :status reasons)))
    (format nil "~{~A~^ ~}"
            (remove nil (list (measurement-uncounted-sentence reasons)
                              (when (plusp status)
                                (format nil "~D more ~:*~[rest~;rests~:;rest~] on a rule that is disputed or unsettled and ~:*~[are~;is~:;are~] not counted." status)))))))

(defun score-run (run catalog &key sources)
  (check-run-backend run catalog)
  (let* ((standard-id (run-standard-id run))
         (standard (find-standard catalog standard-id))
         (order (linearize catalog standard-id))
         (spine (typep (standard-level standard) '(integer 1 5)))
         (behaviours (scored-behaviours run catalog (and spine (delta-levels catalog)) sources))
         (counted (counted-scorecard-entries behaviours))
         (top (spine-level-top standard counted))
         (wire (wire-level (run-probe run)))
         (role (run-claim-role run catalog))
         (cross-check-only (and (equal "common-term" (run-subject run)) (eq :cross-check role))))
    (append (run-capture-info run)
            (subject-plain-fields catalog (run-subject run))
            (list :standard standard-id
                  :claim-role role
                  :transport-validation (transport-validation-run-p run)
                  :firmware-evidence (firmware-evidence-label run)
                  :cross-check-only cross-check-only
                  :standard-name (standard-name standard))
            (loop for (key nil statuses) in *score-sets*
                  append (list key (set-rows standard-id order counted statuses :hide-own-ratios cross-check-only)))
            (list :wire-level wire
                  :levels (and top
                               (loop for (key nil statuses) in *score-sets*
                                     append (list key (level-rows counted statuses top wire))))
                  :behaviours behaviours))))

(defun format-percent (ratio)
  (if (integerp (* 100 ratio))
      (format nil "~D%" (* 100 ratio))
      (format nil "~,1F%" (* 100 ratio))))

(defun format-det-score (row)
  (let ((score (getf row :det-score))
        (determinable (getf row :determinable)))
    (cond ((or (getf row :hide-ratios) (null score)) "—")
          ((getf row :reliable)
           (format nil "~A (~D/~D)" (format-percent score) (getf row :pass) determinable))
          (t
           (format nil "— (~D/~D, n<~D)" (getf row :pass) determinable *n-min*)))))

(defun format-coverage (row)
  (let ((coverage (getf row :coverage)))
    (if (and coverage (not (getf row :hide-ratios)))
        (format nil "~A (~D/~D)" (format-percent coverage)
                (getf row :determinable)
                (- (getf row :n) (getf row :not-applicable)))
        "—")))

(defun print-rows (rows stream)
  (format stream "  ~28A ~18A ~16A ~5@A ~5@A ~5@A ~5@A ~5@A ~5@A ~5@A ~5@A~%"
          "" "det-score" "coverage" "n" "pass" "fail" "dev" "unsup" "unobs" "n/a" "err")
  (dolist (row rows)
    (format stream "  ~28A ~18A ~16A ~5D ~5D ~5D ~5D ~5D ~5D ~5D ~5D~%"
            (getf row :label) (format-det-score row) (format-coverage row)
            (getf row :n) (getf row :pass) (getf row :fail) (getf row :deviant)
            (getf row :unsupported) (getf row :unobservable)
            (getf row :not-applicable) (getf row :error))))

(defun print-probe (probe stream &key (label "wire claims"))
  (format stream "probe: DA1 ~:[none~;~:*~A~]  DA2 ~:[none~;~:*~A~]  XTVERSION ~:[none~;~:*~A~]  geometry ~:[unknown~;~:*~{~D×~D~}~@[ (~(~A~))~]~]~%"
          (getf probe :da1) (getf probe :da2) (getf probe :xtversion)
          (getf probe :geometry) (getf probe :geometry-source))
  (format stream "~A (reported, not scored): DA1 ~:[none~;~:*~A~]~@[ (DEC Level ~D)~]~%"
          label (getf probe :da1) (wire-level probe))
  (let ((routes (probe-route-plist probe)))
    (when routes
      (format stream "routes: ~{~A~^  ~}~%"
              (loop for (key value) on routes by #'cddr
                    collect (format nil "~(~A~) ~A" key (probe-value-text value)))))))

(defun print-ratchet-comparison (score stream label)
  (let ((mismatches (getf score :known-mismatches :absent)) (blocked (getf score :prerequisite-blocked)))
    (unless (eq mismatches :absent)
      (format stream "~%~A: ~:[no mismatches~;~:*~D mismatch~:*~[es~;~:;es~]~]~%"
              label (and mismatches (length mismatches)))
      (loop for (test-id expected actual) in mismatches
            do (format stream "  ~A expected ~(~A~), got ~(~A~)~%" test-id expected actual))
      (format stream "  prerequisite-blocked: ~D (not executed; not passes)~%" (length blocked))
      (loop for (id . causes) in blocked do (format stream "  ~A blocked by ~{~A~^, ~}~%" id causes)))))

(defun row-coverage-text (counts)
  (destructuring-bind (&key expected admitted delivered matched) counts
    (format nil "Rows expected: ~D. Stimuli admitted: ~D. Stimuli proven delivered: ~D. Rows matched: ~D."
            expected admitted delivered matched)))

(defun print-engine-provenance (score stream)
  (let ((engine (getf score :engine)))
    (when (eq :common-term-engine (getf score :backend))
      (if (eq :pinned (getf engine :source))
          (format stream "engine pinned ~A (common-term ~A, package ~A)~%"
                  (getf engine :engine-version) (getf engine :rev) (getf engine :flake-version))
          (format stream "engine checkout ~A (~A~@[ at ~A~]~:[~;, uncommitted changes~])~%"
                  (getf engine :engine-version) (getf engine :path) (getf engine :git-rev)
                  (getf engine :git-dirty)))
      (format stream "ENGINE ONLY: ~A ~A~%" (or (getf engine :disclosure) *common-term-engine-disclosure*)
              *common-term-maintainer-disclosure*))))

(defun print-scorecard (score stream)
  (format stream "ttest scorecard: ~A~@[ ~A~] against ~A~%"
          (getf score :subject) (getf score :version) (getf score :standard))
  (format stream "run ~A  backend ~:[unknown~;~:*~(~A~)~]  nixpkgs ~:[unknown~;~:*~A~]  catalog ~A~%"
          (getf score :run-id) (getf score :backend) (getf score :nixpkgs) (getf score :catalog-rev))
  (when (getf score :cross-check-only)
    (format stream "Scope: cross-check only. ~A~%" *common-term-maintainer-disclosure*))
  (when (getf score :transport-validation)
    (format stream "Scope: ~A~%" *transport-validation-scope*))
  (when (getf score :firmware-evidence)
    (format stream "Scope: ~A~%" (firmware-evidence-scope (getf score :firmware-evidence))))
  (print-engine-provenance score stream)
  (print-probe (getf score :probe) stream :label (if (getf score :cross-check-only) "device attributes" "wire claims"))
  (loop for (key label statuses) in *score-sets*
        do (format stream "~%~A set (~{~(~A~)~^ + ~})~%" label statuses)
           (print-rows (getf score key) stream)
           (when (getf (getf score :levels) key)
             (format stream "  by DEC level (DA1 claims ~:[no level~;~:*Level ~D~])~%"
                     (getf score :wire-level))
             (print-rows (getf (getf score :levels) key) stream)))
  (format stream "~%behaviours~%")
  (dolist (entry (getf score :behaviours))
    (format stream "  ~16A ~50A ~A~@[, overridden in ~A~]~%"
            (string-downcase (getf entry :outcome)) (getf entry :id) (status-label (getf entry :status) (getf entry :recorded-status))
            (getf entry :overridden-in))
    (when (getf entry :row-coverage)
      (format stream "    ~A~%" (row-coverage-text (getf entry :row-coverage)))))
  (print-ratchet-comparison score stream "known-gap ratchet")
  (print-ratchet-comparison (getf score :repeat-comparison) stream "cold repeat known-gap ratchet")
  score)


(defparameter *measure-explanations*
  '(((:strong "Det-score") " is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.")
    ((:strong "Coverage") " is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.")
    ("The " (:strong "measured set") " counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The " (:strong "verified-only set") " counts only the behaviours whose rule is verified today.")
    ("Each table has one row for the whole standard and one row per standard its behaviours come from; " (:em "(own)") " marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: " (:em "n") " in the set, then " (:em "pass") ", " (:em "fail") ", " (:em "dev") " (deviates in a documented way), " (:em "unsup") " (a required feature is missing), " (:em "unobs") " (could not be observed), " (:em "n/a") " (does not apply to this terminal) and " (:em "err") " (the test could not run).")
    ("The " (:strong "probe") " records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.")))

(defun level-explanation (wire-level &optional mixed)
  (inlines "The " (list :strong "by DEC level")
           " tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. "
           (cond (mixed
                  (format nil "The test runs behind this scorecard disagree about the DEC level this terminal's device attributes claim, so rows above the newest run's claim (~:[no level~;~:*Level ~D~]) are marked "
                          wire-level))
                 (wire-level
                  (format nil "This terminal's device attributes claim Level ~D; a row above that is marked " wire-level))
                 (t "This terminal's device attributes claim no DEC level, so no row is marked "))
           (list :em "not claimed on the wire")
           ". Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it."))

(defun first-sentence (text)
  (let ((end (search ". " text)))
    (if end (subseq text 0 (1+ end)) text)))

(defun behaviour-anchor (id)
  (substitute #\- #\/ (string-downcase id)))

(defun override-anchor (standard-id)
  (format nil "in-~A" standard-id))

(defun card-location (card-directory)
  (let* ((relative (and card-directory (uiop:subpathp card-directory (system-root))))
         (directories (and card-directory (rest (pathname-directory card-directory))))
         (results (position "results" directories :test #'equal :from-end t)))
    (cond (relative (rest (pathname-directory relative)))
          (results (nthcdr results directories))
          (t '("results" "card")))))

(defun pattern-parameter-text (element)
  (cond ((integerp element) (princ-to-string element))
        ((null element) "")
        ((eq element :int) "n")
        ((eq element :any) "x")
        ((eq element :*) "…")
        ((and (consp element) (eq (first element) :one-of))
         (format nil "~{~A~^|~}" (rest element)))
        ((consp element) (format nil "~{~A~^:~}" (mapcar #'pattern-parameter-text element)))
        (t (princ-to-string element))))

(defun pattern-payload-text (payload)
  (cond ((stringp payload) payload)
        ((and (consp payload) (eq (first payload) :hex))
         (format nil "~D hexadecimal digits" (second payload)))
        ((and (consp payload) (eq (first payload) :prefix)) (format nil "~A…" (second payload)))
        (t "…")))

(defun pattern-text (pattern)
  (when (eq (first pattern) :or)
    (return-from pattern-text (format nil "~{~A~^ or ~}" (mapcar #'pattern-text (rest pattern)))))
  (handler-case
      (destructuring-bind (kind &key (private "") (params nil params-p) (intermediate "") final
                                  payload &allow-other-keys)
          pattern
        (case kind
          (:csi (format nil "CSI ~A~A~A~@[~A~]" private
                        (if params-p
                            (format nil "~{~A~^;~}" (mapcar #'pattern-parameter-text params))
                            "…")
                        intermediate final))
          ((:dcs :osc :apc) (format nil "~A ~A" (symbol-name kind) (pattern-payload-text payload)))
          (:esc (format nil "ESC ~A~@[~A~]" intermediate final))
          (t (format nil "~A~@[ ~A~]" (symbol-name kind)
                     (and payload (pattern-payload-text payload))))))
    (error () (prin1-to-string pattern))))

(defun sequence-text (form)
  (handler-case
      (destructuring-bind (kind &rest arguments) form
        (case kind
          (:csi (destructuring-bind (params final &key name) arguments
                  (format nil "~@[~A: ~]CSI ~@[~A ~]~A" name (and (plusp (length params)) params)
                          final)))
          (:esc (format nil "ESC ~{~A~}" arguments))
          ((:dcs :osc :apc) (format nil "~A ~A ST" (symbol-name kind) (first arguments)))
          (:text (prin1-to-string (first arguments)))
          (:c0 (format nil "~{~A~^ ~}" (mapcar #'symbol-name arguments)))
          (:bytes (format nil "~{~2,'0X~^ ~}" arguments))
          (:repeat (format nil "~D × (~{~A~^, ~})"
                           (first arguments) (mapcar #'sequence-text (rest arguments))))
          (t (prin1-to-string form))))
    (error () (prin1-to-string form))))

(defun position-text (row col)
  (format nil "row ~A, column ~A" row col))

(defun quoted-text (text)
  (format nil "“~A”" text))

(defun cell-text (text)
  (cond ((null text) "nothing (it is outside the screen)")
        ((string= text " ") "an empty cell")
        ((string= text "") "the right half of a wide character")
        (t (quoted-text text))))

(defun expected-grid-clause-inlines (clause)
  (destructuring-bind (kind &rest arguments) clause
    (case kind
      (:row (inlines (format nil "row ~A to read ~A" (first arguments) (quoted-text (second arguments)))))
      (:cell (inlines (format nil "the cell at ~A to hold ~A"
                              (position-text (first arguments) (second arguments))
                              (cell-text (third arguments)))))
      (:cursor (inlines (format nil "the cursor at ~A" (position-text (first arguments) (second arguments)))))
      (t (inlines (list :code (prin1-to-string clause)))))))

(defun observed-grid-clause-inlines (clause)
  (destructuring-bind (kind &rest arguments) clause
    (case kind
      (:row (let ((text (second arguments)))
              (inlines
               (cond ((null text) (format nil "row ~A is outside the screen" (first arguments)))
                     ((string= text "") (format nil "row ~A was blank" (first arguments)))
                     (t (format nil "row ~A read ~A" (first arguments) (quoted-text text)))))))
      (:cell (inlines (format nil "the cell at ~A held ~A"
                              (position-text (first arguments) (second arguments))
                              (cell-text (third arguments)))))
      (:cursor (inlines (if (first arguments)
                            (format nil "the cursor was at ~A"
                                    (position-text (first arguments) (second arguments)))
                            "the cursor position was unknown")))
      (t (inlines (list :code (prin1-to-string clause)))))))

(defun human-pattern-parameter (element)
  (cond ((integerp element) (spaced-characters (princ-to-string element)))
        ((null element) "")
        ((eq element :int) "n")
        ((eq element :any) "x")
        ((eq element :*) "…")
        ((and (consp element) (eq (first element) :one-of))
         (format nil "(~{~A~^ or ~})" (mapcar #'human-pattern-parameter (rest element))))
        ((consp element) (format nil "~{~A~^ : ~}" (mapcar #'human-pattern-parameter element)))
        (t (princ-to-string element))))

(defun human-pattern-payload (payload)
  (cond ((stringp payload) (spaced-characters payload))
        ((and (consp payload) (eq (first payload) :hex))
         (format nil "~D hexadecimal digits" (second payload)))
        ((and (consp payload) (eq (first payload) :prefix))
         (format nil "~A …" (spaced-characters (second payload))))
        (t "…")))

(defun human-control-pattern (pattern)
  (handler-case
      (destructuring-bind (kind &key (private "") (params nil params-p) (intermediate "") final
                                  payload &allow-other-keys)
          pattern
        (flet ((spelled (&rest parts)
                 (format nil "~{~A~^ ~}" (remove "" parts :test #'string=))))
          (case kind
            (:csi (spelled "ESC ["
                           (spaced-characters private)
                           (if params-p
                               (format nil "~{~A~^ ; ~}" (mapcar #'human-pattern-parameter params))
                               "…")
                           (spaced-characters intermediate)
                           (if final (spaced-characters (string final)) "")))
            (:dcs (spelled "ESC P" (human-pattern-payload payload) "ESC \\"))
            (:osc (spelled "ESC ]" (human-pattern-payload payload) "ESC \\"))
            (:apc (spelled "ESC _" (human-pattern-payload payload) "ESC \\"))
            (:esc (spelled "ESC" (spaced-characters intermediate)
                           (if final (spaced-characters (string final)) "")))
            (t (pattern-text pattern)))))
    (error () (pattern-text pattern))))

(defun human-pattern (pattern)
  (if (eq (first pattern) :or)
      (format nil "~{~A~^ or ~}" (mapcar #'human-pattern (rest pattern)))
      (let* ((options (rest pattern))
             (introducer (getf options :introducer))
             (terminator (getf options :terminator))
             (qualifiers (append (and introducer
                                      (list (format nil "~(~A~) introducer" introducer)))
                                 (and terminator
                                      (list (format nil "~A terminator" (symbol-name terminator)))))))
        (format nil "~A~@[ (~{~A~^; ~})~]" (human-control-pattern pattern) qualifiers))))

(defun input-expectation-inlines (expectation)
  (case (first expectation)
    (:bytes (if (rest expectation)
                (inlines (list :code (escaped-input-octets (coerce (rest expectation) '(vector (unsigned-byte 8))))))
                (inlines "nothing")))
    (:utf8 (inlines "the text " (list :code (second expectation))))
    (:one-of (join-inlines (mapcar #'input-expectation-inlines (rest expectation)) " or "))
    (:reports (join-inlines (mapcar (lambda (pattern) (inlines (list :code (human-pattern pattern))))
                                    (rest expectation))
                            ", then "))
    (:resize-report (inlines (format nil "a size report of ~D rows by ~D columns~:[ with zero pixel sizes~; with the window's pixel size~]"
                                     (second expectation) (third expectation) (eq :measured (fifth expectation)))))
    (t (inlines "the input this test needs"))))

(defun input-received-inlines (observed)
  (let ((properties (rest observed)))
    (if (and (well-formed-list-p properties) (evenp (length properties)))
        (let ((actual (getf properties :actual))
              (expected (getf properties :expected)))
          (cond ((or (getf properties :unavailable)
                     (member (getf properties :outcome) '(:unobservable :needs-interaction :unavailable))
                     (not (input-octets-p actual)))
                 (inlines "the test could not capture what it sent"))
                ((zerop (length actual)) (inlines "it sent nothing"))
                (t (inlines "it sent "
                            (list :code (escaped-input-octets
                                         actual :compact (and (consp expected) (eq :resize-report (first expected)))))))))
        (inlines "the test could not capture what it sent"))))

(defun mode-expectation-inlines (expected)
  (destructuring-bind (mode state) (rest expected)
    (inlines "the terminal to report mode " (list :code (mode-name mode)) " as "
             (format nil "~{~A~^ or ~}" (mapcar #'mode-state-words (accepted-mode-states state))))))

(defun mode-observation-inlines (observed)
  (let ((state (third observed)))
    (case state
      (:not-recognised (inlines "it said it does not recognise that mode"))
      ((:set :reset :permanently-set :permanently-reset)
       (inlines (format nil "it said the mode is ~A" (mode-state-words state))))
      (t (inlines "it gave an answer the test could not interpret")))))

(defun status-setting-text (selector options)
  (let ((params (getf options :params)))
    (if (sgr-set-params-p params)
        (format nil "~A, in any order"
                (human-control-pattern (append (status-pattern selector options) (list :params (rest params)))))
        (human-control-pattern (status-pattern selector options)))))

(defun status-expectation-inlines (expected)
  (destructuring-bind (selector &rest options) (rest expected)
    (if (equal options '(:empty))
        (inlines "the terminal to say it cannot report its " (list :code (spaced-characters selector)) " setting")
        (inlines "the terminal to report its " (list :code (spaced-characters selector)) " setting as "
                 (list :code (status-setting-text selector options))))))

(defun status-observation-inlines (observed)
  (let ((payload (third observed)))
    (cond ((not (stringp payload)) (inlines "it gave no answer the test could read"))
          ((string= payload "") (inlines "it said it cannot report that setting"))
          (t (inlines "it reported " (list :code (format nil "ESC [ ~A" (spaced-characters payload))))))))

(defun on-off-text (value)
  (if value "on" "off"))

(defun cursor-report-clause-inlines (key value)
  (case key
    (:row (inlines (format nil "row ~A" value)))
    (:col (inlines (format nil "column ~A" value)))
    (:page (inlines (format nil "page ~A" value)))
    (:origin (inlines (format nil "origin mode ~A" (on-off-text value))))
    (:protected (inlines (format nil "protected characters ~A" (on-off-text value))))
    (:pending-wrap (inlines (if value "a pending line wrap" "no pending line wrap")))
    (:ss2 (inlines (if value "a pending single shift 2" "no pending single shift 2")))
    (:ss3 (inlines (if value "a pending single shift 3" "no pending single shift 3")))
    (:attrs (inlines (if value
                         (format nil "renditions ~{~(~A~)~^, ~}" value)
                         "no renditions")))
    ((:gl :gr) (inlines (format nil "G~A in ~A" value (symbol-name key))))
    ((:g0 :g1 :g2 :g3) (inlines (format nil "~A designated as " (symbol-name key))
                                (list :code (if (stringp value) (spaced-characters value) "nothing"))))
    (:charset-sizes (inlines (format nil "character set sizes ~{~A~^, ~}" value)))
    (t (inlines (format nil "~(~A~) ~A" key value)))))

(defun cursor-report-inlines (fields)
  (join-inlines (loop for (key value) on fields by #'cddr
                      collect (cursor-report-clause-inlines key value))
                ", "))

(defun cursor-report-parsed-p (observed)
  (and (consp observed) (eq (first observed) :cursor-report) (not (eq (second observed) :unparsed))))

(defun cursor-report-differences (expected observed)
  (loop for (key value) on (rest expected) by #'cddr
        for found = (getf (rest observed) key)
        unless (equal value found)
          append (list key value) into wanted
          and append (list key found) into seen
        finally (return (if wanted
                            (values (cons :cursor-report wanted) (cons :cursor-report seen))
                            (values expected observed)))))

(defun expectation-inlines (expected)
  (handler-case
      (case (first expected)
        (:input (inlines "the terminal to send " (input-expectation-inlines (second expected))))
        (:width (inlines (format nil "Expected advance: ~D cells" (getf (rest expected) :advance))))
        (:cursor (inlines (format nil "the terminal to report the cursor at ~A"
                                  (position-text (second expected) (third expected)))))
        (:reply (inlines "an answer like " (list :code (human-pattern (second expected)))))
        (:no-reply (inlines "no answer"))
        (:grid (join-inlines (mapcar #'expected-grid-clause-inlines (rest expected)) ", and "))
        (:mode (mode-expectation-inlines expected))
        (:status (status-expectation-inlines expected))
        (:cursor-report (inlines "the cursor report to show " (cursor-report-inlines (rest expected))))
        (:client-wire (inlines "the client to send " (list :code (prin1-to-string (second expected)))))
        (:serve-require-pty (inlines (ecase (second expected)
                                      (:return-is-newline "Return to enter a newline on the client's terminal")
                                      (:binary-safe "the client's terminal to deliver a literal FF byte"))))
        (:serve-type (inlines "verified input to the client"))
        (:client-stdout (inlines "the client's output to show " (list :code (prin1-to-string (second expected)))))
        (:cursor-reports (inlines (format nil "cursor reports naming ~{~D,~D~} and then ~{~D,~D~}"
                                          (second expected) (third expected))))
        (:startup (inlines (format nil "a counted startup block for a ~D-line screen" (getf (rest expected) :tcmxv))))
        (t (inlines "the result this test checks for")))
    (error () (inlines "the result this test checks for"))))

(defun input-octets-text (octets)
  (format nil "~{~2,'0X~^ ~} |~A|" (coerce octets 'list)
          (map 'string (lambda (octet) (if (<= 32 octet 126) (code-char octet) #\.)) octets)))

(defun observation-inlines (observed)
  (case (first observed)
    (:width (inlines (width-observation-text observed)))
    (:input (inlines "input bytes " (list :code (human-input-observation observed :hexadecimal t :include-source t))))
    (:cursor (inlines (format nil "it reported ~A" (position-text (second observed) (third observed)))))
    (:reply (if (rest observed)
                (inlines "it answered "
                         (join-inlines (mapcar (lambda (reply) (list (list :code (human-reply reply))))
                                               (rest observed))
                                       ", then "))
                (inlines "it gave no answer")))
    (:no-reply (inlines "it gave no answer"))
    (:grid (join-inlines (mapcar #'observed-grid-clause-inlines (rest observed)) ", and "))
    ((nil) (inlines "nothing was observed"))
    (t (inlines (list :code (prin1-to-string observed))))))

(defun plain-observation-inlines (observed)
  (handler-case
      (case (first observed)
        (:mode (mode-observation-inlines observed))
        (:status (status-observation-inlines observed))
        (:cursor-report (if (cursor-report-parsed-p observed)
                            (inlines "it showed " (cursor-report-inlines (rest observed)))
                            (inlines "it gave a reply the test could not read")))
        ((:width :input :cursor :reply :no-reply :grid nil) (observation-inlines observed))
        (:serve-transcript (inlines "the connection record below shows what it did"))
        (t (inlines "it gave a different result")))
    (error () (inlines "it gave a different result"))))

(defun failure-inlines (expected observed)
  (cond ((null expected) (inlines "the test failed"))
        ((and (eq (first expected) :grid) (eq (first observed) :grid))
         (join-inlines (loop for wanted in (rest expected)
                             for found in (rest observed)
                             unless (equal wanted found)
                               collect (inlines "expected " (expected-grid-clause-inlines wanted)
                                                "; " (observed-grid-clause-inlines found)))
                       "; "))
        ((and (eq (first expected) :input) (eq (first observed) :input))
         (inlines "expected " (expectation-inlines expected) "; " (input-received-inlines observed)))
        ((and (eq (first expected) :cursor-report) (cursor-report-parsed-p observed))
         (multiple-value-bind (wanted found) (cursor-report-differences expected observed)
           (inlines "expected " (expectation-inlines wanted) "; " (plain-observation-inlines found))))
        (t (inlines "expected " (expectation-inlines expected) "; " (plain-observation-inlines observed)))))

(defparameter *route-display-labels*
  '((":transcript" . "recorded transcript") (":child-input" . "child input")
    (":cpr" . "cursor position report (CPR)") (":grid" . "screen grid")
    (":grid-attributes" . "screen grid attributes") (":checksum" . "screen checksum (DECRQCRA)")
    (":decrqm" . "mode report (DECRQM)") (":decrqss" . "setting report (DECRQSS)")
    (":decrqpsr" . "cursor-state and tab-stop report (DECRQPSR)") (":reply" . "terminal reply")
    (":glyph" . "glyph comparison") (":glyph-scaled" . "scaled glyph comparison")
    (":print" . "printed screen contents") (":pane" . "pane contents")))

(defun readable-route-note (part)
  (let ((start (length "(:route ")))
    (unless (uiop:string-prefix-p "(:route " part)
      (return-from readable-route-note part))
    (let* ((group (and (< start (length part)) (char= #\( (char part start))))
           (end (position #\) part :start start))
           (after (and end (+ end (if group 2 1)))))
      (unless (and after (<= after (length part)) (char= #\) (char part (1- after))))
        (return-from readable-route-note part))
      (let ((labels (loop for route in (uiop:split-string (subseq part (if group (1+ start) start) end)
                                                         :separator '(#\Space))
                          collect (cdr (assoc route *route-display-labels* :test #'string-equal)))))
        (if (and labels (every #'identity labels))
            (format nil "Readback: ~{~A~^ and ~}~A" labels (subseq part after))
            part)))))

(defun readable-result-note (note)
  (join-notes (mapcar #'readable-route-note (note-parts note))))

(defun route-diagnostic-p (part)
  (or (search "no route" part) (search "(:route " part)))

(defun recorded-terminfo-tap (result)
  ;; A later tap can have a known expectation. Identify the first
  ;; missing comparison by matching the recorded press and its receipt.
  (when (terminfo-comparison-missing-p result)
    (let* ((input (rest (result-observed result)))
           (actions (getf input :actions))
           (pair (loop for tail on (row-input-events result)
                       when (and (eq :action (caar tail)) (eq :row-check (first (second tail)))
                                 (eq :unobservable (getf (second tail) :outcome)))
                         return tail))
           (check (second pair))
           (tap (getf check :row-check))
           (action (getf (first pair) :action)))
      (when (and (eq :unobservable (getf check :outcome))
                 (equalp (getf input :actual) (getf check :actual))
                 (consp tap) (eq :kitty-tap (first tap)) (input-expectation-p tap)
                 (equalp actions (list (first pair)))
                 (eq :press (getf action :kind)) (eq :tap (getf action :event))
                 (eq (second tap) (getf action :key))
                 (equal (fourth tap) (getf action :mods))
                 (equal (seventh tap) (getf action :locks)))
        tap))))

(defun terminfo-tap-description (tap)
  (let* ((key (second tap))
         (modifiers (fourth tap))
         (names (getf (kitty-tap-reference tap nil (list :schema +keyboard-terminfo-schema+)) :terminfo))
         (name (first names))
         (function-key (member key '(:f1 :f2 :f3 :f4 :f5 :f6 :f7 :f8 :f9 :f10 :f11 :f12)))
         (chord (format nil "~{~A+~}~A"
                        (loop for mod in modifiers collect (if (eq mod :control) "Ctrl" (string-capitalize mod)))
                        (cond (function-key (symbol-name key))
                              ((kitty-keypad-key-p key) (format nil "keypad ~(~A~)" (subseq (symbol-name key) 3)))
                              (t (string-capitalize (substitute #\Space #\- (symbol-name key))))))))
    (when (and name (not (rest names)))
      (cond ((and function-key (eq name :unlisted) (member (kitty-modifier-mask modifiers) '(3 6)))
             (format nil "The terminfo function key names end at kf63. There is no name in that range for ~A." chord))
            ((eq :unlisted name) (format nil "The test has no terminfo key name for ~A." chord))
            (t (format nil "The test could not determine the expected bytes for ~A from the terminfo capability ~A."
                       chord name))))))

(defun terminfo-gap-text (result)
  (let ((subject (result-subject result)))
    (cond ((equal subject "ghostty-vt")
           "The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.")
          ((equal subject "common-term")
           "This run did not pin a terminfo entry for the program inside common-term.")
          (t (or (let ((tap (recorded-terminfo-tap result)))
                   (when tap (terminfo-tap-description tap)))
                 "The test has no terminfo reference for the recorded key.")))))

(defun unreadable-cell-text (result reason detail)
  (let ((id (result-behaviour-id result))
        (parts (and (stringp detail) (note-parts detail))))
    (cond ((member id '("dec-vt220/erase/decsed-skips-protected-cells"
                        "dec-vt220/erase/decsel-skips-protected-cells") :test #'equal)
           "The recording does not show which cells were protected against erasure. The letters alone cannot establish that.")
          ((equal id "terminal-unicode-core/width/overwrite")
           "The test could not read the complete character in the cell. The cursor position cannot show whether the old accent remained on the B.")
          ((and (equal id "dec-vt102/printer/mc-four-resumes-display")
                (member "no route: needs one of :grid, :checksum" parts :test #'equal))
           "The test could not read the screen to check that EARLIER stayed in place while output went to the printer.")
          ((eq reason :no-screen-readback) "the test could not read the screen to check this")
          ((some #'blank-style-note-p parts)
           "The screen copy shows a space. Comparing pictures cannot tell whether that blank cell also carries bold or blinking text attributes.")
          ((loop for part in parts
                 when (uiop:string-prefix-p "screen print cannot show the attributes of the blank cell at " part)
                   return (format nil "The ~A. A blank cell can still carry a text style." part)))
          ((member "screen print cannot show attributes on this terminal" parts :test #'equal)
           "The printed copy contains the text but omits the style of each character.")
          ((member "no route: needs one of :decrqss, :checksum" parts :test #'equal)
           "The test could not read the text style through a settings report (DECRQSS) or a screen checksum.")
          ((some (lambda (part) (search "the grid backend has no attributes for the requested cells" part)) parts)
           "The screen copy omits the attributes of the cells this test checks.")
          ((member "no route: needs one of :checksum, :grid-attributes" parts :test #'equal)
           "No screen checksum or cell attributes were available. A picture alone cannot establish the stored text style.")
          (t "the test could not read the screen attributes this check needs"))))

(defun unmeasured-picture-text (result)
  ;; An approved reference can detect a regression. It does not establish
  ;; the physical property the behaviour asks for.
  (case (second (appearance-test result))
    (:hide "The cursor must be visible before the hide request. Two independent launches must agree on what happened to that cell afterwards.")
    (:shape "The test needs matching measurements of the block and underline in two independent launches.")
    (:reverse "The test needs two independent captures that can be checked against the terminal’s original text and background colours.")
    (:download "The pictures did not establish whether the terminal drew the downloaded boxes. The test compares them with ordinary exclamation marks in two independent launches.")
    ((:wide :tall) "The test needs a repeatable comparison with normal letters on the same screen. The pictures did not establish the size of the letters.")
    (otherwise
     (if (and (eq :visual-unconfirmed (result-outcome result))
              (member (result-test-id result)
                      '("dec-vt100/rendering/decswl-draws-single-width-again#demo"
                        "dec-vt100/rendering/erase-draws-single-width-again#demo") :test #'equal))
         "The final picture cannot show whether the row was double width before the request to restore normal width."
         "The picture has not been compared with an approved picture for this terminal."))))

(defun unobservable-reason-text (result &optional (reason-and-detail (effective-unobservable-reason result)))
  (destructuring-bind (&optional reason detail) reason-and-detail
    (case reason
      ((:no-screen-readback :no-attribute-readback) (unreadable-cell-text result reason detail))
      (:no-glyph-observer "the test could not determine which glyph the terminal drew")
      (:no-report-route (cond ((equal detail "printer byte observation is unavailable")
                               "The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.")
                              ((printer-form-detail-p detail)
                               "the test could not tell which form this terminal's printer output takes, so the printer bytes were not checked")
                              (t "the terminal could not report the setting this test checks")))
      (:no-link-readback "The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.")
      (:stimulus-undelivered "the test could not confirm delivery of the input this check needs")
      (:no-terminfo (terminfo-gap-text result))
      (:rows-incomplete "not all required rows were checked")
      (:no-approved-comparison (unmeasured-picture-text result))
      ((:fenced-silence :skipped-report :incomplete-timing :navigation-reference) detail)
      (:reply-silent
       (if (equal detail "the sentinel was not answered")
           "the delivery check received no answer, so the test cannot tell whether the request was processed"
           "the terminal did not answer a question the test needed to check this"))
      (:blocked-by-prerequisite (format nil "requires ~A (recorded outcome: ~(~A~))" (car detail) (cdr detail)))
      (:by-design detail)
      (otherwise "this could not be checked"))))

(defparameter *visual-plain-text*
  '((:visual-match . "The picture looks the same as the approved picture for this terminal.")
    (:visual-mismatch . "The picture looks different from the approved picture for this terminal.")
    (:visual-unconfirmed . "The picture has not been compared with an approved picture for this terminal.")))

(defparameter *scaled-class-explanation*
  '("The " (:strong "scaled glyph class") " row counts calibrated xterm appearance checks once per behaviour. Enlargement checks compare the letters with the pinned DejaVu Sans Mono drawn twice as wide, or twice as wide and tall. On eight-bit xterm the runner first matches every capital letter to its normal-size reference at two positions. Restore checks first witness a double-width row and then compare its final letters with the normal-width font and an in-frame control. A match describes the pixels in this profile. It never counts as a prerequisite for another behaviour and never supports a behaviour's verified status."))

(defparameter *scaled-class-finding-texts*
  '((:spaced . "Not counted, kept as a finding: the letters sit at double-width positions but are not enlarged. Before this can count, a real capture with xterm using X core bitmap fonts must match the spaced-letter picture. In the core-font probe the character cells had a different size from the pinned profile, so there were no reference pictures for that comparison.")
    (:stayed-wide . "Not counted, kept as a finding: the row stayed double width. On the erase tests a row left double width is reported as undecided, because the row holds different text before and after the erase.")))

(defun glyph-scaled-counted-text (result counted)
  (let ((observation (glyph-scaled-result-observation result)))
    (cond ((and (eq counted :pass) (nth 6 (getf observation :layout)))
           "Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.")
          ((and (eq counted :pass) (not (assoc :swapped (getf (getf observation :hashes) :candidates))))
           "Counted in the scaled glyph class. The wide letters match the pinned DejaVu Sans Mono drawn twice as wide at unchanged height, pixel for pixel. This compares visible letters, not DEC hardware or how many columns the row accepts.")
          ((eq counted :pass)
           "Counted in the scaled glyph class. The rows together look exactly like xterm's own font (the pinned DejaVu Sans Mono) drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This shows the picture matches xterm's font enlarged; it does not show how a DEC terminal draws double-size letters, which row drew which half, or how many columns the rows accept.")
          ((eq :single (getf observation :reading))
           "Counted as a fail in the scaled glyph class. The row looks exactly like this terminal's own normal-width drawing of the same letters, not the expected wider picture. This checks the visible letters, not the number of columns.")
          (t "Counted as a fail in the scaled glyph class. The row still looks exactly like its letters drawn double width, matching the text span seen double width earlier in this test. The visible letters did not return to normal width."))))

(defun glyph-scaled-finding-text (observation)
  (or (cdr (assoc (getf observation :reading) *scaled-class-finding-texts*))
      (format nil "Not counted, kept as a finding: ~A. This comparison uses the pinned font alone. It does not establish how the terminal drew the picture."
              (glyph-scaled-reading-words (getf observation :reading)))))

(defun glyph-scaled-result-text (result)
  (let ((observation (glyph-scaled-result-observation result))
        (counted (scaled-class-outcome result)))
    (cond ((result-leaked result) "Not scored: terminal state leaked during the test, so the glyph reading cannot be trusted.")
          (counted (glyph-scaled-counted-text result counted))
          ((eq :absent (getf observation :report-class))
           (let ((note (getf observation :note)))
             (cond ((equal note ":glyph-scaled needs controller screenshots, not a grid")
                    "This check measures letter sizes in a screenshot. The library provides cells without a rendered display.")
                   ((equal note ":glyph-scaled needs one of the eight UTF-8 xterm subjects")
                    "This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.")
                   ((equal note ":glyph-scaled needs a calibrated xterm profile")
                    "This size comparison needs a calibrated xterm font and a matching display profile.")
                   ((equal note ":glyph-scaled needs an integral UTF-8 m4-glyph capture profile")
                    "The test needs a calibrated UTF-8 screenshot with a whole number of pixels per cell. This run had no such capture.")
                   (t "This run had no calibrated way to measure the size of the letters."))))
          ((not (eq :decided (getf observation :report-class)))
           (format nil "~A; not scored." (glyph-scaled-note observation)))
          ((and (eq :fail (getf observation :decision)) (glyph-scaled-subject-p (result-subject result))
                (not (getf observation :fixture)))
           (glyph-scaled-finding-text observation))
          ((not (eq :pass (getf observation :decision)))
           (format nil "~A; not scored." (glyph-scaled-note observation)))
          ((nth 6 (getf observation :layout))
           "The row looks exactly like the pinned font at normal width, pixel for pixel, after it was seen double width in the same terminal, and not like the row left double width. Not scored: this comparison is observational until it is admitted.")
          (t "The rows together look exactly like the pinned font drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This does not check how the rows were drawn, which row drew which half, or how many columns the rows accept. Not scored: this comparison is observational until it is admitted."))))

(defun rgb-placement-result-text (result entry)
  (let ((observed (rest (result-observed result))))
    (case (result-outcome result)
      (:fail (destructuring-bind (red green blue) (getf observed :wrong-pixels-per-block)
               (let* ((outside (getf observed :outside-changes))
                      (outside-only (and (zerop red) (zerop green) (zerop blue) (plusp outside))))
                 (if outside-only
                     (format nil "all three squares were exact; ~D pixel~:P changed elsewhere on the screen, which the test does not allow"
                             outside)
                     (format nil "the three squares were not drawn exactly as placed: ~D of the 256 pixels of the red square, ~D of the green and ~D of the blue had the wrong colour, and ~D pixel~:P changed elsewhere on the screen"
                             red green blue outside)))))
      ((:unsupported :not-applicable)
       (if (getf observed :printed-commands)
           "The terminal printed the graphics query and placement command as text. None of the three squares contained a pixel of the requested colour."
           "the terminal did not answer the graphics question, answered the ordinary status question sent straight after it, and nothing on the screen changed, so it does not support this"))
      (t (case (getf observed :query)
           (:fenced-silence "the terminal did not answer the graphics question, but the screen changed, so the test could not tell what it drew")
           (:unexpected "the terminal's answer to the graphics question was not the expected one, so the squares were not scored")
           (t (if (eq :reply-silent (first (scorecard-result-reason entry result)))
                  "the terminal did not answer a question the test needed to check this"
                  "the test could not take trustworthy pictures of the screen before and after the squares were drawn, so their colours were not checked")))))))

(defun rgb-placement-without-display-p (entry result)
  (and (rgb-placement-expected-p result) (eq :unobservable (result-outcome result))
       (eq :by-design (first (scorecard-result-reason entry result)))))

(defun negative-detection-text (note)
  ;; Some early detections are shared by all cases of the behaviour.
  ;; Describe the recorded check without claiming another query ran.
  (let ((prefix "detection: DECRQM says ?"))
    (cond ((and (stringp note) (uiop:string-prefix-p prefix note))
           (let ((number (parse-integer note :start (length prefix) :junk-allowed t)))
             (when number
               (cond ((equal note (absent-mode-note number 0))
                      (format nil "The terminal reported that it does not recognise mode ?~D (DECRQM status 0)." number))
                     ((equal note (absent-mode-note number 4))
                      (format nil "The terminal reported that mode ?~D is permanently off (DECRQM status 4)." number))))))
          ((equal note "detection: DA1 does not list feature 22")
           "The terminal’s device attributes reply (DA1) did not list colour support (feature 22)."))))

(defun unsupported-reply-text (result)
  (let ((observed (result-observed result))
        (expected (result-expected result))
        (note (result-note result)))
    (cond ((and (equal observed '(:no-reply)) (consp expected) (eq (first expected) :reply)
                (member "no reply before the sentinel" (note-parts note) :test #'equal))
           "The terminal answered the delivery check. No matching reply to the test request arrived before it.")
          ((and (consp observed) (consp expected) (eq (first observed) :status) (eq (first expected) :status)
                (stringp (second observed)) (equal (second expected) (second observed))
                (equal (cddr observed) '("" (:validity 0))))
           (if (and (equal (second observed) "\"p") (equal note *rejected-level-report-note*))
               note
               (format nil "The terminal replied that it cannot report ~A (DECRQSS status 0)."
                       (or (cdr (assoc (second observed)
                                       '(("m" . "the current text style")
                                         ("\"p" . "the conformance level")
                                         ("\"q" . "the character protection setting")
                                         (" q" . "the cursor style")
                                         (">4m" . "the modifyOtherKeys setting")
                                         (">1t" . "whether it reports titles in hexadecimal")
                                         ("r" . "the top and bottom scrolling margins"))
                                       :test #'equal))
                           "the requested setting"))))
          ((and (consp observed) (consp expected) (eq (first observed) :ordered-replies)
                (eq (first expected) :flags-before-da1)
                (typep (getf (rest observed) :window-ms) '(integer 1)))
           (format nil "The terminal answered the device attributes request (DA1). It sent no keyboard flags before that answer or in the next ~D ms."
                   (getf (rest observed) :window-ms)))
          ((null observed) (negative-detection-text note)))))

(defun result-problem-inlines (result &optional entry)
  (when (appearance-result-p result)
    (return-from result-problem-inlines (inlines (result-note result))))
  (when (glyph-result-observation result)
    (return-from result-problem-inlines (inlines (glyph-result-text result))))
  (when (glyph-scaled-result-observation result)
    (return-from result-problem-inlines (inlines (glyph-scaled-result-text result))))
  (when (and (rgb-placement-expected-p result)
             (not (rgb-placement-without-display-p entry result))
             (member (result-outcome result) '(:fail :unsupported :not-applicable :unobservable)))
    (return-from result-problem-inlines (inlines (rgb-placement-result-text result entry))))
  (when (and (eq :unobservable (result-outcome result)) (consp (result-observed result))
             (eq :print-row-lossy (first (result-observed result))))
    (let ((reading (rest (result-observed result))))
      (return-from result-problem-inlines
        (inlines "the test could not read this row. It asked the terminal to print the screen. This version prints only as far as it records the row as written. Deleting text shortens that record even when letters before the cursor stay in place. The print is therefore blank whether or not those letters are on screen. ttest checked the terminal's source ("
                 (getf reading :source) "). Taken at face value the printed copy fails this check: "
                 (failure-inlines (result-expected result) (getf reading :measured))
                 ". The run keeps that reading, but it is not counted here"))))
  (when (and (member (result-outcome result) '(:fail :unsupported))
             (equal '(:no-reply :da1) (result-observed result)))
    (return-from result-problem-inlines (inlines (result-note result))))
  (case (result-outcome result)
    ((:visual-match :visual-mismatch)
     (inlines (cdr (assoc (result-outcome result) *visual-plain-text*))))
    (:needs-interaction (inlines "the check needs a person to work the terminal"))
    (:fail (failure-inlines (result-expected result) (result-observed result)))
    (:unsupported (inlines (cond ((unsupported-reply-text result))
                                 ((and (consp (result-observed result))
                                       (eq :ordered-replies (first (result-observed result))))
                                  (result-note result))
                                 ((and (consp (result-observed result))
                                       (eq :esc-y-delivered (first (result-observed result))))
                                  (format nil "this version of the terminal has no code for the VT52 jump, so it does not support this. ttest checked the terminal's source (~A) and saw the terminal answer a question sent straight after the jump in both runs, so the request did reach it. It reported the cursor at ~A, not ~A"
                                          (getf (rest (result-observed result)) :source)
                                          (human-observation (getf (rest (result-observed result)) :measured))
                                          (human-observation (result-expected result))))
                                 ((and (consp (result-observed result))
                                       (eq :osc8-printed (first (result-observed result))))
                                  "The VT100 displayed the OSC 8 instructions as text. The row and cursor matched the literal payload.")
                                 ((and (consp (result-observed result))
                                       (eq :osc8-delivered (first (result-observed result))))
                                  (format nil "this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (~A) and saw the terminal answer a question sent straight after the link request, so the request did reach it"
                                          (getf (rest (result-observed result)) :source)))
                                 ((equal '(:no-reply) (result-observed result)) "The test received no reply to this request.")
                                 (t "The terminal did not provide the requested feature."))))
    ((:unobservable :visual-unconfirmed)
     (inlines (unobservable-reason-text result (scorecard-result-reason entry result))))
    (:error (inlines "the test could not run"))
    (:deviant (inlines "the terminal deviates in a documented way"))
    (:refused-by-policy
     (let ((note (or (result-note result) "")))
       (inlines (cond ((search "WezTerm's policy refuses DECRQCRA" note)
                       "WezTerm disables screen checksum requests (DECRQCRA) by default. This profile leaves that setting off.")
                      ((search "policy refuses DECRQCRA" note)
                       "this terminal’s policy disables the screen checksum request (DECRQCRA)")
                      (t "the terminal refused this by policy")))))
    (t (inlines (list :verbatim (format nil "~(~A~)" (result-outcome result)))))))

(defun note-about-items (entry)
  (loop for result in (getf entry :results)
        for note = (readable-result-note (note-without-assumption (result-display-note result)))
        when note
          collect (inlines "Note from test " (list :code (result-test-id result)) ": " note)))

(defparameter *fully-described-checks* '(:grid :cursor :reply :no-reply :width :glyph :appearance))

(defun exact-check-about-items (entry)
  (loop for result in (getf entry :results)
        for expected = (result-expected result)
        for observed = (result-observed result)
        when (and (consp expected) (eq :fail (result-outcome result))
                  (not (member (first expected) *fully-described-checks*)))
          collect (inlines "Exact check for test " (list :code (result-test-id result))
                           ": expected " (list :code (prin1-to-string expected))
                           "; " (cond ((eq :input (first expected)) (observation-inlines observed))
                                      ((and (consp observed) (eq :serve-transcript (first observed)))
                                       (inlines "observed: see the connection record"))
                                      (t (inlines "observed " (list :code (prin1-to-string observed))))))))

(defun test-slug-text (test-id)
  (let ((hash (position #\# test-id)))
    (if hash (subseq test-id (1+ hash)) test-id)))

(defparameter *evidence-kind-order* '(:gif :png :svg :mp4 :txt))

(defun evidence-kind-rank (pair)
  (or (position (getf (cdr pair) :kind) *evidence-kind-order*) (length *evidence-kind-order*)))

(defun evidence-items (results)
  (loop for result in results
        for scene = (glyph-demo-scene-item result)
        append (stable-sort (loop for item in (if scene
                                                  (cons scene (remove scene (result-evidence result)))
                                                  (non-reader-evidence result))
                                  collect (cons result item))
                            #'< :key #'evidence-kind-rank)))

(defun read-evidence-text (card-directory item)
  (let ((path (getf item :path)))
    (when (and card-directory
               (probe-file (merge-pathnames (uiop:parse-unix-namestring path) card-directory)))
      (uiop:read-file-string (checked-media-path card-directory path (getf item :sha256))
                             :external-format :utf-8))))

(defparameter *drawn-evidence-caption*
  "Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.")

(defparameter *engine-evidence-caption*
  "Drawn by ttest from common-term's engine screen contents (the engine runs without its window), not a screenshot of the common-term terminal.")

(defun drawn-evidence-caption (info)
  (if (eq :common-term-engine (getf info :backend))
      *engine-evidence-caption*
      *drawn-evidence-caption*))

(defun evidence-target (directory item)
  (list :evidence directory (getf item :path)))

(defparameter *glyph-scene-caption*
  "The screen as the demo left it, captured just before ttest added its reference characters for the comparison.")

(defun reader-frame-label (role)
  (ecase role
    (:tmux-text "tmux character comparison")
    (:vt100-challenge "VT100 character reference")
    (:vt100-read "VT100 cursor blink")
    (:cursor-space "cursor on a space")
    (:cursor-letter "cursor on A")
    (:cursor-ink "cursor on a printed character")
    (:cursor-cleared "cleared screen")
    (:line-normal "one cursor cell before changing the line width")
    (:line-wide "two cursor cells before erasing the line")
    (:line-edge "cursor at the right edge after erasure")
    (:edge-jump "right edge after a jump to column 999")
    (:edge-write "right edge after writing Z")
    (:edge-bound "cursor after a direct jump to column 80")
    (:edge-check "last visible cell compared with the Y and Z on row 8")
    (:wrap-reference "plain X and Y and cursor over X")
    (:wrap-waiting "after writing X at the right edge")
    (:wrap-advanced "after writing the next letter")
    (:wrap-bottom "X at the bottom right before scrolling")
    (:wrap-scrolled "one row of scrolling after Y")
    (:wrap-cleared "cleared screen with the cursor at home")
    (:placement-reference "reference X and cursor on a blank cell")
    (:placement-targets "X at each position needed by the case")
    (:placement-cleared "markers cleared and cursor back at home")
    (:cursor-visible "cursor between the brackets before the hide request")
    (:wide-line "double-width line before restoring normal width")
    (:plain-page "the same page redrawn with ordinary ASCII and normal colours")
    (:letter-scene "letter size before the control")
    (:letter-check "the same rows with fresh normal letters below them")
    (:cursor-before "before reading the screen")
    (:cursor-after "after reading the screen")))

(defun reader-frame-blocks (results directory)
  (loop for result in results
        for frames = (loop for item in (result-evidence result)
                           for role = (reader-frame-role result item)
                           when role
                             collect (list :thumbnail (evidence-target directory item) (reader-frame-label role)))
        when frames
          collect (list :gallery
                        (inlines "Screen measurements for test " (test-slug-text (result-test-id result)))
                        frames)))

(defun evidence-blocks (results alt card-directory directory &optional (caption *drawn-evidence-caption*))
  (let ((items (evidence-items results))
        (measurements (reader-frame-blocks results directory)))
    (append
     (loop for result in results
           for note = (result-note result)
           when (and note (search "Animation unobservable" note))
             collect (list :paragraph (inlines (public-note note))))
     (loop for result in results
           for observed = (result-observed result)
           when (and (consp observed) (eq :serve-transcript (first observed)))
             collect (list :details (inlines (format nil "The connection record (test ~A)" (test-slug-text (result-test-id result))))
                           (serve-transcript-text observed)))
     (unless (or items measurements (some (lambda (result) (and (consp (result-observed result))
                                                  (eq :serve-transcript (first (result-observed result)))))
                             results))
       (list (list :paragraph (inlines (list :em "No screenshot was captured for this behaviour in this run.")))))
     (loop for (result . item) in items
           for kind = (getf item :kind)
           for target = (evidence-target directory item)
           for slug = (test-slug-text (result-test-id result))
           for observation = (glyph-result-observation result)
           unless (glyph-hidden-frame-p result item)
           collect (cond
                     ((eq item (glyph-demo-scene-item result))
                      (list :image target (format nil "~A (test ~A)" alt slug)
                            :caption (inlines *glyph-scene-caption*)))
                     ((and observation (equal (getf item :path) (getf observation :strip)))
                      (list :image target (format nil "~A, enlarged (test ~A)" alt slug)
                            :caption (inlines (glyph-strip-caption observation))))
                     (t (case kind
                          (:gif (list :image target (format nil "~A (test ~A)" alt slug)
                                      :caption (inlines (animation-caption item))
                                      :poster (and (getf item :poster)
                                                   (evidence-target directory (list :path (getf item :poster))))))
                          (:png (list :image target (format nil "~A (test ~A)" alt slug)))
                          (:svg (list :image target (format nil "~A (test ~A)" alt slug)
                                      :caption (inlines caption)))
                          (:mp4 (list :video target (format nil "Video of test ~A" slug)))
                          (:txt (let ((text (read-evidence-text card-directory item)))
                                  (if text
                                      (list :details (inlines (format nil "The screen as text (test ~A)" slug)) text)
                                      (list :paragraph
                                            (inlines (list :link target
                                                           (format nil "The screen as text (test ~A)" slug)))))))
                          (t (list :paragraph
                                   (inlines (list :link target
                                                  (format nil "Evidence ~(~A~) (test ~A)" kind slug)))))))))
     (glyph-frame-blocks results directory)
     measurements)))

(defparameter *glyph-frame-labels*
  '((:s0 . "before the test") (:s1 . "as the test left it") (:s2 . "with the reference characters added")))

(defun glyph-frame-item-p (observation item)
  (and observation (find (getf item :path) (getf observation :captures)
                         :key (lambda (capture) (getf capture :path)) :test #'equal)))

(defun glyph-hidden-frame-p (result item)
  (and (glyph-frame-item-p (glyph-result-observation result) item)
       (not (eq item (glyph-demo-scene-item result)))))

(defun glyph-strip-caption (observation)
  (format nil "Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot~:[~;, and the pinned font's drawing of the expected characters~]~:[~;. Red outlines mark pixels that differ from the cells the test wrote~]."
          (getf observation :anchored)
          (find-if-not (lambda (block) (eq :pass (getf block :decision))) (getf observation :blocks))))

(defun glyph-frame-blocks (results directory)
  (loop for result in results
        for observation = (glyph-result-observation result)
        for frames = (loop for capture in (getf observation :captures)
                           for item = (find (getf capture :path) (result-evidence result)
                                            :key (lambda (item) (getf item :path)) :test #'equal)
                           for label = (cdr (assoc (getf capture :frame) *glyph-frame-labels*))
                           when item
                             collect (inlines label " " (list :thumbnail (evidence-target directory item)
                                                              (format nil "Whole screen ~A" label))))
        when frames
          collect (list :paragraph
                        (inlines (format nil "Whole-screen captures for test ~A: " (test-slug-text (result-test-id result)))
                                 (join-inlines frames "; ") "."))))

(defun entry-outcome-inlines (entry &optional (node :outcome))
  (let ((outcome (getf entry :outcome))
        (state (getf entry :unobservable-state)))
    (inlines (if state
                 (list node state (unobservable-state-text entry))
                 (list node outcome))
             (when (eq node :outcome) (scaled-class-label entry))
             (when (and (eq :pass outcome) (eq :visual-unconfirmed (getf entry :visual))
                        (some (lambda (result)
                                (some (lambda (item) (getf item :animation)) (result-evidence result)))
                              (getf entry :results)))
               " (animation not verified)")
             (when (eq node :outcome) (uncounted-note (entry-uncounted-reason entry))))))

(defun entry-title (entry)
  (or (getf entry :plain-title) (getf entry :id)))

(defun sentence-text (text)
  (let ((text (string-trim " " text)))
    (if (zerop (length text))
        text
        (format nil "~A~A~:[.~;~]" (char-upcase (char text 0)) (subseq text 1)
                (find (char text (1- (length text))) ".!?")))))

(defun blocker-outcome-text (blocker)
  (if (eq :unobservable (getf blocker :outcome))
      "cannot be checked here"
      (format nil "came out ~(~A~)" (getf blocker :outcome))))

(defun blocker-inlines (blocker)
  (let ((title (quoted-text (getf blocker :plain-title))))
    (if (getf blocker :on-card)
        (inlines (list :link (format nil "#~A" (behaviour-anchor (getf blocker :id))) title))
        (inlines title))))

(defun waiting-reason-text (entry reason)
  (let* ((id (car (second reason)))
         (assumption (find id (getf entry :unmet-assumptions) :key (lambda (item) (getf item :id)) :test #'equal))
         (current (getf assumption :current)))
    (format nil "It relies on ~A, which ~A."
            (quoted-text (or (getf assumption :plain-title) id))
            (case current
              (:pass "now passes on this terminal; this check has not been run again since")
              ((nil :not-run :unobservable) "has not been decided on this terminal yet")
              (t (format nil "came out ~(~A~) on this terminal" current))))))

(defun unobservable-state-text (entry)
  (flet ((distinct (texts) (format nil "~{~A~^ ~}" (remove-duplicates texts :test #'string= :from-end t))))
    (ecase (getf entry :unobservable-state)
      (:by-design
       (distinct (mapcar (lambda (reason) (sentence-text (second reason))) (entry-unobservable-reasons entry))))
      (:blocked
       (let ((blocker (getf entry :blocked-by)))
         (format nil "It relies on ~A, which ~A on this terminal."
                 (quoted-text (getf blocker :plain-title)) (blocker-outcome-text blocker))))
      (:not-checked-yet
       (distinct (or (loop for result in (getf entry :results)
                           when (unobservable-result-p result)
                             collect (let ((reason (scorecard-result-reason entry result)))
                                       (if (eq :blocked-by-prerequisite (first reason))
                                           (waiting-reason-text entry reason)
                                           (sentence-text (unobservable-reason-text result reason)))))
                     (list (if (getf entry :partial-family)
                               "The two runs did not measure every required step for this rule."
                               "Not all required rows were checked."))))))))

(defun result-shown-state (entry result)
  (or (cdr (assoc result (getf entry :row-marks)))
      (result-shown-outcome result)))

(defun blocked-groups (behaviours)
  (let ((groups '()))
    (dolist (entry behaviours)
      (when (eq :blocked (getf entry :unobservable-state))
        (let* ((blocker (getf entry :blocked-by))
               (group (assoc (getf blocker :id) groups :test #'equal)))
          (if group
              (push entry (cddr group))
              (push (list (getf blocker :id) blocker entry) groups)))))
    (loop for (id blocker . dependants) in (nreverse groups)
          collect (list* id blocker (reverse dependants)))))

(defun entry-link (entry)
  (inlines (list :link (format nil "#~A" (behaviour-anchor (getf entry :id))) (entry-title entry))))

(defun blocked-group-text (blocker dependants)
  (format nil "Not scored: ~:[it relies~;they rely~] on ~A, which ~A on this terminal."
          (rest dependants) (quoted-text (getf blocker :plain-title)) (blocker-outcome-text blocker)))

(defun blocked-summary-row (group)
  (destructuring-bind (id blocker . dependants) group
    (declare (ignore id))
    (list (inlines (list :outcome :blocked (blocked-group-text blocker dependants)))
          (join-inlines (mapcar #'entry-link dependants) ", ")
          (inlines (format nil "Not scored: ~:[it relies~;they rely~] on " (rest dependants))
                   (blocker-inlines blocker)
                   (format nil ", which ~A on this terminal." (blocker-outcome-text blocker))))))

(defun dependants-blocks (entry behaviours)
  (let ((dependants (remove-if-not (lambda (other)
                                     (and (eq :blocked (getf other :unobservable-state))
                                          (equal (getf entry :id) (getf (getf other :blocked-by) :id))))
                                   behaviours)))
    (when dependants
      (list (list :paragraph
                  (inlines (format nil "~[~;One behaviour~:;~:*~D behaviours~] on this card ~:*~[~;relies~:;rely~] on this one and ~:*~[~;was~:;were~] not scored: "
                                   (length dependants))
                           (join-inlines (mapcar #'entry-link dependants) ", ")
                           "."))))))

(defparameter *wrong-outcomes* '(:fail :deviant :unsupported :error))

(defparameter *picture-only-note* "the demo ran only to capture the screen")

(defun test-lines-block (lines)
  (list :list (loop for (result text) in lines
                    collect (inlines "Test " (list :em (test-slug-text (result-test-id result))) ": " text))))

(defun note-without-assumption (note)
  (join-notes (remove-if (lambda (part)
                           (or (assumption-note-p part) (string= part *picture-only-note*)))
                         (note-parts note))))

(defun public-note (note)
  (join-notes (remove-if #'route-diagnostic-p (note-parts (note-without-assumption note)))))

(defun assumption-link (assumption)
  (let ((title (quoted-text (getf assumption :plain-title))))
    (if (getf assumption :scored)
        (inlines (list :link (format nil "#~A" (behaviour-anchor (getf assumption :id))) title))
        (inlines title))))

(defun assumption-outcome-text (assumption)
  (let* ((outcome (getf assumption :outcome))
         (current (getf assumption :current))
         (changed (and current (not (equal current outcome)))))
    (format nil "~:[, which was not run~;~:*, which came out ~(~A~)~] on this terminal~:[~; when this check ran (its newest result is ~(~A~))~]"
            outcome changed current)))

(defun assumption-sentence (assumptions)
  (inlines "It depends on "
           (join-inlines (mapcar (lambda (assumption)
                                   (inlines (assumption-link assumption)
                                            (list :verbatim (assumption-outcome-text assumption))))
                                 assumptions)
                         " and ")
           ", so its own checks could not be trusted and were not scored."))

(defun blocked-result-p (entry result)
  (eq :blocked-by-prerequisite (first (scorecard-result-reason entry result))))

(defun wrong-results (entry)
  (remove-if-not (lambda (result) (member (result-shown-outcome result) *wrong-outcomes*)) (getf entry :results)))

(defun unscored-results (entry)
  (remove-if (lambda (result)
               (member (result-shown-outcome result) (list* :pass :not-applicable *wrong-outcomes*)))
             (getf entry :results)))

(defun own-problem-line-results (entry)
  (append (wrong-results entry) (remove-if (lambda (result) (blocked-result-p entry result)) (unscored-results entry))))

(defun unscored-blocks (entry unscored)
  (let* ((blocked (remove-if-not (lambda (result) (blocked-result-p entry result)) unscored))
         (lines (loop for result in unscored
                      unless (and (member result blocked) (getf entry :unmet-assumptions))
                        collect (list result (result-problem-inlines result entry)))))
    (append
     (list (list :paragraph (inlines (list :strong "Why this could not be scored"))))
     (when (and blocked (getf entry :unmet-assumptions))
       (list (list :paragraph (assumption-sentence (getf entry :unmet-assumptions)))))
     (let ((blocker (getf entry :blocked-by)))
       (when (and blocker (notany (lambda (assumption) (equal (getf assumption :id) (getf blocker :id)))
                                  (getf entry :unmet-assumptions)))
         (list (list :paragraph (inlines "That in turn relies on " (blocker-inlines blocker)
                                         (format nil ", which ~A on this terminal." (blocker-outcome-text blocker)))))))
     (when (some (lambda (result) (and (presentation-evidence result) (not (glyph-family-observation result))
                                       (not (rgb-placement-without-display-p entry result)))) unscored)
       (list (list :paragraph
                   (inlines "The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against "
                            (list :em "What you should see") "."))))
     (when lines
       (list (test-lines-block lines))))))

(defun problem-blocks (entry)
  (let ((wrong (wrong-results entry))
        (unscored (unscored-results entry)))
    (append
     (when wrong
       (list (list :paragraph (inlines (list :strong "What went wrong")))
             (test-lines-block (mapcar (lambda (result) (list result (result-problem-inlines result entry)))
                                       wrong))))
     (when unscored
       (unscored-blocks entry unscored)))))

(defun entry-visual-observations (entry)
  (loop for result in (getf entry :results) append (result-visual result)))

(defun visual-verdict-inlines (verdict)
  (inlines (or (cdr (assoc verdict *visual-plain-text*))
               (format nil "Picture check: ~(~A~)." verdict))))

(defun result-visual-outcome (result)
  (combined-visual-outcome (result-visual result)))

(defun visual-regression-blocks (entry)
  (let* ((stated (remove-if-not (lambda (result) (assoc (result-outcome result) *visual-plain-text*))
                                (own-problem-line-results entry)))
         (stated-verdicts (mapcar #'result-outcome stated))
         (pending (remove-if (lambda (result)
                               (or (null (result-visual result))
                                   (rgb-placement-without-display-p entry result)
                                   (appearance-result-p result)
                                   (member (result-visual-outcome result) stated-verdicts)))
                             (getf entry :results))))
    (cond ((null pending) nil)
          ((and (null stated)
                (every (lambda (result) (eq (result-visual-outcome result) (getf entry :visual))) pending))
           (list (list :paragraph (visual-verdict-inlines (getf entry :visual)))))
          (t (list (test-lines-block (mapcar (lambda (result)
                                               (list result (visual-verdict-inlines (result-visual-outcome result))))
                                             pending)))))))

(defun visual-about-items (entry)
  (loop for item in (entry-visual-observations entry)
        collect (inlines (format nil "Picture check for snapshot ~A: ~(~A~)~@[ (~A)~]."
                                 (getf item :snapshot) (getf item :outcome) (getf item :reason)))))

(defun public-renderer-name (renderer)
  (let ((name (string-trim " " (subseq renderer 0 (position #\; renderer)))))
    (if (or (find #\/ name) (find #\\ name)) "recorded renderer" name)))

(defun capture-environment-text (environment)
  (cond ((null environment) "Legacy capture: rendering environment unpinned.")
        ((pixel-less-environment-p environment)
         (format nil "Capture: ~A; no window, so no picture was taken; grid ~{~A~^ × ~}; environment ~A."
                 (getf environment :terminal) (getf environment :geometry) (environment-fingerprint environment)))
        (t (format nil "Capture: ~A; ~A; renderer ~A; grid ~{~A~^ × ~}; crop ~{~A~^ ~}; environment ~A."
                   (getf environment :terminal)
                   (if (eq :common-term (getf environment :terminal))
                       (format nil "~{~A~^ × ~} pixel bitmap cells" (getf environment :cell-size))
                       (format nil "~A pt" (getf environment :font-size)))
                   (public-renderer-name (getf environment :renderer)) (getf environment :geometry)
                   (getf environment :crop) (environment-fingerprint environment)))))

(defun run-kind-text (info directory)
  (let ((paired (getf (getf info :e2e) :paired-run)))
    (cond (paired (format nil "cold repeat of run ~A" paired))
          ((eq :session (getf (getf info :e2e) :mode)) "single session with resets between cases")
          ((eql 1 (getf (getf info :e2e) :replays)) "single cold capture")
          ((search "/pairs/" directory) "primary cold run of a paired acquisition")
          ((search "/references/" directory) "reference run")
          (t "whole run"))))

(defun engine-about-items (info)
  (let ((engine (getf info :engine)))
    (when (eq :common-term-engine (getf info :backend))
      (list (inlines (list :strong "Engine only, not the common-term terminal:") " "
                     (if (eq :pinned (getf engine :source))
                         (inlines "engine " (list :code (getf engine :engine-version))
                                  " · common-term pin " (list :code (getf engine :rev)))
                         (inlines "engine checkout " (list :code (getf engine :path))
                                  " · revision " (list :code (or (getf engine :git-rev) "unknown")))))))))

(defun capture-about-block (info directory &optional extra)
  (list :about (inlines "About this capture")
        (append
         (list (inlines "Run " (list :code (getf info :run-id))
                        (format nil ", ~A, recorded ~A~@[, level limit ~D~]." (run-kind-text info directory)
                                (capture-time (getf info :run-id)) (getf (getf info :probe) :max-level)))
               (inlines "Terminal " (list :code (format nil "~A~@[ ~A~]" (getf info :subject) (getf info :version)))
                        " · backend " (list :code (and (getf info :backend) (string-downcase (getf info :backend))))
                        " · nixpkgs " (list :code (getf info :nixpkgs))
                        " · catalog " (list :code (getf info :catalog-rev)))
               (inlines (capture-environment-text (getf info :environment))))
         (engine-about-items info)
         extra)))

(defun glyph-candidate-name (label)
  (if (stringp label) label (format nil "~{~A~^ / ~}" label)))

(defparameter *glyph-scope-sentence*
  "This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.")

(defparameter *glyph-gate-text*
  '((:s0 . "the screen could not be captured before the check")
    (:no-room . "there was no free room on the screen to draw the reference characters")
    (:parked . "the cursor was not where the check parked it")
    (:geometry-epoch . "the window changed size during the check")
    (:geometry . "the window changed size during the check")
    (:fiducial . "the position marker did not appear where it was drawn")
    (:two-level . "the picture had more than two colours, so it is not a black-and-white comparison")
    (:capture . "a screenshot could not be taken")
    (:strip . "the enlarged picture could not be made")
    (:route-absent . "this terminal could not be set up for picture checks")
    (:blank-before . "the cells were not blank before the test wrote them")
    (:unperturbed . "the cells changed while the reference characters were being drawn")
    (:context . "something else was drawn right next to the cells")
    (:control-destination . "the rows for the reference characters were not blank")
    (:ink . "a reference character came out as a missing-character box")
    (:width . "a reference character did not take exactly one cell")))

(defparameter *glyph-finding-text*
  '((:oracles-disagree . "this terminal's own pictures and the pinned font gave different answers")
    (:raster-abstained . "the comparison with the pinned font gave no answer")
    (:in-frame-abstained . "the comparison with this terminal's own pictures gave no answer")
    (:raster-reference-mismatch . "this terminal's reference pictures differ from the pinned font")))

(defun glyph-clause-labels (result)
  (let ((expected (result-expected result)))
    (when (and (consp expected) (eq :glyph (first expected)))
      (ignore-errors
       (loop for clause in (second expected)
             collect (ecase (first clause)
                       (:cell (cons (fourth clause) (getf (nthcdr 4 clause) :versus)))
                       (:row (cons (third clause) (getf (nthcdr 3 clause) :versus)))
                       (:block (cons (mapcar #'third (second clause))
                                     (loop for alternative in (getf (nthcdr 2 clause) :versus)
                                           collect (mapcar #'first alternative))))))))))

(defun glyph-block-labels (result observation)
  (or (nth 6 (getf observation :layout)) (glyph-clause-labels result)))

(defun glyph-names (labels joiner)
  (format nil (concatenate 'string "~{~A~^" joiner "~}") (mapcar #'glyph-candidate-name labels)))

(defun glyph-block-text (block labels observation scored)
  (let* ((expected (first labels)) (alternatives (rest labels))
         (name (glyph-candidate-name expected))
         (one (and (stringp expected) (= 1 (length expected))))
         (noun (cond ((consp expected) "rows") (one "cell") (t "cells")))
         (anchored (getf observation :anchored))
         (gate (getf block :gate)) (finding (getf block :finding))
         (unscored (if anchored "" " It is not scored because this terminal's pictures have not been reviewed.")))
    (cond ((eq :pass (getf block :decision))
           (if anchored
               (format nil "The ~A the test wrote ~:[look~;looks~] exactly like this terminal's own ~A, pixel for pixel~@[, and not like its ~A~]. The ~A was also checked against the pinned font."
                       noun one name (and alternatives (glyph-names alternatives " or its ")) name)
               (format nil "The ~A the test wrote ~:[are~;is~] the same picture this terminal draws for ~A~@[, and not the one it draws for ~A~]. Whether that picture has the intended shape has not been reviewed.~:[~; It is not scored.~]"
                       noun one name (and alternatives (glyph-names alternatives " or ")) (not scored))))
          ((eq :fail (getf block :decision))
           (format nil "The ~A ~:[show~;shows~] the same picture this terminal draws for ~A, where ~A was expected.~A"
                   noun one (glyph-candidate-name (getf block :candidate)) name
                   (if anchored " The pinned font agrees." unscored)))
          ((eq gate :distinguishable)
           (format nil "This terminal draws ~A and ~A the same way, so the picture cannot tell them apart."
                   name (glyph-names alternatives " or ")))
          ((or (eq gate :control-reference) (and (null gate) (eq finding :control-reference)))
           (format nil "The check could not run: the terminal did not draw the reference ~A the way it did in a clean state (see the enlarged picture)."
                   (glyph-candidate-name (getf (first (getf block :control-mismatches)) :label))))
          (gate
           (format nil "The check could not run: ~A." (or (cdr (assoc gate *glyph-gate-text*)) (string-downcase gate))))
          ((eq finding :no-match)
           (if alternatives
               (format nil "The ~A ~:[match~;matches~] neither this terminal's ~A nor its ~A; this needs a look (see the enlarged picture)."
                       noun one name (glyph-names alternatives " nor its "))
               (format nil "The ~A ~:[do~;does~] not match this terminal's own ~A; this needs a look (see the enlarged picture)."
                       noun one name)))
          (finding
           (format nil "The check was not decided: ~A."
                   (or (cdr (assoc finding *glyph-finding-text*)) (string-downcase finding))))
          (t "The picture did not decide the check."))))

(defun glyph-result-text (result)
  (let* ((observation (glyph-result-observation result))
         (gate (getf observation :gate))
         (scored (member (result-conformance-outcome result) '(:pass :fail))))
    (cond ((null observation) nil)
          ;; A reviewed contradiction keeps the original glyph record
          ;; so that all three frames and the comparison strip stay linked.
          ((and (eq :fail (result-conformance-outcome result))
                (eq :unobservable (getf observation :decision)) (result-note result))
           (result-note result))
          (gate (format nil "The check could not run: ~A."
                        (or (cdr (assoc gate *glyph-gate-text*)) (string-downcase gate))))
          ((getf observation :finding)
           (format nil "The check was not decided: ~A."
                   (or (cdr (assoc (getf observation :finding) *glyph-finding-text*))
                       (string-downcase (getf observation :finding)))))
          (t (format nil "~{~A~^ ~}"
                     (loop for block in (getf observation :blocks)
                           for labels in (glyph-block-labels result observation)
                           collect (glyph-block-text block labels observation scored)))))))

(defun glyph-card-blocks (results)
  (let ((passes (remove-if-not (lambda (result)
                                 (and (glyph-result-observation result) (eq :pass (result-outcome result))))
                               results)))
    (when (or (some #'glyph-result-observation results)
              (some (lambda (result) (search "needs one of :grid, :glyph" (or (result-note result) ""))) results))
      (append (when passes
                (list (test-lines-block (mapcar (lambda (result) (list result (inlines (glyph-result-text result))))
                                                passes))))
              (list (list :paragraph (inlines *glyph-scope-sentence*)))))))

(defun glyph-scaled-card-blocks (results)
  (let ((passes (remove :pass results :key #'scaled-class-outcome :test-not #'eq)))
    (when passes
      (list (test-lines-block (mapcar (lambda (result) (list result (inlines (glyph-scaled-result-text result))))
                                      passes))))))

(defparameter *rgb-placement-illustration*
  (format nil "        col 10    col 20    col 30~%        v         v         v~%row 12  RED       GREEN     BLUE~%~%Every other cell stays blank: no text, no cursor.~%"))

(defun rgb-placement-card-blocks (results)
  (append
   (when (some #'rgb-placement-expected-p results)
     (list (list :paragraph (inlines '(:strong "Illustration, not scored:")
                                     " drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen."))
           (list :code-block *rgb-placement-illustration*)))
   (when (some (lambda (result) (and (rgb-placement-expected-p result) (eq :pass (result-outcome result)))) results)
     (list (list :paragraph (inlines "ttest took one picture just before the squares were drawn and one after, each with a fresh light-and-dark strip so that an old picture cannot pass for a new one. In the later picture every pixel of the three squares has exactly the colour that was sent, and no other pixel changed. No stored reference picture is used."))))))

(defun scaled-class-label (entry)
  (let ((outcome (getf entry :scaled-class)))
    (when outcome
      (inlines " · " (list :em (if (eq outcome (getf entry :outcome)) *scaled-class-row-label*
                                    (format nil "~A: ~(~A~)" *scaled-class-row-label* outcome)))))))

(defun other-row-capture (record)
  (ecase (getf record :kind)
    (:pair (cond ((getf record :measured) "Measured twice")
                 ((getf record :required) "Two launches, incomplete measurement")
                 (t "Two launches")))
    (:single "Single launch")
    (:session "Shared session")
    (:standard "Standard run")))

(defun other-row-blocks (records)
  (when records
    (list (list :paragraph
                (inlines '(:strong "Other recorded cases")
                         " These cases come from separate runs. They do not contribute to the rule’s score or delivery counts."))
          (list :table (mapcar #'inlines '("Case" "Result" "Capture" "Target" "Run"))
                (loop for record in records
                      collect (list (inlines (list :code (test-slug-text (getf record :test))))
                                    (ecase (getf record :state)
                                      (:executed (inlines (list :outcome (getf record :outcome))))
                                      (:unobserved (inlines "Input unconfirmed"))
                                      (:prerequisite (inlines "Blocked by prerequisite")))
                                    (inlines (other-row-capture record))
                                    (inlines (getf record :standard))
                                    (inlines (list :code (getf record :run)))))))))

(defun behaviour-section-blocks (score entry card-directory directory)
  (let ((id (getf entry :id))
        (info (let ((source (getf entry :source)))
                (if source (run-capture-info (getf source :run)) score)))
        (results (getf entry :results))
        (overridden-in (getf entry :overridden-in))
        (subject-title (or (getf score :subject-title) (getf score :subject))))
    (append
     (list (list :heading 2 (inlines (entry-outcome-inlines entry :marker) " " (entry-title entry))
                 :id (behaviour-anchor id)))
     (when (getf entry :explain)
       (list (list :paragraph (inlines (getf entry :explain)))))
     (when (getf entry :you-should-see)
       (list (list :paragraph (inlines '(:strong "What you should see:") " " (getf entry :you-should-see)))))
     (let* ((source (getf entry :source))
            (sources (selected-behaviour-sources source))
            (caption (format nil "~A on ~A" (entry-title entry) subject-title)))
       (if (getf source :case-sources)
           (loop for item in sources
                 for subset = (remove-if-not (lambda (r) (eq item (case-source entry r))) results)
                 append (evidence-blocks subset caption (uiop:pathname-directory-pathname (getf item :path))
                                         (getf item :directory) (drawn-evidence-caption info)))
           (evidence-blocks results caption card-directory directory (drawn-evidence-caption info))))
     (when (getf entry :missing-cases)
       (list (list :paragraph
                   (inlines (format nil "~D required case~:P still lack a current result. "
                                    (length (getf entry :missing-cases)))
                            (if (eq :fail (getf entry :outcome))
                                "A measured failure already settles this rule."
                                "This partial selection cannot establish a pass.")))))
     (let ((notes (loop for result in results
                        for note = (cdr (assoc (result-test-id result) (getf entry :row-notes) :test #'equal))
                        when note collect (list result (inlines note)))))
       (when notes (list (test-lines-block notes))))
     (problem-blocks entry)
     (dependants-blocks entry (getf score :behaviours))
     (when (getf entry :partial-family)
       (list (list :paragraph (inlines (if (getf entry :decided-failure)
                                           "The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail."
                                           "The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.")))))
     (when (getf entry :row-coverage)
       (list (list :paragraph (inlines (row-coverage-text (getf entry :row-coverage))))))
     (other-row-blocks (getf entry :other-row-records))
     (glyph-card-blocks results)
     (glyph-scaled-card-blocks results)
     (rgb-placement-card-blocks results)
     (when (some #'appearance-result-p results)
       (let ((pass (find-if (lambda (r) (and (appearance-result-p r) (eq :pass (result-outcome r)))) results)))
         (list (list :paragraph
                     (inlines "ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture."
                              (when pass (inlines " " (result-note pass))))))))
     (visual-regression-blocks entry)
     (when (and (eq :pass (getf entry :outcome)) (getf entry :visual)
                (notany (lambda (result) (or (glyph-family-observation result) (appearance-result-p result)
                                            (rgb-placement-expected-p result)))
                        results))
       (list (list :paragraph (inlines "This pass checks what the terminal stored and reported, not how the screen looks."))))
     (when (some (lambda (result) (some (lambda (item) (getf item :nondeterministic))
                                       (presentation-evidence result))) results)
       (list (list :paragraph (inlines "This capture changes from run to run, so it cannot be compared with an approved picture."))))
     (when (getf entry :home)
       (list (list :paragraph
                   (inlines (list :link (list :behaviour id (and overridden-in (override-anchor overridden-in)))
                                  "Compare with the original")))))
     (list (list :paragraph
                 (inlines (list* :sub
                                 (inlines (list :code id)
                                          (list :verbatim
                                                (format nil " · status ~A~@[ · overridden in ~A~] · tests "
                                                        (status-label (getf entry :status) (getf entry :recorded-status)) overridden-in))
                                          (join-inlines (mapcar (lambda (result)
                                                                  (inlines (list :code (result-test-id result))
                                                                           " "
                                                                           (list :marker (result-shown-state entry result))))
                                                                results)
                                                        ", ")))))
           (capture-about-block info directory
                                (append (note-about-items entry) (exact-check-about-items entry)
                                        (visual-about-items entry)))))))

(defun outcome-count-sentence (behaviours &optional composite others-uncounted)
  (let ((counts (loop for outcome in (append *tallied-outcomes* '(:not-applicable))
                      for count = (count outcome behaviours :key (lambda (entry) (getf entry :outcome)))
                      when (plusp count)
                        collect (format nil "~D ~(~A~)" count outcome))))
    (format nil "~:[This run~;The newest results~] ~:[recorded outcomes for~;counted~] ~D behaviour~:P~:[.~;: ~:*~{~A~^, ~}.~]"
            composite others-uncounted (length behaviours) counts)))

(defun unobservable-state-sentence (behaviours)
  (let ((counts (loop for state in '(:by-design :blocked :not-checked-yet)
                      for count = (count state behaviours :key (lambda (entry) (getf entry :unobservable-state)))
                      when (plusp count) collect (format nil "~D ~A" count (outcome-label state)))))
    (when counts
      (format nil "Of the unobservable ones: ~{~A~^, ~}." counts))))

(defun card-count-sentences (behaviours &optional composite)
  (let ((reasons (remove nil (mapcar #'entry-uncounted-reason behaviours)))
        (counted (counted-scorecard-entries behaviours)))
    (format nil "~A~@[ ~A~]~@[ ~A~]"
            (outcome-count-sentence counted composite (and reasons t))
            (and reasons (uncounted-sentence reasons))
            (unobservable-state-sentence counted))))

(defun verification-breakdown-sentence (behaviours)
  (format nil "Verification of the rules themselves: ~{~A~^; ~}."
          (loop for status in '(:verified :verified-provisional :awaiting-reverification :draft
                                :disputed :misattributed :stub :unknown)
                for n = (count status behaviours :key (lambda (entry) (getf entry :status)))
                when (plusp n) collect (format nil "~D ~(~A~)" n (status-label status)))))

(defun summary-row (entry)
  (let ((explain (first-sentence (or (getf entry :explain) ""))))
    (list (entry-outcome-inlines entry)
          (entry-link entry)
          (if (getf entry :unobservable-state)
              (inlines explain (and (plusp (length explain)) '(:br))
                       (list :em (unobservable-state-text entry)))
              (inlines explain)))))

(defun summary-blocks (behaviours)
  (let ((groups (blocked-groups behaviours)))
    (list (list :heading 2 (inlines "Summary"))
          (list :table (list (inlines "outcome") (inlines "behaviour") (inlines "what it means"))
                (loop for entry in behaviours
                      for blocked = (eq :blocked (getf entry :unobservable-state))
                      for group = (if blocked
                                      (let ((group (assoc (getf (getf entry :blocked-by) :id) groups :test #'equal)))
                                        (and (not (getf (second group) :on-card)) (eq entry (third group)) group))
                                      (assoc (getf entry :id) groups :test #'equal))
                      unless blocked collect (summary-row entry)
                      when group collect (blocked-summary-row group))))))

(defun verbatim (control &rest arguments)
  (inlines (list :verbatim (apply #'format nil control arguments))))

(defun score-table (rows)
  (list :table
        (mapcar #'inlines '("row" "det-score" "coverage" "n" "pass" "fail" "dev" "unsup" "unobs" "n/a" "err"))
        (loop for row in rows
              collect (list* (verbatim "~A" (getf row :label))
                             (verbatim "~A" (format-det-score row))
                             (verbatim "~A" (format-coverage row))
                             (loop for key in '(:n :pass :fail :deviant :unsupported :unobservable
                                                :not-applicable :error)
                                   collect (verbatim "~D" (getf row key)))))
        :align '(:left :left :left :right :right :right :right :right :right :right :right)))

(defun geometry-source-text (source)
  (case source
    (:18t "found by asking the window size")
    (:cpr "found by jumping to the far corner and asking where the cursor is")
    ((nil) nil)
    (t (format nil "found by ~(~A~)" source))))

(defparameter *probe-route-labels*
  '((:decrqm . "mode report (DECRQM)")
    (:decrqss . "setting report (DECRQSS)")
    (:decrqpsr . "cursor and tab-stop report (DECRQPSR)")
    (:decrqcra . "screen checksum (DECRQCRA)")
    (:print . "screen print (Media Copy)")
    (:pane . "tmux pane capture (capture-pane)")
    (:native-dump . "terminal's own screen copy")
    (:native-text . "terminal's own plain text copy")
    (:native-sgr . "terminal's own formatted screen copy")
    (:exit-grid . "screen exported on exit")
    (:text-graphics . "line-drawing characters")
    (:text-accent . "combining mark")
    (:absolute-cursor . "absolute cursor position")
    (:print-encoding . "screen print encoding")
    (:print-protection . "protection in screen prints")
    (:print-spaces . "styled spaces in screen prints")
    (:kitty-erase-rows . "rows checked for erased spaces in Kitty")
    (:printer-grid . "screen reader during printer tests")
    (:line-width . "line width before and after erasure")
    (:pending-wrap . "pending wrap")
    (:vt52-addressing . "VT52 cursor placement")
    (:reset-margins . "margin coordinates in the reset diagnostic")
    (:reset-origin . "origin mode in the reset diagnostic")
    (:rendition-reset . "style check after reset")
    (:origin-reports . "origin mode and margin reports")
    (:scroll-region . "scrolling region check")
    (:reset-motion . "cursor positions before and after the soft reset request")
    (:tty-columns . "column count from the tty")
    (:column-request . "response to the column request")
    (:level-control . "levels checked before the request")
    (:column-margins . "scrolling region after the column request")
    (:cursor-placement . "cursor placement")
    (:policy . "xterm policy (OSC 60/61)")
    (:max-level . "level limit (--max-level)")))

(defparameter *route-probe-keys* (mapcar #'car *probe-route-labels*))

(defun probe-route-plist (probe)
  (loop for (key value) on probe by #'cddr
        when (member key *route-probe-keys*)
          append (list key value)))

(defparameter *report-routes*
  '((:decrqm "DECRQM" "mode checks" 3)
    (:decrqss "DECRQSS" "setting checks" 3)
    (:decrqpsr "DECRQPSR" "cursor-state and tab-stop checks" 3)))

(defun level-allows-p (max-level level)
  (or (null max-level) (>= max-level level)))

(defun calibrated-p (decrqcra)
  (and (consp decrqcra) (eq (first decrqcra) :calibrated)))

(defun report-route-sentence (mnemonic checks state max-level level)
  (case state
    (:answered
     (if (level-allows-p max-level level)
         (format nil "The terminal answers ~A, so ~A were read back directly." mnemonic checks)
         (format nil "The terminal answers ~A, but this run was limited to DEC Level ~D, which has no such report, so ~A used other routes or were not scored."
                 mnemonic max-level checks)))
    (:unanswered
     (format nil "The terminal does not answer ~A, so ~A used other routes where a test offers one and were otherwise not scored."
             mnemonic checks))))

(defun checksum-route-sentence (decrqcra max-level &optional other-screen-readback)
  (cond ((and (calibrated-p decrqcra) (level-allows-p max-level 4))
         "The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.")
        ((calibrated-p decrqcra)
         (format nil "The terminal answers DECRQCRA checksums, but this run was limited to DEC Level ~D, which has none, so screen contents were not read back through them."
                 max-level))
        ((eq decrqcra :refused)
         "The terminal refuses DECRQCRA checksums by its own policy, so checks that needed the screen contents count as refused by policy.")
        ((or (eq decrqcra :uncalibrated) (and (consp decrqcra) (eq (first decrqcra) :uncalibrated)))
         "The terminal answers DECRQCRA checksums, but not with a recipe ttest can decode, so screen contents were not read back through them.")
        ((eq decrqcra :unanswered)
         (if other-screen-readback
             "The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums."
             "The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it."))))

(defparameter *engine-backends* '(:ghostty-vt :common-term-engine))

(defun engine-screen-readback-p (score)
  (member (getf score :backend) *engine-backends*))

(defun alternate-screen-readback-p (probe)
  (or (some (lambda (value) (or (eq value :calibrated) (calibrated-p value)))
            (list (getf probe :print) (getf probe :pane) (getf probe :native-sgr)))
      (and (or (native-dump-route-sentence (getf probe :native-dump))
               (member (getf probe :native-text) '(:kitty :wezterm :foot :common-term :vt100 :alacritty :rio :tmux :contour :ghostty))) t)))

(defun print-route-sentence (print &optional graphics)
  (cond ((and (calibrated-p print) graphics)
         "The terminal prints its screen into a private file when asked (Media Copy). After checking a known screen and a one-cell change, ttest checks a fresh marker, the right edge and the cleared screen. For character set tests it also verifies eleven line-drawing characters, the pound sign and three arrows against literal UTF-8 and plain ASCII. This reader requires 24 rows of single-column characters and cannot verify attributes.")
        ((calibrated-p print)
         (format nil "The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints~:[~;, with bold, underline, blink, reverse and invisible~]. A print shows printable ASCII only; blank cells, colour and protection do not appear in it."
                 (getf (rest print) :attributes)))
        ((and (consp print) (eq (first print) :uncalibrated))
         "The terminal has a private print file, but its screen print did not reproduce a known screen on this instance, so screen contents were not read from prints.")))

(defun pane-route-sentence (pane)
  (cond ((calibrated-p pane)
         "tmux keeps its own copy of the screen. ttest read that copy (capture-pane) after a query confirmed that tmux had processed the test. It checked a known screen, changed one cell and checked that only that cell changed. The ordinary pane reader covers printable ASCII and the bold, underline, blink, reverse and invisible attributes in tmux’s model. The colours in the capture were ignored, and tmux keeps no record of protected cells.")
        ((and (consp pane) (eq (first pane) :uncalibrated))
         "tmux's own capture of the screen did not reproduce a known screen on this instance, so screen contents were not read from it.")))

(defun glyph-route-sentence (score)
  (let ((results (loop for entry in (getf score :behaviours)
                       append (remove-if-not #'glyph-result-observation (getf entry :results)))))
    (when results
      (format nil "For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. ~A"
              (cond ((some (lambda (r) (member (result-conformance-outcome r) '(:pass :fail))) results)
                     "Only decisive comparisons that agree with the pinned font are scored.")
                    ((some (lambda (r) (getf (glyph-result-observation r) :anchored)) results)
                     "The comparisons did not yield a scored result.")
                    (t "These pictures have not been independently verified, so the comparisons are not scored."))))))

(defun native-dump-route-sentence (terminal)
  (when (eq :foot terminal)
    (return-from native-dump-route-sentence
      "For these hyperlink checks only, ttest bound F8 to Foot’s URL copy mode. It located the underlined cells between two fresh links, checked each copied address against the bytes received by the application, and verified that the screen returned unchanged. The clipboard was private. No address was opened."))
  (when (eq :rio terminal)
    (return-from native-dump-route-sentence
      "For these hyperlink checks only, ttest bound F8 to Rio’s Copy hints for stored links. It checked the start and extent of each highlight against a fresh control, copied each address by its label on the private display, and checked that the original screen returned. No address was opened."))
  (when (eq :contour terminal)
    (return-from native-dump-route-sentence
      "For these hyperlink checks only, ttest bound F8 to Contour’s CopyHyperlink action. On a private display it pointed at each cell and checked the copied address. An unlinked cell had to leave the clipboard alone and send F8 to the application. Each read also checked a fresh link and an unlinked neighbour. No address was opened."))
  (let ((how (case terminal
               (:tmux "two matching capture-pane copies from the calibrated private tmux server")
               (:kitty "kitty's remote-control command get-text, on a private socket of this instance")
               (:ghostty "the HTML links in the window's rectangular Copy selection, read as plain data on a private X11 display")
               (:wezterm "WezTerm's command cli get-text, on the private socket of this instance")
               (:common-term "an observer in the packaged common-term that writes the cells of its running window to a private file"))))
    (when how
      (format nil "For the hyperlink checks ttest asked the terminal for a text copy of its own screen (~A). The copy carries the link stored on each cell. Before every read ttest wrote a fresh marker with its own link in the bottom-right corner, waited for the terminal to answer a query sent after it, and used the copy only if that marker and its link came back in place, so an old copy or another window's copy could not be used. The copy holds printable ASCII and links only; it does not show how a link looks on screen."
              how))))

(defun native-sgr-route-sentence (sgr)
  (cond ((and (calibrated-p sgr) (eq :vt100 (getf (rest sgr) :terminal)))
         "The base VT100 stores one highlighting bit per cell. The reader checked the video-line characters against the calibrated dot patterns with the cursor in two places. In this setup the bit reverses all ten active scans. There are no separate bold, underline or blink bits.")
        ((and (calibrated-p sgr) (eq (getf (rest sgr) :terminal) :rio))
         "Rio supplied the letters through screen selection. On two matching frames each letter must match exactly one of eight controls for bold, underline and reverse. If the commands can set blink, this comparison can show a mismatch but cannot establish a pass.")
        ((and (calibrated-p sgr) (member (getf (rest sgr) :terminal) '(:st :foot)))
         (format nil "~A For each printed letter, the reader requires an exact match in both blink phases against all 16 combinations of bold, underline, reverse and blink. The original picture, text and cursor must return."
                 (if (eq :foot (getf (rest sgr) :terminal))
                     "Foot supplied the characters through pipe-visible. A temporary grey background makes dimming visible on reversed cells."
                     "st supplied the characters through a screen print with fresh markers.")))
        ((calibrated-p sgr)
         (let ((attrs (getf (rest sgr) :attributes)))
           (format nil "~A After a cursor query, ttest checked a fresh marker, the screen edges, a one-cell attribute change and the cleared screen. This reader covers printable ASCII, ~:[bold, underline, blink and reverse~;bold, underline, blink, reverse and invisible~]. It cannot verify colours or protected cells."
                   (case (getf (rest sgr) :terminal)
                     (:common-term "Common-Term’s private reader copied the characters and stored attribute flags of all 1,920 visible cells after the engine finished processing the input.")
                     (:urxvt "A read-only Perl extension used rxvt-unicode’s ROW_t and ROW_r methods to copy the characters and stored styles of all 1,920 visible cells in one snapshot.")
                     (otherwise "The terminal’s get-text command supplied a formatted copy of the 24 visible rows over a private socket."))
                   (member :invisible attrs))))
        ((and (consp sgr) (eq (first sgr) :uncalibrated))
         "The screen reader did not reproduce the calibration cells on this instance, so ttest could not check the stored attributes.")))

(defun route-sentences (score)
  (let* ((probe (getf score :probe))
         (max-level (getf probe :max-level)))
    (remove nil
            (append
             (list (and (getf probe :geometry)
                        (eq (getf score :backend) :tty)
                        "The terminal answers cursor position reports (CPR), so cursor checks were read back directly.")
                   (and (eq (getf score :backend) :ghostty-vt)
                        "ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.")
                   (and (eq (getf score :backend) :common-term-engine)
                        "ttest reads the screen contents from common-term's engine over a byte and grid protocol, so screen-content checks need no report from the terminal; keys, mouse, paste, focus, resizing and pixels are not delivered to the engine, so checks that need them are unobservable."))
             (loop for (key mnemonic checks level) in *report-routes*
                   collect (report-route-sentence mnemonic checks (getf probe key) max-level level))
             (list (unless (engine-screen-readback-p score)
                     (if (and (member (getf probe :native-text) '(:contour :ghostty :xterm))
                              (calibrated-p (getf probe :decrqcra)))
                         "The terminal answers DECRQCRA checksums. Character set checks use a text copy because the stored code alone cannot identify the displayed character."
                         (checksum-route-sentence (getf probe :decrqcra) max-level
                                                  (and (eq :tty (getf score :backend))
                                                       (alternate-screen-readback-p probe)))))
                   (case (and (eq (getf probe :native-text) :xterm) (getf probe :print-encoding))
                     (:8-bit
                      "On eight-bit xterm, ttest checks each character in the screen print against two stable pictures. The print marks line-drawing characters with shift bytes. Their strokes must match xterm’s built-in shapes. The runner checks ordinary characters against a fresh ASCII chart and the pound sign against the reviewed bitmap.")
                     (:utf-8
                      "For these xterm character checks, ttest reads the visible rows from a private screen print. It verifies literal UTF-8 line-drawing characters and a pound sign against plain ASCII, then checks a cleared screen.")
                     (otherwise
                      (if (eq :xterm-412 (getf probe :print-protection))
                          "For plain text protection checks, ttest prints the same letters before, during and after changing their protection flags. On xterm 412 an extra reset before an otherwise plain letter identifies its stored flag. The text remaining after an erase is checked separately."
                          (print-route-sentence (getf probe :print)
                                                (and (member (getf probe :native-text) '(:st :urxvt))
                                                     (equal (getf probe :text-graphics) *print-text-graphics*))))))
                   (pane-route-sentence (getf probe :pane))
                   (native-dump-route-sentence (getf probe :native-dump))
                   (native-sgr-route-sentence (getf probe :native-sgr))
                   (when (member (getf probe :kitty-erase-rows) '((3) (3 4)) :test #'equal)
                     "Kitty omits erased spaces at the end of a row. After checking plain and styled spaces in this window, the reader put a marker to the right and compared the two copies. Only spaces actually returned in the marked copy count.")
                   (when (getf probe :exit-grid)
                     "Alacritty saved its grid on exit. After the reset check, ttest repeated the commands in the same window and verified the recorded bytes, cursor replies and fresh control cells against the export.")
                   (when (eq :acute (getf probe :text-accent))
                     "For the overwrite check, the screen copy must distinguish accented and plain letters beside a fresh marker. The original cell must stay identical before, during and after this check.")
                   (when (selection-text-adapter-p (getf probe :native-text))
                     "For plain text checks, ttest selects the 24 visible rows as a rectangle on the private X11 display. It checks a fresh marker, the rightmost column and the cleared screen before each test. Each read requires a new selection and verified release. This reader cannot verify cell attributes.")
                   (when (member (getf probe :native-text) '(:kitty :wezterm))
                     "For text checks, ttest uses the terminal’s own get-text command on a private socket. It checks a fresh marker and the cleared screen before each test. The reader covers 24 rows and cannot verify cell attributes.")
                   (when (eq :ascii (getf probe :printer-grid))
                     "To check the screen independently while testing the printer, ttest records each printable ASCII character on that terminal. Every cell must match its reference in two stable pictures. The separate printer sink records the printed bytes.")
                   (when (member (getf probe :line-width) '(:xterm-412 :contour))
                     "Three pictures show the cursor on row 5 filling one cell, then two cells on the wide line, then one cell at column 80 after erasure. The original cursor report is checked separately.")
                   (cond ((equal '(5 4 5) (getf probe :level-control))
                          "Before this test, the terminal correctly reported levels 5, 4 and 5 in sequence. Its separate test at level 3 received no answer.")
                         ((equal '(2 1 2) (getf probe :level-control))
                          "Before this test, xterm reported level 2, stopped reporting at level 1 and reported level 2 again. A separate device attributes reply confirmed each request reached the terminal."))
                   (case (getf probe :print-spaces)
                     ((:ed :el)
                      "On xterm 412 a fresh marker to the right of the erased cells keeps them in the screen print. The reader checks plain and styled spaces separately and verifies that every previously printed cell stayed the same.")
                     (:written
                      "On xterm 412 the printed sentence extends past the space under test. The reader checks that this terminal prints plain and styled spaces distinctly."))
                   (when (eq :cursor (getf probe :vt52-addressing))
                     "Three VT52 cursor jumps establish that the terminal can address rows and columns before checking its response to an invalid address or the return to ANSI mode.")
                   (when (getf probe :rendition-reset)
                     "The style check sends no protection or erase commands. It requires a plain R in the first column of row 3, including a check that all stored styles are clear.")
                   (when (getf probe :origin-reports)
                     "The terminal reported both origin mode and the scrolling margins in a six-row region and on the full screen. This verifies the state independently of a cursor jump past the margin.")
                   (when (getf probe :reset-margins)
                     (if (eq :decrqm (getf probe :reset-origin))
                         "Mode reports and jumps to both ends of the region check the scrolling margins and origin mode outside the reset timing window."
                         "The runner checks both ends of the scrolling region and tests the saved origin mode outside the reset timing window."))
                   (case (getf probe :scroll-region)
                     (:invalid "The cursor moved when the invalid region was requested. The runner checked its position before issuing any cursor-down command.")
                     (:full "The runner repeated the same movements without the margin reset and verified that the usable region expanded from six rows to the full screen."))
                   (when (getf probe :reset-motion)
                     "The VT100 reported its position immediately before and after the soft reset request. An unchanged position cannot earn a pass if the reset itself failed its prerequisite.")
                   (case (getf probe :column-request)
                     (:homed "A separate request for 132 columns moved the cursor from row 9, column 13 to the top left. The display stayed 80 columns wide.")
                     (:reported "The terminal reported column mode off, on and off again. The display stayed 80 columns wide."))
                   (when (getf probe :column-margins)
                     "Before the test, cursor jumps in origin mode confirmed a six-row region. After the column request, the same jumps reached both ends of the full screen.")
                   (when (getf probe :tty-columns)
                     "The cursor report and the tty gave the same column count in the test window.")
                   (when (eq :screen (getf probe :cursor-placement))
                     "Markers in the test window verified the requested cursor movements. The runner cleared the screen before running the test.")
                   (when (eq :wezterm-edge (getf probe :cursor-placement))
                     "The runner checked the active pane’s cursor and text against the screen. Only a direct jump to column 80 made the last cell match the reference Y on row 8.")
                   (when (eq :screen (getf probe :pending-wrap))
                     "A control in the same window checks that wrapping waits for the next letter. The cursor must stay on X at the right edge until Y appears on the next row. The test then runs with its original cursor and text checks.")
                   (case (getf probe :absolute-cursor)
                     (:graphics
                      "When a graphics query goes unanswered but the screen changes, ttest checks whether the terminal printed the commands. It matches the query ID and placement command against characters measured in the same window.")
                     (:deletion
                      "After deletion, rxvt-unicode’s print command can omit characters still on screen. Two matching pictures must identify every cell and the cursor using character samples from the same window.")
                     (:tabs
                      "For tab checks, ttest finds physical columns in two matching images. It checks each copied character in its own cell and requires every tab to span only blank cells.")
                     (:vt100
                      "On the flat VT100 display, ttest finds the blinking cursor by comparing images. Only one cell may change. It must alternate between a space or the letter A and the reverse image of that same character. Two matching frames must show the cursor off, and the screen must still match after the check.")
                     (:steady
                      "With origin mode set, ttest locates the cursor on the screen. It first measures how the cursor looks on a blank cell and on A. Two matching frames must show a single cursor, with every other cell matching a plain character from the same terminal. A separate reader checks any requested text.")
                     (:kitty
                      "With origin mode set, ttest checks the absolute position included in kitty’s screen copy. It can then compare a separate cursor report with the position relative to the margins.")
                     (:wezterm
                      "With origin mode set, ttest checks the absolute cursor coordinates in WezTerm’s pane list. It requires the same position on the same terminal before and after the screen copy. The cursor report is a separate check."))
                   (when (eq (getf probe :native-text) :foot)
                     "For text checks, Foot sends the visible screen through pipe-visible to a private file. Before each test ttest checks a fresh marker, the right edge and the cleared screen. This reader covers 24 rows and cannot verify cell attributes.")
                   (when (eq (getf probe :native-text) :common-term)
                     "For plain text checks, an observer in the packaged common-term copies 24 rows from its running window after a cursor query. Each copy answers a fresh request in a private directory. Before each test ttest checks a marker, the right edge and the cleared screen. This reader cannot verify cell attributes.")
                   (when (eq (getf probe :native-text) :tmux)
                     "For character set checks, ttest reads two matching copies of the tmux pane. For each cell marked as using the alternate character set, the host window must also show an exact pixel match to an independently drawn literal character.")
                   (when (and (member (getf probe :native-text) '(:alacritty :rio :kitty :wezterm :foot :common-term :tmux :contour :ghostty))
                              (equal (getf probe :text-graphics) *native-text-graphics*))
                     "The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.")
                   (when (and (eq (getf probe :native-text) :vt100)
                              (equal (getf probe :text-graphics) *native-text-graphics*))
                     "For line-drawing demos on the flat VT100 simulator, ttest matches exact cell bitmaps against a live ASCII reference and the reviewed DEC dot chart. It checks both cursor blink phases and decodes the screen with the cursor off. An unknown or ambiguous bitmap leaves the screen check unmeasured.")
                   (when (eq (getf probe :native-text) :vt100)
                     "For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.")
                   (glyph-route-sentence score)
                   (and max-level
                        (format nil "This run was limited to what a genuine DEC Level ~D terminal can answer (--max-level ~D), whatever this terminal answers beyond that."
                                max-level max-level)))))))

(defparameter *checksum-limits*
  "Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.")

(defun route-blocks (score)
  (let* ((probe (getf score :probe))
         (sentences (route-sentences score)))
    (append
     (when sentences
       (list (list :paragraph (inlines (list :strong "How ttest looked at the terminal")))
             (list :list (mapcar #'inlines sentences))))
     (when (and (not (engine-screen-readback-p score))
                (calibrated-p (getf probe :decrqcra))
                (level-allows-p (getf probe :max-level) 4))
       (list (list :paragraph (inlines (list :sub *checksum-limits*))))))))

(defun probe-value-text (value)
  (cond ((keywordp value) (format nil ":~(~A~)" (symbol-name value)))
        ((stringp value) (let ((*print-pretty* nil)) (prin1-to-string value)))
        ((null value) "nil")
        ((eq value t) "t")
        ((consp value) (format nil "(~{~A~^ ~})" (mapcar #'probe-value-text value)))
        (t (let ((*print-pretty* nil)) (string-downcase (prin1-to-string value))))))

(defun probe-route-value (value)
  (inlines (list :code (probe-value-text value))))

(defun engine-probe-rows (engine)
  (flet ((row (label value) (list (inlines label) (inlines (list :code value)))))
    (when engine
      (list* (row "engine source" (string-downcase (getf engine :source)))
             (row "engine version" (getf engine :engine-version))
             (if (eq :pinned (getf engine :source))
                 (list (row "common-term pin" (getf engine :rev))
                       (row "pin narHash" (getf engine :nar-hash))
                       (row "package version" (getf engine :flake-version))
                       (row "engine package" (getf engine :package)))
                 (list (row "checkout" (getf engine :path))
                       (row "checkout revision" (or (getf engine :git-rev) "unknown"))
                       (row "uncommitted changes" (if (getf engine :git-dirty) "yes" "no"))
                       (row "runtime package" (getf engine :runtime-package))
                       (row "runtime pin" (getf engine :runtime-rev))))))))

(defun engine-disclosure-blocks (score)
  (let ((engine (getf score :engine)))
    (when (eq :common-term-engine (getf score :backend))
      (list (list :paragraph
                  (inlines (list :strong "Engine only, not the common-term terminal.")
                           " " (or (getf engine :disclosure) *common-term-engine-disclosure*)
                           " " *common-term-maintainer-disclosure*))))))

(defun probe-rows (probe &key level-label)
  (flet ((row (label value) (list (inlines label) value))
         (code (text) (inlines (list :code text))))
    (append
     (list (row "device attributes (DA1)" (code (getf probe :da1)))
           (row "secondary device attributes (DA2)" (code (getf probe :da2)))
           (row "version (XTVERSION)" (code (getf probe :xtversion)))
           (row "screen size"
                (verbatim "~:[unknown~;~:*~{~D rows × ~D columns~}~@[, ~A~]~]"
                          (getf probe :geometry)
                          (geometry-source-text (getf probe :geometry-source)))))
     (and (wire-level probe)
          (list (row (or level-label "DEC level claimed on the wire") (verbatim "Level ~D" (wire-level probe)))))
     (loop for (key value) on (probe-route-plist probe) by #'cddr
           collect (row (cdr (assoc key *probe-route-labels*)) (probe-route-value value))))))

(defun capture-probe-rows (info)
  (append (engine-probe-rows (getf info :engine))
          (probe-rows (getf info :probe)
                      :level-label (when (equal "common-term" (getf info :subject))
                                     "DEC level inferred from DA1 (not a declared claim)"))))

(defun probe-table (score)
  (list :table nil (capture-probe-rows score)))

(defun composite-run-about-items (info directory count)
  (let* ((probe (getf info :probe))
         (max-level (getf probe :max-level)))
    (append
     (list (inlines "Run " (list :code (getf info :run-id))
                    (format nil ": ~A · ~:[no level limit~;~:*level limit ~D~] · ~D behaviour~:P"
                            (run-kind-text info directory) max-level count)))
     (loop for (label value) in (capture-probe-rows info)
           collect (inlines label ": " value))
     (mapcar #'inlines (route-sentences info))
     (when (and (not (engine-screen-readback-p info))
                (calibrated-p (getf probe :decrqcra))
                (level-allows-p max-level 4))
       (list (inlines *checksum-limits*))))))

(defun composite-runs-blocks (score)
  (let ((sources (getf score :sources))
        (behaviours (getf score :behaviours)))
    (flet ((supplied (source)
             (remove-if-not (lambda (entry) (member source (selected-behaviour-sources (getf entry :source)))) behaviours)))
      (list (list :heading 3 (inlines "Where these results come from"))
            (list :paragraph
                  (inlines "Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below."))
            (list :about (inlines "About these captures")
                  (loop for source in sources
                        for entries = (supplied source)
                        append (composite-run-about-items (list* :behaviours entries (run-capture-info (getf source :run)))
                                                          (getf source :directory) (length entries))))))))

(defun prerequisite-blocks (blocked &optional (label "Prerequisite-blocked"))
  (cons (list :paragraph (inlines (format nil "~A: ~D. These cases did not execute; they are neither passes nor measured terminal failures." label (length blocked))))
        (when blocked
          (list (list :table (mapcar #'inlines '("Case not executed" "Blocked by"))
                      (loop for (id . causes) in blocked
                            collect (list (inlines (list :code id))
                                          (join-inlines (loop for cause in causes collect (inlines (list :code cause))) ", "))))))))

(defun comparison-blocks (score heading)
  (let ((mismatches (getf score :known-mismatches :absent)) (blocked (getf score :prerequisite-blocked)))
    (unless (eq mismatches :absent)
      (list* (list :heading 3 (inlines heading))
            (list :paragraph (inlines "The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour."))
            (if mismatches
                (list :table (mapcar #'inlines '("test" "expected" "got"))
                      (loop for (test-id expected actual) in mismatches
                            collect (list (inlines (list :code test-id))
                                          (verbatim "~(~A~)" expected)
                                          (verbatim "~(~A~)" actual))))
                (list :paragraph (inlines "No mismatches.")))
            (prerequisite-blocks blocked)))))

(defun ratchet-blocks (score)
  (append (comparison-blocks score "Known-gap ratchet")
          (comparison-blocks (getf score :repeat-comparison) "Cold repeat known-gap ratchet")))

(defun numbers-blocks (score &optional (directory ""))
  (append
   (list (list :heading 2 (inlines "The numbers")))
   (mapcar (lambda (explanation) (list :paragraph (inlines explanation))) *measure-explanations*)
   (when (getf score :cross-check-only)
     (list (list :paragraph (inlines "The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here."))))
   (when (getf score :levels)
     (list (list :paragraph (level-explanation (getf score :wire-level)
                                               (< 1 (length (remove-duplicates
                                                             (loop for source in (getf score :sources)
                                                                   collect (wire-level (run-probe (getf source :run)))))))))))
   (when (some (lambda (entry) (getf entry :scaled-class)) (getf score :behaviours))
     (list (list :paragraph (inlines *scaled-class-explanation*))))
   (loop for (key label statuses) in *score-sets*
         for level-rows = (getf (getf score :levels) key)
         append (list* (list :heading 3 (verbatim "~@(~A~) set" label))
                       (list :paragraph (verbatim "Statuses counted: ~{~(~A~)~^, ~}." statuses))
                       (score-table (getf score key))
                       (when level-rows
                         (list (list :paragraph (inlines (list :strong (format nil "~@(~A~) set by DEC level" label))))
                               (score-table level-rows)))))
   (if (getf score :sources)
       (composite-runs-blocks score)
       (append (list (list :heading 3 (inlines "Probe"))
                     (probe-table score)
                     (capture-about-block score directory))
               (route-blocks score)))
   (ratchet-blocks score)))

(defun scorecard-title (score)
  (format nil "How ~A did against ~A"
          (or (getf score :subject-title) (getf score :subject))
          (or (getf score :standard-name) (getf score :standard))))

(defun scorecard-document (score &key card-directory (directory ""))
  (let ((behaviours (getf score :behaviours))
        (subject (getf score :subject)))
    (make-document
     :title (scorecard-title score)
     :blocks
     (append
      (list (list :heading 1 (inlines (scorecard-title score))))
      (engine-disclosure-blocks score)
      (when (getf score :subject-explain)
        (list (list :paragraph (inlines (getf score :subject-explain)))))
      (list (list :paragraph (inlines (card-count-sentences behaviours (getf score :sources)))))
      (when behaviours
        (list (list :paragraph (inlines (list :sub (verification-breakdown-sentence behaviours))))))
      (list (list :paragraph
                  (inlines (list* :sub (inlines "ttest scorecard · terminal " (list :code subject)
                                                (and (getf score :version) (inlines " " (getf score :version)))
                                                " · standard " (list :code (getf score :standard)))))))
      (when (getf score :claim-role)
        (list (list :paragraph
                    (inlines (cond ((getf score :transport-validation) (format nil "Scope: ~A" *transport-validation-scope*))
                                   ((getf score :firmware-evidence)
                                    (format nil "Scope: ~A" (firmware-evidence-scope (getf score :firmware-evidence))))
                                   ((eq :declared (getf score :claim-role)) "Scope: declared claim.")
                                   (t "Scope: cross-check only; this terminal does not declare this claim."))))))
      (getf score :coverage-blocks)
      (summary-blocks behaviours)
      (unicode-width-summary-blocks behaviours)
      (loop for entry in behaviours
            for source = (getf entry :source)
            append (behaviour-section-blocks score entry
                                             (if source (uiop:pathname-directory-pathname (getf source :path)) card-directory)
                                             (if source (getf source :directory) directory)))
      (numbers-blocks score directory)))))

(defun print-markdown-scorecard (score stream &key card-directory)
  (let ((location (card-location card-directory)))
    (write-string (render-markdown (scorecard-document score :card-directory card-directory
                                                             :directory (format nil "~{~A/~}" location))
                                   location)
                  stream))
  score)

(defun unicode-width-summary-blocks (behaviours)
  (let ((results (loop for behaviour in behaviours append (getf behaviour :results))))
    (when (some (lambda (result)
                  (or (eq :width (first (result-expected result)))
                      (uiop:string-prefix-p "wcwidth-spec/" (result-test-id result))
                      (uiop:string-prefix-p "terminal-unicode-core/" (result-test-id result)))) results)
      (let ((summary (unicode-width-summary results)))
        (when (plusp (getf summary :selected))
          (list (list :heading 2 (inlines "Bounded Unicode width samples"))
                (list :paragraph
                      (inlines (format nil "Compared against Unicode ~A; terminal Unicode version unknown. ~D selected standard/sample pairs, ~D eligible manifest samples, ~D oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately."
                                       (getf summary :unicode) (getf summary :selected)
                                       (getf summary :eligible) (getf summary :oracle-only))))
                (list :table (mapcar #'inlines '("standard" "category" "sample agreement" "observed"))
                      (loop for category in (getf summary :categories)
                            collect (list (inlines (getf category :standard))
                                          (inlines (getf category :category))
                                          (inlines (format nil "~D/~D" (getf category :agreement) (getf category :observed)))
                                          (inlines (format nil "~D/~D" (getf category :observed) (getf category :selected))))))))))))
