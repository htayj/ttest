(in-package #:ttest)

;; A case survey is independent of a score, reference vote or regression
;; baseline. Index only observations, never construct runs for other targets.
(defstruct matrix-index
  catalog root describe-result
  (targets (make-id-table))
  (configs (make-id-table))
  (definitions (make-id-table))
  (groups (make-id-table))
  (legacy (make-id-table)))

(defstruct matrix-target
  subject standard version config scopes
  (definitions (make-id-table))
  (groups (make-id-table)) (pins (make-id-table)))

(defstruct matrix-observation
  standard run path kind state outcome reason required-row paired-row paired-appearance mode-exclusion skipped-report detail
  prerequisite-skip limit)

;; The report can display the exact observations behind a count without
;; holding on to a run, its transcript or its terminal configuration.
(defstruct (matrix-test (:constructor matrix-test (id group entry state reason observation)))
  id group entry state reason observation)

(defun matrix-target-for (index subject-id standard-id)
  (let* ((key (list subject-id standard-id))
         (catalog (matrix-index-catalog index))
         (subject (gethash subject-id (catalog-subjects catalog))))
    (when (and subject (member standard-id (matrix-targets subject) :test #'equal)
               (gethash standard-id (catalog-standards catalog)))
      (or (gethash key (matrix-index-targets index))
          (let* ((config (or (gethash subject-id (matrix-index-configs index))
                             (setf (gethash subject-id (matrix-index-configs index))
                                   (cons (resolve-subject-version catalog subject)
                                         (subject-config-pin catalog subject)))))
                 (scopes (bound-resolution catalog subject standard-id))
                 (definitions (matrix-index-definitions index))
                 (target (make-matrix-target :subject subject :standard standard-id :definitions definitions
                                             :version (car config) :config (cdr config) :scopes scopes)))
            (loop for (entry) being the hash-values of scopes
                  do (dolist (case (matrix-case-pins entry definitions))
                       (let ((id (getf case :id)))
                         (when (gethash id (matrix-target-pins target))
                           (error "Duplicate case ~A in ~A" id key))
                         (setf (gethash id (matrix-target-pins target)) case))))
            (setf (gethash key (matrix-index-targets index)) target))))))

(defun matrix-target-group (target entry)
  (matrix-case-group entry (matrix-target-scopes target) (matrix-target-groups target)
                     (matrix-target-definitions target)))

(defun matrix-group-key (target entry case-id)
  (list (subject-id (matrix-target-subject target)) case-id (matrix-target-group target entry)))

(defun matrix-action-confirmed-p (data subject)
  ;; A Wayland press has a focus acknowledgement. A library call has a
  ;; transport receipt. X11 supplies a separate log of events at the client.
  (let* ((action (second data)) (ack (getf data :ack))
         (observed (getf ack :observed))
         (stimulus (getf observed :stimulus))
         (delivery (getf observed :delivery)))
    (cond ((not (eq :ok (getf ack :status))) nil)
          ((not (eq :press (getf action :kind))) t)
          ((equal subject "ghostty-vt") (eq :library-api (getf observed :input-source)))
          ((not (eq t (getf observed :focus))) nil)
          ((equal subject "foot")
           (and (not stimulus)
                (if (member (getf action :event) '(:hold-on :hold-off))
                    (and (getf observed :wayland-hold) (not (null (measured-escape-hold-count data))))
                    (not (getf observed :wayland-hold)))))
          ((getf observed :wayland-hold) nil)
          ((not (and stimulus delivery)) nil)
          ((member (getf action :event) '(:hold-on :hold-off))
           (not (null (measured-escape-hold-count data))))
          (t
           (let ((expected (keyboard-stimulus-expected action (row-rows (getf stimulus :keys)))))
             (and expected (equal expected (row-rows (getf stimulus :events)))
                  (or (keyboard-delivery-proved-p delivery expected)
                      (and (equal subject "common-term") (input-press-only-events-p observed)))))))))

(defun matrix-action-problem (result)
  ;; Older results can carry receipts only in the input observation.
  ;; Check both places, including actions required to read the screen.
  (let ((input (result-observed result)) (problem nil))
    (flet ((check (data)
             (when (eq :error (getf (getf data :ack) :status))
               (return-from matrix-action-problem :error))
             (unless (matrix-action-confirmed-p data (result-subject result))
               (setf problem :unobserved))))
      (when (and (consp input) (eq :input (first input)))
        (mapc #'check (getf (cdr input) :actions)))
      (loop for chunk in (result-io result) for data = (getf chunk :data)
            when (and (eq :control (getf chunk :direction)) (not (getf chunk :cleanup))
                      (consp data) (member (first data) '(:action :text-copy)))
              do (check data)))
    problem))

(defun matrix-result-state (result)
  ;; An authored demo may have a picture even though its prerequisite failed.
  ;; That is not an execution of the assertion it illustrates.
  (cond ((assumption-skip-p result) :prerequisite)
        ((eq (result-outcome result) :not-applicable) :not-applicable)
        ((or (result-leaked result) (eq (result-outcome result) :error)) :error)
        ((matrix-action-problem result))
        ;; If the glyph observer was unavailable, require a record of
        ;; bytes sent to the terminal outside cleanup.
        ((and (or (eq :no-glyph-observer (first (result-unobservable-reason result)))
                  (let ((scaled (glyph-scaled-result-observation result)))
                    (and scaled (not (getf scaled :executed)))))
              (not (loop for chunk in (result-io result)
                         thereis (and (eq :tx (getf chunk :direction))
                                      (not (getf chunk :cleanup))
                                      (plusp (length (or (getf chunk :octets) (getf chunk :data))))))))
         :unobserved)
        ;; A setup sequence or screenshot cannot prove delivery of a key.
        ;; An empty reply *after* a delivered stimulus is still evidence.
        ((or (eq :needs-interaction (result-outcome result))
             (and (eq :stimulus-undelivered (first (result-unobservable-reason result)))
                  (not (terminfo-comparison-missing-p result)))
             (let ((observation (result-observed result)))
               (and (consp observation) (eq :input (first observation))
                    (eq :unobservable (result-conformance-outcome result))
                    (not (member :actual (rest observation))))))
         :unobserved)
        ((or (case-execution-evidence-p result)
             (result-evidence result)
             (loop for chunk in (result-io result)
                   for data = (getf chunk :data)
                   thereis (and (eq (getf chunk :direction) :control) (not (getf chunk :cleanup))
                                (consp data) (eq :action (first data))
                                (eq :ok (getf (getf data :ack) :status)))))
         :executed)
        (t :unobserved)))

(defun matrix-current-file-p (index run relative hash-file)
  (let ((key (list (run-catalog-rev run) relative)))
    (multiple-value-bind (current known) (gethash key (matrix-index-legacy index))
      (if known current
          (setf (gethash key (matrix-index-legacy index))
                (eq :current (reference-source-state (matrix-index-root index) relative run hash-file)))))))

(defun matrix-adapter-p (run adapter)
  ;; Individual cold launches may enable different observers. They must
  ;; still use the same terminal build, adapter and capture profile.
  (let ((environment (run-environment run)))
    (and adapter (eq adapter (getf environment :terminal))
         (getf environment :adapter-rev)
         (loop for instance in (getf (run-e2e run) :instances)
               for actual = (getf instance :environment)
               always (loop for key in '(:terminal :adapter-rev :version :package-store :render-profile)
                            always (equal (getf actual key) (getf environment key)))))))

(defun matrix-run-kind (index target run repeat hash-file)
  (let* ((e2e (run-e2e run)) (pins (getf e2e :pins))
         (subject (matrix-target-subject target))
         (route (matrix-route subject))
         (adapter (if (eq route :telnet) (getf (subject-config subject) :e2e-adapter) route)))
    (when (and (not (matrix-run-capped-p run))
               (equal (run-version run) (matrix-target-version target))
               (if (eq route :telnet)
                   (and (eq (run-backend run) :tty) (transport-validation-run-p run))
                   (eq (run-backend run) (getf (subject-config subject) :backend :tty))))
      (cond (e2e
             (when (and (member (getf e2e :schema) '(2 3))
                        (matrix-adapter-p run adapter)
                        (eq t (getf e2e :admitted)) (eq :verified (getf e2e :cleanup))
                        (not (getf e2e :paired-run))
                        (equal (getf pins :subject) (run-subject run))
                        (equal (getf pins :standard) (run-standard-id run))
                        (equal (getf pins :config) (matrix-target-config target)))
               (cond ((and (session-run-p run) (not repeat)) :session)
                     ;; The primary admission covers both launches. The
                     ;; repeat must be the generation named in its receipt.
                     ((and repeat (row-replay-pair-p run repeat)
                           (not (matrix-run-capped-p repeat))
                           (eq (run-backend run) (run-backend repeat))
                           (equal (run-version run) (run-version repeat))
                           (equal (run-nixpkgs run) (run-nixpkgs repeat))
                           (equal (run-environment run) (run-environment repeat))
                           (loop for first in (getf e2e :instances)
                                 for second in (getf (run-e2e repeat) :instances)
                                 always (equal (getf first :environment) (getf second :environment))))
                      :pair)
                     ((and (eql 2 (getf e2e :schema)) (eql 1 (getf e2e :replays))
                           (not repeat) (not (getf e2e :replay-instances))) :single))))
            ((and (eq route :ghostty-vt)
                  (run-declaration-scopes run)
                  (matrix-current-file-p index run (format nil "subjects/~A.lisp" (run-subject run))
                                         hash-file))
             :standard)))))

(defun matrix-replays-agree-p (result peer)
  (and (eq (result-conformance-outcome result) (result-conformance-outcome peer))
       (eq (matrix-result-state result) (matrix-result-state peer))
       (row-replay-checks-agree-p result peer)
       ;; Scaled glyphs always have unobservable conformance, even when
       ;; their separate, calibrated classification is pass or fail.
       (eq (scaled-class-outcome result) (scaled-class-outcome peer))
       (eq (getf (glyph-scaled-result-observation result) :executed)
           (getf (glyph-scaled-result-observation peer) :executed))))

(defun matrix-case-pinned-p (index target kind run repeat result hash-file)
  (let* ((id (result-behaviour-id result))
         (pin (gethash (result-test-id result) (matrix-target-pins target))))
    (and pin (equal (getf pin :behaviour) id)
         (case kind
           (:standard
            (let* ((catalog (matrix-index-catalog index))
                   (file (gethash id (catalog-locations catalog))))
              (and file (matrix-current-file-p index run (root-relative file (matrix-index-root index))
                                               hash-file))))
           (:session (eq result (session-pinned-result run pin)))
           (:single (eq result (pinned-run-result run pin)))
           (:pair
            (let ((peer (pinned-run-result repeat pin)))
              (and (eq result (pinned-run-result run pin)) peer
                   (matrix-replays-agree-p result peer))))))))

(defun matrix-obsolete-exclusion-p (target entry result)
  ;; A configuration fixture may become applicable after a source audit
  ;; without changing the terminal, the test or its hash. An old skip is
  ;; not a runtime feature probe and cannot suppress a new acquisition.
  (and (eq :not-applicable (result-outcome result))
       (or (behaviour-requires-config (resolved-behaviour entry))
           (search " is below :min-version " (or (result-note result) "")))
       (not (case-execution-evidence-p result))
       (not (matrix-inapplicable-reason entry (matrix-target-subject target)
                                        (matrix-target-version target)))))

(defun matrix-glyph-profile-needed-p (target entry run result)
  ;; The static profile can send the setup bytes without ever running
  ;; the glyph observer. On adapters with a glyph profile, require that
  ;; acquisition before crediting the test or sharing it with a profile.
  (and (not (eq :m4-glyph (getf (run-environment run) :render-profile)))
       (let ((case (find (result-test-id result) (resolved-tests entry)
                         :key #'ttest-case-id :test #'equal)))
         (and case (adapter-glyph-case-p (matrix-route (matrix-target-subject target)) case)))))

(defun matrix-required-row (entry test)
  ;; A keyboard family can also contain demos. Only the listed input
  ;; rows have a paired measurement to collect and verify.
  (find test (behaviour-required-rows (resolved-behaviour entry))
        :key #'ttest-case-id :test #'equal))

(defun matrix-paired-row-p (entry test run repeat)
  (let ((behaviour (resolved-behaviour entry))
        (case (and repeat (matrix-required-row entry test))))
    (when case
      (let ((measured (nth-value 2 (required-row-evidence behaviour case run))))
        (and measured (equalp measured (nth-value 2 (required-row-evidence behaviour case repeat))))))))

(defun matrix-observation-rank (item)
  (case (matrix-observation-state item)
    (:executed
     ;; A two-launch recording can document an early failure without
     ;; measuring every step required for a keyboard family score.
     (cond ((matrix-observation-paired-row item) 6)
           ;; A more recent picture by itself cannot replace the
           ;; measurement made on two independently launched instances.
           ((matrix-observation-paired-appearance item) 5)
           ((and (matrix-observation-required-row item)
                 (eq :pair (matrix-observation-kind item))) 5)
           ;; An earlier runner could stop at a startup probe. Keep that
           ;; evidence above a prerequisite skip, but let a matching case
           ;; that reached the report replace it across inherited targets.
           ((matrix-observation-skipped-report item) 3)
           (t 4)))
    ;; A direct, verified exclusion can replace a prerequisite skip.
    ;; It never displaces an execution or crosses the target boundary.
    (:not-applicable (if (matrix-observation-mode-exclusion item) 2 0))
    (:unobserved 2) (:prerequisite 1) (t 0)))

(defun matrix-prefer-observation-p (new old)
  (or (null old) (> (matrix-observation-rank new) (matrix-observation-rank old))
      (and (= (matrix-observation-rank new) (matrix-observation-rank old))
           (string> (matrix-observation-run new) (matrix-observation-run old)))))

(defun matrix-note-skip (kept other)
  ;; Called within a single recording standard and case group. An actual
  ;; execution takes precedence over a later prerequisite skip, but the
  ;; latter explains why a better reader could not yet repeat that test.
  ;; A newer unobserved attempt can arrive between the skip and the
  ;; execution. Carry the skip through it without changing its rank.
  (flet ((paired-skip-p (item)
           (and (eq :prerequisite (matrix-observation-state item))
                (eq :pair (matrix-observation-kind item)))))
    (when (and other (not (paired-skip-p kept)))
      (let ((skip (if (paired-skip-p other) other (matrix-observation-prerequisite-skip other))))
        (when (and skip (equal (matrix-observation-standard kept) (matrix-observation-standard skip))
                   (matrix-prefer-observation-p skip (matrix-observation-prerequisite-skip kept)))
          (setf (matrix-observation-prerequisite-skip kept) skip))))))

(defun matrix-current-prerequisites-p (target entry entries sizes)
  ;; A dependent's source hash records the names of its prerequisites.
  ;; Verify their actual case sets and pins on this same recording before
  ;; using today's dependency graph to share the observation.
  (loop for id in (behaviour-assumes (resolved-behaviour entry))
        for dependency = (first (gethash id (matrix-target-scopes target)))
        always (and dependency
                    (eql (gethash id sizes) (length (resolved-tests dependency)))
                    (loop for case in (resolved-tests dependency)
                          always (eq dependency (gethash (ttest-case-id case) entries)))
                    (matrix-current-prerequisites-p target dependency entries sizes))))

(defun matrix-current-entries (index target kind run repeat hash-file)
  (let ((checked (make-id-table)) (entries (make-id-table)) (sizes (make-id-table)))
    (dolist (result (run-results run) (values entries sizes))
      (let* ((id (result-behaviour-id result))
             (entry (first (gethash id (matrix-target-scopes target)))))
        (incf (gethash id sizes 0))
        (when (and entry (not (matrix-obsolete-exclusion-p target entry result))
                   (or (gethash id checked)
                       (setf (gethash id checked)
                             (and (not (funcall *reference-scope-reader* run id))
                                  (or (not repeat) (not (funcall *reference-scope-reader* repeat id))))))
                   (matrix-case-pinned-p index target kind run repeat result hash-file)
                   (not (matrix-glyph-profile-needed-p target entry run result)))
          (setf (gethash (result-test-id result) entries) entry))))))

(defun matrix-skipped-grid-note (result)
  ;; A report can pass while part of the screen check remains open.
  ;; Retain specific reader limitations separately from a policy refusal.
  (when (eq :pass (result-shown-outcome result))
    (loop for part in (note-parts (result-note result))
          when (uiop:string-prefix-p "grid assertions skipped: no route:" part)
            return part
          when (some (lambda (prefix) (uiop:string-prefix-p prefix part))
                     '("checksum route cannot read " "screen print cannot read "
                       "screen print cannot show " "screen print failed: "
                       "tmux capture cannot read " "tmux capture cannot show "
                       "attribute expectations skipped: "))
            return (format nil "grid reader unavailable: ~A" part)
          when (or (member part (list *relative-cursor-note* *print-relative-cursor-note*
                                      *native-relative-cursor-note*) :test #'equal)
                   (uiop:string-prefix-p "cursor image calibration failed: " part))
            return (format nil "absolute cursor unavailable: ~A" part))))

(defun matrix-mode-exclusion-p (entry run repeat result)
  (let* ((behaviour (resolved-behaviour entry))
         (detection (behaviour-detection behaviour))
         (note (and (not (behaviour-required behaviour))
                    (eq :not-applicable (result-outcome result))
                    (recorded-mode-absence result detection (run-probe run)))))
    (and note (equal note (result-note result))
         (or (not repeat)
             (let ((peer (find (result-test-id result) (run-results repeat) :key #'result-test-id :test #'equal)))
               (and peer (eq :not-applicable (result-outcome peer))
                    (equal note (result-note peer))
                    (equal note (recorded-mode-absence peer detection (run-probe repeat)))))))))

(defun matrix-result-limit (result)
  ;; A navigation review can recover the first expected key even if the
  ;; original runner stopped before recording the rest of the sequence.
  (let ((limit (first (effective-unobservable-reason result))))
    (if (eq limit :navigation-reference)
        (if (equal (result-expected result) '(:input nil)) :no-terminfo :incomplete-keys)
        limit)))

(defun matrix-observe-case (index target entry run repeat kind candidate result)
  (let* ((shown (reviewed-scorecard-result result candidate))
         (test (result-test-id result))
         (standard (run-standard-id run))
         (key (matrix-group-key target entry test))
         (old (gethash key (matrix-index-groups index)))
         (source (assoc standard old :test #'equal))
         (state (matrix-result-state shown))
         (observation
           (make-matrix-observation
            :standard standard :run (run-id run) :kind kind :path (getf candidate :path)
            :state state
            :mode-exclusion (and (eq state :not-applicable)
                                 (matrix-mode-exclusion-p entry run repeat result))
            :required-row (not (null (matrix-required-row entry test)))
            :paired-row (matrix-paired-row-p entry test run repeat)
            :paired-appearance (and (eq kind :pair) (appearance-result-p shown))
            :limit (when (and (eq state :executed) (eq :unobservable (result-shown-outcome shown)))
                     (matrix-result-limit shown))
            :skipped-report (and (eq :unobservable (result-conformance-outcome shown))
                                 (eq :skipped-report (first (result-unobservable-reason shown))))
            :reason (or (matrix-skipped-grid-note shown)
                        (when (or (unobservable-result-p shown)
                                  (member (result-outcome shown) '(:needs-interaction :not-applicable
                                                                    :unsupported :refused-by-policy :error)))
                          (or (result-note shown) (second (result-unobservable-reason shown))))
                        (case state
                          (:unobserved "No verified stimulus or observation")
                          (:error "Controller or cleanup failed")))
            :outcome (result-shown-outcome shown)))
         (preferred (matrix-prefer-observation-p observation (cdr source))))
    (when (matrix-index-describe-result index)
      (if preferred
          (matrix-note-skip observation (cdr source))
          (matrix-note-skip (cdr source) observation)))
    (when preferred
      (when (and (matrix-index-describe-result index) (eq state :executed)
                 (or (not (eq (matrix-observation-outcome observation) :pass))
                     ;; A scaled image can match even when its recording
                     ;; does not qualify for a behaviour verdict.
                     (glyph-scaled-result-observation result)))
        (setf (matrix-observation-detail observation)
              (funcall (matrix-index-describe-result index) result candidate)))
      (if source
          (setf (cdr source) observation)
          (push (cons standard observation) (gethash key (matrix-index-groups index)))))))

(defun matrix-record-run (index run repeat candidate superseded hash-file)
  (let* ((standard (run-standard-id run))
         (target (matrix-target-for index (run-subject run) standard))
         (kind (and target (matrix-run-kind index target run repeat hash-file))))
    (when kind
      (multiple-value-bind (entries sizes) (matrix-current-entries index target kind run repeat hash-file)
        (loop for result in (run-results run)
              for id = (result-behaviour-id result)
              for test = (result-test-id result)
              for entry = (gethash test entries)
              when (and entry (not (gethash (list id (getf candidate :key)) superseded))
                        (matrix-current-prerequisites-p target entry entries sizes))
              do (matrix-observe-case index target entry run repeat kind candidate result))))))

(defun matrix-local-probe-p (index target entry test)
  ;; A negative applicability probe binds only its own target. Never
  ;; transfer a different target's positive result or assumption skip
  ;; across that boundary, including through a chain of prerequisites.
  (or (loop for (nil . item) in (gethash (matrix-group-key target entry test)
                                         (matrix-index-groups index))
            thereis (eq :not-applicable (matrix-observation-state item)))
      (loop for id in (behaviour-assumes (resolved-behaviour entry))
            for dependency = (first (gethash id (matrix-target-scopes target)))
            thereis (loop for case in (resolved-tests dependency)
                          thereis (matrix-local-probe-p index target dependency (ttest-case-id case))))))

(defun matrix-find-observation (index target entry test)
  (let* ((key (matrix-group-key target entry test))
         (available (gethash key (matrix-index-groups index)))
         (direct (cdr (assoc (matrix-target-standard target) available :test #'equal))))
    (if (or (null available)
            (and direct (member (matrix-observation-state direct) '(:not-applicable :error)))
            (matrix-local-probe-p index target entry test))
        direct
        ;; Whole-standard runs have no per-instance source pin. They can
        ;; document a direct test, never fill a different target. An identical
        ;; blocked selection can explain a gap but cannot increase executions.
        (loop with best = direct for (nil . item) in available
              when (and (not (eq :standard (matrix-observation-kind item)))
                        (member (matrix-observation-state item) '(:executed :unobserved :prerequisite))
                        (or (not direct)
                            (and (eq :executed (matrix-observation-state item))
                                 (> (matrix-observation-rank item) (matrix-observation-rank direct))))
                        (matrix-prefer-observation-p item best))
                do (setf best item)
              finally (return best)))))

(defun matrix-other-row-records (index run entry)
  ;; A partial keyboard family may come from just one batch. Keep the
  ;; other cases visible without mixing deliveries across capture policies.
  ;; Collect only survey fields, never results that could enter a score.
  (when (and index (getf entry :row-coverage))
    (let* ((target (matrix-target-for index (run-subject run) (run-standard-id run)))
           (scope (and target (first (gethash (getf entry :id) (matrix-target-scopes target))))))
      (when (and scope (not (matrix-inapplicable-reason scope (matrix-target-subject target)
                                                        (matrix-target-version target))))
        (loop for case in (resolved-tests scope)
              for test = (ttest-case-id case)
              for record = (unless (find test (getf entry :results) :key #'result-test-id :test #'equal)
                             (matrix-find-observation index target scope test))
              when (and record (member (matrix-observation-state record) '(:executed :unobserved :prerequisite)))
                collect (list :test test :state (matrix-observation-state record)
                              :outcome (matrix-observation-outcome record)
                              :kind (matrix-observation-kind record)
                              :required (matrix-observation-required-row record)
                              :measured (matrix-observation-paired-row record)
                              :standard (matrix-observation-standard record)
                              :run (matrix-observation-run record)))))))

(defun matrix-execution-category (outcome)
  (ecase outcome
    (:pass :passed)
    ((:fail :deviant) :failed)
    (:unsupported :unsupported)
    (:unobservable :unobservable)
    (:refused-by-policy :refused)
    ((:visual-match :visual-mismatch :visual-unconfirmed) :visual)))

(defparameter *matrix-open-states* '(:unobserved :prerequisite :missing :error))

(defun matrix-survey (index &optional visit-case)
  "Count all applicable comparisons even if a target has no direct scorecard."
  (let ((catalog (matrix-index-catalog index)) (cells nil))
    (dolist (subject (matrix-subjects catalog) (nreverse cells))
      (dolist (standard (matrix-targets subject))
        (let* ((subject-id (subject-id subject))
               (target (matrix-target-for index subject-id standard))
               (counts (list :subject subject-id :standard standard :selected 0 :inapplicable 0
                             :executed 0 :shared 0 :unobserved 0 :prerequisite 0 :missing 0
                             :error 0 :not-applicable 0 :open-cases nil :tests nil
                             :passed 0 :failed 0 :unsupported 0 :unobservable 0 :refused 0 :visual 0)))
          (when target
            (dolist (entry (matrix-entries catalog subject standard))
              (let ((reason (matrix-inapplicable-reason entry subject (matrix-target-version target))))
                (dolist (case (resolved-tests entry))
                  (let* ((test (ttest-case-id case))
                         (observation (unless reason (matrix-find-observation index target entry test)))
                         (state (cond (reason :inapplicable)
                                      (observation (matrix-observation-state observation))
                                      (t :missing))))
                    (incf (getf counts :selected))
                    (incf (getf counts state 0))
                    (when (matrix-index-describe-result index)
                      (push (matrix-test test (matrix-target-group target entry) entry state reason observation)
                            (getf counts :tests)))
                    (when (member state *matrix-open-states*)
                      ;; Retain only names and explanations. No report page
                      ;; needs to keep the loaded result trees alive.
                      (push (list state test (when observation (matrix-observation-reason observation)))
                            (getf counts :open-cases)))
                    (when (eq state :executed)
                      (incf (getf counts (matrix-execution-category (matrix-observation-outcome observation)))))
                    (when (and (eq state :executed) (not (equal standard (matrix-observation-standard observation))))
                      (incf (getf counts :shared)))
                    (when visit-case
                      (funcall visit-case target entry test state reason observation))))))
            (setf (getf counts :open-cases) (nreverse (getf counts :open-cases))
                  (getf counts :tests) (nreverse (getf counts :tests)))
            (push counts cells)))))))

(defun matrix-applicable (cell)
  (- (getf cell :selected) (getf cell :inapplicable) (getf cell :not-applicable)))

(defun matrix-recorded-p (cell)
  "Every applicable case has a current record, including explicit blockers."
  (and (zerop (getf cell :missing)) (zerop (getf cell :error))))

(defun matrix-open-count (cell)
  (let ((open (- (matrix-applicable cell) (getf cell :executed))))
    (unless (and (not (minusp open))
                 (= open (loop for state in *matrix-open-states* sum (getf cell state)))
                 (<= 0 (getf cell :shared) (getf cell :executed))
                 (= (getf cell :executed) (+ (getf cell :passed) (getf cell :failed)
                                              (getf cell :unsupported) (getf cell :unobservable)
                                              (getf cell :visual) (getf cell :refused))))
      (error "Inconsistent matrix counts for ~A / ~A" (getf cell :subject) (getf cell :standard)))
    open))

(defun matrix-comparison-counts (cells)
  "Report fully exercised and recorded comparisons only where a case applies."
  (let ((applicable 0) (complete 0) (recorded 0))
    (dolist (cell cells)
      (let ((open (matrix-open-count cell)))
        (when (plusp (matrix-applicable cell))
          (incf applicable)
          (when (zerop open) (incf complete))
          (when (matrix-recorded-p cell) (incf recorded)))))
    (values applicable complete recorded (- (length cells) applicable))))

(defun matrix-survey-for (cells subject standard)
  (find-if (lambda (cell)
             (and (equal subject (getf cell :subject)) (equal standard (getf cell :standard))))
           cells))

(defun matrix-tsv (&rest fields)
  (let ((*print-case* :downcase))
    (format t "~{~A~^~C~}~%"
            (loop for (field . rest) on fields
                  for text = (princ-to-string (or field ""))
                  do (when (find-if (lambda (c) (member c '(#\Tab #\Return #\Newline))) text)
                       (error "Unexpected delimiter in matrix field ~S" text))
                  collect text when rest collect #\Tab))))
