(in-package #:ttest)

(defparameter *emulator-roles*
  '(("xterm" . :extensions) ("kitty" . :extensions)
    ("rxvt-unicode" . :terminal) ("linux-console" . :terminal)
    ("plan9-rio-text" . :terminal)))

(defun standard-role (catalog standard-id)
  "Return the overview table and its direct scorecard projection."
  (let ((standard (find-standard catalog standard-id)))
    (case (standard-kind standard)
      ((:hardware :profile) (values :compatibility :closure))
      ((:spec :protocol :de-facto) (values :standards :direct))
      (:emulator
       (case (cdr (assoc (standard-id standard) *emulator-roles* :test #'equal))
         (:extensions (values :standards :own))
         (:terminal (values :compatibility :closure))
         (otherwise (values :unclassified nil))))
      (otherwise (values :unclassified nil)))))

;; The published VT comparisons are a product of these targets and the
;; configurations on the corresponding routes. Never infer either axis from
;; the files that happened to be acquired, or from a subject's claims.
(defparameter *matrix-terminal-targets*
  '("ecma-48" "ecma-35" "dec-vt52" "dec-vt100" "dec-vt102" "dec-vt220"
    "dec-vt320" "dec-vt420" "dec-vt520" "xterm" "xterm-terminal" "xterm-mouse"
    "xterm-modified-keys" "bracketed-paste" "osc-52-clipboard" "xterm-color-control"
    "xterm-extended-sgr-color" "xterm-alt-screen" "xterm-title" "xterm-queries"
    "xterm-winops" "rxvt-unicode" "st" "kitty" "kitty-terminal"
    "kitty-keyboard-protocol" "kitty-graphics-protocol" "synchronized-output-2026"
    "in-band-resize-2048" "osc8-hyperlinks" "wcwidth-spec" "terminal-unicode-core"))

(defun matrix-route (subject)
  (let* ((config (subject-config subject))
         (adapter (getf config :e2e-adapter)))
    (case (getf config :backend :tty)
      ;; A tmux route needs its pane observer. Identify the VT100 by
      ;; its simulator program, as with xterm's implicit adapter.
      (:tty (cond ((and (member (adapter-acquisition adapter) '(:pair :session))
                        (not (member adapter '(:tmux :vt100)))) adapter)
                  ((eq (getf config :grid-observer) :tmux-capture-pane) :tmux)
                  ((equal (subject-program subject) "xterm") :xterm)
                  ((equal (subject-program subject) "vt100") :vt100)))
      (:ghostty-vt :ghostty-vt)
      (:serve (when (eq :telnet (getf config :serve-protocol)) :telnet)))))

(defun matrix-subjects (catalog)
  (sort (loop for subject being the hash-values of (catalog-subjects catalog)
              when (matrix-route subject) collect subject)
        #'string< :key #'subject-id))

(defun matrix-targets (subject)
  (case (matrix-route subject)
    ((nil) nil)
    (:telnet '("telnet-nvt"))
    (otherwise *matrix-terminal-targets*)))

(defun matrix-run-capped-p (run)
  ;; A stand-in may deliberately mask higher-level replies for a DEC
  ;; reference. The overview describes the configured terminal itself.
  (or (run-level run) (getf (getf (run-e2e run) :pins) :max-level)))

(defun projected-behaviour-p (entry standard-id projection)
  (ecase projection
    ((:direct :closure) t)
    (:own (equal standard-id (or (resolved-overridden-in entry)
                                 (behaviour-home (resolved-behaviour entry)))))))

(defun matrix-entries (catalog subject standard-id)
  "All executable rows in one overview cell, including disputed cases for testing."
  (let ((projection (nth-value 1 (standard-role catalog standard-id))))
    (loop for entry in (effective-behaviours catalog standard-id
                                            :bindings (subject-claim-bindings subject standard-id))
          when (and (projected-behaviour-p entry standard-id projection)
                    (runnable-p (resolved-behaviour entry) t))
            collect entry)))

(defun matrix-inapplicable-reason (entry subject version)
  (let ((behaviour (resolved-behaviour entry)))
    (or (subject-applicability-note entry subject version)
        (when (below-min-version-p behaviour version)
          (format nil "requires version ~A or newer" (behaviour-min-version behaviour)))
        (when (and (eq :telnet (matrix-route subject))
                   (not (equal "telnet-nvt" (behaviour-home behaviour))))
          "transport client has no terminal display"))))

(defun projected-score-row (score set projection)
  (let ((rows (getf score set)))
    (ecase projection
      ((:direct :closure) (first rows))
      (:own (let ((label (format nil "~A (own)" (getf score :standard))))
              (or (find label rows :test #'equal :key (lambda (row) (getf row :label)))
                  (error "Missing ~A row in ~A score set" label set)))))))

(defun resolved-target-selection (catalog subject standard-id projection statuses)
  (let ((id (catalog-id standard-id)))
    (loop for resolved in (effective-behaviours catalog id :bindings (subject-claim-bindings subject id))
          for behaviour = (resolved-behaviour resolved)
          for override = (resolved-overridden-in resolved)
          when (and (projected-behaviour-p resolved id projection)
                    (member (effective-status catalog behaviour override) statuses))
            collect resolved)))

(defun target-selection (catalog subject standard-id projection statuses)
  (mapcar #'resolved-behaviour (resolved-target-selection catalog subject standard-id projection statuses)))

(defun target-accounting (catalog subject standard-id projection statuses results)
  "Account for a bound target using current score :behaviours, one entry per ID."
  (let* ((id (catalog-id standard-id))
         (by-id (make-id-table))
         (selected 0) (measured nil) (reasons nil) (states nil))
    (dolist (entry results)
      (setf (gethash (getf entry :id) by-id) entry))
    (dolist (behaviour (target-selection catalog subject id projection statuses))
      (incf selected)
      (let ((entry (gethash (behaviour-id behaviour) by-id)))
        (when entry
          (remhash (behaviour-id behaviour) by-id)
          (push (list (counted-entry-outcome entry) (behaviour-required behaviour)) measured)
          (let ((reason (entry-uncounted-reason entry)))
            (if reason
                (push reason reasons)
                (push (getf entry :unobservable-state) states))))))
    (let* ((row (score-row id measured))
           (n (getf row :n)) (na (getf row :not-applicable)) (definite (getf row :determinable))
           (outside (loop for entry being the hash-values of by-id
                          when (and (member (getf entry :status) statuses)
                                    (or (not (eq projection :own)) (equal id (getf entry :row)))
                                    (not (entry-uncounted-reason entry)))
                            collect (getf entry :id))))
      (values (list :selected selected :not-applicable na :never-run (- selected n)
                    :indeterminate (- n na definite) :definite definite :pass (getf row :pass)
                    :outside-target (length outside) :outside-ids (sort outside #'string<))
              (nreverse reasons)
              (unobservable-state-counts states)))))

(defun unobservable-state-counts (states)
  (loop for state in '(:by-design :blocked :not-checked-yet)
        append (list state (count state states))))

(defun target-measured-share (accounting)
  (ratio-or-nil (getf accounting :definite)
                (- (getf accounting :selected) (getf accounting :not-applicable))))

(defun target-coverage (catalog subject standard-id entries
                        &optional (projection (or (nth-value 1 (standard-role catalog standard-id)) :direct)))
  (let* ((id (catalog-id standard-id))
         (projected (if (eq projection :own)
                        (remove id entries :test-not #'equal :key (lambda (entry) (getf entry :row)))
                        entries)))
    (multiple-value-bind (accounting reasons)
        (target-accounting catalog subject id projection (score-set-statuses :provisional) projected)
      (let* ((counted (length (counted-scorecard-entries projected)))
             (outside (getf accounting :outside-target))
             (covered (- counted outside))
             (selected (getf accounting :selected))
             (never-run (getf accounting :never-run)))
        (list :selected selected :counted counted :covered covered :outside outside
              :uncounted (- selected never-run covered) :never-run never-run :uncounted-reasons reasons)))))

(defun closure-sources (catalog standard-id)
  "The unbound closure of STANDARD-ID per standard whose library section lists each behaviour, in linearisation order."
  (let ((id (catalog-id standard-id)) (counts '()))
    (dolist (resolved (effective-behaviours catalog id))
      (let* ((row (or (resolved-overridden-in resolved) (behaviour-home (resolved-behaviour resolved))))
             (cell (assoc row counts :test #'string=)))
        (if cell (incf (cdr cell)) (push (cons row 1) counts))))
    (let ((order (linearize catalog id)))
      (stable-sort (nreverse counts) #'<
                   :key (lambda (cell) (or (position (car cell) order :test #'string=) most-positive-fixnum))))))

(defparameter *persona-subjects*
  '(("xterm-terminal" :default ("xterm" "xterm-420")
                      :configured (("xterm-102" . "dec-vt102") ("xterm-220" . "dec-vt220")
                                   ("xterm-220-8bit" . "dec-vt220") ("xterm-220-nrcs" . "dec-vt220")
                                   ("xterm-220-udk" . "dec-vt220") ("xterm-320" . "dec-vt320")
                                   ("xterm-520" . "dec-vt520") ("xterm-525" . "dec-vt520")))
    ("kitty-terminal" :default ("kitty")
                      :limit "Only kitty's own protocols are described so far. What kitty does as an ordinary VT-style terminal, its VT base, is not yet audited, so it is missing from this description, not known to be absent from kitty.")))

(defun persona-subjects (standard-id)
  (rest (assoc (catalog-id standard-id) *persona-subjects* :test #'string=)))

(defun persona-subject-problems (catalog)
  (loop for (persona . plist) in *persona-subjects*
        for standard = (gethash persona (catalog-standards catalog))
        append (append
                (unless (and standard (eq :profile (standard-kind standard)))
                  (list (format nil "~A is not a :profile standard" persona)))
                (loop for subject-id in (getf plist :default)
                      for subject = (gethash subject-id (catalog-subjects catalog))
                      for identity = (and subject (getf (subject-config subject) :identity-standard))
                      unless subject collect (format nil "~A: unknown subject ~A" persona subject-id)
                      when (and identity standard
                                (not (member (catalog-id identity)
                                             (mapcar #'edge-target (standard-includes standard))
                                             :test #'string=)))
                        collect (format nil "~A: default subject ~A acts as ~A, which ~A does not include"
                                        persona subject-id (catalog-id identity) persona))
                (loop for (subject-id . target) in (getf plist :configured)
                      for subject = (gethash subject-id (catalog-subjects catalog))
                      for identity = (and subject (getf (subject-config subject) :identity-standard))
                      unless subject collect (format nil "~A: unknown subject ~A" persona subject-id)
                      unless (gethash target (catalog-standards catalog))
                        collect (format nil "~A: unknown standard ~A" persona target)
                      when (and subject (not (equal (and identity (catalog-id identity)) target)))
                        collect (format nil "~A: ~A is configured as ~A, not ~A"
                                        persona subject-id (and identity (catalog-id identity)) target)))))

(defstruct part
  standard edge path index (active t) (adds 0) (above 0) (later 0) (unreached 0) children)

(defun made-of-tree (catalog standard-id &key bindings)
  "The include tree of STANDARD-ID with the resolver's admissions attributed to each path."
  (let* ((id (catalog-id standard-id))
         (entries (effective-behaviours catalog id :bindings bindings))
         (winners (make-id-table))
         (adds (make-hash-table :test 'equal))
         (candidates (make-hash-table :test 'equal))
         (nodes (make-hash-table :test 'equal))
         (counter 0))
    (dolist (entry entries)
      (let ((path (resolved-provenance entry)))
        (setf (gethash (behaviour-id (resolved-behaviour entry)) winners) path)
        (incf (gethash path adds 0))))
    (loop for (behaviour path) in (admission-paths catalog id bindings)
          do (pushnew (behaviour-id behaviour) (gethash path candidates) :test #'string=))
    (labels ((build (target edge path active)
               (let ((node (make-part :standard target :edge edge :path path :active active
                                      :index (incf counter) :adds (gethash path adds 0))))
                 (setf (gethash path nodes) node)
                 (when active
                   (setf (part-children node)
                         (loop for child in (standard-includes (find-standard catalog target))
                               collect (build (edge-target child) child
                                              (append path (list (edge-target child)))
                                              (when-holds-p (edge-when child) bindings)))))
                 node))
             (classify (node)
               (dolist (of (gethash (part-path node) candidates))
                 (let ((winner (gethash of winners)))
                   (cond ((equal winner (part-path node)))
                         ((null winner) (incf (part-unreached node)))
                         ((< (part-index (gethash winner nodes)) (part-index node)) (incf (part-above node)))
                         (t (incf (part-later node))))))
               (mapc #'classify (part-children node))))
      (let ((root (build id nil (list id) t)))
        (classify root)
        (values root (length entries))))))

(defun part-total (node)
  (+ (part-adds node) (reduce #'+ (part-children node) :key #'part-total)))

(defun part-nodes (node)
  (cons node (mapcan #'part-nodes (part-children node))))

(defun part-counts (node)
  "Behaviours admitted per standard, summed over every path that reaches it, in walk order."
  (let ((counts '()))
    (dolist (part (part-nodes node))
      (when (plusp (part-adds part))
        (let ((cell (assoc (part-standard part) counts :test #'string=)))
          (if cell
              (incf (cdr cell) (part-adds part))
              (push (cons (part-standard part) (part-adds part)) counts)))))
    (nreverse counts)))

(defun conditional-part-p (node)
  (some (lambda (part) (and (part-edge part) (edge-when (part-edge part)))) (part-nodes node)))

(defun made-of-sections (catalog carded)
  "Whole terminals that have a scorecard or are at least :draft, and the personas."
  (remove-if-not (lambda (id)
                   (and (eq :compatibility (standard-role catalog id))
                        (or (member id carded :test #'string=)
                            (member (standard-status (find-standard catalog id)) '(:draft :active))
                            (persona-subjects id))))
                 (catalog-standard-order catalog)))

(defparameter *derived-mark* "†")

(defstruct loan
  persona subject behaviour source-standard path candidate render-profile outcome required status overridden-in
  results disagreeing unobservable-state)

(defun persona-default-p (persona-id subject-id)
  (member subject-id (getf (persona-subjects persona-id) :default) :test #'string=))

(defun when-form-names (form)
  (cond ((keywordp form) (list form))
        ((consp form) (remove-duplicates (mapcan #'when-form-names (rest form))))))

(defun undeclared-persona-bindings (catalog subject persona-id)
  (let ((declared (loop for (name) on (subject-claim-bindings subject persona-id) by #'cddr collect name)))
    (remove-duplicates
     (loop for id in (linearize catalog persona-id)
           append (loop for edge in (standard-includes (find-standard catalog id))
                        append (set-difference (when-form-names (edge-when edge)) declared))))))

(defun bound-resolution (catalog subject standard-id)
  "Behaviour id -> (resolved binding-pin override-digest) for STANDARD-ID under SUBJECT's bindings."
  (let* ((entries (effective-behaviours catalog standard-id
                                        :bindings (subject-claim-bindings subject standard-id)))
         (index (make-id-table)))
    (loop for entry in entries
          for row in (declaration-scopes catalog subject standard-id entries)
          do (setf (gethash (first row) index) (cons entry (rest row))))
    index))

(defun resolved-case-pins (entry)
  (loop for case in (resolved-tests entry)
        collect (list :id (ttest-case-id case) :behaviour (behaviour-id (resolved-behaviour entry))
                      :source-hash (e2e-case-source-hash entry case))))

(defun matrix-case-pins (entry definitions)
  ;; Resolution reuses the catalog's behaviour and test objects. Hash
  ;; those once per inventory, even when many terminals inherit them.
  ;; EQUAL compares these structures by identity, so an override with
  ;; the same case IDs and different steps has its own pins.
  (let ((key (cons (resolved-behaviour entry) (resolved-tests entry))))
    (or (gethash key definitions)
        (setf (gethash key definitions) (resolved-case-pins entry)))))

(defun resolved-context-key (entry)
  (let ((context (resolved-context entry)))
    (and context (list (edge-under context) (edge-enter context) (edge-exit context)))))

(defun matrix-case-group (entry scopes memo definitions)
  ;; A case hash alone misses target-specific setup (such as VT52 mode),
  ;; overrides and changes in the set of tests for an assumed behaviour.
  (let* ((behaviour (resolved-behaviour entry))
         (id (behaviour-id behaviour)))
    (or (gethash id memo)
        (setf (gethash id memo)
              (scope-digest
               (list (matrix-case-pins entry definitions) (resolved-context-key entry)
                     (third (gethash id scopes))
                     (loop for dependency in (behaviour-assumes behaviour)
                           for dep = (first (gethash dependency scopes))
                           collect (and dep (matrix-case-group dep scopes memo definitions)))))))))

(defun same-test-p (id target source &optional seen)
  (let ((here (gethash id target)) (there (gethash id source)))
    (and here there
         (equal (resolved-case-pins (first here)) (resolved-case-pins (first there)))
         (equal (resolved-context-key (first here)) (resolved-context-key (first there)))
         (equal (third here) (third there))
         (every (lambda (prerequisite)
                  (or (member prerequisite seen :test #'string=)
                      (same-test-p prerequisite target source (cons id seen))))
                (behaviour-assumes (resolved-behaviour (first here)))))))

(defun subject-config-pin (catalog subject)
  (scope-digest (list (subject-program subject) (subject-config subject)
                      (resolve-subject-version catalog subject))))

(defun loan-refusal (id run candidate superseded target source config-pin)
  "The first condition of the loan rule that is not proved, or nil."
  (let* ((e2e (and run (run-e2e run)))
         (pins (getf e2e :pins))
         (entry (first (gethash id target))))
    (cond ((null entry) :not-in-target)
          ((null e2e) :no-pins)
          (superseded :superseded)
          ((or (run-level run) (getf pins :max-level)) :capped)
          ((not (equal (getf pins :config) config-pin)) :subject-config)
          ((not (same-test-p id target source)) :different-test)
          ((notevery (lambda (case) (pinned-run-result run case)) (resolved-case-pins entry)) :case-instances)
          ((/= (count id (run-results run) :key #'result-behaviour-id :test #'equal)
               (length (resolved-tests entry)))
           :case-instances)
          ((not (equal (assoc id (run-declaration-scopes run) :test #'equal)
                       (cons id (rest (gethash id source)))))
           :declaration-scope)
          ((member id (getf candidate :observational-only) :test #'equal) :observational-only)
          ((member id (getf candidate :incomplete-families) :test #'equal) :incomplete-family)
          ((some #'assumption-skip-p (behaviour-results run id)) :assumption-skip))))

(defun loan-entry (catalog id candidate run)
  (let ((view (copy-run run)))
    (setf (run-results view) (behaviour-results run id))
    (find id (scored-behaviours view catalog nil (list (cons id (list* :run run (remove-plist-key candidate :run)))))
          :key (lambda (entry) (getf entry :id)) :test #'equal)))

(defun scorecard-run-view (run candidate)
  ;; After read-run has checked the completion seal, keep only the receipt
  ;; fields used by scorecards, row evidence and the loan checks. Thousands
  ;; of one-case sources can otherwise retain thousands of complete copies
  ;; of the catalog, source inventory and display admission records.
  (let ((view (copy-run run))
        (e2e (run-e2e run)))
    (when (or (getf candidate :reviewed-print-length) (getf candidate :reviewed-esc-y)
              (getf candidate :reviewed-reports) (getf candidate :reviewed-report-reasons))
      (setf (run-results view)
            (mapcar (lambda (result) (reviewed-scorecard-result result candidate)) (run-results run))))
    (flet ((fields (plist keys)
             (loop for (k v) on plist by #'cddr when (member k keys) append (list k v))))
      (when e2e
        (setf (run-e2e view)
              (append (fields e2e '(:schema :mode :replays :paired-run :admitted :cleanup))
                      (list :pins (fields (getf e2e :pins) '(:subject :standard :config :max-level :include-draft))
                            :instances
                            (loop for instance in (getf e2e :instances)
                                  collect (list :case (getf instance :case) :id (getf instance :id)
                                                :e2e (fields (getf instance :e2e)
                                                             '(:aggregate :replay :source-hash :terminfo)))))))))
    view))

(defun persona-loans (catalog subject persona-id groups &key skip (read #'read-run))
  "Loans for every target behaviour of PERSONA-ID not in SKIP, from SUBJECT's other result groups.
Returns the loans and, per behaviour, the refusals of the candidates that could not lend."
  (let* ((subject-id (subject-id subject))
         (target (bound-resolution catalog subject persona-id))
         (config-pin (subject-config-pin catalog subject))
         (sources (make-hash-table :test 'equal))
         (runs (make-hash-table :test 'equal))
         (loans '()) (refusals '()))
    (flet ((source (standard-id)
             (or (gethash standard-id sources)
                 (setf (gethash standard-id sources) (bound-resolution catalog subject standard-id))))
           (run-of (candidate)
             (let ((path (getf candidate :key)))
               (multiple-value-bind (run found) (gethash path runs)
                 (if found run
                     (setf (gethash path runs)
                           (ignore-errors (scorecard-run-view (funcall read (getf candidate :path)) candidate))))))))
      (loop for entry in (effective-behaviours catalog persona-id
                                               :bindings (subject-claim-bindings subject persona-id))
            for behaviour = (resolved-behaviour entry)
            for id = (behaviour-id behaviour)
            unless (member id skip :test #'string=)
              do (let ((eligible '()))
                   (loop for (key-subject standard-id) being the hash-keys of groups using (hash-value behaviours)
                         when (and (string= key-subject subject-id) (string/= standard-id persona-id))
                           do (loop for (candidate . superseded) in (gethash id behaviours)
                                    for run = (run-of candidate)
                                    for refusal = (loan-refusal id run candidate superseded target
                                                                (source standard-id) config-pin)
                                    if refusal
                                      do (push (list id standard-id (getf candidate :path) refusal) refusals)
                                    else do (push (list candidate standard-id run) eligible)))
                   (when eligible
                     (let* ((ordered (sort eligible #'newer-scored-p :key #'first))
                            (scored (loop for (candidate nil run) in ordered
                                          collect (loan-entry catalog id candidate run)))
                            (outcomes (mapcar #'counted-entry-outcome scored)))
                       (destructuring-bind (candidate standard-id run) (first ordered)
                         (push (make-loan :persona persona-id :subject subject-id :behaviour id
                                          :source-standard standard-id :path (getf candidate :path)
                                          :candidate candidate :outcome (first outcomes)
                                          :render-profile (getf (run-environment run) :render-profile)
                                          :unobservable-state (unless (entry-uncounted-reason (first scored))
                                                                (getf (first scored) :unobservable-state))
                                          :required (behaviour-required behaviour)
                                          :status (effective-status catalog behaviour (resolved-overridden-in entry))
                                          :overridden-in (resolved-overridden-in entry)
                                          :results (behaviour-results run id)
                                          :disagreeing (loop for outcome in (rest outcomes)
                                                             for (other other-standard) in (rest ordered)
                                                             unless (eq outcome (first outcomes))
                                                               collect (list other-standard (getf other :path) outcome)))
                               loans)))))))
    (values (nreverse loans) (nreverse refusals))))

(defun measurement-policy (run)
  (let ((environment (run-environment run)))
    (list (getf environment :adapter-rev) (getf environment :version) (getf environment :render-profile))))

(defun direct-measurements (catalog subject persona-id groups policies &key (read #'read-run))
  "Case id and render profile -> (path primary-outcome repeat-outcome) for every sealed pair of SUBJECT that ran today's
case of PERSONA-ID at one of POLICIES and today's subject configuration."
  (let ((index (make-hash-table :test 'equal))
        (seen (make-hash-table :test 'equal))
        (config-pin (subject-config-pin catalog subject))
        (cases (loop for entry in (effective-behaviours catalog persona-id
                                                        :bindings (subject-claim-bindings subject persona-id))
                     append (resolved-case-pins entry))))
    (when policies
      (loop for (key-subject nil) being the hash-keys of groups using (hash-value behaviours)
            when (string= key-subject (subject-id subject))
              do (loop for pairs being the hash-values of behaviours
                       do (loop for pair in pairs
                                for candidate = (car pair)
                                for path = (getf candidate :path)
                                when (and (getf candidate :generation) (not (gethash (getf candidate :key) seen)))
                                  do (setf (gethash (getf candidate :key) seen) t)
                                     (let* ((run (ignore-errors (funcall read path)))
                                            (repeat (and run (ignore-errors (funcall read (sibling-pathname path ".repeat.lisp"))))))
                                       (when (and repeat (not (matrix-run-capped-p run))
                                                  (not (matrix-run-capped-p repeat))
                                                  (equal (measurement-policy run) (measurement-policy repeat))
                                                  (member (measurement-policy run) policies :test #'equal)
                                                  (equal (getf (getf (run-e2e run) :pins) :config) config-pin)
                                                  (equal (getf (getf (run-e2e repeat) :pins) :config) config-pin))
                                         (dolist (case cases)
                                           (let ((primary (pinned-run-result run case))
                                                 (again (pinned-run-result repeat case)))
                                             (when (and primary again)
                                               (push (list path
                                                           (result-outcome (reviewed-scorecard-result primary candidate))
                                                           (result-outcome (reviewed-scorecard-result again candidate)))
                                                     (gethash (list (getf case :id) (getf (run-environment run) :render-profile))
                                                              index)))))))))))
    index))

(defun loan-verification (loan target measurements)
  "Whether every case of LOAN agrees with each direct measurement of that exact case."
  (let ((disagreements '()) (missing '()) (checked '()))
    (dolist (case (resolved-case-pins (first (gethash (loan-behaviour loan) target))))
      (let* ((id (getf case :id))
             (lent (find id (loan-results loan) :key #'result-test-id :test #'equal))
             (direct (gethash (list id (loan-render-profile loan)) measurements)))
        (cond ((or (null lent) (null direct)) (push id missing))
              (t (loop for (path primary again) in direct
                       do (pushnew (namestring path) checked :test #'string=)
                       unless (and (eq primary (result-outcome lent)) (eq again (result-outcome lent)))
                         do (push (list id path (result-outcome lent) primary again) disagreements))))))
    (cond (disagreements (values :disagrees (nreverse disagreements)))
          (missing (values :no-direct-measurement (nreverse missing)))
          (t (values :agrees (sort checked #'string<))))))

(defun loan-self-checked-p (entry)
  (every (lambda (path) (string= path (namestring (loan-path (getf entry :loan))))) (getf entry :checked)))

(defun derived-accounting (selected entries withheld statuses)
  (let* ((members (remove-if-not (lambda (entry) (member (getf entry :status) statuses)) entries))
         (row (score-row "derived" (mapcar (lambda (entry) (list (getf entry :outcome) (getf entry :required)))
                                           members)))
         (selected (count-if (lambda (status) (member status statuses)) selected))
         (held (count-if (lambda (item) (member (loan-status (first item)) statuses)) withheld))
         (n (getf row :n)))
    (list :row row
          :selected selected
          :direct (count :direct members :key (lambda (entry) (getf entry :origin)))
          :lent (count :lent members :key (lambda (entry) (getf entry :origin)))
          :withheld held
          :uncounted (count-if (lambda (entry) (getf entry :uncounted)) members)
          :never-run (- selected n held)
          :not-applicable (getf row :not-applicable)
          :indeterminate (- n (getf row :not-applicable) (getf row :determinable))
          :definite (getf row :determinable)
          :pass (getf row :pass))))

(defun persona-cell (catalog subject persona-id cards groups &key (read #'read-run))
  "The derived cell of SUBJECT under PERSONA-ID, or nil when no verified loan can be shown."
  (let ((subject-id (subject-id subject)))
    (when (and (persona-default-p persona-id subject-id)
               (null (undeclared-persona-bindings catalog subject persona-id)))
      (let* ((target (bound-resolution catalog subject persona-id))
             (direct (find-if (lambda (card)
                                (and (string= (run-subject (getf card :run)) subject-id)
                                     (string= (run-standard-id (getf card :run)) persona-id)))
                              cards))
             (direct-entries (loop for entry in (and direct (getf (getf direct :score) :behaviours))
                                   when (gethash (getf entry :id) target)
                                     collect (list :id (getf entry :id) :origin :direct
                                                   :outcome (counted-entry-outcome entry) :shown (getf entry :outcome)
                                                   :unobservable-state (getf entry :unobservable-state)
                                                   :uncounted (entry-uncounted-reason entry)
                                                   :required (getf entry :required) :status (getf entry :status)
                                                   :row (cdr (assoc (getf entry :id) (getf direct :rows) :test #'equal)))))
             (loans (persona-loans catalog subject persona-id groups
                                   :skip (mapcar (lambda (entry) (getf entry :id)) direct-entries) :read read))
             (policies (and loans
                            (remove-duplicates
                             (loop for path in (remove-duplicates
                                                (loop for (nil . row) in (getf direct :rows) collect (namestring (getf row :path)))
                                                :test #'string=)
                                   for run = (ignore-errors (funcall read path))
                                   when (and run (run-e2e run)) collect (measurement-policy run))
                             :test #'equal)))
             (measurements (direct-measurements catalog subject persona-id groups policies :read read))
             (shown '()) (withheld '()))
        (dolist (loan loans)
          (multiple-value-bind (verdict details) (loan-verification loan target measurements)
            (if (eq verdict :agrees)
                (push (cons loan details) shown)
                (push (list loan verdict details) withheld))))
        (when shown
          (let* ((entries (append direct-entries
                                  (loop for (loan . checked) in (reverse shown)
                                        collect (list :id (loan-behaviour loan) :origin :lent :loan loan
                                                      :outcome (loan-outcome loan) :required (loan-required loan)
                                                      :unobservable-state (loan-unobservable-state loan)
                                                      :status (loan-status loan) :checked checked))))
                 (selected (loop for entry being the hash-values of target
                                 collect (effective-status catalog (resolved-behaviour (first entry))
                                                           (resolved-overridden-in (first entry)))))
                 (withheld (reverse withheld)))
            (list :persona persona-id :subject subject-id :direct direct :entries entries
                  :loans (mapcar #'car (reverse shown)) :withheld withheld
                  :unmeasured (loop for id being the hash-keys of target using (hash-value resolved)
                                    unless (or (find id entries :key (lambda (entry) (getf entry :id)) :test #'equal)
                                               (find id withheld :key (lambda (item) (loan-behaviour (first item)))
                                                                 :test #'equal))
                                      collect (list id (effective-status catalog (resolved-behaviour (first resolved))
                                                                         (resolved-overridden-in (first resolved)))))
                  :accounting (loop for (set nil statuses) in *score-sets*
                                    append (list set (derived-accounting selected entries withheld statuses))))))))))

(defun compute-persona-cells (catalog root cards &key (read #'read-run) groups)
  (loop for (persona . plist) in *persona-subjects*
          when (gethash persona (catalog-standards catalog))
            append (loop for subject-id in (getf plist :default)
                         for subject = (gethash subject-id (catalog-subjects catalog))
                         for cell = (and subject
                                         (persona-cell catalog subject persona cards
                                                       (or groups (setf groups (current-result-groups catalog root)))
                                                       :read read))
                         when cell collect cell)))

(defvar *persona-cells-memo* (make-hash-table :test 'eq :weakness :key))

(defun persona-cells (catalog cards &optional (root (catalog-root catalog)) groups)
  (when root
    (let* ((key (namestring root))
           (memo (gethash catalog *persona-cells-memo*)))
      (if (and memo (equal (first memo) key) (eq (second memo) cards))
          (third memo)
          (third (setf (gethash catalog *persona-cells-memo*)
                       (list key cards (compute-persona-cells catalog root cards :groups groups))))))))

(defparameter *configured-subject-settings* '(:identity-standard :xrm :wezterm-config))

(defun subject-left-out-reason (catalog subject-id)
  (let* ((subject (gethash subject-id (catalog-subjects catalog)))
         (config (and subject (subject-config subject))))
    (cond ((null subject) :unknown)
          ((subject-reference subject) :emulated)
          ((member (getf config :backend) *engine-backends*) :engine)
          ((eq (getf config :backend) :serve) :transport)
          ((some (lambda (key) (getf config key)) *configured-subject-settings*) :configured))))

(defun default-terminal-subject-p (catalog subject-id)
  (null (subject-left-out-reason catalog subject-id)))

(defun gap-area (catalog standard-id)
  (let* ((standard (find-standard catalog standard-id))
         (tier (standard-tier standard)))
    (cond ((and (member (standard-kind standard) '(:spec :hardware)) (member tier '(0 1))) :core)
          ((eql tier 5) :unicode)
          (t (standard-id standard)))))

(defparameter *gap-outcomes* '(:pass :fail :unsupported))

(defun compatibility-gaps (catalog cards)
  "Rules on which one default terminal passed and another failed or lacked the feature, from counted entries.
Returns the gap rows and the areas in which at least two default terminals had a counted definite result."
  (let ((rules (make-hash-table :test 'equal)) (order '()))
    (dolist (card cards)
      (let* ((run (getf card :run))
             (subject (run-subject run)))
        (when (default-terminal-subject-p catalog subject)
          (dolist (entry (counted-scorecard-entries (getf (getf card :score) :behaviours)))
            (let ((outcome (getf entry :outcome)))
              (when (member outcome *gap-outcomes*)
                (let* ((key (list (getf entry :id) (getf entry :overridden-in)))
                       (home (or (getf entry :overridden-in)
                                 (behaviour-home (find-behaviour catalog (getf entry :id)))))
                       (seen (or (gethash key rules) (progn (push key order) (setf (gethash key rules) (list nil)))))
                       (cell (assoc (cons subject outcome) (car seen) :test #'equal)))
                  (cond ((null cell) (push (cons (cons subject outcome) card) (car seen)))
                        ((and (string= home (run-standard-id run))
                              (string/= home (run-standard-id (getf (cdr cell) :run))))
                         (setf (cdr cell) card))))))))))
    (let ((gaps '()) (measured '()))
      (dolist (key (reverse order))
        (destructuring-bind (id overridden-in) key
          (let* ((items (car (gethash key rules)))
                 (behaviour (find-behaviour catalog id))
                 (area (gap-area catalog (behaviour-home behaviour)))
                 (subjects (remove-duplicates (mapcar #'caar items) :test #'string=))
                 (passes (remove :pass items :key #'cdar :test-not #'eq))
                 (failures (remove :pass items :key #'cdar)))
            (when (cdr subjects)
              (pushnew area measured :test #'equal))
            (when (some (lambda (pass)
                          (find (caar pass) failures :key #'caar :test #'string/=))
                        passes)
              (flet ((ordered (items)
                       (sort (copy-list items) #'string-lessp :key (lambda (item) (subject-short-name (caar item))))))
                (push (list :id id :overridden-in overridden-in :area area :behaviour behaviour
                            :passes (ordered passes) :failures (ordered failures))
                      gaps))))))
      (let ((index (make-id-table)))
        (loop for behaviour in (all-behaviours catalog)
              for position from 0
              do (setf (gethash (behaviour-id behaviour) index) position))
        (values (stable-sort (nreverse gaps) #'<
                             :key (lambda (gap) (+ (* 2 (gethash (getf gap :id) index)) (if (getf gap :overridden-in) 1 0))))
                (nreverse measured))))))

(defun find-persona-cell (cells subject-id persona-id)
  (find-if (lambda (cell) (and (string= (getf cell :subject) subject-id) (string= (getf cell :persona) persona-id)))
           cells))
