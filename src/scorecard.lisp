(in-package #:ttest)

(defparameter *n-min* 10)

(defparameter *score-sets*
  '((:headline "headline" (:verified))
    (:provisional "provisional" (:verified :verified-provisional :draft))))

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
  (let ((recorded (remove-duplicates (loop for result in results append (note-assumptions (result-note result)))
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

(defun scored-behaviours (run catalog &optional deltas)
  (let* ((overridden (overriding-standards catalog (run-standard-id run)))
         (outcomes (behaviour-outcomes run))
         (entries
           (loop for (id . outcome) in outcomes
                 for behaviour = (gethash id (catalog-behaviours catalog))
                 for overridden-in = (cdr (assoc id overridden :test #'string=))
                 for (status recorded) = (when behaviour (multiple-value-list (effective-status catalog behaviour overridden-in)))
                 collect (list* :id id
                                :home (and behaviour (behaviour-home behaviour))
                                :level (scoring-level behaviour id deltas)
                                :overridden-in overridden-in
                                :row (or overridden-in (and behaviour (behaviour-home behaviour)))
                                :status (or status :unknown) :recorded-status recorded
                                :required (if behaviour (behaviour-required behaviour) t)
                                :outcome outcome
                                :visual (combined-visual-outcome
                                         (loop for result in (behaviour-results run id)
                                               append (result-visual result)))
                                :results (behaviour-results run id)
                                :unmet-assumptions (recorded-unmet-assumptions catalog behaviour (behaviour-results run id)
                                                                      outcomes overridden)
                                (plain-fields behaviour (find-override catalog id overridden-in))))))
    (stable-sort entries #'reading-order<
                 :key (lambda (entry) (catalog-reading-rank catalog (getf entry :id))))))

(defun subject-plain-fields (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (list :subject-title (or (and subject (subject-plain-title subject)) subject-id)
          :subject-explain (and subject (subject-explain subject)))))

(defun set-rows (standard-id order behaviours statuses &key hide-own-ratios)
  (let ((members (remove-if-not (lambda (entry) (member (getf entry :status) statuses))
                                behaviours)))
    (flet ((entries (selected)
             (mapcar (lambda (entry) (list (getf entry :outcome) (getf entry :required)))
                     selected)))
      (cons (score-row standard-id (entries members))
            (loop for home in order
                  for own = (remove home members :key (lambda (entry) (getf entry :row))
                                                 :test-not #'equal)
                  when (or own (string= home standard-id))
                    collect (append (score-row (format nil "~A (own)" home) (entries own))
                                    (when hide-own-ratios (list :hide-ratios t))))))))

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

(defun run-claim-role (run catalog)
  (when (run-e2e run)
    (let ((subject (gethash (run-subject run) (catalog-subjects catalog))))
      (if (and subject
               (some (lambda (claim) (member (run-standard-id run) (linearize catalog claim) :test #'equal))
                     (subject-declared-claims subject)))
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

(defun score-run (run catalog)
  (check-run-backend run catalog)
  (let* ((standard-id (run-standard-id run))
         (standard (find-standard catalog standard-id))
         (order (linearize catalog standard-id))
         (spine (typep (standard-level standard) '(integer 1 5)))
         (behaviours (scored-behaviours run catalog (and spine (delta-levels catalog))))
         (top (spine-level-top standard behaviours))
         (wire (wire-level (run-probe run)))
         (role (run-claim-role run catalog))
         (cross-check-only (and (equal "common-term" (run-subject run)) (eq :cross-check role))))
    (append (run-capture-info run)
            (subject-plain-fields catalog (run-subject run))
            (list :standard standard-id
                  :claim-role role
                  :cross-check-only cross-check-only
                  :standard-name (standard-name standard))
            (loop for (key nil statuses) in *score-sets*
                  append (list key (set-rows standard-id order behaviours statuses :hide-own-ratios cross-check-only)))
            (list :wire-level wire
                  :levels (and top
                               (loop for (key nil statuses) in *score-sets*
                                     append (list key (level-rows behaviours statuses top wire))))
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
            (getf entry :overridden-in)))
  (print-ratchet-comparison score stream "known-gap ratchet")
  (print-ratchet-comparison (getf score :repeat-comparison) stream "cold repeat known-gap ratchet")
  score)


(defparameter *measure-explanations*
  '(((:strong "Det-score") " is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.")
    ((:strong "Coverage") " is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.")
    ("The " (:strong "headline set") " counts only behaviours whose sources have been checked and verified; the " (:strong "provisional set") " also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.")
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

(defun route-diagnostic-p (part)
  (or (search "no route" part) (search "(:route " part)))

(defun unobservable-reason (note)
  (let ((note (or note "")))
    (cond ((route-diagnostic-p note)
           (if (or (search ":grid" note) (search ":checksum" note))
               "the test could not read the screen to check this"
               "the terminal could not report the setting this test checks"))
          ((or (search "not answered" note) (search "no CPR reply" note) (search "CPR missing" note))
           "the terminal did not answer a question the test needed to check this")
          ((search "capability" note)
           "the test could not send this terminal the input this check needs")
          ((search "unavailable" note)
           "the test could not observe what this check needs")
          (t "this could not be checked"))))

(defparameter *visual-plain-text*
  '((:visual-match . "The picture looks the same as the approved picture for this terminal.")
    (:visual-mismatch . "The picture looks different from the approved picture for this terminal.")
    (:visual-unconfirmed . "The picture has not been compared with an approved picture for this terminal.")))

(defun result-problem-inlines (result)
  (case (result-outcome result)
    ((:visual-match :visual-mismatch :visual-unconfirmed)
     (inlines (cdr (assoc (result-outcome result) *visual-plain-text*))))
    (:needs-interaction (inlines "the check needs a person to work the terminal"))
    (:fail (failure-inlines (result-expected result) (result-observed result)))
    (:unsupported (inlines "the terminal did not answer at all, so it does not support this"))
    (:unobservable (inlines (unobservable-reason (result-note result))))
    (:error (inlines "the test could not run"))
    (:deviant (inlines "the terminal deviates in a documented way"))
    (:refused-by-policy (inlines "the terminal refused this by policy"))
    (t (inlines (list :verbatim (format nil "~(~A~)" (result-outcome result)))))))

(defun note-about-items (entry)
  (loop for result in (getf entry :results)
        for note = (note-without-assumption (result-note result))
        when note
          collect (inlines "Note from test " (list :code (result-test-id result)) ": " note)))

(defparameter *fully-described-checks* '(:grid :cursor :reply :no-reply :width))

(defun exact-check-about-items (entry)
  (loop for result in (getf entry :results)
        for expected = (result-expected result)
        for observed = (result-observed result)
        when (and (consp expected) (eq :fail (result-outcome result))
                  (not (member (first expected) *fully-described-checks*)))
          collect (inlines "Exact check for test " (list :code (result-test-id result))
                           ": expected " (list :code (prin1-to-string expected))
                           "; " (if (eq :input (first expected))
                                    (observation-inlines observed)
                                    (inlines "observed " (list :code (prin1-to-string observed)))))))

(defun test-slug-text (test-id)
  (let ((hash (position #\# test-id)))
    (if hash (subseq test-id (1+ hash)) test-id)))

(defparameter *evidence-kind-order* '(:gif :png :svg :mp4 :txt))

(defun evidence-kind-rank (pair)
  (or (position (getf (cdr pair) :kind) *evidence-kind-order*) (length *evidence-kind-order*)))

(defun evidence-items (results)
  (loop for result in results
        append (stable-sort (loop for item in (result-evidence result)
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

(defun evidence-blocks (results alt card-directory directory &optional (caption *drawn-evidence-caption*))
  (let ((items (evidence-items results)))
    (append
     (loop for result in results
           for note = (result-note result)
           when (and note (search "Animation unobservable" note))
             collect (list :paragraph (inlines (public-note note))))
     (unless items
       (list (list :paragraph (inlines (list :em "No screenshot was captured for this behaviour in this run.")))))
     (loop for (result . item) in items
           for kind = (getf item :kind)
           for target = (evidence-target directory item)
           for slug = (test-slug-text (result-test-id result))
           collect (case kind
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
                                             (format nil "Evidence ~(~A~) (test ~A)" kind slug))))))))))

(defun entry-outcome-inlines (entry &optional (node :outcome))
  (let ((outcome (getf entry :outcome)))
    (inlines (list node outcome)
             (when (and (eq :pass outcome) (eq :visual-unconfirmed (getf entry :visual))
                        (some (lambda (result)
                                (some (lambda (item) (getf item :animation)) (result-evidence result)))
                              (getf entry :results)))
               " (animation not verified)"))))

(defun entry-title (entry)
  (or (getf entry :plain-title) (getf entry :id)))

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

(defun blocked-result-p (result)
  (assumption-note-p (result-note result)))

(defun wrong-results (entry)
  (remove-if-not (lambda (result) (member (result-outcome result) *wrong-outcomes*)) (getf entry :results)))

(defun unscored-results (entry)
  (remove-if (lambda (result)
               (member (result-outcome result) (list* :pass :not-applicable *wrong-outcomes*)))
             (getf entry :results)))

(defun own-problem-line-results (entry)
  (append (wrong-results entry) (remove-if #'blocked-result-p (unscored-results entry))))

(defun unscored-blocks (entry unscored)
  (let* ((blocked (remove-if-not #'blocked-result-p unscored))
         (lines (loop for result in unscored
                      for remainder = (if (member result blocked)
                                          (note-without-assumption (result-note result))
                                          :whole)
                      when (eq remainder :whole)
                        collect (list result (result-problem-inlines result))
                      else when remainder
                             collect (list result (inlines (unobservable-reason remainder))))))
    (append
     (list (list :paragraph (inlines (list :strong "Why this could not be scored"))))
     (when (and blocked (getf entry :unmet-assumptions))
       (list (list :paragraph (assumption-sentence (getf entry :unmet-assumptions)))))
     (when (some #'result-evidence unscored)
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
             (test-lines-block (mapcar (lambda (result) (list result (result-problem-inlines result)))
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
  (if environment
      (format nil "Capture: ~A; ~A; renderer ~A; grid ~{~A~^ × ~}; crop ~{~A~^ ~}; environment ~A."
              (getf environment :terminal)
              (if (eq :common-term (getf environment :terminal))
                  (format nil "~{~A~^ × ~} pixel bitmap cells" (getf environment :cell-size))
                  (format nil "~A pt" (getf environment :font-size)))
              (public-renderer-name (getf environment :renderer)) (getf environment :geometry)
              (getf environment :crop) (environment-fingerprint environment))
      "Legacy capture: rendering environment unpinned."))

(defun run-kind-text (info directory)
  (let ((paired (getf (getf info :e2e) :paired-run)))
    (cond (paired (format nil "cold repeat of run ~A" paired))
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
     (evidence-blocks results (format nil "~A on ~A" (entry-title entry) subject-title)
                      card-directory directory (drawn-evidence-caption info))
     (problem-blocks entry)
     (visual-regression-blocks entry)
     (when (and (eq :pass (getf entry :outcome)) (getf entry :visual))
       (list (list :paragraph (inlines "This pass checks what the terminal stored and reported, not how the screen looks."))))
     (when (some (lambda (result) (some (lambda (item) (getf item :nondeterministic))
                                       (result-evidence result))) results)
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
                                                                           (list :marker (result-outcome result))))
                                                                results)
                                                        ", ")))))
           (capture-about-block info directory
                                (append (note-about-items entry) (exact-check-about-items entry)
                                        (visual-about-items entry)))))))

(defun outcome-count-sentence (behaviours &optional composite)
  (let ((counts (loop for outcome in (append *tallied-outcomes* '(:not-applicable))
                      for count = (count outcome behaviours :key (lambda (entry) (getf entry :outcome)))
                      when (plusp count)
                        collect (format nil "~D ~(~A~)" count outcome))))
    (format nil "~:[This run recorded~;The newest results recorded~] outcomes for ~D behaviour~:P~:[.~;: ~:*~{~A~^, ~}.~]"
            composite (length behaviours) counts)))

(defun summary-blocks (behaviours)
  (list (list :heading 2 (inlines "Summary"))
        (list :table (list (inlines "outcome") (inlines "behaviour") (inlines "what it means"))
              (loop for entry in behaviours
                    collect (list (entry-outcome-inlines entry)
                                  (inlines (list :link (format nil "#~A" (behaviour-anchor (getf entry :id)))
                                                 (entry-title entry)))
                                  (inlines (first-sentence (or (getf entry :explain) ""))))))))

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

(defparameter *route-probe-keys* '(:decrqm :decrqss :decrqpsr :decrqcra :policy :max-level))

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

(defun checksum-route-sentence (decrqcra max-level)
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
         "The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.")))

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
             (list (checksum-route-sentence (getf probe :decrqcra) max-level)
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
     (when (and (calibrated-p (getf probe :decrqcra))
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

(defparameter *probe-route-labels*
  '((:decrqm . "mode report (DECRQM)")
    (:decrqss . "setting report (DECRQSS)")
    (:decrqpsr . "cursor and tab-stop report (DECRQPSR)")
    (:decrqcra . "screen checksum (DECRQCRA)")
    (:policy . "xterm policy (OSC 60/61)")
    (:max-level . "level limit (--max-level)")))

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
     (when (and (calibrated-p (getf probe :decrqcra))
                (level-allows-p max-level 4))
       (list (inlines *checksum-limits*))))))

(defun composite-runs-blocks (score)
  (let ((sources (getf score :sources))
        (behaviours (getf score :behaviours)))
    (flet ((supplied (source) (count source behaviours :key (lambda (entry) (getf entry :source)))))
      (list (list :heading 3 (inlines "Where these results come from"))
            (list :paragraph
                  (inlines "This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture."))
            (list :about (inlines "About these captures")
                  (loop for source in sources
                        append (composite-run-about-items (run-capture-info (getf source :run))
                                                          (getf source :directory) (supplied source))))))))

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
      (list (list :paragraph (inlines (outcome-count-sentence behaviours (getf score :sources))))
            (list :paragraph
                  (inlines (list* :sub (inlines "ttest scorecard · terminal " (list :code subject)
                                                (and (getf score :version) (inlines " " (getf score :version)))
                                                " · standard " (list :code (getf score :standard)))))))
      (when (getf score :claim-role)
        (list (list :paragraph
                    (inlines (if (eq :declared (getf score :claim-role))
                                 "Scope: declared claim."
                                 "Scope: cross-check only; this terminal does not declare this claim.")))))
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
