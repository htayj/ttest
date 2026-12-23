(in-package #:ttest)

(defparameter *outcomes*
  '(:pass :fail :deviant :unsupported :refused-by-policy :unobservable :needs-interaction
    :not-applicable :error :visual-match :visual-mismatch :visual-unconfirmed))

(defparameter *outcome-severity*
  '(:pass :needs-interaction :unobservable :refused-by-policy :unsupported :deviant :fail :error))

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
  unobservable-reason
  leaked
  (evidence '() :type list)
  (conformance :legacy)
  (visual '() :type list)
  (io '() :type list))

(defstruct run
  id
  subject
  version
  nixpkgs
  catalog-rev
  declaration-scopes
  (include-draft :unrecorded)
  max-level
  routes
  (backend :tty)
  engine
  capture-command
  probe
  standard-id
  environment
  e2e
  (results '() :type list))

(defun result-conformance-outcome (result)
  (if (eq :legacy (result-conformance result))
      (result-outcome result)
      (getf (result-conformance result) :outcome)))

(defun result-conformance-tier (result)
  (if (eq :legacy (result-conformance result))
      (result-tier result)
      (getf (result-conformance result) :tier)))

(defun observational-scaled-result-p (result)
  (and (not (result-leaked result)) (eq :unobservable (result-conformance-outcome result))
       (glyph-scaled-result-observation result)))

(defun reduction-results (results)
  (remove-if #'observational-scaled-result-p results))

(defun scaled-class-outcome (result)
  (let* ((observation (glyph-scaled-result-observation result))
         (outcome (and observation (consp (result-conformance result)) (not (result-leaked result))
                       (eq :unobservable (result-conformance-outcome result))
                       (glyph-scaled-class-outcome observation (result-subject result) (result-test-id result)))))
    (and outcome (handler-case (validate-glyph-scaled-observation observation nil nil) (data-error () nil))
         outcome)))

(defun uncounted-scaled-result-p (result)
  (and (observational-scaled-result-p result) (not (scaled-class-outcome result))))

(defun scored-results (results)
  (remove-if #'uncounted-scaled-result-p results))

(defun result-scored-outcome (result)
  (or (scaled-class-outcome result) (result-conformance-outcome result)))

(defun result-shown-outcome (result)
  (or (scaled-class-outcome result) (result-outcome result)))

(defun result-display-note (result)
  (let ((observation (glyph-scaled-result-observation result))
        (parts (note-parts (result-note result))))
    (if (and observation (eq :decided (getf observation :report-class))
             (glyph-scaled-subject-p (result-subject result)) (not (getf observation :fixture))
             (equal (first parts) (glyph-scaled-note observation)))
        (join-notes (cons (glyph-scaled-class-note observation (scaled-class-outcome result)) (rest parts)))
        (result-note result))))

(defun combined-scored-outcome (results)
  (combined-outcome (remove nil (mapcar #'result-scored-outcome (scored-results results)))))

(defun combined-conformance-outcome (results)
  (combined-outcome (remove nil (mapcar #'result-conformance-outcome (reduction-results results)))))

(defun combined-visual-outcome (observations)
  (let ((outcomes (mapcar (lambda (item) (getf item :outcome)) observations)))
    (cond ((member :visual-mismatch outcomes) :visual-mismatch)
          ((member :visual-unconfirmed outcomes) :visual-unconfirmed)
          (outcomes :visual-match))))

(defun project-result (result)
  (unless (eq :legacy (result-conformance result))
    (setf (result-outcome result) (or (result-conformance-outcome result)
                                    (combined-visual-outcome (result-visual result))
                                    :unobservable)
          (result-tier result) (or (result-conformance-tier result) 4)))
  result)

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

(defvar *executing-case-id* nil)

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

(defstruct (step-env (:conc-name env-))
  geometry
  case
  (required t)
  probe
  (routes '(:cpr :reply))
  forced-routes
  detection)

(defparameter *runner-routes* '(:transcript :child-input :cpr :grid :grid-attributes :checksum :print :decrqm :decrqss :decrqpsr :reply :glyph :glyph-scaled))

(defparameter *report-route-keys* '(:decrqm :decrqss :decrqpsr))

(defun decrqcra-answered-p (probe)
  (member (decrqcra-state probe) '(:calibrated :uncalibrated)))

(defun probe-level-allows-p (probe minimum)
  (let ((max-level (getf probe :max-level)))
    (or (null max-level) (>= max-level minimum))))

(defgeneric session-routes (session &optional probe))

(defmethod session-routes ((session session) &optional (probe (session-probe-result session)))
  (when (typep (session-transport session) 'transcript-transport)
    (return-from session-routes (transcript-routes (session-transport session))))
  (append '(:cpr)
          (if (ascii-screen-view session) '(:grid)
              (transport-grid-routes (session-transport session) probe))
          (and (decrqcra-calibration probe) (probe-level-allows-p probe 4) '(:checksum))
          (and (not (ascii-screen-view session)) (print-calibration probe) '(:print))
          (loop for route in *report-route-keys*
                when (and (eq :answered (getf probe route)) (probe-level-allows-p probe 3))
                  collect route)
          '(:reply)
          (when (glyph-calibration) '(:glyph))
          (when (glyph-scaled-calibration) '(:glyph-scaled))))

(defmethod session-routes ((session no-report-session) &optional probe)
  (declare (ignore probe))
  nil)

(defun route-spec-routes (spec)
  (if (listp spec) spec (list spec)))

(defun runner-route-spec-p (spec)
  (let ((routes (route-spec-routes spec)))
    (and routes
         (well-formed-list-p routes)
         (every (lambda (route) (member route *runner-routes*)) routes))))

(defun route-note (spec)
  (format nil "(:route ~(~S~))" spec))

(defun route-refused-p (route probe)
  (and (eq route :checksum)
       (eq :refused (getf probe :decrqcra))
       (probe-level-allows-p probe 4)))

(defun missing-route-outcome (specs env)
  (let ((probe (env-probe env))
        (routes (env-routes env)))
    (if (some (lambda (spec)
                (let ((missing (set-difference (route-spec-routes spec) routes)))
                  (and missing (every (lambda (route) (route-refused-p route probe)) missing))))
              specs)
        :refused-by-policy
        :unobservable)))

(defun no-route-note (specs)
  (format nil "no route: needs one of ~{~(~S~)~^, ~}" specs))

;; These programs identify as level 1 but consume DCS through ST. This
;; permits sending a status request. It says nothing about the reply.
;; Alacritty uses vte 0.15.0 (advance_dcs_passthrough and ansi.rs:hook).
;; st.c:tstrsequence and strhandle discard DCS. rxvt-unicode does the
;; same in src/command.C:process_dcs_seq via get_to_st.
(defparameter *dcs-framing-pins*
  '(("alacritty" :alacritty "/nix/store/n0lsxfjkd2csn6pk3rlavfp31n65i74b-alacritty-0.17.0")
    ("st" :st "/nix/store/swvqp9s1ck4id5zcmnn28cpzwal37pci-st-0.9.3")
    ("urxvt" :urxvt "/nix/store/bv6cvs80svpwcl02mj6431cz3vrjswwi-rxvt-unicode-9.31")))

(defun intensity-reply-pattern (value)
  (list :dcs :params '(1) :intermediate "$" :final #\r :payload (list :sgr-rendition value)))

(defun intensity-report-pattern (groups)
  ;; The two intensity resets have one observation, a literal SGR
  ;; request and a rendition matcher. Never promote a probe result to
  ;; a general route or run arbitrary :via sends on a level-1 terminal.
  (when (and (consp groups) (null (rest groups)))
    (loop for value in '(1 2)
          for pattern = (intensity-reply-pattern value)
          when (equal (first groups) (list :decrqss '(:send (:dcs "$qm")) (list :expect-reply pattern)))
            return pattern)))

(defun direct-status-case-p (case)
  (some (lambda (step)
          (or (member (first step) '(:expect-status :expect-invalid-status))
              (and (eq (first step) :via) (intensity-report-pattern (rest step)))))
        (case-steps case)))

(defun isolated-vt100-p (subject environment semantic-config e2e)
  ;; The original firmware can print bytes of an unfamiliar request.
  ;; A fresh, private simulator can exercise it without reusing the
  ;; screen. Sessions lack the startup and launch receipts below.
  (let ((package (getf (getf semantic-config :render-policy) :terminal-package))
        (flags (getf semantic-config :terminal-flags)))
    (and (equal subject "terminal-simulator-vt100")
         (eql 1 (getf e2e :schema)) (getf e2e :source-hash)
         (getf e2e :plan-hash) (getf e2e :launch-sha256)
         (equal '(24 80) (getf (getf e2e :startup) :geometry))
         (not (getf e2e :session-cases))
         (eq :vt100 (getf environment :terminal)) (eq :vt100 (getf semantic-config :terminal))
         (eq :m4-glyph (getf environment :render-profile))
         (eq :terminal-simulator-flat (getf flags :simulator))
         (eq :fresh-per-instance (getf flags :nvr)) (not (getf flags :avo))
         (equal "vt100" (getf package :program))
         (equal *vt100-flat-store* (getf environment :package-store))
         (equal *vt100-flat-store* (getf package :store)))))

(defun selected-dcs-probe (probe subject cap environment semantic-config e2e &optional case)
  (let* ((pin (assoc subject *dcs-framing-pins* :test #'equal))
         (package (getf (getf semantic-config :render-policy) :terminal-package)))
    (cond ((or cap (getf probe :max-level) (not (getf e2e :source-hash))
               (not (eql 1 (getf probe :level))) (not (eq :unanswered (getf probe :decrqss))))
           probe)
          ((and pin (eq (second pin) (getf environment :terminal))
                (eq (second pin) (getf semantic-config :terminal))
                (equal subject (getf package :program))
                (equal (third pin) (getf environment :package-store))
                (equal (third pin) (getf package :store)))
           (list* :dcs-framing (second pin) probe))
          ((and case (direct-status-case-p case)
                (isolated-vt100-p subject environment semantic-config e2e))
           (list* :isolated-status :vt100 probe))
          (t probe))))

(defun direct-report-query-p (route env &optional selector)
  ;; The probe asks about DEC mode 7, the scrolling margins and DECCIR.
  ;; A silent answer to one selector says little about a different one.
  ;; Try the authored request itself without advertising a route to :via,
  ;; detection, reset verification or any other test.
  (let ((probe (env-probe env)) (routes (env-routes env)))
    (and (member route *report-route-keys*)
         (eq :unanswered (getf probe route))
         (null (env-forced-routes env))
         (member :reply routes) (member :cpr routes)
         (probe-level-allows-p probe 3)
         ;; For the isolated simulator restrict the entire $q payload to
         ;; the catalogue's printable selectors. No caller-supplied string.
         (or (not (eq route :decrqss)) (control-strings-allowed-p probe)
             (and (not (getf probe :max-level))
                  (or (getf probe :dcs-framing)
                      (and (eq :vt100 (getf probe :isolated-status))
                           (member selector '("r" "m" "\"p" "\"q" "z" " q" ">4m" ">1t" "1,|" "2,}" "s")
                                   :test #'equal))))))))

(defun require-route (route env &optional selector)
  (unless (or (member route (env-routes env)) (direct-report-query-p route env selector))
    (values (missing-route-outcome (list route) env)
            (no-route-note (list route)))))

(defun read-origin-screen (session)
  (cond ((and *cursor-view* (eq session (cursor-view-session *cursor-view*)))
         (cursor-screen-reading *cursor-view*))
        ((typep (session-transport session) 'tmux-pane-mixin)
         (session-read-grid session))
        (t (values nil "No independent screen coordinates"))))

(defun expect-screen-position (session row col)
  ;; A region-relative cursor assertion denotes a particular physical
  ;; cell. Measure that cell without asking the broken position reporter.
  (destructuring-bind (top left) *screen-origin*
    (let ((target (list (+ top row -1) (+ left col -1))))
      (multiple-value-bind (grid problem) (read-origin-screen session)
        (let ((position (and grid (grid-cursor grid))))
          (cond ((or problem (not position))
                 (values :unobservable nil (cons :cursor target)
                         (or problem "The screen reader could not locate the cursor")))
                ((equal position target)
                 ;; :show-observation in the example uses the relative pair.
                 (values :pass (list :cursor row col) (list :cursor row col) nil 2))
                (t (values :fail (list :grid (cons :cursor position))
                           (list :grid (cons :cursor target)) "The cursor was in a different screen cell" 2))))))))

(defun expect-cursor (session arguments geometry)
  (unless (= 2 (length arguments))
    (step-fail ":expect-cursor takes ROW and COL, not ~S" arguments))
  (let ((row (resolve-position (first arguments) geometry))
        (col (resolve-position (second arguments) geometry)))
    (cond ((not (and row col))
           (values :unobservable nil (list :cursor (first arguments) (second arguments))
                   "the probe found no geometry to resolve the expected position"))
          ((consp *screen-origin*) (expect-screen-position session row col))
          (t
           (let ((expected (list :cursor row col)))
             (multiple-value-bind (actual-row actual-col) (session-cpr session)
               (cond ((null actual-row)
                      (values :unobservable nil expected "no CPR reply"))
                     ((and (= row actual-row) (= col actual-col))
                      (values :pass expected expected))
                     (t
                      (values :fail (list :cursor actual-row actual-col) expected)))))))))

(defun expect-reported-margin (session arguments env)
  ;; DECSLRM offers a status report first. If it is unavailable the
  ;; authored alternative requires a CPR. Require both the wire answer
  ;; and the independent physical location to support the same verdict.
  (unless (and (equal '(:cpr) (env-forced-routes env)) (equal '(1 11) arguments))
    (step-fail "unexpected cursor request in the side margin control"))
  (let ((start (length (session-io session))))
    (multiple-value-bind (outcome actual expected note)
        (expect-cursor session arguments (env-geometry env))
      (let ((column (third actual)))
        (when (and (eql 1 (second actual)) (typep column '(integer 1 80))
                   (equalp (encode-form (list :csi (format nil "1;~D" column) #\R))
                           (fenced-report-bytes (make-result :io (nthcdr start (session-ordered-io session)))
                                                (env-probe env) *cpr-request*)))
          (multiple-value-bind (grid problem) (read-origin-screen session)
            (let* ((where (and grid (not problem) (grid-cursor grid)))
                   (physical (second where)))
              (when (and (eql (first where) 1) (typep physical '(integer 1 80))
                         (or (= physical column) (= physical (+ column 9)))
                         (eq (= physical 20) (eq outcome :pass)))
                (return-from expect-reported-margin
                  (values outcome actual expected
                          (format nil "The screen independently showed the cursor in column ~D. The right margin should be at column 20."
                                  physical)
                          2))))))
        (values :unobservable nil expected
                (or note "The cursor report and the screen did not establish the same margin result"))))))

(defun reply-pattern-overlaps-p (pattern sentinel)
  (if (eq (first pattern) :or)
      (some (lambda (choice) (reply-pattern-overlaps-p choice sentinel)) (rest pattern))
      (pattern-overlaps-p pattern sentinel)))

(defun reply-sentinel (session pattern)
  (let ((da1 (reply-pattern-overlaps-p pattern *da1-reply-pattern*))
        (cpr (reply-pattern-overlaps-p pattern *cpr-reply-pattern*)))
    (when (and da1 cpr)
      (pattern-fail pattern "alternatives overlap both sentinels"))
    (when (or da1 cpr)
      (let* ((encoding (session-encoding session))
             (requests (decode encoding (make-decoder encoding)
                               (join-octets (reverse (session-unanswered session))))))
        (when (if da1 (some #'dsr-cpr-request-p requests)
                  (or (some #'da1-answerable-request-p requests) (some #'decid-request-p requests)))
          (protocol-fail "The request and reply pattern leave no usable sentinel"))
        (if da1 :cpr :da1)))))

(defun expect-reply (session arguments required &optional probe)
  (unless (= 1 (length arguments))
    (step-fail ":expect-reply takes one pattern, not ~S" arguments))
  (let ((pattern (first arguments)))
    (check-pattern pattern)
    (multiple-value-bind (replies sentinel-seen)
        (session-query session '() :sentinel (reply-sentinel session pattern))
      (let ((expected (list :reply pattern))
            (matching (match-any pattern replies))
            ;; A malformed CPR can have been discarded by the CSI
            ;; decoder. Check the fenced bytes before drawing the demo.
            (malformed (and probe sentinel-seen (not replies) (typep session 'session)
                            (cpr-expectation-p pattern)
                            (fenced-negative-cpr (make-result :io (session-ordered-io session)) probe))))
        (cond (malformed (values :fail (second malformed) expected (third malformed)))
              (matching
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

(defparameter *cell-attributes* '(:bold :underline :blink :reverse :protected :invisible))

(defun attribute-set (attributes)
  (remove-if-not (lambda (attribute) (member attribute attributes)) *cell-attributes*))

(defun clause-attributes-tail-p (clause)
  (and (eq (first clause) :cell)
       (= 6 (length clause))
       (member (fifth clause) '(:attrs :attrs-include))))

(defun clause-includes-attributes-p (clause)
  (and (clause-attributes-tail-p clause) (eq (fifth clause) :attrs-include)))

(defun clause-without-attributes (clause)
  (if (clause-attributes-tail-p clause) (subseq clause 0 4) clause))

(defun clause-attributes (clause)
  (and (clause-attributes-tail-p clause) (sixth clause)))

(defun runner-grid-clause-p (clause)
  (and (consp clause)
       (well-formed-list-p clause)
       (grid-clause-p (clause-without-attributes clause))
       (or (not (clause-attributes-tail-p clause))
           (let ((attributes (sixth clause)))
             (and (well-formed-list-p attributes)
                  (or attributes (not (clause-includes-attributes-p clause)))
                  (every (lambda (attribute) (member attribute *cell-attributes*)) attributes))))))

(defun resolve-grid-clause (clause geometry)
  (destructuring-bind (kind &rest arguments) clause
    (ecase kind
      (:row (list :row
                  (resolve-position (first arguments) geometry)
                  (string-right-trim " " (second arguments))))
      (:cell (append (list :cell
                           (resolve-position (first arguments) geometry)
                           (resolve-position (second arguments) geometry)
                           (third arguments))
                     (and (clause-attributes-tail-p clause)
                          (list (fifth clause) (attribute-set (clause-attributes clause))))))
      (:cursor (list :cursor
                     (resolve-position (first arguments) geometry)
                     (resolve-position (second arguments) geometry))))))

(defun grid-clause-resolved-p (clause)
  (destructuring-bind (kind &rest arguments) (clause-without-attributes clause)
    (declare (ignore kind))
    (every #'identity arguments)))

(defun observe-grid-clause (grid clause)
  (destructuring-bind (kind row &rest arguments) clause
    (ecase kind
      (:row (list :row row (grid-row-text grid row)))
      (:cell (list :cell row (first arguments) (grid-cell grid row (first arguments))))
      (:cursor (cons :cursor (grid-cursor grid))))))

(defun clauses-unreadable-character (clauses)
  (dolist (clause clauses)
    (destructuring-bind (kind &rest arguments) clause
      (let ((text (case kind (:row (second arguments)) (:cell (third arguments)))))
        (when (and (eq kind :cell) (/= 1 (length text)))
          (return (if (string= text "") "a wide character's spacer" "a multi-character cell")))
        (let ((unreadable (and text (checksum-unreadable-character text))))
          (when unreadable
            (return (format nil "U+~4,'0X" (char-code unreadable)))))))))

(defun calibrated-attributes (calibration)
  (let ((bits (getf calibration :attributes)))
    (append (and (well-formed-list-p bits)
                 (loop for (attribute) on bits by #'cddr collect attribute))
            (and (getf calibration :protected) '(:protected)))))

(defun checksum-unreadable-attribute (clauses calibration)
  (let ((readable (calibrated-attributes calibration)))
    (dolist (clause clauses)
      (dolist (attribute (clause-attributes clause))
        (unless (member attribute readable)
          (return-from checksum-unreadable-attribute attribute))))))

(defun checksum-unreadable-note (clauses calibration)
  (let ((character (clauses-unreadable-character clauses))
        (attribute (checksum-unreadable-attribute clauses calibration)))
    (cond (character (format nil "checksum route cannot read ~A" character))
          (attribute (format nil "checksum route cannot read the ~(~A~) attribute on this terminal"
                             attribute)))))

(defun no-grid-note (probe)
  (format nil "grid assertions skipped: no route: needs one of :grid, :checksum (~:[the backend has no grid readback~;~:*--max-level ~D hides DECRQCRA~])"
          (and (decrqcra-calibration probe)
               (not (probe-level-allows-p probe 4))
               (getf probe :max-level))))

(defun print-route-reason (session clauses env)
  (or (print-route-refusal session)
      (print-unreadable-note session clauses (print-calibration (env-probe env)))))

(defun grid-step-route (session clauses env)
  (let ((routes (env-routes env))
        (forced (env-forced-routes env)))
    (flet ((checksum-or-reason ()
             (let ((reason (checksum-unreadable-note clauses (decrqcra-calibration (env-probe env)))))
               (if reason (values nil reason) :checksum)))
           (print-or-reason ()
             (let ((reason (print-route-reason session clauses env)))
               (if reason (values nil reason) :print))))
      (cond ((member :grid-attributes forced) :grid-attributes)
            ((member :grid forced) :grid)
            ((member :checksum forced) (checksum-or-reason))
            ((member :print forced) (print-or-reason))
            (forced (if (member :grid routes) :grid nil))
            ((and (member :grid-attributes routes) (some #'clause-attributes-tail-p clauses)) :grid-attributes)
            ((member :grid routes) :grid)
            ((member :checksum routes) (checksum-or-reason))
            ((and (member :print routes) (null (print-route-reason session clauses env))) :print)
            ((route-refused-p :checksum (env-probe env))
             (values nil "grid assertions skipped: the terminal's policy refuses DECRQCRA"
                     :refused-by-policy))
            ((member :print routes) (print-or-reason))
            (t nil)))))

(defun grid-observed-clauses (grid clauses)
  (mapcar (lambda (clause) (observe-grid-clause grid (clause-without-attributes clause))) clauses))

(defun checksum-observed-clauses (grid attributes clauses)
  (mapcar (lambda (clause)
            (let ((observed (observe-grid-clause grid (clause-without-attributes clause))))
              (if (clause-attributes-tail-p clause)
                  (let ((seen (attribute-set (cdr (assoc (list (second clause) (third clause)) attributes
                                                         :test #'equal)))))
                    (append observed
                            (if (and (clause-includes-attributes-p clause)
                                     (subsetp (clause-attributes clause) seen))
                                (list :attrs-include (clause-attributes clause))
                                (list :attrs seen))))
                  observed)))
          clauses))

(defparameter *attribute-inclusion-note*
  "an :attrs-include expectation needs each cell's whole attribute set, which only the :grid-attributes route reports; the ~(~A~) route cannot show one attribute apart from the others")

(defun grid-attribute-clauses (grid clauses)
  (let ((rows (grid-attributes grid)))
    (unless rows (return-from grid-attribute-clauses nil))
    (loop for clause in clauses
          when (clause-attributes-tail-p clause)
            collect (let* ((row (second clause)) (col (third clause))
                           (cells (and (<= 1 row (length rows)) (svref rows (1- row)))))
                      (unless (and cells (<= 1 col (length cells)) (not (eq :unread (svref cells (1- col)))))
                        (return-from grid-attribute-clauses nil))
                      (cons (list row col) (svref cells (1- col)))) into styles
          finally (return (checksum-observed-clauses grid styles clauses)))))

(defparameter *blank-style-note* "The style chart cannot show all attributes of a blank cell.")

(defun hidden-chart-blink-p ()
  ;; Rio retains the blink bit without displaying it. In this case the
  ;; stimulus sets it, so only a contradiction in a visible field counts.
  (and (eq :rio (first *selected-text-observer*)) *style-chart-view*
       (equal *rendition-reset-id* (cursor-view-case-id *style-chart-view*))))

(defun blank-style-note-p (part)
  ;; An unsuccessful read-only :via branch includes its route name in
  ;; the same note part as the observation that stopped it.
  (or (equal part *blank-style-note*)
      (equal part (format nil "~A unavailable: ~A" (route-note :grid-attributes) *blank-style-note*))))

(defun expect-chart-grid (grid clauses)
  ;; A bare space cannot show whether a bold or blinking glyph would
  ;; have been drawn. Retain its character check and every other cell.
  (let* ((checked (loop for clause in clauses
                        collect (if (and (not *reverse-erase-rows*) (eq :cell (first clause))
                                         (equal " " (grid-cell grid (second clause) (third clause))))
                                    (clause-without-attributes clause) clause)))
         (partial (not (equal checked clauses)))
         (observed (grid-attribute-clauses grid checked))
         (note (and partial *blank-style-note*)))
    (cond ((not observed) (values :unobservable nil (cons :grid clauses) "Incomplete style chart"))
          ((not (equal checked observed))
           (values :fail (cons :grid observed) (cons :grid checked) note 2))
          (partial (values :unobservable nil (cons :grid clauses) note))
          ((hidden-chart-blink-p)
           (values :unobservable nil (cons :grid clauses)
                   "Rio's style chart cannot show whether the reset cleared the stored blink attribute."))
          (t (values :pass (cons :grid observed) (cons :grid checked) nil 2)))))

(defun expect-cursor-view (view clauses read-other-cells)
  ;; The text reader (if needed) must leave the screen unchanged.
  ;; A missing calibration keeps the original, less capable route.
  (let ((other nil))
    (multiple-value-bind (position problem)
        (cursor-view-read view (lambda () (setf other (multiple-value-list (funcall read-other-cells)))))
      (cond ((and problem (eq (first other) :fail)) (values-list other))
            (problem (values :unobservable nil (cons :grid clauses) problem))
            ;; Even an unreadable text cell cannot excuse a demonstrated
            ;; cursor mismatch. A matching cursor alone cannot pass it.
            ((and other (not (member (first other) '(:pass :fail))))
             (let ((expected (assoc :cursor clauses)) (observed (cons :cursor position)))
               (if (equal expected observed)
                   (values-list other)
                   (values :fail (list :grid observed) (list :grid expected)
                           (fourth other) 2 (sixth other)))))
            (t (let* ((cells (rest (second other)))
                      (observed (loop for clause in clauses
                                      collect (if (eq :cursor (first clause))
                                                  (cons :cursor position) (pop cells))))
                      (outcome (if (equal clauses observed) :pass :fail)))
                 (values outcome (cons :grid observed) (cons :grid clauses) (fourth other) 2 (sixth other))))))))

(defun missing-protection-reason (session env clauses route reason)
  ;; Preserve the full reader when possible. A refused checksum or
  ;; a failed calibration is never permission to try another route.
  (case route
    (:grid "native screen copy cannot show the protected attribute")
    (:grid-attributes (transport-grid-refusal (session-transport session) clauses))
    ((nil) (and (member :print (env-routes env)) (not (member :checksum (env-routes env))) reason))))

(defun expect-erase-text (clauses missing read-text)
  ;; A contradiction settles the test. Matching text says nothing
  ;; about the protection flags still stored on the retained cells.
  (multiple-value-bind (outcome observed expected note tier routes) (funcall read-text)
    (cond ((not (member outcome '(:pass :fail)))
           (values outcome observed expected note tier routes))
          ((or (/= (length clauses) (length (rest observed)))
               (not (every (lambda (c) (native-text-clause-p c nil)) (rest observed))))
           (values :unobservable nil (cons :grid clauses) "native screen copy failed: incomplete text"))
          (t (values (if (eq outcome :fail) :fail :unobservable)
                     observed expected missing tier routes)))))

(defun expect-grid (session arguments env)
  (unless (and arguments (every #'runner-grid-clause-p arguments))
    (step-fail ":expect-grid takes (:row R TEXT), (:cell R C TEXT [:attrs (ATTRIBUTE…) | :attrs-include (ATTRIBUTE…)]) or (:cursor R C) clauses, not ~S"
               arguments))
  (let ((clauses (mapcar (lambda (clause) (resolve-grid-clause clause (env-geometry env))) arguments)))
    (when *screen-origin*
      ;; Never fall back to a relative report or skip the accompanying
      ;; text checks when the independent observer cannot read the grid.
      (return-from expect-grid
        (multiple-value-bind (grid problem) (read-origin-screen session)
          (if (or problem (not grid) (not (grid-cursor grid)))
              (values :unobservable nil (cons :grid clauses)
                      (or problem "The screen reader could not locate the cursor"))
              (let ((actual (grid-observed-clauses grid clauses)))
                (values (if (equal actual clauses) :pass :fail)
                        (cons :grid actual) (cons :grid clauses) nil 2))))))
    (when (and *cursor-view* (eq session (cursor-view-session *cursor-view*))
               (not (env-forced-routes env)) (assoc :cursor clauses)
               (every #'grid-clause-resolved-p clauses))
      (let ((other (remove :cursor arguments :key #'first)))
        (cond ((cursor-view-reference *cursor-view*)
               (return-from expect-grid
                 (expect-cursor-view *cursor-view* clauses
                                     (lambda () (if other (expect-grid session other env) (values))))))
              ((and (not other) (cursor-view-problem *cursor-view*))
               (return-from expect-grid
                 (values :no-grid nil nil
                         (format nil "cursor image calibration failed: ~A" (cursor-view-problem *cursor-view*))))))))
    (multiple-value-bind (route reason skip-outcome) (grid-step-route session clauses env)
      (when (and (not (env-forced-routes env)) (not skip-outcome)
                 (some #'clause-attributes-tail-p clauses) (every #'grid-clause-resolved-p clauses))
        (let* ((plain (selective-erase-text clauses))
               (missing (and plain (missing-protection-reason session env clauses route reason))))
          (when (and missing (member (grid-step-route session plain env) '(:grid :print)))
            (return-from expect-grid
              (expect-erase-text clauses missing (lambda () (expect-grid session plain env)))))))
      (cond ((and (null route) (intersection '(:grid :checksum :print) (env-forced-routes env)))
             (values :unobservable nil (cons :grid clauses) reason))
            ((null route)
             (values (if (eq skip-outcome :refused-by-policy) :no-grid-refused :no-grid)
                     nil nil (or reason (no-grid-note (env-probe env)))))
            ((notevery #'grid-clause-resolved-p clauses)
             (values :unobservable nil (cons :grid arguments)
                     "the probe found no geometry to resolve the expected positions"))
            ((and (not (eq route :grid-attributes)) (some #'clause-includes-attributes-p clauses))
             (values :unobservable nil (cons :grid clauses) (format nil *attribute-inclusion-note* route)))
            ((and (member route '(:grid :grid-attributes))
                  (transport-grid-refusal (session-transport session) clauses))
             (let ((reason (transport-grid-refusal (session-transport session) clauses)))
               (if (env-forced-routes env)
                   (values :unobservable nil (cons :grid clauses) reason)
                   (values :no-grid nil nil reason))))
            ((member route '(:grid :grid-attributes))
             (multiple-value-bind (grid problem)
                 (let ((*style-chart-clauses* (and (eq route :grid-attributes) clauses)))
                   (session-read-grid session))
               (cond (problem (values :unobservable nil (cons :grid clauses) problem))
                     ((and (find :cursor clauses :key #'first) (not (and grid (grid-cursor grid))))
                      (values :unobservable nil (cons :grid clauses)
                              "the grid backend has no cursor position"))
                     ((and (eq route :grid-attributes) grid *style-chart-view*)
                      (expect-chart-grid grid clauses))
                     ((eq route :grid-attributes)
                      (let ((observed (and grid (grid-attribute-clauses grid clauses))))
                        (if observed
                            (values (if (equal observed clauses) :pass :fail)
                                    (cons :grid observed) (cons :grid clauses) nil 2)
                            (values :unobservable nil (cons :grid clauses)
                                    "the grid backend has no attributes for the requested cells"))))
                     (t (let* ((plain (mapcar #'clause-without-attributes clauses))
                               (observed (grid-observed-clauses grid plain)))
                          (values (if (equal observed plain) :pass :fail)
                                  (cons :grid observed)
                                  (cons :grid plain)
                                  nil
                                  2
                                  (and (some #'clause-attributes-tail-p clauses)
                                       "attribute expectations skipped: the grid backend reports no attributes")))))))
            ((eq route :print) (expect-print-grid session clauses env))
            (t (expect-checksum-grid session clauses env))))))

(defparameter *relative-cursor-note*
  "cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset")

(defun cursor-clause-p (clause)
  (eq (first clause) :cursor))

(defun origin-mode-reset-p (session env)
  (and (member :decrqm (env-routes env))
       (member (query-mode session '(:dec 6)) '(2 4))))

(defun expect-checksum-grid (session clauses env)
  (let* ((cursor-readable (or (notany #'cursor-clause-p clauses) (origin-mode-reset-p session env)))
         (queried (if cursor-readable clauses (remove-if #'cursor-clause-p clauses)))
         (notes (join-notes (list (route-note :checksum) (unless cursor-readable *relative-cursor-note*)))))
    (if (null queried)
        (if (env-forced-routes env)
            (values :unobservable nil (cons :grid clauses) *relative-cursor-note*)
            (values :no-grid nil nil *relative-cursor-note*))
        (multiple-value-bind (grid attributes problem alternatives)
            (checksum-grid session queried (decrqcra-calibration (env-probe env)))
          (if (null grid)
              (values :unobservable nil (cons :grid queried) (checksum-grid-problem-text problem) nil notes)
              (let* ((observed (checksum-observed-clauses grid attributes queried))
                     (outcome (if (equal observed queried) :pass :fail)))
                (values outcome
                        (cons :grid observed)
                        (cons :grid queried)
                        (and (eq outcome :fail) alternatives
                             (join-notes (mapcar #'checksum-alternative-text alternatives)))
                        2 notes)))))))

(defun expect-print-grid (session clauses env)
  (let* ((cursor-readable (or (notany #'cursor-clause-p clauses)
                              (if (member :decrqm (env-routes env))
                                  (origin-mode-reset-p session env)
                                  (not (print-origin-set-p session)))))
         (queried (if cursor-readable clauses (remove-if #'cursor-clause-p clauses)))
         (notes (join-notes (list (route-note :print) (unless cursor-readable *print-relative-cursor-note*)))))
    (if (null queried)
        (if (env-forced-routes env)
            (values :unobservable nil (cons :grid clauses) *print-relative-cursor-note*)
            (values :no-grid nil nil *print-relative-cursor-note*))
        (multiple-value-bind (observed problem contradicted)
            (let ((view (tab-selection-view session :urxvt)))
              (cond ((eq session *xterm-space-session*) (xterm-space-grid session queried))
                    ((and view (every (lambda (x) (and (eq :cell (first x)) (= 4 (length x)))) queried))
                     (multiple-value-bind (grid problem) (read-tab-print view)
                       (values (when grid (grid-observed-clauses grid queried)) problem)))
                    (t (print-grid session queried (print-calibration (env-probe env)) (first (env-geometry env))))))
          (cond (contradicted
                 (values :fail (cons :grid observed) (cons :grid contradicted) problem 2 notes))
                ((and problem (env-forced-routes env))
                 (values :unobservable nil (cons :grid queried) problem nil notes))
                (problem (values :no-grid nil nil problem nil notes))
                (t (values (if (equal observed queried) :pass :fail)
                           (cons :grid observed) (cons :grid queried) nil 2 notes)))))))

(defparameter *mode-state-codes*
  '((0 . :not-recognised) (1 . :set) (2 . :reset) (3 . :permanently-set) (4 . :permanently-reset)))

(defun mode-spec-p (mode)
  (and (consp mode)
       (well-formed-list-p mode)
       (= 2 (length mode))
       (member (first mode) '(:dec :ansi))
       (typep (second mode) '(integer 0))))

(defun accepted-mode-states (spec)
  (if (consp spec) (rest spec) (list spec)))

(defun mode-state-keyword-p (state)
  (rassoc state *mode-state-codes*))

(defun mode-state-spec-p (spec)
  (or (mode-state-keyword-p spec)
      (and (consp spec)
           (well-formed-list-p spec)
           (eq (first spec) :one-of)
           (rest spec)
           (every #'mode-state-keyword-p (rest spec)))))

(defun mode-name (mode)
  (format nil "~:[~;?~]~D" (eq (first mode) :dec) (second mode)))

(defun mode-state-words (state)
  (substitute #\Space #\- (string-downcase (symbol-name state))))

(defun expect-mode (session arguments env)
  (unless (and (= 2 (length arguments))
               (mode-spec-p (first arguments))
               (mode-state-spec-p (second arguments)))
    (step-fail ":expect-mode takes (:dec N) or (:ansi N) and a state (~{~(~S~)~^ ~} or (:one-of …)), not ~S"
               (mapcar #'cdr *mode-state-codes*) arguments))
  (destructuring-bind (mode state) arguments
    (let ((expected (list :mode mode state)))
      (multiple-value-bind (outcome note) (require-route :decrqm env)
        (if outcome
            (values outcome nil expected note)
            (let ((ps (query-mode session mode)))
              (if (null ps)
                  (values :unobservable nil expected "DECRQM not answered")
                  (let ((observed-state (or (cdr (assoc ps *mode-state-codes*)) :unknown)))
                    (values (if (member observed-state (accepted-mode-states state)) :pass :fail)
                            (list :mode mode observed-state ps)
                            expected)))))))))

(defun selector-parts (selector)
  (let* ((final-position (1- (length selector)))
         (private-end (or (position-if-not (lambda (char) (find char "<=>?")) selector
                                           :end final-position)
                          final-position)))
    (values (subseq selector 0 private-end)
            (remove-if-not (lambda (char) (<= #x20 (char-code char) #x2F))
                           (subseq selector private-end final-position))
            (char selector final-position))))

(defun payload-control (payload)
  (let ((controls (feed-parser (make-reply-parser)
                               (join-octets (list (encode-form '(:bytes 27 91))
                                                  (encode-form (list :text payload)))))))
    (and (= 1 (length controls))
         (eq :csi (control-kind (first controls)))
         (first controls))))

(defun sgr-set-params-p (params)
  (and (consp params) (eq (first params) :sgr-set)))

(defun sgr-colour-group (group)
  (if (and (member (first group) '(38 48 58))
           (eql (second group) 2) (= (length group) 6)
           (member (third group) '(nil 0)))
      (append (subseq group 0 2) (cdddr group))
      group))

(defun sgr-set (params)
  (let ((present (if (member (first params) '(0 nil)) (rest params) params))
        (groups '()))
    (loop while present
          for item = (pop present)
          do (cond ((consp item) (push (sgr-colour-group item) groups))
                   ((and (member item '(38 48 58))
                         (member (first present) '(2 5))
                         (>= (length present) (if (= (first present) 2) 4 2)))
                    (let ((count (if (= (first present) 2) 4 2)))
                      (push (cons item (subseq present 0 count)) groups)
                      (setf present (nthcdr count present))))
                   (item (push item groups))))
    (sort (mapcar #'prin1-to-string groups) #'string<)))

(defun status-pattern (selector options)
  (multiple-value-bind (private intermediate final) (selector-parts selector)
    (destructuring-bind (&key (params nil params-p) (final final) (private private)
                           (intermediate intermediate))
        options
      (append (list :csi :private private :intermediate intermediate :final final)
              (and params-p (not (sgr-set-params-p params)) (list :params params))))))

(defun status-matches-p (control selector options)
  (let ((params (getf options :params)))
    (and control
         (match-reply (status-pattern selector options) control)
         (or (not (sgr-set-params-p params))
             (equal (sgr-set (control-params control))
                    (sgr-set (rest params)))))))

(defun status-arguments-p (arguments)
  (and arguments
       (stringp (first arguments))
       (plusp (length (first arguments)))
       (step-options-p (rest arguments) '(:params :final :private :intermediate))))

(defun check-status-options (selector options)
  (destructuring-bind (&key (params nil params-p) final private intermediate) options
    (unless (and (typep final '(or null character))
                 (typep private '(or null string))
                 (typep intermediate '(or null string))
                 (or (not params-p) (well-formed-list-p params)))
      (step-fail ":expect-status ~S has a malformed option in ~S" selector options))
    (unless (sgr-set-params-p params)
      (check-pattern (status-pattern selector options)))))

(defun query-status-observation (session selector)
  (multiple-value-bind (payload validity) (query-status session selector)
    (and payload (list :status selector payload (list :validity validity)))))

(defun expect-status (session arguments env)
  (unless (status-arguments-p arguments)
    (step-fail ":expect-status takes SELECTOR &key params final private intermediate, not ~S" arguments))
  (destructuring-bind (selector &rest options) arguments
    (check-status-options selector options)
    (let ((expected (list* :status selector options)))
      (multiple-value-bind (outcome note) (require-route :decrqss env selector)
        (if outcome
            (values outcome nil expected note)
            (let ((observed (query-status-observation session selector)))
              (cond ((null observed)
                     (values :unobservable nil expected "DECRQSS not answered"))
                    ((and (string= "" (third observed))
                          (eql 0 (second (fourth observed))))
                     (values (if (env-required env) :unsupported :not-applicable)
                             observed expected "DECRQSS cannot report this setting"))
                    ((status-matches-p (payload-control (third observed)) selector options)
                     (values :pass observed expected))
                    (t (values :fail observed expected)))))))))

(defun expect-invalid-status (session arguments env)
  (unless (and (= 1 (length arguments)) (stringp (first arguments)) (plusp (length (first arguments))))
    (step-fail ":expect-invalid-status takes one SELECTOR string, not ~S" arguments))
  (let* ((selector (first arguments))
         (expected (list :status selector :empty)))
    (multiple-value-bind (outcome note) (require-route :decrqss env selector)
      (if outcome
          (values outcome nil expected note)
          (let ((observed (query-status-observation session selector)))
            (cond ((null observed)
                   (values :unobservable nil expected "DECRQSS not answered"))
                  ((string= "" (third observed))
                   (values :pass observed expected))
                  (t (values :fail observed expected))))))))

(defparameter *cursor-report-keys*
  '(:row :col :page :origin :pending-wrap :attrs :gl :gr :g0 :g1 :g2 :g3 :charset-sizes :protected :ss2 :ss3))

(defparameter *rendition-bits* '(:bold :underline :blink :reverse))

(defun split-designators (designators)
  (loop with position = 0
        while (< position (length designators))
        collect (let ((end (if (<= #x20 (char-code (char designators position)) #x2F)
                               (min (length designators) (+ position 2))
                               (1+ position))))
                  (prog1 (subseq designators position end)
                    (setf position end)))))

(defun bit-flag (value bit)
  (and (integerp value) (logbitp bit value)))

(defun decode-cursor-report (fields)
  (destructuring-bind (&key row col page rendition attributes flags gl gr sizes designators &allow-other-keys)
      fields
    (let ((designations (split-designators (or designators ""))))
      (list :row row :col col :page page
            :protected (bit-flag attributes 0)
            :ss2 (bit-flag flags 1)
            :ss3 (bit-flag flags 2)
            :origin (bit-flag flags 0)
            :pending-wrap (bit-flag flags 3)
            :attrs (loop for attribute in *rendition-bits*
                         for bit from 0
                         when (bit-flag rendition bit)
                           collect attribute)
            :gl gl :gr gr
            :g0 (nth 0 designations) :g1 (nth 1 designations)
            :g2 (nth 2 designations) :g3 (nth 3 designations)
            :charset-sizes (and (integerp sizes)
                                (loop for bit below 4 collect (if (logbitp bit sizes) 96 94)))))))

(defun resolve-cursor-report-expectation (options geometry)
  (loop for (key value) on options by #'cddr
        append (list key (case key
                           ((:row :col) (resolve-position value geometry))
                           (:attrs (attribute-set value))
                           ((:origin :protected :ss2 :ss3) (and value t))
                           (:pending-wrap (and value t))
                           (t value)))))

(defun expect-cursor-report (session arguments env)
  (unless (and arguments (step-options-p arguments *cursor-report-keys*))
    (step-fail ":expect-cursor-report takes keywords ~{~(~S~)~^ ~}, not ~S" *cursor-report-keys* arguments))
  (let* ((wanted (resolve-cursor-report-expectation arguments (env-geometry env)))
         (expected (cons :cursor-report wanted)))
    (multiple-value-bind (outcome note) (require-route :decrqpsr env)
      (cond (outcome (values outcome nil expected note))
            ((loop for (key value) on wanted by #'cddr
                   thereis (and (member key '(:row :col)) (null value)))
             (values :unobservable nil expected
                     "the probe found no geometry to resolve the expected position"))
            (t
             (multiple-value-bind (fields control) (query-presentation session 1)
               (cond
                 ((null control)
                  (values :unobservable nil expected "DECRQPSR not answered"))
                 ((null fields)
                  (values :fail (list :cursor-report :unparsed (or (control-payload control) ""))
                          expected "the DECCIR reply did not parse"))
                 (t
                   (let* ((decoded (decode-cursor-report fields))
                          (observed (cons :cursor-report
                                          (loop for (key) on wanted by #'cddr
                                                append (list key (getf decoded key))))))
                     (values (if (equal observed expected) :pass :fail) observed expected))))))))))

(defun resolve-tab-stops (spec geometry)
  (if (and (consp spec) (eq (first spec) :every))
      (let ((columns (second geometry)))
        (and columns
             (loop for column from (1+ (second spec)) to columns by (second spec)
                   collect column)))
      (let ((columns (mapcar (lambda (column) (resolve-position column geometry)) spec)))
        (and (every #'identity columns) columns))))

(defun tab-stops-spec-p (spec)
  (and (well-formed-list-p spec)
       (or (and (= 2 (length spec)) (eq (first spec) :every) (typep (second spec) '(integer 1)))
           (every (lambda (column) (or (integerp column) (consp column))) spec))))

(defun restored-tab-contradicted-p (session env columns)
  ;; The assertion about the restored stops has a necessary consequence:
  ;; HT from column 1 must reach column 5. A jump to the right edge is
  ;; evidence against restoration only if setting the stop directly works
  ;; in the very same instance. Check this last, before the authored RIS.
  ;; Agreement with a partial walk cannot establish the full list.
  (let ((probe (env-probe env)) (case (env-case env)))
    (when (and case (equal (ttest-case-id case) "dec-vt320/reports/decrsps-restores-tab-stops#reported")
               (equal (ttest-case-restore case) '((:send (:esc "c"))))
               (equal (case-steps case) '((:send (:csi "3" #\g) (:dcs "2$t5/12/30"))
                                          (:expect-tab-stops (5 12 30))))
               (equal columns '(5 12 30)) (equal (env-geometry env) '(24 80))
               (member :cpr (env-routes env)) (not (env-forced-routes env))
               (not (getf probe :max-level)) (eq :unanswered (getf probe :decrqpsr))
               (typep session 'session))
      (let* ((io (session-ordered-io session)) (sent (make-result :io io)))
        (when (and (equalp (first (case-wire-events sent))
                           (wire-event :tx '(:csi "3" #\g) '(:dcs "2$t5/12/30")))
                   (equalp #() (fenced-report-bytes sent probe '(:csi "2$" #\w))))
          (flet ((at-column (column)
                   (let ((start (length (session-io session))))
                     (multiple-value-bind (row col) (session-cpr session)
                       (and (eql row 3) (eql col column)
                            (equalp (encode-form (list :csi (format nil "3;~D" column) #\R))
                                    (fenced-report-bytes
                                     (make-result :io (nthcdr start (session-ordered-io session)))
                                     probe *cpr-request*)))))))
            (session-send session '(:csi "3;1" #\H))
            (when (at-column 1)
              (session-send session '(:c0 :ht))
              (when (at-column 80)
                (session-send session '(:csi "3;5" #\H) '(:esc "H") '(:csi "3;1" #\H))
                (when (at-column 1)
                  (session-send session '(:c0 :ht))
                  (at-column 5))))))))))

(defun expect-tab-stops (session arguments env)
  (unless (and (= 1 (length arguments)) (tab-stops-spec-p (first arguments)))
    (step-fail ":expect-tab-stops takes (COL…) or ((:every N)), not ~S" arguments))
  (let* ((columns (resolve-tab-stops (first arguments) (env-geometry env)))
         (expected (list :tab-stops columns)))
    (multiple-value-bind (outcome note) (require-route :decrqpsr env)
      (cond (outcome (values outcome nil expected note))
            ((and (null columns) (not (equal (first arguments) '())))
             (values :unobservable nil (list :tab-stops (first arguments))
                     "the probe found no geometry to resolve the expected tab stops"))
            (t
             (multiple-value-bind (reported control) (query-presentation session 2)
               (cond ((and (null control) (restored-tab-contradicted-p session env columns))
                      (values :fail '(:cursor 3 80) '(:cursor 3 5)
                              "After restoring the stops, Tab reached column 80. After explicitly setting a stop at column 5, the same Tab reached column 5."
                              2))
                     ((null control)
                      (values :unobservable nil expected "DECRQPSR not answered"))
                     ((and (null reported) (plusp (length (or (control-payload control) ""))))
                      (values :fail (list :tab-stops :unparsed (control-payload control)) expected
                              "the DECTABSR reply did not parse"))
                     ((equal reported columns)
                      (values :pass (list :tab-stops reported) expected))
                     (t (values :fail (list :tab-stops reported) expected)))))))))

(defparameter *checksum-pid* 11)
(defparameter *checksum-other-pid* 12)

(defun rectangle-spec (spec)
  (if (and (consp spec) (eq (first spec) :rect)) (rest spec) spec))

(defun checksum-rectangle-p (spec)
  (let ((rectangle (rectangle-spec spec)))
    (and (well-formed-list-p rectangle) (= 4 (length rectangle)))))

(defun resolve-rectangle (spec geometry)
  (let ((corners (mapcar (lambda (position) (resolve-position position geometry))
                         (rectangle-spec spec))))
    (and (every #'identity corners) corners)))

(defun checksum-arguments-p (arguments)
  (and arguments
       (checksum-rectangle-p (first arguments))
       (step-options-p (rest arguments) '(:equals :differs-from :reply-shape))
       (= 2 (length (rest arguments)))
       (destructuring-bind (&key (equals nil equals-p) (differs-from nil differs-p) reply-shape)
           (rest arguments)
         (cond (equals-p (checksum-rectangle-p equals))
               (differs-p (checksum-rectangle-p differs-from))
               (t (eq reply-shape t))))))

(defparameter *checksum-report-tests*
  '(("dec-vt420/checksum/decrqcra-echoes-request-id" . :pid)
    ("dec-vt420/checksum/decrqcra-same-text-same-sum" . :equals)
    ("dec-vt420/checksum/decrqcra-one-cell-changes-sum" . :differs-from)))

;; WezTerm 0-unstable-2026-11-08. The pinned source has two distinct
;; reasons for silence. CSI ... $ w falls through parse_next to
;; Unspecified (wezterm-escape-parser/src/csi.rs:1832-1995,2973).
;; term/src/terminalstate/performer.rs:577 only logs it. CSI ... * y
;; has a handler in terminalstate/mod.rs:2188 but config/src/config.rs:269
;; disables it by default. Neither of our two launch profiles enables it.
(defvar *selected-wezterm-reports* nil)

(defun wezterm-report-build-p (subject cap probe environment)
  (and (member subject '("wezterm" "wezterm-kitty-keyboard") :test #'equal)
       (not cap) (not (getf probe :max-level))
       (eq :wezterm (getf environment :terminal))
       (equal *wezterm-store* (getf environment :package-store))
       (equal "wezterm-0-unstable-2026-11-08" (getf environment :version))
       (equal "WezTerm 0-unstable-2026-11-08" (getf probe :xtversion))
       (equal "?65;4;6;18;22;52c" (getf probe :da1))
       (eql 5 (getf probe :level))))

(defun checksum-route-outcome (env)
  (let ((probe (env-probe env)))
    (cond ((not (probe-level-allows-p probe 4))
           (values :unobservable (no-route-note '(:checksum))))
          ((or (eq :refused (getf probe :decrqcra)) (policy-refuses-checksum-p (getf probe :policy)))
           (values :refused-by-policy "the terminal's policy refuses DECRQCRA"))
          ((and *selected-wezterm-reports* (eq :unanswered (getf probe :decrqcra)))
           (values :refused-by-policy "WezTerm's policy refuses DECRQCRA (enable_checksum_rectangular_area is off)"))
          ;; The checksum tests ask for the wire report itself. They
          ;; need neither a cell decoder nor xterm's XTCHECKSUM setting.
          ;; Never enable grid readback or a :via route on this basis.
          ((and (eq :unanswered (getf probe :decrqcra)) (not (getf probe :max-level))
                (env-required env) (not (env-forced-routes env))
                (member :reply (env-routes env)) (member :cpr (env-routes env))
                *executing-case-id*
                (assoc (subseq *executing-case-id* 0 (position #\# *executing-case-id*))
                       *checksum-report-tests* :test #'equal))
           (values nil nil :direct))
          ((not (decrqcra-answered-p probe))
           (values :unobservable "DECRQCRA not answered")))))

(defun expect-checksum (session arguments env)
  (unless (checksum-arguments-p arguments)
    (step-fail ":expect-checksum takes RECT and one of :equals RECT, :differs-from RECT or :reply-shape t, not ~S"
               arguments))
  (destructuring-bind (spec &key (equals nil equals-p) differs-from reply-shape) arguments
    (let* ((geometry (env-geometry env))
           (rectangle (resolve-rectangle spec geometry))
           (other-spec (if equals-p equals differs-from))
           (other (and other-spec (resolve-rectangle other-spec geometry)))
           (expected (cond (reply-shape (list :checksum rectangle :pid *checksum-pid*))
                           (equals-p (list :checksum rectangle :equals other))
                           (t (list :checksum rectangle :differs-from other)))))
      (multiple-value-bind (outcome note direct) (checksum-route-outcome env)
        (cond (outcome (values outcome nil expected note))
              ((or (null rectangle) (and other-spec (null other)))
               (values :unobservable nil expected
                       "the probe found no geometry to resolve the rectangle"))
              (t
               (multiple-value-bind (value reply-pid)
                   (query-checksum session rectangle :pid *checksum-pid* :standard-only direct)
                 (cond ((null value)
                        (values :unobservable nil expected "DECRQCRA not answered"))
                       (reply-shape
                        (values (if (eql reply-pid *checksum-pid*) :pass :fail)
                                (list :checksum rectangle :pid reply-pid :value value)
                                expected))
                       (t
                        (let ((other-value (query-checksum session other :pid *checksum-other-pid*
                                                          :standard-only direct)))
                          (if (null other-value)
                              (values :unobservable nil expected "DECRQCRA not answered")
                              (values (if (eq (= value other-value) (and equals-p t)) :pass :fail)
                                      (list :checksum rectangle :value value
                                            :other other :other-value other-value)
                                      expected))))))))))))

(defstruct step-result
  (outcome :pass)
  observed
  expected
  note
  (tier 1)
  (routes '())
  skipped
  skipped-outcome)

(defparameter *via-forbidden-steps* '(:via :snapshot :show-observation :detect))

(defun via-group-p (group)
  (and (consp group)
       (well-formed-list-p group)
       (runner-route-spec-p (first group))
       (every (lambda (test-step)
                (and (consp test-step)
                     (not (member (first test-step) *via-forbidden-steps*))))
              (rest group))))

(defun checksum-group-readable-p (group env)
  (let ((routes (route-spec-routes (first group))))
    (or (not (member :checksum routes))
        (member :grid routes)
        (notany (lambda (test-step)
                  (and (eq (first test-step) :expect-grid)
                       (every #'runner-grid-clause-p (rest test-step))
                       (checksum-unreadable-note (rest test-step)
                                                 (decrqcra-calibration (env-probe env)))))
                (rest group)))))

(defun via-group-available-p (group env)
  (and (subsetp (route-spec-routes (first group)) (env-routes env))
       (checksum-group-readable-p group env)))

(defun print-substitute-group-p (group env)
  (and (member :print (env-routes env))
       (not (member :print (route-spec-routes (first group))))
       (subsetp (route-spec-routes (first group)) '(:grid :grid-attributes :checksum))
       (rest group)
       (every (lambda (test-step) (and (consp test-step) (eq :expect-grid (first test-step))))
              (rest group))))

(defun checksum-attribute-steps (steps)
  ;; On :checksum a four-element (:cell R C TEXT) asserts zero attributes as
  ;; well as TEXT. Make that empty attribute expectation explicit before
  ;; evaluating the group on a different route.
  (mapcar (lambda (step)
            (cons :expect-grid
                  (mapcar (lambda (clause)
                            (if (and (consp clause) (eq :cell (first clause)) (= 4 (length clause)))
                                (append clause '(:attrs ()))
                                clause))
                          (rest step))))
          steps))

(defun perform-print-substitute (session group env unavailable)
  (let ((inner (copy-step-env env)))
    (setf (env-forced-routes inner) '(:print))
    (let* ((steps (if (equal '(:checksum) (route-spec-routes (first group)))
                      (checksum-attribute-steps (rest group)) (rest group)))
           (result (perform-step-list session steps inner))
           (note (format nil "~A read through the screen print route" (route-note (first group)))))
      (values (step-result-outcome result)
              (step-result-observed result)
              (step-result-expected result)
              (join-notes (append (reverse unavailable) (list note (step-result-note result))))
              (step-result-tier result)
              (join-notes (remove-duplicates
                           (append (reverse unavailable) (list note (route-note :print))
                                   (step-result-routes result))
                           :test #'equal :from-end t))))))

(defgeneric checksum-grid-reader (transport probe steps)
  (:documentation "Name a trusted cell reader that can check these checksum assertions."))

(defmethod checksum-grid-reader (transport probe steps)
  (declare (ignore transport probe steps))
  nil)

(defmethod checksum-grid-reader ((transport tmux-pane-mixin) probe steps)
  (and (pane-calibration probe)
       (every (lambda (step) (and (consp step) (eq :expect-grid (first step)))) steps)
       "the tmux pane capture"))

(defun attribute-substitute-reader (session group env)
  (and (member :grid-attributes (env-routes env))
       (not (via-group-available-p group env))
       (equal '(:checksum) (route-spec-routes (first group)))
       (rest group)
       (checksum-grid-reader (session-transport session) (env-probe env) (rest group))))

(defun perform-attribute-substitute (session group env unavailable reader)
  (let ((inner (copy-step-env env)))
    (setf (env-forced-routes inner) '(:grid-attributes))
    (let* ((result (perform-step-list session (checksum-attribute-steps (rest group)) inner))
           (note (format nil "~A read through ~A" (route-note (first group)) reader)))
      (values (step-result-outcome result)
              (step-result-observed result)
              (step-result-expected result)
              (join-notes (append (reverse unavailable) (list note (step-result-note result))))
              (step-result-tier result)
              (join-notes (remove-duplicates
                           (append (reverse unavailable) (list note (route-note :grid-attributes))
                                   (step-result-routes result))
                           :test #'equal :from-end t))))))

(defun native-sgr-substitute-group-p (session group env)
  (and (eq session *selected-text-session*)
       (selected-text-transport-p (session-transport session))
       (native-sgr-observer-p)
       (member :grid-attributes (env-routes env))
       (not (via-group-available-p group env))
       (equal '(:checksum) (route-spec-routes (first group)))
       (rest group)
       (every (lambda (step)
                (native-sgr-checksum-step-p step (first *selected-text-observer*)))
              (rest group))))

(defun check-intensity-report (session pattern)
  ;; A report about the margins can be absent even when the terminal
  ;; can describe SGR. Only a positive DECRPSS reports the state needed
  ;; to score the reset. Silence, refusal and a missing fence prove none.
  (multiple-value-bind (replies fenced)
      (session-query session '((:dcs "$qm")) :sentinel (reply-sentinel session pattern))
    (let ((observed (reply-observation replies)) (expected (list :reply pattern)))
      (cond ((not fenced)
             (values :unobservable observed expected "the sentinel was not answered"))
            ((not replies)
             (values :unobservable observed expected "DECRQSS not answered"))
            ((and (null (rest replies))
                  (match-reply '(:dcs :params (1) :intermediate "$" :final #\r) (first replies))
                  (nth-value 1 (parse-sgr-rendition (control-payload (first replies)))))
             (values (if (match-reply pattern (first replies)) :pass :fail)
                     observed expected nil 1 (route-note :decrqss)))
            (t (values :unobservable observed expected "No single readable SGR report"))))))

(defun perform-via (session groups env)
  (unless (and groups (every #'via-group-p groups))
    (step-fail ":via takes (ROUTE-SPEC STEP…) groups with routes among ~{~(~S~)~^ ~} and no nested :via, :snapshot, :show-observation or :detect, not ~S"
               *runner-routes* groups))
  (let ((specs (mapcar #'first groups))
        (unavailable '()))
    ;; The checksum branch also checks the surviving B for empty
    ;; rendition. Preserve that assertion on both alternate readers.
    (when (and *reverse-erase-rows* (native-sgr-substitute-group-p session (first groups) env))
      (return-from perform-via
        (perform-attribute-substitute session (first groups) env nil
                                      (if *style-chart-view* "the calibrated plain and reversed space controls"
                                          "Kitty’s formatted screen copy"))))
    (dolist (group groups)
      (when (via-group-available-p group env)
        (let ((inner (copy-step-env env)))
          (setf (env-forced-routes inner) (route-spec-routes (first group)))
          (let* ((result (perform-step-list session (rest group) inner))
                 (outcome (step-result-outcome result))
                 (read-only (and (not (eq :glyph (first group)))
                                 (every (lambda (step)
                                     (member (first step)
                                             '(:expect-mode :expect-status :expect-invalid-status
                                               :expect-cursor-report :expect-tab-stops
                                               :expect-checksum :expect-grid :expect-cursor)))
                                   (rest group)))))
            (if (and read-only (member outcome '(:unobservable :unsupported)))
                (push (format nil "~A unavailable: ~A" (route-note (first group))
                              (step-result-note result)) unavailable)
                (return-from perform-via
                  (values outcome
                          (step-result-observed result)
                          (step-result-expected result)
                          (join-notes (append (reverse unavailable) (list (step-result-note result))))
                          (step-result-tier result)
                          (join-notes (remove-duplicates
                                       (append (reverse unavailable)
                                               (list (route-note (first group)))
                                               (step-result-routes result))
                                       :test #'equal :from-end t)))))))))
    ;; A text-only Media Copy cannot settle a checksum's style assertions.
    ;; Prefer the calibrated cell reader, preserving implicit :attrs ().
    (when (notany (lambda (group) (member :grid-attributes (route-spec-routes (first group)))) groups)
      (let ((native (find-if (lambda (group) (native-sgr-substitute-group-p session group env)) groups)))
        (when native
          (return-from perform-via
            (perform-attribute-substitute session native env unavailable
                                          (case (first *selected-text-observer*)
                                            (:common-term "Common-Term’s private cell reader")
                                            (:urxvt "rxvt-unicode’s cell attributes")
                                            ((:foot :st) "the screen copy and both phases of the style chart")
                                            (:rio "the screen selection and eight style controls")
                                            (otherwise "the terminal's own screen copy")))))))
    (let* ((candidates (remove-if-not (lambda (group) (and (not (via-group-available-p group env))
                                                           (print-substitute-group-p group env)))
                                      groups))
           ;; These two erase cases have identical clauses in both
           ;; branches. The checksum branch also requires the surviving
           ;; B to be plain. The extended print can check that as well.
           (substitute (or (and (eq session *xterm-space-session*) (member *xterm-space-case* '(:el :ed))
                                (assoc :checksum candidates))
                           (find-if (lambda (group) (member :grid-attributes (route-spec-routes (first group))))
                                    candidates)
                           (first candidates))))
      (when substitute
        (return-from perform-via (perform-print-substitute session substitute env unavailable))))
    (loop for group in groups
          for reader = (attribute-substitute-reader session group env)
          when reader do (return-from perform-via
                           (perform-attribute-substitute session group env unavailable reader)))
    (when (and (equal specs '(:glyph-scaled)) (null unavailable))
      (let ((record (glyph-scaled-fixture-mark
                     (or *glyph-scaled-absence* (glyph-scaled-absent ":glyph-scaled is not advertised")))))
        (return-from perform-via
          (values :unobservable (cons :glyph-scaled record)
                  (list :glyph-scaled (second (car (last (first groups)))))
                  (glyph-scaled-note record) nil nil))))
    (let ((pattern (and (not unavailable) (intensity-report-pattern groups))))
      (when (and pattern (direct-report-query-p :decrqss env "m"))
        (return-from perform-via (check-intensity-report session pattern))))
    (values (if unavailable :unobservable (missing-route-outcome specs env)) nil nil
            (join-notes (append (reverse unavailable) (list (no-route-note specs)
                                                                  (and (member :glyph specs) *glyph-calibration-note*)))))))

(defun da1-parameters (probe)
  (let ((da1 (getf probe :da1)))
    (when (and (stringp da1) (plusp (length da1)))
      (let ((body (string-trim "?c" da1)))
        (loop for start = 0 then (1+ end)
              for end = (or (position #\; body :start start) (length body))
              for value = (parse-integer body :start start :end end :junk-allowed t)
              when value collect value
              while (< end (length body)))))))

(defun xtgettcap-request (capability)
  (list :dcs (format nil "+q~{~2,'0X~}" (map 'list #'char-code capability))))

(defun absent-mode-note (number status)
  (when (member status '(0 4))
    (format nil "detection: DECRQM says ?~D is ~A (~D)" number
            (mode-state-words (cdr (assoc status *mode-state-codes*))) status)))

(defun detection-absent (session detection env)
  (when (detection-problem detection)
    (step-fail "~A" (detection-problem detection)))
  (when (consp detection)
    (destructuring-bind (kind &optional argument &rest more) detection
      (declare (ignore more))
      (case kind
        (:decrqm
         (when (member :decrqm (env-routes env))
           (absent-mode-note argument (query-mode session (list :dec argument)))))
        (:da1-feature
         (let ((parameters (da1-parameters (env-probe env))))
           (when (and parameters (not (member argument (rest parameters))))
             (format nil "detection: DA1 does not list feature ~D" argument))))
        (:xtgettcap
         (when (control-strings-allowed-p (env-probe env))
           (let ((replies (session-query session (list (xtgettcap-request argument)))))
             (when (match-any '(:dcs :params (0) :intermediate "+" :final #\r) replies)
               (format nil "detection: XTGETTCAP does not know ~S" argument)))))
        (:query
         (session-query session (list argument))
         nil)))))

(defun perform-detect (session arguments env)
  (when arguments
    (step-fail ":detect takes no arguments, not ~S" arguments))
  (let ((absent (detection-absent session (env-detection env) env)))
    (if absent
        (values (if (eq (env-required env) t) :unsupported :not-applicable) nil nil absent)
        :pass)))

(defparameter *reset-resync-timeout* 3.0)
(defparameter *reset-resync-interval* 0.1)
(defvar *ris-quiet-seconds* nil)

(defun vt100-firmware-p (subject)
  (and subject (equal "terminal-simulator-vt100" (subject-id subject))
       (getf (subject-config subject) :firmware)))

(defun reset-form-kind (form)
  ;; :DECSCL :PROBED can be encoded only by the active session.
  (if (decscl-request-p form)
      :decscl
      (let ((controls (feed-parser (make-reply-parser) (encode-form form))))
        (flet ((matches (pattern)
                 (some (lambda (control) (match-reply pattern control)) controls)))
          (cond ((matches '(:esc :final #\c)) :ris)
                ((matches '(:csi :intermediate "!" :final #\p)) :decstr)
                ((matches '(:csi :intermediate "\"" :final #\p)) :decscl))))))

(defun reset-form-p (form)
  (not (null (reset-form-kind form))))

(defgeneric resync-after-reset (session))

(defmethod resync-after-reset ((session no-report-session))
  (unless (nth-value 1 (session-collect-sentinel session nil))
    (step-fail "terminal did not resynchronize after reset")))

(defmethod resync-after-reset ((session session))
  (let ((deadline (deadline-after *reset-resync-timeout*)))
    (loop while (plusp (seconds-until deadline))
          do (multiple-value-bind (replies seen)
                 (session-collect session *da1-reply-pattern* *da1-request*
                                  :timeout (min *reset-resync-interval* (seconds-until deadline)))
               (declare (ignore replies))
               (when seen (return-from resync-after-reset t))))
    (step-fail "terminal did not resynchronize after reset")))

(defvar *selection-fence* nil)

(defparameter *selection-exchanges*
  '(((:osc "52;c;aGVsbG8=") (:osc "52;c;?"))
    ((:osc "52;p;d29ybGQ=") (:osc "52;p;?"))
    ((:osc "52;c;dHRlc3Q=") (:osc "52;c;?"))))

(defun selection-exchange-p (forms)
  (member forms *selection-exchanges* :test #'equal))

(defun common-term-selection-p (subject environment semantic-config probe)
  (let ((store "/nix/store/j56laag9q8wswhyq874y693nhh092rss-common-term-0-unstable-2026-11-24-8bfc651"))
    (and (equal subject "common-term") (eq :common-term (getf environment :terminal))
         (eq :common-term (getf semantic-config :terminal))
         (equal store (getf environment :package-store))
         (equal (list :common-term store) (common-term-observer-pin semantic-config))
         (equal "?1;2c" (getf probe :da1)))))

(defun send-selection-exchange (session forms probe)
  ;; Common-Term 8bfc651 can drop the rest of the PTY read on a write
  ;; to the selection, then back off for a second (src/window.lisp).
  ;; Keep the query in a separate read. Only an exact DA1 before it
  ;; confirms recovery. The query itself still needs its own sentinel.
  (let ((start (length (session-io session))))
    (session-send session (first forms))
    (sleep 0.1)
    ;; An error in %handle-osc-52 leaves the continuation waiting for
    ;; the second byte of ST (emulator.lisp and parser-osc.lisp).
    ;; NUL returns that continuation to ground without dispatching the
    ;; write again. The ground parser ignores NUL. Keep it apart from
    ;; both OSC sequences, and require the exact response to DA1.
    (session-send session '(:bytes 0))
    (multiple-value-bind (answers seen)
        (session-collect session *da1-reply-pattern* *da1-request* :timeout 2.5)
      (if (and seen (null answers) (null (session-pending session))
               (input-parser-complete-p (session-decoder session))
               (equalp #() (fenced-report-bytes
                            (make-result :io (nthcdr start (session-ordered-io session))) probe '(:bytes 0))))
          (progn (session-send session (second forms)) :pass)
          (values :unobservable nil nil "The terminal did not confirm recovery after the clipboard write.")))))

(defun expect-selection-reply (session arguments required probe)
  (multiple-value-bind (outcome actual expected note) (expect-reply session arguments required probe)
    ;; The normal query accepts any DA1. Require this terminal's exact
    ;; identity on both sides of the read. Bytes discarded by the parser
    ;; must never look like a missing OSC 52 reply.
    (let* ((forms (find-if (lambda (pair)
                             (equal arguments (list (list :osc :terminator :st :payload (second (first pair))))))
                           *selection-exchanges*))
           (reply (and forms (fenced-report-bytes (make-result :io (session-ordered-io session))
                                                 probe (second forms)))))
      (if (and reply (null (session-pending session)) (input-parser-complete-p (session-decoder session))
               (case outcome
                 (:pass (equalp reply (encode-form (first forms))))
                 (:fail
                  (let ((controls (feed-parser (make-reply-parser) reply)))
                    (and (= 1 (length controls)) (eq :osc (control-kind (first controls)))
                         (uiop:string-prefix-p "52;" (control-payload (first controls)))
                         (equalp reply (control-raw (first controls))))))
                 ((:unsupported :not-applicable) (zerop (length reply)))))
          (values outcome actual expected note)
          (values :unobservable actual expected
                  (or note "The clipboard query did not have an unambiguous reply and delivery check."))))))

(defun send-step-forms (session forms)
  (if (notany #'reset-form-p forms)
      (if (and (equal forms '((:csi "?1004" #\h))) (not (session-input-transaction session))
               (or (session-controller session) (transport-input-capabilities (session-transport session))))
          (progn (input-boundary-query session nil)
                 (input-boundary-query session forms :allow-focus-in t))
          (apply #'session-send session forms))
      (progn
        (when (session-input-transaction session)
          (step-fail "reset barriers are forbidden during an input transaction"))
        (dolist (form forms)
          (if (eq (first form) :repeat)
              (multiple-value-bind (count repeated) (repeat-form-parts form)
                (loop repeat count do (send-step-forms session repeated)))
              (let ((kind (reset-form-kind form)))
                (session-send session form)
                (when kind
                  ;; VT100 User Guide 3.2. The self-test can discard just
                  ;; part of DA1, leaving a printable byte on the screen.
                  ;; The timing diagnostic issues its own RIS outside :send.
                  (when (and *ris-quiet-seconds* (eq :ris kind))
                    (sleep *ris-quiet-seconds*))
                  (resync-after-reset session)))))))
  :pass)

(defvar *input-cleanup-leaked* nil)
(defvar *record-row-checks* nil)
(defvar *kitty-tap-origin* nil)
(defvar *kitty-tap-terminfo* nil)
(defvar *vt100-flow-taps* nil)

(defun input-step-action (step)
  (destructuring-bind (kind &rest arguments) step
    (ecase kind
      (:press (destructuring-bind (key &key (mods '()) (event :tap) (locks nil locks-p)) arguments
                (append (list :kind :press :key key :mods mods :event event)
                        (when locks-p (list :locks locks)))))
      (:keyboard-fixture (list :kind :keyboard-fixture :name (first arguments)))
      (:paste (destructuring-bind (text &key (selection :primary)) arguments
                (list :kind :paste :text text :selection selection)))
      (:mouse (destructuring-bind (event &key button at (mods '())) arguments
                (list :kind :mouse :event event :button button :at at :mods mods)))
      (:focus (list :kind :focus :target (ecase (first arguments) (:in :terminal) (:out :sink))))
      (:resize (list :kind :resize :rows (first arguments) :cols (second arguments))))))

(defun press-only-release-report-enabled-p (session)
  (multiple-value-bind (replies fenced) (session-query session '((:csi "?" #\u)))
    (unless fenced (control-fail "Unfenced keyboard flags reply"))
    (let ((flags (remove-if-not (lambda (c) (match-reply '(:csi :private "?" :final #\u) c)) replies)))
      (when flags
        (let ((params (control-params (first flags))))
          (unless (and (= 1 (length flags) (length params)) (typep (first params) 'unsigned-byte))
            (control-fail "Ambiguous keyboard flags reply"))
          (logbitp 1 (first params)))))))

(defun press-only-release-step-p (step)
  (and (eq :press (first step)) (member (getf (cddr step) :event) '(:up :repeat))))

(defun escape-hold-expectation (flags repeats)
  (unless (and (member flags '(1 3)) (typep repeats '(integer 0 40))) (control-fail "Invalid Escape hold bounds"))
  (let* ((events (append (list '(:escape)) (make-list repeats :initial-element '(:escape :event :repeat))
                         (list '(:escape :event :release))))
         (wire (first (getf (kitty-key-expectation events :flags flags :origin t) :allowed))))
    (unless (equal '(27 91 50 55 117) (subseq wire 0 5)) (control-fail "Unknown Escape press encoding"))
    (if (= flags 3)
        (list :one-of (cons :bytes wire) (list* :bytes 27 91 50 55 59 49 58 49 117 (nthcdr 5 wire)))
        (cons :bytes wire))))

(defun library-escape-hold-steps (steps)
  (let* ((repeatp (eq :hold-on (getf (cddr (first steps)) :event))) (expect (second steps)))
    (append '((:press :escape :event :down)) (when repeatp '((:press :escape :event :repeat)))
            '((:press :escape :event :up))
            (list (list* :expect-input (escape-hold-expectation (second (second expect)) (if repeatp 1 0))
                         (cddr expect))))))

(defun hold-numbers-p (data size)
  (and (vectorp data) (= (length data) size)
       (every (lambda (n) (typep n '(unsigned-byte 32))) data)))

(defun single-foot-expiration-p (samples elapsed)
  ;; Each row is elapsed ms, clock, pending ticks, settime flags,
  ;; remaining ns and interval ns from the same timerfd. Foot 1.28.0
  ;; reads the counter in fdm_repeat and calls input_repeat once per
  ;; expiration. An unread expiration leaves ticks pending. A restarted
  ;; 250 ms delay cannot produce the second, longer remaining time.
  (and (vectorp samples) (= 4 (length samples))
       (every (lambda (row) (and (hold-numbers-p row 6)
                                 (= 1 (aref row 1)) (zerop (aref row 2)) (zerop (aref row 3)))) samples)
       (let* ((before (aref samples 0)) (early (aref samples 1))
              (late (aref samples 2)) (after (aref samples 3))
              (first (+ (aref early 0) (/ (aref early 4) 1000000)))
              (next (+ (aref late 0) (/ (aref late 4) 1000000))))
         (and (equalp before #(0 1 0 0 0 0))
              (<= elapsed (aref after 0) 1199) (zerop (aref after 4)) (zerop (aref after 5))
              (<= 20 (aref early 0) 195) (<= 325 (aref late 0) 650)
              (= 1000000000 (aref early 5) (aref late 5))
              (<= 1 (aref early 4) 250000000) (<= 500000000 (aref late 4) 1000000000)
              (<= 225 first 310) (<= 980 (- next first) 1020)
              (> next (aref after 0))))))

(defun wayland-escape-hold-count (action observed)
  (let* ((hold (getf observed :wayland-hold)) (window (getf observed :window))
         (press (getf hold :press)) (release (getf hold :release))
         (elapsed (getf hold :elapsed-ms)) (repeat (getf hold :repeat-info)))
    (when (and (eq :press (getf action :kind)) (eq :escape (getf action :key))
               (not (or (getf action :mods) (getf action :locks) (getf observed :delivery)
                        (getf observed :stimulus) (getf observed :fixture)))
               (eq t (getf observed :focus)) (typep (getf window :pid) '(integer 1))
               (typep (getf window :id) '(integer 1)) (typep (getf hold :keyboard) '(integer 1))
               (typep elapsed '(integer 700 1100)) (hold-numbers-p repeat 2)
               (hold-numbers-p press 4) (hold-numbers-p release 4)
               (hold-numbers-p (getf hold :active) 4)
               (hold-numbers-p (getf hold :modifiers) 4) (equalp #(0 0 0 0) (getf hold :modifiers))
               ;; wl_keyboard.key carries serial, time in ms, evdev code and state.
               (< (aref press 0) (aref release 0))
               (= 1 (aref press 2) (aref release 2) (aref press 3)) (= 0 (aref release 3))
               (let ((duration (mod (- (aref release 1) (aref press 1)) (ash 1 32))))
                 (and (<= 700 duration 1100) (<= (abs (- duration elapsed)) 60))))
      (case (getf action :event)
        (:hold-off (when (and (equalp repeat #(0 250)) (equalp #(0 0 0 0) (getf hold :active))
                              (not (getf hold :timer-fd)) (not (getf hold :samples))) 0))
        (:hold-on (when (and (equalp repeat #(1 250)) (equalp #(0 1 1 0) (getf hold :active))
                             (typep (getf hold :timer-fd) '(integer 3))
                             (single-foot-expiration-p (getf hold :samples) elapsed)) 1))))))

(defun measured-escape-hold-count (last)
  (let* ((action (getf last :action))
         (ack (getf last :ack)) (observed (getf ack :observed)) (delivery (getf observed :delivery))
         (count (getf delivery :repeats)) (ticks (getf delivery :request-times))
         (stimulus (getf observed :stimulus)) (requests (getf stimulus :events)) (fixture (getf observed :fixture)))
    (when (getf observed :wayland-hold)
      (return-from measured-escape-hold-count
        (and (eq :ok (getf ack :status)) (wayland-escape-hold-count action observed))))
    (when (and (eq (getf ack :status) :ok) (eq (getf observed :focus) t) (eq (getf delivery :proved) t)
                 (eq t (getf delivery :complete)) (eql 0 (getf delivery :unexpected))
                 (vectorp ticks) (every #'integerp ticks) (vectorp requests)
                 (= 2 (length ticks) (length requests))
                 (every (lambda (row) (and (vectorp row) (= (length row) 2) (every #'integerp row))) requests)
                 (<= 7/10 (/ (- (aref ticks 1) (aref ticks 0)) internal-time-units-per-second) 2)
                 (equal "escape" (getf stimulus :action-key)) (= 1 (aref (aref requests 0) 1))
                 (= 0 (aref (aref requests 1) 1)) (= (aref (aref requests 0) 0) (aref (aref requests 1) 0))
                 (if (eq :hold-on (getf action :event))
                     (and (equal "autorepeat" (getf fixture :name))
                          (eql (getf fixture :repeat-keycode) (aref (aref requests 0) 0))
                          (equal (getf stimulus :instance) (getf fixture :instance))
                          (eql (getf stimulus :ordinal) (getf fixture :ordinal)))
                     (not fixture))
                 (eq :escape (getf action :key)) (member (getf action :event) '(:hold-on :hold-off))
                 (typep count '(integer 0 40)) (eql count (getf delivery :repeat-deliveries))
                 (eq (plusp count) (eq :hold-on (getf action :event))))
      count)))

(defun measured-escape-hold-expectation (expectation transaction)
  (let ((count (measured-escape-hold-count (first (input-transaction-actions transaction)))))
    (unless count (control-fail "Escape expectation without an observed physical hold"))
    (escape-hold-expectation (second expectation) count)))

(defun vt100-single-flow-tap (steps)
  (when (and (= 2 (length steps)) (eq :press (caar steps)))
    (let* ((action (input-step-action (first steps))) (key (getf action :key)) (mods (getf action :mods)))
      (when (equal (second steps) (list :expect-input (list :kitty-tap key 0 mods)))
        (vt100-flow-tap-byte action)))))

(defun perform-input-block (session steps env)
  (when (loop for (kind key . options) in steps
              thereis (and (eq kind :press) (vt100-flow-key-p key (getf options :mods))))
    (when (let ((transport (session-transport session)))
            (and (typep transport 'tty-transport) (tty-transport-flow-control transport)))
      (let ((byte (and *vt100-flow-taps* *record-row-checks* (vt100-single-flow-tap steps))))
        (unless byte
          (let ((reason "The VT100 serial line reserves Ctrl+S and Ctrl+Q for flow control"))
            (return-from perform-input-block
              (values :unobservable (list :input :outcome :unobservable :reason reason) (list :input) reason 1))))
        (return-from perform-input-block
          (call-with-vt100-flow-tap session byte (lambda () (perform-measured-input-block session steps env)))))))
  (let ((*press-only-observation*
          (if (or (eq :requires-x-release *press-only-observation*)
                  (and (eq :press *press-only-observation*) (some #'press-only-release-step-p steps)))
              (if (press-only-release-report-enabled-p session) :claimed-release :requires-x-release)
              *press-only-observation*)))
    (if (eq :requires-x-release *press-only-observation*)
        (let ((reason "The owned window does not select core KeyRelease events"))
          (values :unobservable (list :input :outcome :unobservable :reason reason) (list :input) reason 1))
        (perform-measured-input-block
         session (if (and (eq :press (caar steps)) (member (getf (cddr (first steps)) :event) '(:hold-on :hold-off))
                          (null (session-controller session))
                          (member :key-repeat (transport-input-capabilities (session-transport session))))
                     (library-escape-hold-steps steps) steps) env))))

(defun perform-measured-input-block (session steps env)
  (declare (ignore env))
  (unless (or (session-controller session)
              (transport-input-capabilities (session-transport session)))
    (return-from perform-measured-input-block
      (values (if (typep (session-transport session) 'tty-transport) :needs-interaction :unobservable)
              '(:input :outcome :unobservable :reason "run through ttest e2e")
              (list :input) "run through ttest e2e" 1)))
  (dolist (step steps)
    (unless (member (first step) '(:send :expect-input))
      (let* ((action (input-step-action step))
             (unavailable (input-action-unavailable session action)))
        (when unavailable
          (return-from perform-measured-input-block
            (values (if (getf unavailable :needs-interaction) :needs-interaction :unobservable)
                    (list :input :unavailable (getf unavailable :capability)
                          :action action :reason (getf unavailable :reason))
                    (list :input) (getf unavailable :reason) 1))))))
  (let ((transaction (session-input-begin session))
        (outcome :pass) observed expected note)
    (unwind-protect
         (block input
           (dolist (step steps)
             (case (first step)
               (:send (send-step-forms session (rest step)))
               (:expect-input
                (destructuring-bind (expectation &key (timeout-ms 1000) (quiet-ms 100) (max-bytes 65536))
                    (rest step)
                  (let* ((resolved (case (first expectation)
                                       (:kitty-tap (resolve-kitty-tap expectation *kitty-tap-origin* *kitty-tap-terminfo*))
                                       (:escape-hold (measured-escape-hold-expectation expectation transaction))
                                       (otherwise expectation)))
                         (observation (session-input-expect transaction resolved timeout-ms quiet-ms max-bytes)))
                    (when *record-row-checks*
                      (session-observe-io session :control :data
                                          (list :row-check expectation :actual (getf observation :actual)
                                                :outcome (getf observation :outcome) :quiet-ms quiet-ms
                                                :timeout-ms timeout-ms :max-bytes max-bytes) nil))
                    (setf outcome (getf observation :outcome)
                          observed (cons :input observation)
                          expected (list :input resolved)
                          note (if resolved (getf observation :reason)
                                   "No pinned terminfo bytes for this key chord"))
                    (session-finish-geometry session)
                    (unless (eq :pass outcome) (return-from input)))))
               (t
                (let ((ack (session-input-action transaction (input-step-action step))))
                  (unless (eq :ok (getf ack :status))
                    (setf outcome (if (eq :unavailable (getf ack :status)) :unobservable :error)
                          note (getf ack :reason)
                          observed (list :input :outcome outcome :reason note)
                          expected (list :input))
                    (return-from input)))))))
      (let ((cleanup (unwind-protect
                         (progn (setf (session-cleaning-p session) t)
                                (session-input-end transaction))
                       (setf (session-cleaning-p session) nil))))
        (unless (eq :pass (getf cleanup :outcome))
          (setf outcome :error
                *input-cleanup-leaked* t
                note (join-notes (list note (getf cleanup :reason)))))))
    (when observed
      (setf (getf (rest observed) :outcome) outcome
            (getf (rest observed) :reason) note))
    (values outcome observed expected note 1)))

(defvar *glyph-case-state* nil)
(defvar *glyph-case-evidence* nil)
(declaim (ftype function observe-glyph))

(defun expect-glyph (session clauses)
  (destructuring-bind (geometry case s0 epoch item) *glyph-case-state*
    (declare (ignore geometry))
    (multiple-value-bind (observation evidence note) (observe-glyph session case clauses s0 epoch item)
      (setf *glyph-case-evidence* (append *glyph-case-evidence* evidence))
      (values (glyph-conformance-outcome observation :u1-c :subject-id (getf *glyph-context* :subject))
              (cons :glyph observation) (list :glyph clauses)
              (join-notes (list *glyph-calibration-note* note)) 4))))

(declaim (ftype function observe-glyph-scaled))

(defun expect-glyph-scaled (session clauses)
  (multiple-value-bind (observation evidence note) (observe-glyph-scaled session (first clauses))
    (when (eq *delivery-mutation* :stale-target) (glyph-scaled-flush-held session))
    (setf *glyph-case-evidence* evidence)
    (multiple-value-bind (outcome text) (glyph-scaled-conformance-outcome observation)
      (values outcome (cons :glyph-scaled observation) (list :glyph-scaled (first clauses))
              (join-notes (list text note)) 4))))

(defun glyph-scaled-flush-held (session)
  (let ((held (getf *glyph-scaled-case-state* :held)))
    (setf (getf *glyph-scaled-case-state* :held) nil)
    (when (plusp (length held)) (session-send session (cons :bytes (coerce held 'list))))))

(defun glyph-scaled-send (session forms)
  (let* ((mutation *delivery-mutation*) (state *glyph-scaled-case-state*)
         (after (eq :after-witness (getf state :phase)))
         (bytes (glyph-scaled-mutate-bytes (encode-forms forms) mutation
                                           :after-witness after :row (getf state :witness-row))))
    (when (member mutation '(:witness-before-last-glyph :stale-target))
      (glyph-scaled-flush-held session)
      (unless (and after (eq mutation :witness-before-last-glyph))
        (multiple-value-bind (head tail) (glyph-scaled-split-last-print bytes)
          (setf bytes head (getf *glyph-scaled-case-state* :held) tail))))
    (when (plusp (length bytes)) (session-send session (cons :bytes (coerce bytes 'list))))
    :pass))

(defun witness-glyph-scaled (session)
  (let* ((state *glyph-scaled-case-state*)
         (park (list (first (getf state :geometry)) *glyph-scaled-park-column*)))
    (when (eq *delivery-mutation* :stale-target) (glyph-scaled-flush-held session))
    (handler-case
        (let ((cpr (glyph-park session park)))
          (multiple-value-bind (image epoch item) (glyph-capture-frame session (getf state :case-id) "glyph-k1")
            (setf (getf *glyph-scaled-case-state* :k1) image (getf *glyph-scaled-case-state* :k1-epoch) epoch
                  (getf *glyph-scaled-case-state* :k1-item) item (getf *glyph-scaled-case-state* :k1-cpr) cpr)))
      (glyph-evidence-error (condition) (error condition))
      (error (condition) (setf (getf *glyph-scaled-case-state* :k1-note) (format nil "glyph K1 failed: ~A" condition))))
    (setf (getf *glyph-scaled-case-state* :phase) :after-witness)
    (when (eq *delivery-mutation* :witness-before-last-glyph) (glyph-scaled-flush-held session))
    (values :pass nil nil nil)))

(register-observation-kind :expect-before-fence
  (lambda (step) (when (rest step) (format nil "~S takes no arguments" step)))
  (lambda (session arguments env)
    (declare (ignore env))
    (when arguments (step-fail ":expect-before-fence takes no arguments"))
    (session-before-fence session)))

(register-observation-kind :expect-no-reply
  (lambda (step) (when (rest step) (format nil "~S takes no arguments" step)))
  (lambda (session arguments env) (declare (ignore env)) (expect-no-reply session arguments)))

(defun printer-form-skip-note (form probe)
  (when form
    (let ((actual (getf (print-calibration probe) :format)))
      (cond ((null actual)
             "printer byte form unknown: this instance's screen print was not calibrated")
            ((not (eq form actual))
             (format nil "printer byte form ~(~A~) is not this terminal's (~(~A~))" form actual))))))

(defun level-selection-stimulus (session forms)
  ;; At level one the shared restore form deliberately writes no bytes.
  ;; The soft-reset test needs an actual selection, even at that level.
  ;; Use the VT100 form from the level-one tests. Restoration and VT52
  ;; transitions still use the original session rules.
  (if (and *executing-case-id*
           (uiop:string-prefix-p "dec-vt220/level/decscl-performs-soft-reset#" *executing-case-id*)
           (eql 1 (getf (session-probe-result session) :level)))
      (substitute-if '(:csi "61\"" #\p) #'decscl-form-p forms)
      forms))

(defun perform-step (session test-step env)
  (unless (and (consp test-step) (keywordp (first test-step)) (well-formed-list-p test-step))
    (step-fail "~S is not a test step" test-step))
  (destructuring-bind (kind &rest arguments) test-step
    (let ((geometry (env-geometry env)))
      (case kind
        (:send (cond ((and *glyph-scaled-case-state* *delivery-mutation*) (glyph-scaled-send session arguments))
                     ((and *selection-fence* (selection-exchange-p arguments))
                      (send-selection-exchange session arguments (env-probe env)))
                     (t (send-step-forms session (level-selection-stimulus session arguments)))))
        (:input (perform-input-block session arguments env))
        (:printer-mark (session-mark-printer session (first arguments)))
        (:expect-printer
         (destructuring-bind (expectation &key since (timeout-ms 1000) form) arguments
           (let ((form-note (and (not (eq :unavailable (gethash since (session-printer-marks session))))
                                 (printer-form-skip-note form (env-probe env)))))
             (if form-note
                 (values :no-grid nil nil form-note)
                 (multiple-value-bind (bytes available reason) (session-read-printer session since timeout-ms)
                   ;; A later grid check can replace the displayed observation.
                   ;; Keep the exact suffix and its origin in the transcript.
                   (when available
                     (session-observe-io session :control :data
                                         (list :printer-suffix since :offset (gethash since (session-printer-marks session))
                                               :bytes bytes) nil))
                   (values (if available (if (match-input expectation bytes) :pass :fail) :unobservable)
                           (list :printer :bytes bytes :available available :reason reason)
                           (list :printer expectation) reason 1))))))
        (:expect-link
         (destructuring-bind (row col &key uri) arguments
           (expect-cell-link session row col uri (env-required env))))
        (:expect-width (expect-width session arguments geometry))
        (:expect-cursor (if (eq *screen-origin* :side-margins)
                            (expect-reported-margin session arguments env)
                            (expect-cursor session arguments geometry)))
        (:expect-reply (if *selection-fence*
                           (expect-selection-reply session arguments (env-required env) (env-probe env))
                           (expect-reply session arguments (env-required env) (env-probe env))))
        (:expect-grid (expect-grid session arguments env))
        (:expect-glyph
         (if (equal '(:glyph-scaled) (env-forced-routes env))
             (progn (unless (glyph-scaled-calibration)
                      (step-fail ":expect-glyph requires a calibrated :glyph-scaled branch"))
                    (expect-glyph-scaled session arguments))
             (progn (unless (and (glyph-calibration) (equal '(:glyph) (env-forced-routes env)))
                      (step-fail ":expect-glyph requires a calibrated :glyph branch"))
                    (expect-glyph session arguments))))
        (:witness-glyph
         (unless (and (glyph-scaled-calibration) (equal '(:glyph-scaled) (env-forced-routes env)))
           (step-fail ":witness-glyph requires a calibrated :glyph-scaled branch"))
         (witness-glyph-scaled session))
        (:expect-mode (expect-mode session arguments env))
        (:expect-status (expect-status session arguments env))
        (:expect-invalid-status (expect-invalid-status session arguments env))
        (:expect-cursor-report (expect-cursor-report session arguments env))
        (:expect-tab-stops (expect-tab-stops session arguments env))
        (:expect-checksum (expect-checksum session arguments env))
        (:via (perform-via session arguments env))
        (:detect (perform-detect session arguments env))
        (t (let ((handler (assoc kind *observation-kinds*)))
             (unless handler (step-fail "unknown test step ~S" kind))
             (funcall (third handler) session arguments env)))))))

(defun skip-outcome-p (outcome)
  (member outcome '(:no-grid :no-grid-refused)))

(defun perform-step-list (session steps env)
  (let ((result (make-step-result)))
    (block steps
      (dolist (test-step steps)
        (multiple-value-bind (outcome observed expected note tier route)
            (perform-step session test-step env)
          (when route
            (push route (step-result-routes result)))
          (cond ((skip-outcome-p outcome)
                 (setf (step-result-skipped result) note
                       (step-result-skipped-outcome result)
                       (worse-skip-outcome (step-result-skipped-outcome result) outcome)))
                (t
                 (when expected
                   (setf (step-result-observed result) observed
                         (step-result-expected result) expected)
                   (when (member outcome '(:pass :fail))
                     (setf (step-result-tier result) (max (step-result-tier result) (or tier 1)))))
                 (unless (eq outcome :pass)
                   (setf (step-result-outcome result) outcome
                         (step-result-note result) note)
                   (return-from steps)))))))
    (setf (step-result-routes result) (reverse (step-result-routes result)))
    (when (and (step-result-skipped result)
               (eq (step-result-outcome result) :pass)
               (null (step-result-expected result)))
      (setf (step-result-outcome result) (step-result-skipped-outcome result)
            (step-result-note result) (step-result-skipped result)))
    result))

(defun worse-skip-outcome (left right)
  (if (or (eq left :no-grid-refused) (eq right :no-grid-refused)) :no-grid-refused :no-grid))

(defun skipped-step-outcome (outcome)
  (if (eq outcome :no-grid-refused) :refused-by-policy :unobservable))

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

(defun observation-text (observed)
  (or (report-observation-text observed)
      (human-observation observed)))

(defun report-observation-text (observed)
  (when (consp observed)
    (case (first observed)
      (:paste-mode (format nil "~A" (second observed)))
      (:selection-paste (escaped-input-octets (coerce (second observed) 'vector)))
      (:printer (if (getf (rest observed) :available)
                    (format nil "printer bytes ~A" (escaped-input-octets (getf (rest observed) :bytes)))
                    (format nil "printer not observed: ~A" (getf (rest observed) :reason))))
      (:mode (destructuring-bind (mode state &optional ps) (rest observed)
               (format nil "DECRQM says ~A is ~A~@[ (~D)~]" (mode-name mode)
                       (if (keywordp state) (mode-state-words state) "unknown") ps)))
      (:status (destructuring-bind (selector payload &optional validity) (rest observed)
                 (if (stringp payload)
                     (format nil "DECRQSS ~S answered ~:[nothing~;~:*~S~]~@[ (flag ~D)~]"
                             selector (and (plusp (length payload)) payload) (second validity))
                     (format nil "DECRQSS ~S" selector))))
      (:cursor-report (if (eq (second observed) :unparsed)
                          (format nil "DECCIR answered ~S, which does not parse" (third observed))
                          (format nil "DECCIR reports ~{~(~A~) ~S~^, ~}" (rest observed))))
      (:tab-stops (if (eq (second observed) :unparsed)
                      (format nil "DECTABSR answered ~S, which does not parse" (third observed))
                      (format nil "tab stops at ~:[none~;~:*~{~D~^, ~}~]" (second observed))))
      (:checksum (format nil "checksum of ~{~D~^;~}~{ ~(~A~) ~S~}" (second observed) (cddr observed))))))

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
                                                   (observation-text shown)))))))))

(defun perform-snapshot (session arguments case &optional next-step)
  (let ((problem (snapshot-problem (cons :snapshot arguments) arguments)))
    (when problem (step-fail "~A" problem)))
  (handler-case
      (apply #'take-snapshot session (and case (ttest-case-id case))
             :release-next (equal next-step '(:send (:csi "?2026" #\l))) arguments)
    (ttest-error (condition)
      (values nil (format nil "capture failed: ~A" (ttest-error-message condition))))))

(defgeneric observe-golden (session case arguments))

(defmethod observe-golden (session case arguments)
  (declare (ignore session case))
  (values (list :snapshot (getf arguments :name) :outcome :visual-unconfirmed :tier 4
                :method (getf arguments :method) :reason "golden observer is unavailable")
          nil))

(defun snapshot-ahead-p (steps)
  (find-if (lambda (test-step)
             (and (consp test-step) (member (first test-step) '(:snapshot :expect-golden))))
           steps))

(defun join-notes (notes)
  (let ((present (remove nil notes)))
    (and present (format nil "~{~A~^; ~}" present))))

(defun default-step-env (session geometry required probe)
  (make-step-env :geometry geometry
                 :required required
                 :probe probe
                 :routes (session-routes session probe)))

(defvar *case-evidence* nil)
(defvar *case-visual* nil)
(defvar *appearance-control* nil)
(defparameter *cursor-hide-control-name* "cursor-grid-visible-1")
(defparameter *wide-line-control-name* "cursor-grid-wide-1")
(defparameter *letter-scene-name* "letter-grid-scene-1")
(defparameter *letter-check-name* "letter-grid-control-1")
(defparameter *plain-page-name* "cursor-grid-plain-page-1")

(defun plain-page-control (id)
  ;; Repaint from an empty page, with ASCII selected and no download
  ;; or reversal. Take this reference only after the authored snapshot.
  (let ((page
          (cond
            ((member id '("dec-vt100/rendering/decscnm-reverses-screen#scored"
                          "dec-vt100/rendering/decscnm-reverses-screen#demo") :test #'equal)
             '((:text "Reversing the screen colours") (:csi "6;1" #\H) (:text "NORMAL COLOURS")))
            ((member id '("dec-vt220/rendering/decdld-loads-custom-glyph#scored"
                          "dec-vt220/rendering/decdld-loads-custom-glyph#demo") :test #'equal)
             '((:text "Drawing a small downloaded hollow box") (:csi "6;1" #\H) (:text "ASCII: !!!")
               (:csi "8;1" #\H) (:text "Custom: !!!") (:csi "10;1" #\H) (:text "Back to ASCII: !!!"))))))
    (when page
      (append '((:csi "?5" #\l) (:c0 :si) (:esc "(B") (:csi "2" #\J) (:csi "1;1" #\H)) page))))

(defun letter-scene-kind (id)
  (cond ((equal id "dec-vt100/rendering/decdwl-doubles-glyph-width#glyph") :wide)
        ((equal id "dec-vt100/rendering/decdhl-draws-two-halves#glyph") :tall)
        ((equal id "dec-vt100/rendering/decswl-draws-single-width-again#glyph") :single)
        ((member id '("dec-vt100/rendering/erase-draws-single-width-again#ed-two"
                      "dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above") :test #'equal)
         :erase)))

(defun letter-width-change (id)
  (case (letter-scene-kind id)
    (:single '((:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z")))
    (:erase
     (append (if (uiop:string-suffix-p id "#ed-two")
                 '((:csi "2" #\J))
                 '((:csi "4;1" #\H) (:csi "0" #\J)))
             '((:csi "5;1" #\H) (:text "BIG") (:csi "5;30" #\H) (:text "Z"))))))

(defun letter-width-steps-p (case change)
  ;; The skipped atlas branch includes a send. Only execute the exact
  ;; transition between its two visible, same-row assertions.
  (let ((word (if (eq :single (letter-scene-kind (ttest-case-id case))) "BIG" "WIDE")))
    (equal (case-steps case)
           (list (list :send '(:csi "2" #\J) '(:csi "5;1" #\H) '(:esc "#6") (list :text word))
                 (list :via
                       (list :glyph-scaled
                             (list :witness-glyph (list :row 5 word :scale :double-width))
                             (cons :send change)
                             '(:expect-glyph (:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single
                                               :versus (:stayed-wide) :about :visible))))))))

(defparameter *letter-width-control*
  '((:csi "16;1" #\H) (:text "WIDE") (:csi "17;1" #\H)
    (:text "BIG") (:csi "17;30" #\H) (:text "Z") (:csi "24;1" #\H)))

(defun capture-width-change (session case change)
  ;; Request independent normal letters only after recording the entire
  ;; transition. In particular the first image has to show wide letters.
  (when (letter-width-steps-p case change)
    (let ((items nil))
      (flet ((capture (name)
               (multiple-value-bind (frame note) (perform-snapshot session (list :name name) case)
                 (setf items (append items frame))
                 (when (or note (null frame)) (return-from capture-width-change (values items note))))))
        (unwind-protect
             (progn
               (session-send session '(:csi "?25" #\l))
               (capture *wide-line-control-name*)
               (apply #'session-send session change)
               (capture *letter-scene-name*)
               (apply #'session-send session *letter-width-control*)
               (capture *letter-check-name*)
               items)
          (session-send session '(:csi "?25" #\h)))))))

(defun capture-letter-scene (session case)
  ;; Leave the atlas result alone. A reader can separately compare the
  ;; actual rows, provided a fresh draw outside them leaves them intact.
  (let ((change (letter-width-change (ttest-case-id case))))
    (when change (return-from capture-letter-scene (capture-width-change session case change))))
  (unwind-protect
       (progn
         (session-send session '(:csi "?25" #\l))
         (multiple-value-bind (items note) (perform-snapshot session (list :name *letter-scene-name*) case)
           (when (or note (not items)) (return-from capture-letter-scene (values items note)))
           (session-send session '(:csi "16;1" #\H) '(:text "HGFEDCBA") '(:csi "24;1" #\H))
           (multiple-value-bind (control problem)
               (perform-snapshot session (list :name *letter-check-name*) case)
             (values (append items control) problem))))
    (session-send session '(:csi "?25" #\h))))

(defun steady-appearance-policy-p (environment config)
  (let ((adapter (getf environment :terminal))
        (profile (getf environment :render-profile))
        (flags (getf config :terminal-flags)))
    (and (member profile '(:m3-static :m4-glyph)) (eq profile (getf config :render-profile))
         (eq adapter (getf config :terminal))
         (case adapter
           (:tmux (eq :render-profile (getf flags :cursor-blink-owner)))
           (:wezterm (eq :steady (getf flags :cursor)))
           (otherwise (steady-cursor-policy-p adapter flags))))))

(defun vt100-appearance-policy-p (env config)
  ;; Firmware blink can never witness a successful cursor hide. Other
  ;; scenes must have exact, unobscured cells on both cold starts.
  (let ((flags (getf config :terminal-flags)))
    (and (eq :vt100 (getf env :terminal)) (eq :vt100 (getf config :terminal))
         (equal *vt100-flat-store* (getf env :package-store))
         (eq :m4-glyph (getf env :render-profile)) (eq :m4-glyph (getf config :render-profile))
         (eq :terminal-simulator-flat (getf flags :simulator))
         (eq :flat-nearest-neighbour (getf flags :presentation))
         (eq :firmware-blink (getf flags :cursor)) (null (getf flags :avo :unknown))
         (eq :two-level (getf env :color-class)) (eq :rom (getf env :box-drawing))
         (eq :dec-vt100 (getf env :reference-encoding))
         (equal '(10 20) (getf env :cell-size)) (equal '(24 80) (getf env :geometry))
         (equal "bdbdbd" (getf config :foreground)) (equal "000000" (getf config :background)))))

(defun appearance-control-policy-p (env config)
  (or (steady-appearance-policy-p env config) (vt100-appearance-policy-p env config)))

(defparameter *vt52-address-behaviour* "dec-vt52/cursor/esc-y-addresses-line-and-column")
(defvar *vt52-address-control* nil)

(defun vt52-address-control-p (entry outcomes)
  ;; Out-of-range coordinates and the return to ANSI mode both need
  ;; in-range positioning. Neither needs text to survive a later DECSCL.
  (let ((rule (resolved-behaviour entry)) (context (resolved-context entry))
        (test (first (resolved-tests entry))))
    (and test (null (rest (resolved-tests entry)))
         (or (null context)
             (and (equal (edge-enter context) '(:csi "?2" #\l))
                  (equal (edge-exit context) '(:esc #\<))))
         (eq :none (behaviour-detection rule))
         (equal (behaviour-assumes rule) (list *vt52-address-behaviour*))
         (eq :fail (gethash *vt52-address-behaviour* outcomes))
         (null (ttest-case-setup test))
         (equal (ttest-case-restore test) '((:send (:decscl :probed))))
         (or (and (equal (behaviour-id rule) "dec-vt52/cursor/esc-y-ignores-out-of-range-values")
                  (member (ttest-case-slug test) '(:line-out-of-range :column-out-of-range :demo)))
             (and (equal (behaviour-id rule) "dec-vt52/modes/esc-less-than-returns-to-ansi-mode")
                  (member (ttest-case-slug test) '(:ansi-cuf-works :demo)))))))

(defun contour-address-control-p (probe env config e2e)
  (let ((pin (third (assoc "contour" *selection-text-pins* :test #'equal))))
    (and pin (eq :contour (getf env :terminal)) (eq :contour (getf config :terminal))
         (equal pin (getf env :package-store))
         (equal pin (getf (getf (getf config :render-policy) :terminal-package) :store))
         (equal "contour 0.8.0" (getf probe :xtversion))
         (eql 5 (getf probe :level)) (null (getf probe :max-level))
         (equal "?65;1;3;4;7;9;18;21;22;29;52;314c" (getf probe :da1))
         (equal '(24 80) (getf probe :geometry))
         (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
         (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
         (equal '(24 80) (getf (getf e2e :startup) :geometry)))))

(defun exact-control-reply (session probe request expected)
  ;; Check both the decoded response and the complete interval of raw
  ;; bytes. A partial, duplicated or unfenced response proves nothing.
  (let ((start (length (session-ordered-io session))) (bytes (encode-form expected)))
    (multiple-value-bind (replies seen)
        (session-query session (list request) :sentinel :da1 :all-controls t)
      (and seen (= 1 (length replies))
           (equalp bytes (control-raw (first replies)))
           (null (session-pending session)) (input-parser-complete-p (session-decoder session))
           (equalp bytes (fenced-report-bytes (make-result :io (nthcdr start (session-ordered-io session)))
                                              probe request))
           (first replies)))))

(defun exact-cursor-control-p (session probe row column)
  (let ((reply (exact-control-reply session probe *cpr-request*
                                    (list :csi (format nil "~D;~D" row column) #\R))))
    (and reply (equal (list row column) (cpr-position reply)))))

(defparameter *cup-origin-behaviour* "dec-vt100/cursor/cup-honours-origin-mode")
(defstruct origin-check operation confirmed)
(defvar *origin-check* nil)

(defun selected-origin-check (entry outcomes probe)
  ;; A terminal can apply a relative address and still fail to clamp it.
  ;; Use its own mode and margin reports for the missing precondition.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (id (behaviour-id rule)) (assumes (behaviour-assumes rule))
         (slug (and test (ttest-case-slug test))))
    (when (and test (null (rest (resolved-tests entry))) (null (resolved-context entry))
               (null (ttest-case-setup test)) (eq :none (behaviour-detection rule))
               (eq :answered (getf probe :decrqm)) (eq :answered (getf probe :decrqss))
               (member *cup-origin-behaviour* assumes :test #'equal)
               (loop for id in assumes
                     always (eq (gethash id outcomes) (if (equal id *cup-origin-behaviour*) :fail :pass))))
      (cond ((and (equal id "dec-vt320/reports/deccir-reports-origin-and-wrap-flags")
                  (eq :answered (getf probe :decrqpsr))
                  (member *pending-wrap-behaviour* assumes :test #'equal)
                  (member slug '(:pending-ss2 :pending-ss3 :pending-wrap :origin :demo)))
             (make-origin-check :operation :flags))
            ((and (member "ecma-48/reports/cpr-reply" assumes :test #'equal)
                  (member slug '(:origin-mode :margins :demo))
                  (member id '("dec-vt220/level/decscl-performs-soft-reset"
                               "dec-vt220/reset/decstr-resets-origin-mode-and-margins") :test #'equal))
             (make-origin-check :operation (if (eq slug :margins) :margins :reset)))
            ((and (equal id "dec-vt100/cursor/decsc-saves-origin-mode")
                  (eq slug :restores-origin-mode-reset)
                  (equal (case-steps test)
                         '((:send (:csi "5;10" #\r) (:csi "?6" #\l) (:esc "7")
                                  (:csi "?6" #\h) (:esc "8") (:csi "99;1" #\H))
                           (:expect-cursor (:rows) 1))))
             (make-origin-check :operation :restore))))))

(defun exact-origin-mode-p (session probe origin)
  (exact-control-reply session probe '(:csi "?6$" #\p)
                       (if origin '(:csi "?6;1$" #\y) '(:csi "?6;2$" #\y))))

(defun exact-origin-state-p (session probe origin narrow)
  (and (exact-origin-mode-p session probe origin)
       (exact-control-reply session probe '(:dcs "$qr")
                            (if narrow '(:dcs "1$r5;10r") '(:dcs "1$r1;24r")))))

(defun calibrate-origin-reports (session probe check)
  ;; No query may intervene between a pending SS2, SS3 or right-edge
  ;; write and the presentation report observing that state.
  (and (exact-origin-state-p session probe nil nil)
       (unwind-protect
            (progn
              (session-send session '(:csi "5;10" #\r) '(:csi "?6" #\h))
              (exact-origin-state-p session probe t t))
         (session-send session '(:csi "?6" #\l) '(:csi "" #\r) '(:csi "1;1" #\H)))
       (exact-origin-state-p session probe nil nil)
       (exact-cursor-control-p session probe 1 1)
       (progn (when (eq :flags (origin-check-operation check)) (setf (origin-check-confirmed check) t)) t)))

(defun perform-origin-check (session step env check)
  (let* ((op (origin-check-operation check))
         (pos (when (and (eq :send (first step)) (not (eq op :flags)))
                (position-if (lambda (form)
                               (if (eq op :restore) (equal form '(:esc "8"))
                                   (member form '((:decscl :probed) (:csi "!" #\p)) :test #'equal)))
                             step :start 1))))
    (if (not pos) (perform-step session step env)
        (let* ((probe (env-probe env))
               (saved (if (eq op :restore)
                          (progn
                            (perform-step session (subseq step 0 3) env)
                            (exact-origin-state-p session probe nil t))
                          t)))
          (perform-step session (if (eq op :restore) (cons :send (subseq step 3 pos)) (subseq step 0 pos)) env)
          (let ((before (exact-origin-state-p session probe (not (eq op :margins)) t)))
            (perform-step session (list :send (nth pos step)) env)
            (setf (origin-check-confirmed check)
                  (and saved before (exact-origin-state-p session probe nil (eq op :restore)))))
          (perform-step session (cons :send (nthcdr (1+ pos) step)) env)))))

(defun confirm-vt52-addressing (session probe)
  ;; Challenge both axes from a known different position. Contour
  ;; advertises extra DA1 features immediately after leaving VT52 mode.
  ;; Verify the original identity again after restoring the probed level.
  (let ((after-exit '(:da1 "?65;1;3;4;6;7;8;9;11;15;18;21;22;28;29;32;52;314c")))
    (session-send session '(:csi "3;4" #\H))
    (and (exact-cursor-control-p session probe 3 4)
         (loop for (address row column) in '(("Y%)" 6 10) ("Y7=" 24 30) ("Y(o" 9 80))
               always (progn
                        (session-send session '(:csi "?2" #\l) (list :esc address) '(:esc "<"))
                        (exact-cursor-control-p session after-exit row column)))
         (progn
           (session-send session '(:decscl :probed) '(:csi "2" #\J) '(:csi "1;1" #\H))
           (exact-cursor-control-p session probe 1 1)))))

(defparameter *cuu-margin-behaviour* "dec-vt100/cursor/cuu-stops-at-top-margin")
(defvar *timing-margins* nil)
(defvar *timing-margins-verified* nil)

(defun margin-reader-profile (probe env config e2e)
  (let* ((adapter (getf env :terminal))
         (pin (case adapter
                (:foot (second *foot-text-pin*))
                (:st (second (assoc adapter *link-pins*)))
                ((:alacritty :rio) (third (find adapter *selection-text-pins* :key #'second))))))
    (when (and pin (eq adapter (getf config :terminal)) (equal pin (getf env :package-store))
               (equal pin (getf (getf (getf config :render-policy) :terminal-package) :store))
               (equal '(24 80) (getf env :geometry)) (equal '(24 80) (getf probe :geometry))
               (not (getf probe :max-level)) (getf probe :da1)
               (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
               (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
               (equal '(24 80) (getf (getf e2e :startup) :geometry)))
      (if (eq :foot adapter) :relative :absolute))))

(defun timing-margin-reader (entry outcomes probe env config e2e)
  ;; On these builds CUU can cross the top margin with DECOM off.
  ;; Check the margins again after the last read, outside the timer.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (steps (and test (case-steps test))))
    (when (and test (null (rest (resolved-tests entry))) (null (resolved-context entry))
               (equal "dec-vt100/reset/ris-reply-timing" (behaviour-id rule))
               (eq :none (behaviour-detection rule))
               (equal (list "ecma-48/reports/cpr-reply" *cup-clamp-behaviour* *cuu-margin-behaviour*)
                      (behaviour-assumes rule))
               (eq :pass (gethash "ecma-48/reports/cpr-reply" outcomes))
               (eq :pass (gethash *cup-clamp-behaviour* outcomes))
               (eq :fail (gethash *cuu-margin-behaviour* outcomes))
               (not (or (ttest-case-setup test) (ttest-case-restore test)))
               (member (ttest-case-slug test) '(:immediate-control :delayed-control :immediate :delayed :demo))
               (eq :expect-reset-timing (first (second steps)))
               (= 1 (count :expect-reset-timing steps :key #'first))
               (equal (remove-if-not (lambda (step) (eq :expect-cursor (first step))) steps)
                      (if (demo-case-p test) '((:expect-cursor 24 1))
                          '((:expect-cursor (:rows) 1) (:expect-cursor 1 1)))))
      (margin-reader-profile probe env config e2e))))

(defun check-region-ends (session probe profile narrow)
  (session-send session '(:csi "?6" #\h) '(:csi "1;5" #\H))
  (and (exact-cursor-control-p session probe (if (and narrow (eq profile :absolute)) 5 1) 5)
       (progn
         (session-send session '(:csi "99;8" #\H))
         (exact-cursor-control-p session probe (cond ((not narrow) 24) ((eq profile :relative) 6) (t 10)) 8))))

(defun check-timing-margins (session probe narrow)
  ;; Read the mode before changing anything. Calibrate against both
  ;; states and verify a transition back to absolute addressing. No
  ;; reliance on DECSC retaining DECOM when DECRQM can read it directly.
  (when (eq :answered (getf probe :decrqm))
    (return-from check-timing-margins
      (and (unwind-protect
                (and (exact-origin-mode-p session probe narrow)
                     (check-region-ends session probe *timing-margins* narrow)
                     (exact-origin-mode-p session probe t))
             (session-send session '(:csi "?6" #\l) '(:csi "" #\r) '(:csi "1;1" #\H)))
           (exact-origin-mode-p session probe nil))))
  ;; Save the current origin mode before setting DECOM for the height
  ;; measurement. Then challenge the saved mode in a six-row region.
  ;; In both coordinate systems only an absolute jump can reach row 24
  ;; in that region. Check both possible saved states during calibration.
  (let ((top (if (eq *timing-margins* :relative) 1 5))
        (bottom (if (eq *timing-margins* :relative) 6 10)))
    (flet ((jump (params row column)
             (session-send session (list :csi params #\H))
             (exact-cursor-control-p session probe row column)))
      (unwind-protect
           (progn
             (session-send session '(:esc "7"))
             (and (check-region-ends session probe *timing-margins* narrow)
                  (progn
                    (when narrow (session-send session '(:csi "?6" #\l)))
                    (session-send session '(:esc "8") '(:csi "5;10" #\r))
                    (jump "99;11" (if narrow bottom 24) 11))
                  (progn
                    (session-send session '(:csi "?6" #\h))
                    (and (jump "1;12" top 12) (jump "99;13" bottom 13)))))
        (session-send session '(:csi "?6" #\l) '(:csi "" #\r) '(:csi "1;1" #\H))))))

(defun calibrate-timing-margins (session probe)
  (and (equal '(24 80) (session-geometry-dimensions session))
       (progn
         (session-send session '(:csi "5;10" #\r) '(:csi "?6" #\h))
         (check-timing-margins session probe t))
       (check-timing-margins session probe nil)
       (progn
         (session-send session '(:csi "7;1" #\H) '(:csi "99" #\A))
         (exact-cursor-control-p session probe 1 1))))

(defparameter *cud-margin-behaviour* "dec-vt100/cursor/cud-stops-at-bottom-margin")
(defstruct scroll-check kind profile stimulus column start confirmed)
(defvar *scroll-check* nil)

(defun selected-scroll-check (entry outcomes profile)
  ;; Discover a cursor contradiction before CUD, or independently
  ;; confirm both ends when resetting to the full screen. Neither can
  ;; prove that CUD itself respects a partial scrolling region.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (assumes (behaviour-assumes rule)) (steps (and test (case-steps test))))
    (when (and profile test (null (rest (resolved-tests entry))) (null (resolved-context entry))
               (eq :none (behaviour-detection rule)) (not (or (ttest-case-setup test) (ttest-case-restore test)))
               (member *cud-margin-behaviour* assumes :test #'equal)
               (member "ecma-48/reports/cpr-reply" assumes :test #'equal)
               (loop for id in assumes
                     always (eq (gethash id outcomes) (if (equal id *cud-margin-behaviour*) :fail :pass))))
      (cond ((and (equal (behaviour-id rule) "dec-vt100/scroll/decstbm-defaults-to-full-screen")
                  (eq (ttest-case-slug test) :no-parameters)
                  (equal steps '((:send (:csi "5;10" #\r) (:csi "" #\r) (:csi "7;1" #\H) (:csi "99" #\B))
                                 (:expect-cursor (:rows) 1))))
             (make-scroll-check :kind :full :profile profile :stimulus (first steps)))
            ((and (equal (behaviour-id rule) "dec-vt100/scroll/decstbm-rejects-single-line-region")
                  (member (ttest-case-slug test) '(:one-line :bottom-above-top :demo)))
             (let* ((col (if (eq (ttest-case-slug test) :demo) 20 7))
                    (pos (position :expect-cursor steps :key #'first)))
               (when (and pos (plusp pos)
                          (equal (nth pos steps) (list :expect-cursor 7 col))
                          (equal (nth (1- pos) steps)
                                 (list :send '(:csi "5;10" #\r) (list :csi (format nil "7;~D" col) #\H)
                                       (if (eq (ttest-case-slug test) :bottom-above-top)
                                           '(:csi "9;6" #\r) '(:csi "8;8" #\r)))))
                 (make-scroll-check :kind :invalid :profile profile :column col
                                    :stimulus (nth (1- pos) steps)))))))))

(defun perform-scroll-check (session step env check)
  (let ((probe (env-probe env)) (full (eq (scroll-check-kind check) :full)))
    (cond ((equal step (scroll-check-stimulus check))
           (if full
               (progn
                 ;; Run a control without the empty DECSTBM first.
                 ;; The same jumps must still expose the six-row region.
                 (session-send session (second step) (fourth step) (fifth step))
                 (unwind-protect
                      (setf (scroll-check-start check)
                            (check-region-ends session probe (scroll-check-profile check) t))
                   (session-send session '(:csi "?6" #\l) '(:csi "1;24" #\r) '(:csi "1;1" #\H)))
                 (perform-step session step env))
               (progn
                 (session-send session (second step) (third step))
                 (setf (scroll-check-start check)
                       (exact-cursor-control-p session probe 7 (scroll-check-column check)))
                 (perform-step session (list :send (fourth step)) env))))
          ((and (scroll-check-start check) (eq (first step) :expect-cursor))
           (setf (scroll-check-start check) nil)
           (let ((offset (length (session-ordered-io session))))
             (multiple-value-bind (outcome seen expected note tier route) (perform-step session step env)
               (when (and (eq outcome (if full :pass :fail))
                          (eq :cursor (first seen)) (= 3 (length seen))
                          (equal expected (if full '(:cursor 24 1) (list :cursor 7 (scroll-check-column check))))
                          (eq outcome (if (equal seen expected) :pass :fail))
                          (typep (second seen) '(integer 1 24)) (typep (third seen) '(integer 1 80))
                          (equalp (encode-form (list :csi (format nil "~D;~D" (second seen) (third seen)) #\R))
                                  (fenced-report-bytes (make-result :io (nthcdr offset (session-ordered-io session)))
                                                       probe *cpr-request*))
                          (or (not full)
                              (unwind-protect (check-region-ends session probe (scroll-check-profile check) nil)
                                (session-send session '(:csi "?6" #\l)))))
                 (setf (scroll-check-confirmed check) t))
               (values outcome seen expected note tier route))))
          (t (perform-step session step env)))))

(defparameter *reset-origin-behaviour* "dec-vt220/reset/decstr-resets-origin-mode-and-margins")
(defstruct reset-position stimulus row col demo moved confirmed)
(defvar *reset-position* nil)

(defun selected-reset-position (entry outcomes probe)
  ;; An ignored DECSTR would appear to preserve the cursor. When the
  ;; reset prerequisite failed, only a witnessed displacement can decide.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (steps (and test (case-steps test)))
         (i (position :expect-cursor steps :key #'first))
         (stimulus (and i (plusp i) (nth (1- i) steps))))
    (when (and (equal (behaviour-id rule) "dec-vt220/reset/decstr-keeps-cursor-position")
               stimulus (not (rest (resolved-tests entry))) (not (resolved-context entry))
               (eq :none (behaviour-detection rule)) (not (ttest-case-setup test)) (not (ttest-case-restore test))
               (equal (behaviour-assumes rule)
                      (list "ecma-48/reports/cpr-reply" "ecma-48/cursor/cup" *reset-origin-behaviour*))
               (eq :pass (gethash "ecma-48/reports/cpr-reply" outcomes))
               (eq :pass (gethash "ecma-48/cursor/cup" outcomes))
               (eq :fail (gethash *reset-origin-behaviour* outcomes))
               (equal '(24 80) (getf probe :geometry)) (equal "?1;0c" (getf probe :da1))
               (eql 1 (getf probe :level)) (null (getf probe :max-level)))
      (let* ((slug (ttest-case-slug test)) (demo (eq slug :demo))
             (pos (second (assoc slug '((:mid-screen (7 15)) (:bottom-right (20 70)) (:demo (8 40)))))))
        (when (and pos (eq :send (first stimulus))
                   (equal (last (rest stimulus) (if demo 3 2))
                          (append (list (list :csi (format nil "~D;~D" (first pos) (second pos)) #\H)
                                        '(:csi "!" #\p))
                                  (when demo '((:text "*")))))
                   (equal (nth i steps) (list :expect-cursor (first pos) (+ (second pos) (if demo 1 0)))))
          (make-reset-position :stimulus stimulus :row (first pos) :col (second pos) :demo demo))))))

(defun reset-position-reply-p (session probe start row col)
  (and (typep row '(integer 1 24)) (typep col '(integer 1 80))
       (equalp (encode-form (list :csi (format nil "~D;~D" row col) #\R))
               (fenced-report-bytes (make-result :io (nthcdr start (session-ordered-io session)))
                                    probe *cpr-request*))))

(defun perform-reset-position-step (session step env control)
  (let* ((probe (env-probe env)) (row (reset-position-row control)) (col (reset-position-col control))
         (demo (reset-position-demo control)) (last (+ col (if demo 1 0))))
    (cond ((equal step (reset-position-stimulus control))
           ;; Keep the reset's DA1 barrier. In the demo, measure the
           ;; motion before the asterisk can advance the cursor itself.
           (send-step-forms session (butlast (rest step) (if demo 2 1)))
           (let ((placed (exact-cursor-control-p session probe row col))
                 (start (length (session-io session)))
                 (suffix (last step (if demo 2 1))))
             (send-step-forms session (list (first suffix)))
             (multiple-value-bind (r c) (session-cpr session)
               (setf (reset-position-moved control)
                     (and placed (reset-position-reply-p session probe start r c)
                          (not (and (= row r) (= col c))) (list r c))))
             (when demo (send-step-forms session (rest suffix))))
           :pass)
          ((and (reset-position-moved control) (eq :expect-cursor (first step)))
           (let* ((start (length (session-io session))) (after (reset-position-moved control))
                  (r (first after)) (c (+ (second after) (if demo 1 0))))
             (multiple-value-bind (outcome seen expected note tier route) (perform-step session step env)
               (setf (reset-position-confirmed control)
                     (and (eq :fail outcome) (equal expected (list :cursor row last))
                          (equal seen (list :cursor r c))
                          (reset-position-reply-p session probe start r c)))
               (values outcome seen expected note tier route))))
          (t (perform-step session step env)))))

(defvar *column-control* nil)

(defun column-report-control-p (entry outcomes probe e2e)
  ;; The CUP demonstration writes a letter after jumping off the right
  ;; edge. The DECCOLM cases use a report of width, with no grid claim.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (steps (and test (case-steps test))))
    (and test (null (rest (resolved-tests entry))) (null (resolved-context entry))
         (equal "dec-vt100/modes/deccolm-selects-column-count" (behaviour-id rule))
         (eq :none (behaviour-detection rule))
         (equal (list "ecma-48/reports/cpr-reply" *cup-clamp-behaviour*) (behaviour-assumes rule))
         (eq :pass (gethash "ecma-48/reports/cpr-reply" outcomes))
         (eq :fail (gethash *cup-clamp-behaviour* outcomes))
         (equal '(24 80) (getf probe :geometry))
         (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
         (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
         (equal '(24 80) (getf (getf e2e :startup) :geometry))
         (null (ttest-case-setup test)) (equal '((:send (:csi "?3" #\l))) (ttest-case-restore test))
         (case (ttest-case-slug test)
           (:set-gives-132
            (equal steps '((:send (:csi "?3" #\h) (:csi "1;999" #\H)) (:expect-cursor 1 132))))
           (:reset-gives-80
            (equal steps '((:send (:csi "?3" #\h) (:csi "?3" #\l) (:csi "1;999" #\H))
                           (:expect-cursor 1 80))))
           (:demo
            (and (equal (first steps) '(:send (:csi "2" #\J) (:csi "" #\H) (:csi "?3" #\h)))
                 (eq :send (first (second steps)))
                 (equal (nthcdr 2 steps) '((:send (:csi "7;999" #\H)) (:expect-cursor 7 132)
                                            (:send (:text "Z") (:csi "10;1" #\H)) (:snapshot)))))))))

(defun confirm-column-reports (session probe)
  (and (equal '(24 80) (session-geometry-dimensions session))
       (loop for (cup row col) in '(("1;79" 1 79) ("1;999" 1 80) ("7;999" 7 80) ("1;1" 1 1))
             always (progn
                      (session-send session (list :csi cup #\H))
                      (exact-cursor-control-p session probe row col)))))

(defun measure-column-report (session step env)
  ;; Let the ordinary step issue its own query and finish any geometry
  ;; transition. The controller reconciles OS and tty dimensions at that
  ;; boundary. Sample the tty here, before the case restores 80 columns.
  (let ((offset (length (session-ordered-io session))))
    (multiple-value-bind (outcome seen expected note tier route) (perform-step session step env)
      (let* ((size (session-geometry-dimensions session)) (width (second size))
             (wire (make-result :io (nthcdr offset (session-ordered-io session)))))
        (session-observe-io session :control :data
                            (list :column-count :tty size :geometry-epoch (session-geometry-epoch session)) nil)
        (cond ((and (member size '((24 80) (24 132)) :test #'equal)
                    (not (session-geometry-token session))
                    (equal seen (list :cursor (second step) width))
                    (equal expected (cons :cursor (rest step)))
                    (eq outcome (if (equal seen expected) :pass :fail))
                    (equalp (encode-form (list :csi (format nil "~D;~D" (second step) width) #\R))
                            (fenced-report-bytes wire (env-probe env) *cpr-request*)))
               (setf *column-control* width)
               (values outcome seen expected note tier route))
              (t (values :unobservable nil nil (assumption-note *cup-clamp-behaviour* :fail) 1)))))))

(defparameter *column-width-behaviour* "dec-vt100/modes/deccolm-selects-column-count")
(defvar *column-effects* nil)
(defvar *column-response* nil)
(defvar *column-region* nil)

(defun selected-column-effects (entry outcomes probe e2e)
  ;; DEC STD 070 requires the side effects even when the width is
  ;; unchanged. A width failure alone cannot show that DECCOLM ran.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (steps (and test (case-steps test))))
    (when (and test (null (rest (resolved-tests entry))) (null (resolved-context entry))
               (equal "dec-vt100/modes/deccolm-clears-screen-and-homes" (behaviour-id rule))
               (eq :none (behaviour-detection rule))
               (equal (list "ecma-48/reports/cpr-reply" *column-width-behaviour*) (behaviour-assumes rule))
               (eq :pass (gethash "ecma-48/reports/cpr-reply" outcomes))
               (eq :fail (gethash *column-width-behaviour* outcomes))
               (equal '(24 80) (getf probe :geometry)) (getf probe :da1)
               (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
               (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
               (equal '(24 80) (getf (getf e2e :startup) :geometry))
               (null (ttest-case-setup test)) (equal '((:send (:csi "?3" #\l))) (ttest-case-restore test)))
      (case (ttest-case-slug test)
        (:homes-cursor
         (and (equal steps '((:send (:csi "10;10" #\H) (:csi "?3" #\h)) (:expect-cursor 1 1))) :home))
        (:clears-screen
         (and (equal steps '((:send (:csi "5;5" #\H) (:text "m") (:csi "?3" #\h))
                             (:expect-grid (:cell 5 5 " ") (:cursor 1 1)))) :clear))
        (:removes-margins
         (and (equal steps '((:send (:csi "5;10" #\r) (:csi "?3" #\h) (:csi "7;1" #\H) (:csi "99" #\A))
                             (:expect-cursor 1 1))) :margins))
        (:demo
         (and (= (length steps) 8)
              (equal (subseq steps 0 6)
                     '((:send (:csi "2" #\J) (:csi "" #\H))
                       (:send (:csi "1;1" #\H) (:repeat 20 (:repeat 79 (:text "x")) (:c0 :cr :lf)))
                       (:send (:csi "5;10" #\r) (:csi "12;40" #\H) (:csi "?3" #\h))
                       (:expect-cursor 1 1)
                       (:send (:text "H") (:csi "7;5" #\H) (:csi "99" #\A))
                       (:expect-cursor 1 5)))
              (eq :send (first (seventh steps)))
              (equal '(:snapshot) (eighth steps)) :demo))))))

(defun column-region-ends (session probe narrow)
  (unwind-protect (check-region-ends session probe *column-region* narrow)
    (session-send session '(:csi "?6" #\l))))

(defun check-column-start (session probe kind)
  ;; Demonstrate that the test would notice an unchanged screen or
  ;; region. In particular, some terminals cross the top margin on CUU.
  (ecase kind
    (:home
     (session-send session '(:csi "10;10" #\H))
     (exact-cursor-control-p session probe 10 10))
    (:clear
     (session-send session '(:csi "5;5" #\H) '(:text "m"))
     (let ((clauses '((:cell 5 5 "m") (:cursor 5 6))))
       (multiple-value-bind (outcome seen)
           (expect-grid session clauses (default-step-env session '(24 80) t probe))
         (and (eq :pass outcome) (equal seen (cons :grid clauses))))))
    ((:margins :demo)
     (let ((col (if (eq kind :demo) 5 1)))
       (session-send session '(:csi "5;10" #\r))
       (when (eq kind :demo)
         (session-send session '(:csi "12;40" #\H))
         (unless (exact-cursor-control-p session probe 12 40) (return-from check-column-start nil)))
       (session-send session (list :csi (format nil "7;~D" col) #\H))
       (and (exact-cursor-control-p session probe 7 col)
            (if *column-region*
                (column-region-ends session probe t)
                (progn (session-send session '(:csi "99" #\A))
                       (exact-cursor-control-p session probe 5 col))))))))

(defun confirm-column-effects (session probe kind)
  ;; Use a different starting location from every scored request.
  ;; A positive mode transition also admits terminals that do not home.
  (flet ((normal-size ()
           (and (not (session-geometry-token session))
                (equal '(24 80) (session-geometry-dimensions session))))
         (reset-reported ()
           (exact-control-reply session probe (mode-request-form '(:dec 3)) '(:csi "?3;2$" #\y))))
    (when (normal-size)
      (let ((reset (and (eq :answered (getf probe :decrqm)) (reset-reported))) (response nil))
        (session-send session '(:csi "9;13" #\H))
        (when (exact-cursor-control-p session probe 9 13)
          (unwind-protect
               (progn
                 (session-send session '(:csi "?3" #\h))
                 (setf response
                       (cond ((and reset (exact-control-reply session probe (mode-request-form '(:dec 3))
                                                             '(:csi "?3;1$" #\y))) :reported)
                             ((exact-cursor-control-p session probe 1 1) :homed)))
                 (when response
                   (session-send session '(:csi "1;999" #\H))
                   (unless (and (exact-cursor-control-p session probe 1 80) (normal-size))
                     (setf response nil))))
            (session-send session '(:csi "?3" #\l))
            (session-finish-restore-geometry session))
          (when (and response (normal-size) (or (not (eq response :reported)) (reset-reported)))
            (and (unwind-protect (check-column-start session probe kind)
                   (session-send session '(:csi "1;24" #\r) '(:csi "2" #\J) '(:csi "1;1" #\H)))
                 (exact-cursor-control-p session probe 1 1)
                 response)))))))

(defun pending-wrap-control-p (entry outcomes)
  ;; Only tests whose dependency is the delay before wrapping, or a
  ;; comparison with replace mode. A test of a report still needs the
  ;; original report. Check every other prerequisite as usual.
  (let* ((rule (resolved-behaviour entry)) (assumes (behaviour-assumes rule)))
    (and (not (resolved-context entry)) (eq :none (behaviour-detection rule))
         (member (behaviour-id rule)
                 '("dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion"
                   "dec-vt100/wrap/pending-wrap-survives-sgr"
                   "dec-vt102/edit/irm-cursor-advances-as-in-replace"
                   "dec-vt220/reset/decstr-turns-autowrap-off"
                   "dec-vt420/margins/decawm-wraps-at-right-margin") :test #'equal)
         (member *pending-wrap-behaviour* assumes :test #'equal)
         (member "ecma-48/reports/cpr-reply" assumes :test #'equal)
         (loop for id in assumes
               always (eq (gethash id outcomes) (if (equal id *pending-wrap-behaviour*) :fail :pass))))))

(defun placement-control-p (entry outcomes)
  (let* ((rule (resolved-behaviour entry)) (assumes (behaviour-assumes rule)))
    (and (not (resolved-context entry)) (eq :none (behaviour-detection rule))
         (member (behaviour-id rule)
                 '("dec-vt100/reset/ris-resets-margins-and-origin-mode"
                   "dec-vt100/reset/ris-reply-timing"
                   "dec-vt102/edit/dch-clamps-at-line-end"
                   "dec-vt102/edit/irm-drops-characters-past-right-edge") :test #'equal)
         (member *cup-clamp-behaviour* assumes :test #'equal)
         (loop for id in assumes
               always (eq (gethash id outcomes) (if (equal id *cup-clamp-behaviour*) :fail :pass)))
         (placement-plan (first (resolved-tests entry))))))

(defun selected-movement-view (session entry probe env config e2e)
  (let ((adapter (getf env :terminal)) (test (first (resolved-tests entry))))
    (when (and (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
               (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
               (equal '(24 80) (getf (getf e2e :startup) :geometry))
               (equal (getf env :package-store) (second (assoc adapter *link-pins*)))
               (eq :m3-static (getf env :render-profile)) (steady-appearance-policy-p env config)
               (environment-p env) (environment-pixels-p env) (eql 1 (getf env :scale))
               (equal (getf env :semantic-config-sha256) (semantic-config-fingerprint config))
               (equal '(0 0 800 456) (getf env :crop)) (equal '(10 19) (getf env :cell-size))
               (equal '(24 80) (getf env :geometry)) (equal '(24 80) (getf probe :geometry))
               (member (ttest-case-geometry test) '((:probe) (24 80)) :test #'equal)
               (not (getf probe :max-level)) (getf probe :da1)
               (session-capture session) (control-capability-p (session-controller session) :screenshot))
      (make-cursor-view :session session :case-id (ttest-case-id test) :size '(10 19)
                        :crop (getf env :crop) :epoch (session-geometry-epoch session)))))

(defun selected-appearance-control (id environment config e2e)
  ;; A before-picture may only split an exact send at a form boundary.
  ;; The letter control instead runs after the entire authored scene.
  (when (and (getf e2e :source-hash) (appearance-control-policy-p environment config))
    (let* ((compare (member (getf environment :terminal) '(:vt100 :common-term :contour :wezterm)))
           (width (or compare
                     (and (eq :xterm (getf environment :terminal))
                          (equal "xterm-412" (getf environment :version))))))
      (cond
        ((and (eq :rio (getf environment :terminal)) (equal '(7 14) (getf environment :cell-size))
              (not *delivery-mutation*) (plain-page-control id))
         :plain-page)
        ((and (letter-scene-kind id) (not (eq :xterm (getf environment :terminal)))
              (not *delivery-mutation*))
         :letters)
        ((member id '("dec-vt220/rendering/dectcem-hides-cursor#scored"
                      "dec-vt220/rendering/dectcem-hides-cursor#demo") :test #'equal)
         (list *cursor-hide-control-name* 3
               '(:send (:csi "8;1" #\H) (:text "Cursor target: [ ]") (:csi "8;17" #\H) (:csi "?25" #\l))))
        ((and width (equal id "dec-vt100/rendering/decswl-draws-single-width-again#demo"))
         (list* *wide-line-control-name* 3
               '(:send (:csi "5;1" #\H) (:esc "#6") (:text "BIG") (:csi "5;1" #\H) (:esc "#5")
                 (:csi "5;30" #\H) (:text "Z") (:csi "?25" #\l)) (when compare '(:letters))))
        ((and width (equal id "dec-vt100/rendering/erase-draws-single-width-again#demo"))
         (list* *wide-line-control-name* 4
                '(:send (:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE") (:csi "2" #\J))
                (when compare '(:letters))))))))

(defvar *rgb-placement-environment* nil)
(defvar *rgb-placement-reference* nil)
(defvar *rgb-placement-evidence* nil)
(defvar *rgb-placement-presentation* nil)
(defvar *rgb-placement-unobservable-reason* nil)

(declaim (ftype function rgb-placement-case-p rgb-placement-scope))

(defun independent-resize-check-p (session env case step next observed)
  ;; Sending mode 2048 and externally changing the window size are
  ;; separate stimuli. Only continue after a *delivered* unanswered
  ;; query, with no pending bytes that might enter the raw capture.
  (and case
       (equal (case-behaviour-id case) "in-band-resize-2048/reports/resize-completion-notifies")
       (equal step '(:expect-mode (:dec 2048) :set))
       (equal next '(:input (:resize 30 100) (:expect-input (:resize-report 30 100 :pixels :measured))))
       (eq :input (first observed)) (eq :pass (getf (rest observed) :outcome))
       (equal (getf (rest observed) :expected) '(:one-of (:bytes) (:resize-report 24 80 :pixels :measured)))
       (control-capability-p (session-controller session) :resize)
       (not (or (session-pending session) (session-outstanding session)
                (session-stale-replies session) (session-input-transaction session)))
       (input-parser-complete-p (session-decoder session))
       (let* ((io (session-ordered-io session))
              (start (position-if (lambda (e) (getf e :cleanup)) io :from-end t))
              (query (mode-request-form '(:dec 2048)))
              (enable (find-if (lambda (e) (and (eq (getf e :direction) :tx) (not (getf e :cleanup))))
                               io :from-end t :end start)))
         (and start
              (equalp (getf enable :octets) (encode-form '(:csi "?2048" #\h)))
              (equalp #() (fenced-report-bytes (make-result :io (nthcdr (1+ start) io))
                                                (env-probe env) query))))))

(defun selected-wezterm-edge (entry outcomes)
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (cpr "ecma-48/reports/cpr-reply") (width "dec-vt100/lines/decdwl-halves-line-width")
         (row (and test (wezterm-edge-row test))))
    (when (and row (null (rest (resolved-tests entry))) (null (resolved-context entry))
               (eq :none (behaviour-detection rule)) (eq :pass (gethash cpr outcomes))
               (equal (behaviour-id rule) (case-behaviour-id test))
               ;; A selected run receives just its direct prerequisites.
               ;; For erase, measure the change of width in this window.
               (let ((requires (behaviour-assumes rule)))
                 (cond ((/= row 5) (equal requires (list cpr)))
                       ((line-erase-test-p test)
                        (and (equal requires (list cpr width))
                             (member (gethash width outcomes) '(:fail :unobservable))))
                       (t (and (equal requires (list cpr *cup-clamp-behaviour*))
                               (eq :fail (gethash *cup-clamp-behaviour* outcomes)))))))
      row)))

(defun perform-edge-report (session step env view demo)
  ;; Keep this CPR separate from later queries by a grid assertion.
  (let ((offset (length (session-ordered-io session))) (row (cursor-view-edge-row view)))
    (multiple-value-bind (outcome seen expected note tier route) (perform-step session step env)
      (when (and (eq outcome :pass) (equal expected (list :cursor row 80)) (equal seen expected)
                 (equal (cursor-view-reference view) (when (= 5 row) '(:line-wide :line-normal)))
                 (equalp (encode-form (list :csi (format nil "~D;80" row) #\R))
                         (fenced-report-bytes (make-result :io (nthcdr offset (session-ordered-io session)))
                                              (env-probe env) *cpr-request*)))
        (check-wezterm-edge view :edge-jump demo))
      (values outcome seen expected note tier route))))

(defun perform-line-erase-step (session step env view demo)
  ;; Split the authored send only at command boundaries. These readings
  ;; never move the cursor. The marker control runs after the last step.
  (cond ((and (eq (first step) :send) (equal (third step) '(:esc "#6")))
         (perform-step session (list :send (second step)) env)
         (read-line-erase-frame view :line-normal demo)
         (perform-step session (list :send (third step)) env)
         (read-line-erase-frame view :line-wide demo)
         (perform-step session (cons :send (cdddr step)) env))
        ((and (eq (first step) :expect-cursor) (cursor-view-edge-row view))
         (perform-edge-report session step env view demo))
        ((eq (first step) :expect-cursor)
         (multiple-value-prog1 (perform-step session step env)
           (read-line-erase-frame view :line-edge demo)))
        (t (perform-step session step env))))

(defun isolated-tap-reference (step)
  ;; Each of these blocks arms a new input transaction, delivers one tap,
  ;; waits for quiet and releases the keys. A hold or a compound gesture
  ;; could affect a later step and must retain the normal stopping rule.
  (when (and (eq :input (first step)) (= 3 (length step))
             (eq :press (first (second step)))
             (eq :expect-input (first (third step))))
    (let ((action (input-step-action (second step)))
          (tap (second (third step))))
      (when (and (eq :kitty-tap (first tap)) (eq :tap (getf action :event))
                 (eq (getf action :key) (second tap))
                 (equal (getf action :mods) (fourth tap))
                 (equal (getf action :locks) (seventh tap)))
        tap))))

(defun later-tap-check-p (step observed expected later)
  ;; Only a missing reference may be deferred. A key that the controller
  ;; could not deliver or a broken input fence still ends the test.
  (and *record-row-checks* (not *kitty-tap-origin*) (equal expected '(:input nil))
       (isolated-tap-reference step)
       (eq :input (first observed))
       (vectorp (getf (rest observed) :actual))
       (let ((actions (getf (rest observed) :actions)))
         (and (= 1 (length actions))
              (equal (getf (first actions) :action) (input-step-action (second step)))
              (eq :ok (getf (getf (first actions) :ack) :status))))
       (let ((measurable nil))
         (dolist (next later measurable)
           (unless (member next '((:send (:csi "=0" #\u)) (:send (:csi "=1" #\u))
                                  (:send (:csi "=8" #\u)) (:send (:csi "=10" #\u))) :test #'equal)
             (let ((tap (isolated-tap-reference next)))
               (unless tap (return nil))
               (when (and (seventh tap) (eq :vt100 (getf *kitty-tap-terminfo* :adapter)))
                 (return measurable))
               (when (resolve-kitty-tap tap nil *kitty-tap-terminfo*) (setf measurable t))))))))

(defun perform-steps (session steps geometry required &optional case
                      (env (default-step-env session geometry required (list :geometry geometry))))
  (let ((outcome :pass) (tier 1) observed expected note skipped skipped-outcome evidence capture-notes reference
        conformance-p visual decided shown deferred-snapshot resize-check missing-tap (routes '()))
    (flet ((snapshot (arguments &optional next-step)
             (multiple-value-bind (items capture-note deferred)
                 (perform-snapshot session arguments case next-step)
               (setf deferred-snapshot deferred)
               (setf evidence (append evidence items))
               (push (list :snapshot (or (getf arguments :name) "default")
                           :outcome :visual-unconfirmed :tier 4
                           :reason (or capture-note "capture has no reviewed regression comparison"))
                     visual)
               (when capture-note
                 (push capture-note capture-notes)))))
      (loop for (test-step . later) on steps
            for kind = (and (consp test-step) (first test-step))
            do (cond (deferred-snapshot
                      ;; Only an immediately following release can discharge
                      ;; an animation's pending reply. Never issue a second
                      ;; query that might mask a lost first reply.
                      (unless (equal test-step '(:send (:csi "?2026" #\l)))
                        (protocol-fail "Expected synchronized output release"))
                      (perform-step session test-step env)
                      (finish-deferred-snapshot session)
                      (setf deferred-snapshot nil))
                     ((eq kind :show-observation)
                      (show-observation session (rest test-step) shown geometry))
                     ((eq kind :snapshot)
                      (snapshot (rest test-step) (first later)))
                     ((and (consp *appearance-control*) case (not decided) (equal test-step (third *appearance-control*)))
                      (destructuring-bind (name count step &optional comparison) *appearance-control*
                        (perform-step session (subseq step 0 (1+ count)) env)
                        (when (eq comparison :letters) (session-send session '(:csi "?25" #\l)))
                        (multiple-value-bind (items problem) (perform-snapshot session (list :name name) case)
                          (setf reference items)
                          (when problem (push problem capture-notes)))
                        (perform-step session (cons :send (nthcdr (1+ count) step)) env)))
                     ((eq kind :expect-golden)
                      (multiple-value-bind (observation items)
                          (handler-case (observe-golden session case (rest test-step))
                            (ttest-error (condition)
                              (values (list :snapshot (getf (rest test-step) :name)
                                            :outcome :visual-unconfirmed :tier 4
                                            :reason (ttest-error-message condition)) nil)))
                        (push observation visual)
                        (setf evidence (append evidence items))))
                     ((not decided)
                      (multiple-value-bind (step-outcome step-observed step-expected step-note step-tier route)
                          (cond (*origin-check* (perform-origin-check session test-step env *origin-check*))
                                (*scroll-check* (perform-scroll-check session test-step env *scroll-check*))
                                (*reset-position* (perform-reset-position-step session test-step env *reset-position*))
                                ((or *line-erase-view* *wezterm-edge-view*)
                                 (perform-line-erase-step session test-step env (or *line-erase-view* *wezterm-edge-view*)
                                                          (demo-case-p case)))
                                ((and *column-control* (eq :expect-cursor (first test-step)))
                                 (measure-column-report session test-step env))
                                (t (perform-step session test-step env)))
                        (when (or step-expected (not (eq :pass step-outcome)))
                          (setf conformance-p t))
                        (when route
                          (pushnew route routes :test #'equal))
                        (cond ((skip-outcome-p step-outcome)
                               (setf skipped step-note
                                     skipped-outcome (worse-skip-outcome skipped-outcome step-outcome)))
                              ((and (eq step-outcome :unobservable)
                                    (later-tap-check-p test-step step-observed step-expected later))
                               (unless missing-tap (setf missing-tap (list step-observed step-expected step-note))))
                              ((and (eq step-outcome :unobservable) (equal step-note "DECRQM not answered")
                                    (independent-resize-check-p session env case test-step (first later) observed))
                               (setf resize-check (list :unobservable nil step-expected step-note)))
                              ((and resize-check (eq step-outcome :fail)
                                    (equal step-expected '(:input (:resize-report 30 100 :pixels :measured))))
                               ;; Keep this contradiction while the remaining
                               ;; cursor and window restoration checks run.
                               (setf shown step-observed
                                     resize-check (list :fail step-observed step-expected
                                                        "The mode query was unanswered and the verified resize did not produce the required size report.")))
                              (t
                               (when step-expected
                                 (setf observed step-observed
                                       expected step-expected
                                       shown step-observed)
                                 (when (member step-outcome '(:pass :fail))
                                   (setf tier (max tier (or step-tier 1)))))
                               (unless (eq step-outcome :pass)
                                 (setf outcome step-outcome
                                       note step-note
                                       decided t))))))
                     ((eq kind :send)
                      (perform-step session test-step env))
                     (t (setf shown :not-checked)))
               (setf *case-evidence* evidence *case-visual* (reverse visual))
            until (and decided (not deferred-snapshot) (not (snapshot-ahead-p later))))
      (when (and case (glyph-demo-test-p case) (not (glyph-scene-capture (glyph-observed-record observed))))
        (snapshot nil)
        (setf *case-evidence* evidence *case-visual* (reverse visual))))
    (when (and *wezterm-edge-view* case (eq outcome :pass) conformance-p
               (not (or skipped decided capture-notes deferred-snapshot))
               (or (not (demo-case-p case)) (= 1 (length evidence))))
      (confirm-wezterm-edge *wezterm-edge-view* (demo-case-p case)))
    ;; A mismatch with a known reference refutes the conjunction. A
    ;; missing comparison can never turn into a pass or a complete row.
    (when missing-tap
      (cond ((or (eq outcome :pass) (and (eq outcome :unobservable) (equal expected '(:input nil))))
             (setf outcome :unobservable observed (first missing-tap) expected (second missing-tap)
                   note (third missing-tap) decided t))
            ((eq outcome :fail)
             (setf note (join-notes (list "An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check." note))))))
    ;; Never convert a missing mode report to a pass. Preserve errors,
    ;; including a failed input cleanup, over either observation.
    (when (and resize-check (or (eq outcome :pass)
                                (and (eq (first resize-check) :fail) (member outcome '(:fail :unobservable)))))
      (setf outcome (first resize-check) observed (second resize-check)
            expected (third resize-check) note (fourth resize-check) decided t))
    (when (and (eq :plain-page *appearance-control*) case (not decided)
               (= 1 (length evidence)) (not (or reference *delivery-mutation*)))
      (apply #'session-send session (plain-page-control (ttest-case-id case)))
      (multiple-value-bind (items problem) (perform-snapshot session (list :name *plain-page-name*) case)
        (setf reference items)
        (when problem (push problem capture-notes))))
    (when (and (eq :letters *appearance-control*) case (letter-scene-kind (ttest-case-id case))
               (eq :unobservable outcome) (consp observed) (eq (first observed) :glyph-scaled)
               (eq :absent (getf (rest observed) :report-class))
               (not (or *delivery-mutation* reference evidence *glyph-case-evidence*)))
      (multiple-value-bind (items problem) (capture-letter-scene session case)
        (setf reference items)
        (when problem (push problem capture-notes))))
    ;; For a renderer that stretches its own cells we can check the
    ;; original and restored width using an independent normal line.
    ;; This draw occurs after the last authored snapshot.
    (when (and reference (consp *appearance-control*) (equal (first *appearance-control*) *wide-line-control-name*)
               (eq :letters (fourth *appearance-control*))
               (not decided) case evidence)
      (apply #'session-send session *letter-width-control*)
      (multiple-value-bind (items problem) (perform-snapshot session (list :name *letter-check-name*) case)
        (setf reference (append reference items))
        (when problem (push problem capture-notes))))
    (when *rgb-placement-presentation* (push *rgb-placement-presentation* visual))
    (setf evidence (append evidence reference *glyph-case-evidence* (reverse *rgb-placement-evidence*)))
    (when (and *origin-check* (not (origin-check-confirmed *origin-check*)) (not (eq outcome :error)))
      (return-from perform-steps
        (values :unobservable nil nil (assumption-note *cup-origin-behaviour* :fail)
                1 evidence :legacy (nreverse visual))))
    (when (and *scroll-check* (not (scroll-check-confirmed *scroll-check*))
               (not (eq :error outcome)))
      (return-from perform-steps
        (values :unobservable nil nil (assumption-note *cud-margin-behaviour* :fail)
                1 evidence :legacy (nreverse visual))))
    (when (and *reset-position* (not (eq :error outcome))
               (not (and (eq :fail outcome) (reset-position-confirmed *reset-position*))))
      (return-from perform-steps
        (values :unobservable nil nil (assumption-note *reset-origin-behaviour* :fail)
                1 evidence :legacy (nreverse visual))))
    ;; On builds where CUU crosses a live margin, the authored cursor
    ;; assertion alone could pass even if the region survived. Inspect
    ;; both ends after the last snapshot, before the restoring DECCOLM.
    (when (and *column-region* *column-response* (eq outcome :pass)
               (not (column-region-ends session (env-probe env) nil)))
      (setf *column-response* nil)
      (return-from perform-steps
        (values :unobservable nil nil (assumption-note *column-width-behaviour* :fail)
                1 evidence :legacy (nreverse visual))))
    ;; Keep the original timing window, CPRs and final snapshot intact.
    ;; A reply gap, cleanup error or other non-verdict stays as recorded.
    (when (and *timing-margins* (member outcome '(:pass :fail)))
      (unless (and (equal '(24 80) (session-geometry-dimensions session))
                   (check-timing-margins session (env-probe env) nil)
                   (exact-cursor-control-p session (env-probe env) 1 1))
        (return-from perform-steps
          (values :unobservable nil nil (assumption-note *cuu-margin-behaviour* :fail)
                  1 evidence :legacy (nreverse visual))))
      (setf *timing-margins-verified* t))
    (let ((capture-note (join-notes (reverse capture-notes)))
          (route-notes (join-notes (reverse routes))))
      (if (and skipped (eq outcome :pass) (null expected))
          (values (skipped-step-outcome skipped-outcome) nil nil
                  (join-notes (list skipped route-notes capture-note)) tier evidence
                  (list :outcome (skipped-step-outcome skipped-outcome) :tier tier) (nreverse visual))
          (values outcome observed expected
                  (join-notes (list (if decided note skipped) route-notes capture-note))
                  tier evidence (and conformance-p (list :outcome outcome :tier tier)) (nreverse visual))))))

(defun case-geometry (case probe)
  (let ((declared (ttest-case-geometry case))
        (probed (getf probe :geometry)))
    (cond ((equal declared '(:probe)) probed)
          ((or (null probed) (equal declared probed)) declared)
          (t (step-fail "the test needs geometry ~{~D×~D~} but the probe found ~{~D×~D~}"
                        declared probed)))))

(defun probe-geometry-env (session probe required &key geometry detection)
  (make-step-env :geometry (or geometry (getf probe :geometry))
                 :required required
                 :probe probe
                 :routes (session-routes session probe)
                 :detection detection))

(defstruct level-check target start)
(defvar *level-check* nil)

(defun perform-case (session case probe required context detection)
  (let* ((geometry (case-geometry case probe))
         (steps (case-steps case))
         (*case-grid-reader* (prepare-case-grid (session-transport session) session steps probe))
         (group (glyph-case-group steps))
         (clauses (and group (glyph-group-clauses group)))
         (*glyph-calibration* nil) (*glyph-calibration-note* nil)
         (*glyph-case-state* (list geometry case nil nil nil))
         (*glyph-case-evidence* nil)
         (scaled (glyph-scaled-test-p case))
         (*glyph-scaled-calibration* nil) (*glyph-scaled-absence* nil) (*glyph-scaled-case-state* nil)
         (enter (and context (edge-enter context)))
         (exit (and context (edge-exit context))))
    (when scaled
      (setf *glyph-scaled-case-state*
            (list :phase :payload :geometry geometry :case-id (ttest-case-id case)
                  :witness-row (handler-case (multiple-value-bind (clause witness) (glyph-scaled-case-parts case)
                                               (declare (ignore clause))
                                               (second witness))
                                 (error () nil))))
      (cond ((or enter exit)
             (setf *glyph-scaled-absence* (glyph-scaled-absent ":glyph-scaled tests take no edge context sends")))
            ((transport-grid (session-transport session))
             (setf *glyph-scaled-absence* (glyph-scaled-absent ":glyph-scaled needs controller screenshots, not a grid")))
            (t (multiple-value-setq (*glyph-scaled-calibration* *glyph-scaled-absence*)
                 (calibrate-glyph-scaled session case geometry))
               (when *glyph-scaled-calibration*
                 (handler-case
                     (unwind-protect
                          (progn
                            (session-send session '(:csi "?25" #\l))
                            (multiple-value-bind (s0 epoch item) (glyph-capture-frame session (ttest-case-id case) "glyph-s0")
                              (setf (getf *glyph-scaled-case-state* :s0) s0 (getf *glyph-scaled-case-state* :s0-epoch) epoch
                                    (getf *glyph-scaled-case-state* :s0-item) item)))
                       (session-send session '(:csi "?25" #\h)))
                   (glyph-evidence-error (condition) (error condition))
                   (error (condition)
                     (setf (getf *glyph-scaled-case-state* :s0-note) (format nil "glyph S0 failed: ~A" condition))))))))
    ;; Calibrate the offered grid first. If it is absent, establish
    ;; the visual baseline only after the calibration screen was cleared.
    (when (eq session *xterm-protection-candidate*)
      (unless (calibrate-xterm-protection session)
        (return-from perform-case
          (values :unobservable nil nil "screen print cannot show the protected attribute: calibration failed"
                  2 nil '(:outcome :unobservable :tier 2) nil)))
      (setf *xterm-protection-session* session))
    (when *xterm-space-case*
      (unless (calibrate-xterm-spaces session)
        (return-from perform-case
          (values :unobservable nil nil "The screen print did not distinguish plain and styled spaces"
                  2 nil '(:outcome :unobservable :tier 2) nil)))
      (setf *xterm-space-session* session))
    (when (and *cursor-view* (eq session (cursor-view-session *cursor-view*)))
      (calibrate-cursor-view *cursor-view*))
    (when (and *selected-text-observer* (eq session *selected-text-session*))
      (setf *text-calibration-error* (nth-value 1 (calibrate-native-text session))))
    ;; These are prerequisite controls. If one is inconclusive, return
    ;; the same unexecuted result as skipped-results. No authored send,
    ;; assertion or snapshot has run. Keep the control evidence and I/O.
    (when (and *origin-check* (not (calibrate-origin-reports session probe *origin-check*)))
      (return-from perform-case
        (values :unobservable nil nil (assumption-note *cup-origin-behaviour* :fail)
                1 nil :legacy nil)))
    (when (and *timing-margins* (not (calibrate-timing-margins session probe)))
      (return-from perform-case
        (values :unobservable nil nil (assumption-note *cuu-margin-behaviour* :fail)
                1 nil :legacy nil)))
    (when *vt52-address-control*
      (unless (confirm-vt52-addressing session probe)
        (return-from perform-case
          (values :unobservable nil nil (assumption-note *vt52-address-behaviour* :fail)
                  1 nil :legacy nil)))
      (setf *vt52-address-control* :confirmed))
    (when (and *column-control* (not (confirm-column-reports session probe)))
      (return-from perform-case
        (values :unobservable nil nil (assumption-note *cup-clamp-behaviour* :fail)
                1 nil :legacy nil)))
    (when *level-check*
      (unless (calibrate-level-report session probe)
        (return-from perform-case (values :unobservable nil nil "Level control unavailable" 1 nil :legacy nil)))
      (setf (level-check-start *level-check*) (length (session-ordered-io session))))
    (when *column-effects*
      (unless (setf *column-response* (confirm-column-effects session probe *column-effects*))
        (return-from perform-case
          (values :unobservable nil nil (assumption-note *column-width-behaviour* :fail)
                  1 nil :legacy nil))))
    (when (and *wrap-view* (not (confirm-pending-wrap *wrap-view*)))
      (return-from perform-case
        (values :unobservable nil nil (assumption-note *pending-wrap-behaviour* :fail)
                1 nil :legacy nil)))
    (when (and *placement-view* (not (confirm-placements *placement-view* (placement-plan case))))
      (return-from perform-case
        (values :unobservable nil nil (assumption-note *cup-clamp-behaviour* :fail)
                1 nil :legacy nil)))
    (when (and group (not (transport-grid (session-transport session)))
               (not (and (selected-text-transport-p (session-transport session))
                         (null *text-calibration-error*))))
      (multiple-value-setq (*glyph-calibration* *glyph-calibration-note*)
        (if (or (glyph-clauses-problem clauses geometry) (glyph-forbidden-send-p (remove nil (list enter exit))))
            (values nil "glyph calibration failed: invalid glyph footprint or context")
            (calibrate-glyph session (ttest-case-id case) geometry clauses)))
      (when *glyph-calibration*
        (handler-case
            (if (glyph-ready-blink *glyph-calibration*)
                (let ((home (multiple-value-list (session-cpr session))))
                  (unwind-protect
                       (progn
                         (unless (equal *glyph-vt100-calibration-cursor* (glyph-park session *glyph-vt100-calibration-cursor*))
                           (error "S0 cursor CPR disagrees"))
                         (multiple-value-bind (s0 epoch item items)
                             (glyph-capture-blink-frame session (ttest-case-id case) "glyph-s0" *glyph-vt100-calibration-cursor* :dark)
                           (setf *glyph-case-state* (list geometry case s0 epoch item)
                                 *glyph-case-evidence* (remove item items))))
                    (when (first home) (session-send session (glyph-cup-form home)))))
                (unwind-protect
                     (progn
                       (session-send session '(:csi "?25" #\l))
                       (multiple-value-bind (s0 epoch item) (glyph-capture-frame session (ttest-case-id case) "glyph-s0")
                         (setf *glyph-case-state* (list geometry case s0 epoch item))))
                  (session-send session '(:csi "?25" #\h))))
          (glyph-evidence-error (condition) (error condition))
          (error (condition) (setf *glyph-calibration-note* (format nil "glyph S0 failed: ~A" condition))))))
    (let ((env (probe-geometry-env session probe required :geometry geometry :detection detection)))
      (setf (env-case env) case)
      (when enter (session-send session enter))
      (multiple-value-prog1
          (perform-steps session steps geometry required case env)
        (when exit (session-send session exit))))))

(defun case-sends-decscl-p (case)
  (some #'decscl-request-p
        (step-send-forms (append (ttest-case-setup case) (ttest-case-steps case)
                                 (ttest-case-restore case)))))

(defun keep-max-level (reprobed probe)
  (let ((max-level (getf probe :max-level)))
    (if max-level
        (append (remove-plist-key reprobed :max-level) (list :max-level max-level))
        reprobed)))

(defun perform-restore (session case)
  (dolist (test-step (ttest-case-restore case))
    (unless (and (consp test-step) (eq (first test-step) :send) (well-formed-list-p test-step))
      (step-fail ":restore takes (:send FORM…) steps, not ~S" test-step))
    (send-step-forms session (rest test-step))))

(defun restore-case (session case probe)
  (handler-case
      (progn
        (session-finish-restore-geometry session)
        (when (session-input-modes session)
          (session-send session (list :csi (format nil "?~{~D~^;~}" (session-input-modes session)) #\l))
          (setf (session-input-modes session) nil))
        (perform-restore session case)
        (when (session-finish-case session)
          (multiple-value-bind (ok detail) (session-reset session probe)
            (unless ok (step-fail "case cleanup reset verification failed: ~A" detail))))
        (if (case-sends-decscl-p case)
            (let ((reprobed (keep-max-level (session-reprobe session probe) probe)))
              (when (getf reprobed :error)
                (error 'run-aborted
                       :message (format nil "probe error after the DECSCL in ~A and its :restore: ~A"
                                        (ttest-case-id case) (getf reprobed :error))))
              (setf (session-probe-result session) reprobed)
              (values reprobed
                      (format nil "reprobed after DECSCL~@[: level ~D~]" (getf reprobed :level))))
            (values probe nil)))
    (ttest-error (condition)
      (values probe (format nil "restore failed: ~A" (ttest-error-message condition)) t))))

(defun case-wire-events (result)
  (loop for entry in (result-io result)
        while (eq nil (getf entry :cleanup :missing))
        collect (list (getf entry :direction) (getf entry :octets))))

(defun wire-event (direction &rest forms)
  (list direction (encode-forms forms)))

(defun reply-before-marker (events marker)
  (let* ((received (join-octets (loop while (eq :rx (caar events)) collect (second (pop events)))))
         (size (- (length received) (length marker))))
    (values (and (>= size 0) (equalp marker (subseq received size)) (subseq received 0 size))
            events)))

(defun cursor-calibration-note-p (event)
  ;; The controller records the completed screen calibration between
  ;; its last DA1 reply and the first send. It has no terminal bytes.
  (let* ((data (getf event :data))
         (nonce (and (consp data) (eq :cursor-grid (first data)) (eq :calibration (second data))
                     (fourth data))))
    (and (eq :control (getf event :direction)) (not (member :octets event))
         (stringp nonce) (= 16 (length nonce)) (every (lambda (c) (digit-char-p c 16)) nonce)
         (equal data (list :cursor-grid :calibration :challenge nonce :status :calibrated :reason nil)))))

(defun fenced-report-bytes (result probe request)
  ;; Account for every reply in the case, including DA1s used by
  ;; screenshots. Only the requested report may precede its sentinel.
  ;; A held or missing sentinel, stray bytes or a second request leaves
  ;; the observation undecided. A zero-length vector means proved silence.
  (let* ((da (getf probe :da1))
         (question (wire-event :tx request))
         (fence (wire-event :tx *da1-request*))
         ;; A cursor grid check in the demo can query DECOM before
         ;; the authored CPR. Require its own exact answer and fence.
         (origin (and (equal request *cpr-request*)
                      (wire-event :tx (mode-request-form '(:dec 6)))))
         (origin-seen nil)
         (events (case-wire-events result))
         (answer nil))
    (unless (and (every (lambda (entry) (eq t (getf entry :cleanup))) (nthcdr (length events) (result-io result)))
                 (stringp da) (> (length da) 2)
                 (char= #\? (char da 0)) (char= #\c (char da (1- (length da))))
                 (every (lambda (c) (or (digit-char-p c) (char= #\; c))) (subseq da 1 (1- (length da))))
                 (da1-level (first (da1-parameters probe)))
                 ;; Also reject a repeated question embedded in a
                 ;; larger write or split across adjacent writes.
                 (let* ((sent (join-octets (loop for (direction bytes) in events
                                                 when (eq direction :tx) collect bytes)))
                        (at (search (second question) sent)))
                   (and at (not (search (second question) sent :start2 (1+ at))))))
      (return-from fenced-report-bytes nil))
    (let ((marker (concatenate 'vector #(27 91) (map 'vector #'char-code da))))
      ;; A calibration before the cursor request must not obscure a
      ;; malformed answer. Keep every send and reply, including the
      ;; calibration's own delivery checks. Never skip an intervening
      ;; event once the request has been sent.
      (when origin
        (let ((i (position :control events :key #'first))
              (q (position question events :test #'equalp)))
          (when (and i q (< 0 i q) (eq :rx (first (nth (1- i) events)))
                     (eq :tx (first (nth (1+ i) events)))
                     (cursor-calibration-note-p (nth i (result-io result))))
            (setf events (remove (nth i events) events :count 1)))))
      (loop while events for event = (pop events)
            for asked = (equalp event question)
            for mode = (equalp event origin)
            do (unless (eq (first event) :tx) (return-from fenced-report-bytes nil))
               (when (or asked mode)
                 (when (or answer (and mode origin-seen) (not (equalp fence (pop events))))
                   (return-from fenced-report-bytes nil)))
               (when (or asked mode (equalp fence event))
                 (multiple-value-bind (reply tail) (reply-before-marker events marker)
                   (unless reply (return-from fenced-report-bytes nil))
                   (setf events tail)
                   (cond (asked (setf answer reply))
                         (mode
                          (unless (equalp reply (encode-form '(:csi "?6;1$" #\y)))
                            (return-from fenced-report-bytes nil))
                          (setf origin-seen t))
                         ((plusp (length reply)) (return-from fenced-report-bytes nil)))))))
    answer))

(defun negative-row-cpr-p (bytes)
  ;; A minus sign is a CSI intermediate byte, so the ordinary decoder
  ;; cannot parse a subsequent digit as a coordinate. Never teach it to
  ;; use this malformed answer as an actual cursor position.
  (and (<= 7 (length bytes) 17)
       (equalp #(27 91 45) (subseq bytes 0 3)) (= 82 (elt bytes (1- (length bytes))))
       (let ((separator (position (char-code #\;) bytes)))
         (and separator (< 3 separator (- (length bytes) 2))
              (loop for i from 3 below (1- (length bytes))
                    always (or (= i separator) (<= 48 (elt bytes i) 57)))))))

(defun cpr-expectation-p (pattern)
  (and (eq (first pattern) :csi)
       (eql #\R (getf (rest pattern) :final))
       (equal "" (getf (rest pattern) :private ""))
       (equal "" (getf (rest pattern) :intermediate ""))))

(defun fenced-negative-cpr (result probe)
  (let ((bytes (fenced-report-bytes result probe *cpr-request*)))
    (when (negative-row-cpr-p bytes)
      (list :fail (list :reply (concatenate 'string "CSI " (map 'string #'code-char (subseq bytes 2))))
            "A cursor report cannot have a negative row."))))

(defun received-report-bytes (result)
  ;; A late answer may invalidate a negative finding. Never use a
  ;; reply from cleanup to satisfy the original request.
  (join-octets (loop for event in (result-io result) when (eq (getf event :direction) :rx)
                     collect (getf event :octets))))

(defun unanswered-report-request (expected note)
  (when (and (consp expected) (consp (rest expected)))
    (case (first expected)
      (:mode
       (when (and (equal note "DECRQM not answered") (mode-designator-p (second expected)))
         (values (mode-request-form (second expected)) "mode report (DECRQM)")))
      (:status
       (when (and (equal note "DECRQSS not answered") (stringp (second expected)))
         (values (list :dcs (concatenate 'string "$q" (second expected))) "setting report (DECRQSS)")))
      (:reply
       ;; CHECK-INTENSITY-REPORT stores a reply matcher. Recover the
       ;; exact request so the caller can check it and the following DA1.
       (when (and (equal note "DECRQSS not answered") (null (cddr expected))
                  (loop for value in '(1 2) thereis (equal (second expected) (intensity-reply-pattern value))))
         (values '(:dcs "$qm") "graphic rendition report (DECRQSS)")))
      (:cursor-report
       (when (equal note "DECRQPSR not answered")
         (values '(:csi "1$" #\w) "cursor information report (DECCIR)")))
      (:tab-stops
       (when (equal note "DECRQPSR not answered")
         (values '(:csi "2$" #\w) "tab stop report (DECTABSR)")))
      (:checksum
       (when (and (equal note "DECRQCRA not answered") (checksum-rectangle-p (second expected))
                  (every (lambda (n) (typep n '(integer 1))) (second expected)))
         (values (decrqcra-form *checksum-pid* 1 (second expected)) "screen checksum (DECRQCRA)"))))))

(defun verified-report-reset-p (result probe)
  ;; Session reset verifies the bottom right corner with CPR. It can
  ;; also check DECOM and the margins. Account for the complete bytes
  ;; of each of these exchanges, including any split reads. A delayed
  ;; answer or an unrecognised control invalidates a negative finding.
  (let* ((geometry (getf probe :geometry))
         (events (loop for event in (result-io result) when (getf event :cleanup)
                       collect (list (getf event :direction) (getf event :octets))))
         (marker (concatenate 'vector #(27 91) (map 'vector #'char-code (getf probe :da1))))
         (fence (wire-event :tx *da1-request*))
         (prior nil) (checked nil) (ris nil))
    (unless (and (listp geometry) (= 2 (length geometry))
                 (every (lambda (n) (typep n '(integer 1))) geometry))
      (return-from verified-report-reset-p nil))
    (loop while events for event = (pop events)
          do (unless (eq :tx (first event)) (return-from verified-report-reset-p nil))
             (when (equalp event fence)
               (multiple-value-bind (reply tail) (reply-before-marker events marker)
                 (unless reply (return-from verified-report-reset-p nil))
                 (setf events tail)
                 (cond
                   ((and (not ris) (null checked) (equalp prior (wire-event :tx '(:bytes 27 99)))
                         (zerop (length reply)))
                    (setf ris t))
                   ((and (equalp prior (wire-event :tx *cpr-request*))
                         (equalp reply (encode-form (list :csi (format nil "~{~D~^;~}" geometry) #\R))))
                    (push :cpr checked))
                   ((and (equalp prior (wire-event :tx (mode-request-form '(:dec 6))))
                         (equalp reply (encode-form '(:csi "?6;2$" #\y))))
                    (push :decrqm checked))
                   ((and (equalp prior (wire-event :tx '(:dcs "$qr")))
                         (or (equalp reply (encode-form (list :dcs (format nil "1$r1;~Dr" (first geometry)))))
                             (equalp reply (encode-form '(:dcs "0$r")))))
                    (push :decrqss checked))
                   (t (return-from verified-report-reset-p nil)))))
             (setf prior event))
    (equal (reverse checked)
           (append '(:cpr) (when (reset-report-allowed-p probe :decrqm) '(:decrqm))
                           (when (reset-report-allowed-p probe :decrqss) '(:decrqss))))))

;; These required tests ask for a particular level 3 report. Other
;; uses of the same steps inspect a feature through that report. In
;; particular, a missing DECTABSR cannot diagnose DECRSPS.
(defparameter *vt320-report-checks*
  '(("deccir-reports-cursor-position" :cursor-report :row)
    ("deccir-reports-character-sets" :cursor-report :gl)
    ("deccir-reports-graphic-rendition" :cursor-report :attrs)
    ("deccir-reports-character-protection" :cursor-report :protected)
    ("deccir-reports-origin-and-wrap-flags" :cursor-report :origin :pending-wrap :ss2)
    ("dectabsr-lists-tab-stops" :tab-stops (5 12 30) nil)
    ("decrqm-ansi-mode-reports-set-or-reset" :mode (:ansi 4) (:ansi 20))
    ("decrqm-dec-mode-reports-set-or-reset" :mode (:dec 6) (:dec 7))
    ("decrqm-hem-answers-permanently-reset" :mode (:ansi 10))
    ("decrqm-unknown-mode-answers-zero" :mode (:ansi 99) (:dec 9999))
    ("decrqss-reports-top-and-bottom-margins" :status "r")
    ("decrqss-reports-graphic-rendition" :status "m")
    ("decrqss-reports-character-protection" :status "\"q")
    ("decrqss-unknown-request-has-no-data" :status "z")))

(defun missing-level-report (result probe minimum terminal &optional source)
  (let ((level (getf probe :level)))
    (when (and (not (getf probe :max-level)) (integerp level) (or source (< 0 level minimum))
               (eql (getf probe :da1-pp) (first (da1-parameters probe)))
               (eql level (da1-level (getf probe :da1-pp))))
      (multiple-value-bind (request name)
          (unanswered-report-request (result-expected result) (result-note result))
        (when (and request (equalp #() (fenced-report-bytes result probe request))
                   (verified-report-reset-p result probe))
          (list :unsupported '(:no-reply :da1)
                (format nil "~A It answered the delivery check and the reset check without sending the requested ~A ~A. This result covers only that report."
                        (or source (format nil "The terminal identified as level ~D." level)) terminal name)))))))

(defun absent-checksum-report (result probe)
  (let* ((expected (result-expected result))
         (predicate (cdr (assoc (result-behaviour-id result) *checksum-report-tests* :test #'equal))))
    (when (and predicate (eq (first expected) :checksum) (eq predicate (third expected))
               (if (eq predicate :pid) (eql (fourth expected) *checksum-pid*)
                   (checksum-rectangle-p (fourth expected)))
               (eq :unanswered (getf probe :decrqcra))
               (not (policy-refuses-checksum-p (getf probe :policy))))
      (missing-level-report result probe 4 "VT420"))))

(defun absent-vt320-report (result probe)
  (let* ((id (result-behaviour-id result)) (prefix "dec-vt320/reports/")
         (expected (result-expected result))
         (check (and (uiop:string-prefix-p prefix id)
                     (assoc (subseq id (length prefix)) *vt320-report-checks* :test #'equal))))
    (when (and check (eq (second check) (first expected))
               (member (second expected) (cddr check) :test #'equal)
               (case (first expected)
                 ((:cursor-report :tab-stops) (eq :unanswered (getf probe :decrqpsr)))
                 (:status (eq :unanswered (getf probe :decrqss)))
                 ;; The startup mode probe asks about DEC private mode
                 ;; 7. A private answer says nothing about ANSI reports.
                 (:mode (or (eq :unanswered (getf probe :decrqm))
                            (and (eq :answered (getf probe :decrqm))
                                 (eq :ansi (first (second expected))))))))
      (missing-level-report result probe 3 "VT320"
                            (and *selected-wezterm-reports* (member (first expected) '(:cursor-report :tab-stops))
                                 "This WezTerm build has no handler for presentation state requests (DECRQPSR).")))))

(defun report-verdict (result probe)
  ;; Older demos labelled a malformed CSI as no answer on the picture.
  ;; Preserve the picture and report the actual answer from the wire.
  (when (and (eq :unsupported (result-conformance-outcome result))
             (eq :unsupported (result-outcome result)) (not (result-leaked result))
             (equal (result-behaviour-id result) "dec-vt100/reports/cpr-honours-origin-mode")
             (equal (result-observed result) '(:no-reply))
             (equal (result-note result) "no reply before the sentinel")
             (eq :reply (first (result-expected result)))
             (cpr-expectation-p (second (result-expected result))))
    (let ((verdict (fenced-negative-cpr result probe)))
      (when verdict
        (setf (third verdict)
              "The original demo displayed no answer because the parser discarded the negative row. The wire recording contains a malformed cursor report.")
        (return-from report-verdict verdict))))
  (when (and (eq :unobservable (result-conformance-outcome result))
             (eq :unobservable (result-outcome result))
             (null (result-observed result)) (not (result-leaked result))
             (consp (result-expected result)))
    (let ((id (result-behaviour-id result)) (expected (result-expected result))
          (note (result-note result)))
      (cond
        ((and (equal id "dec-vt100/reports/cpr-honours-origin-mode")
              (eq (first expected) :cursor) (equal note "no CPR reply"))
         (fenced-negative-cpr result probe))
        ;; The assertion is specifically about the empty reply required
        ;; for an unknown selector. Prove support for the setting report
        ;; and the VT300 level first. Silence cannot diagnose a setting.
        ((and (equal id "dec-vt320/reports/decrqss-unknown-request-has-no-data")
              (equal expected '(:status "z" :empty)) (equal note "DECRQSS not answered")
              (eq (getf probe :decrqss) :answered) (probe-level-allows-p probe 3)
              (>= (or (getf probe :level) 0) 3)
              (>= (or (da1-level (first (da1-parameters probe))) 0) 3)
              (equalp #() (fenced-report-bytes result probe '(:dcs "$qz")))
              (let ((received (received-report-bytes result)))
                (not (or (search #(36 114 27 92) received) (search #(36 114 156) received)))))
         (list :fail '(:no-reply :da1)
               "The terminal answers setting requests and identified at level 3 or higher. It answered the delivery check without sending the required empty report."))
        ;; Synchronized Output, Feature detection, explicitly defines
        ;; no DECRQM support as a negative. Other modes have no such rule.
        ((and (uiop:string-prefix-p "synchronized-output-2026/" id)
              (eq :mode (first expected)) (equal '(:dec 2026) (second expected))
              (equal note "DECRQM not answered") (eq :unanswered (getf probe :decrqm))
              (equalp #() (fenced-report-bytes result probe (mode-request-form '(:dec 2026))))
              (not (search (utf8-octets "?2026;") (received-report-bytes result))))
         (list :unsupported '(:no-reply :da1)
               "The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported."))
        ((eq :checksum (first expected)) (absent-checksum-report result probe))
        (t (absent-vt320-report result probe))))))

(defun apply-report-verdict (result verdict)
  (if (not verdict) result
      (destructuring-bind (outcome observed note &key (expected (result-expected result))
                                                  (tier (result-conformance-tier result)) reason) verdict
        (let ((view (copy-result result)))
          (setf (result-conformance view) (list :outcome outcome :tier tier)
                (result-expected view) expected
                (result-unobservable-reason view) reason
                (result-observed view) observed (result-note view) note)
          (project-result view)))))

(defun project-measured-result (result probe)
  (project-result result)
  (apply-report-verdict result (report-verdict result probe)))

(defun run-case (session case probe &key (required t) context detection)
  (let ((start (get-internal-real-time)) (*input-cleanup-leaked* nil) (*executing-case-id* (ttest-case-id case))
        (*case-evidence* nil) (*case-visual* nil)
        (*rgb-placement-reference* nil) (*rgb-placement-evidence* nil)
        (*rgb-placement-presentation* nil) (*rgb-placement-unobservable-reason* nil))
    (session-clear-transcript session)
    (clrhash (session-printer-marks session))
    (let ((problem (glyph-scaled-case-problem case)))
      (when problem
        (return-from run-case
          (values (make-result :test-id (ttest-case-id case) :behaviour-id (case-behaviour-id case)
                               :outcome :error :tier 1 :conformance '(:outcome :error :tier 1)
                               :note (format nil "invalid scaled glyph test: ~A" problem))
                  probe))))
    (multiple-value-bind (outcome observed expected note tier evidence conformance visual)
        (handler-case (perform-case session case probe required context detection)
          (ttest-error (condition)
            (values :error nil nil (ttest-error-message condition) 1 *case-evidence*
                    '(:outcome :error :tier 1) *case-visual*)))
      (multiple-value-bind (probe-after restore-note restore-failed)
          (unwind-protect (progn (setf (session-cleaning-p session) t)
                                 (restore-case session case probe))
            (setf (session-cleaning-p session) nil))
        (values (project-measured-result
                 (make-result :test-id (ttest-case-id case)
                             :behaviour-id (case-behaviour-id case)
                             :outcome (if restore-failed :error outcome)
                             :tier tier
                             :observed observed
                             :expected expected
                             :transcript (session-transcript-octets session)
                             :ms (elapsed-ms start)
                             :note (join-notes (list note restore-note))
                             :leaked (or restore-failed *input-cleanup-leaked*)
                             :conformance (if (or restore-failed *input-cleanup-leaked*)
                                              (list :outcome :error :tier tier) conformance)
                             :visual visual
                             :io (session-ordered-io session)
                             :unobservable-reason (and (eq outcome :unobservable)
                                                       (not (or restore-failed *input-cleanup-leaked*))
                                                       *rgb-placement-unobservable-reason*)
                             :evidence evidence)
                 probe)
                probe-after)))))

(defun skipped-results (tests outcome note &optional unobservable-reason)
  (mapcar (lambda (case)
            (make-result :test-id (ttest-case-id case)
                         :behaviour-id (case-behaviour-id case)
                         :outcome outcome
                         :note note :unobservable-reason unobservable-reason))
          tests))

(defun absent-feature-results (session entry probe note)
  ;; An implicit detection applies to the whole behaviour. Preserve the
  ;; query and its answer separately from the test body that was skipped.
  (let* ((behaviour (resolved-behaviour entry))
         (detection (behaviour-detection behaviour))
         (outcome (if (eq t (behaviour-required behaviour)) :unsupported :not-applicable))
         (results (skipped-results (resolved-tests entry) outcome note))
         (io (session-ordered-io session))
         (bytes (session-transcript-octets session)))
    (dolist (result results results)
      (setf (result-io result) io (result-transcript result) bytes)
      (when (and (eq :da1-feature (first detection)) (getf probe :da1))
        (setf (result-observed result) (list :detection detection :da1 (getf probe :da1)))))))

(defun reset-then-run-case (session case probe required context &optional detection)
  (session-clear-transcript session)
  (multiple-value-bind (ok detail)
      (handler-case (session-reset session probe)
        (ttest-error (condition)
          (values nil (ttest-error-message condition))))
    (if ok
        (run-case session case probe :required required :context context :detection detection)
        (values (make-result :test-id (ttest-case-id case)
                             :behaviour-id (case-behaviour-id case)
                             :outcome :error
                             :leaked t
                             :transcript (session-transcript-octets session)
                             :note (format nil "reset failed: ~A" detail))
                probe))))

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

(defvar *rendition-reset-reader* nil)

(defparameter *rendition-reset-note*
  "This case checks the letter R and its styles after a soft reset. The separate selective erase check failed.")

(defun independent-rendition-reader (entry outcomes probe environment config e2e transport)
  (let ((adapter (getf environment :terminal)))
    (when (and (equal (behaviour-assumes (resolved-behaviour entry)) (list *selective-erase-behaviour*))
               (eq :fail (gethash *selective-erase-behaviour* outcomes))
               (null (rest (resolved-tests entry)))
               (rendition-reset-case-p entry (first (resolved-tests entry)))
               (eql 1 (getf e2e :schema)) (getf e2e :source-hash)
               (getf e2e :launch-sha256) (getf e2e :plan-hash) (null (getf e2e :session-cases))
               (eq adapter (getf config :terminal)) (equal '(24 80) (getf probe :geometry)))
      (cond ((and (native-sgr-observer-p) (eq adapter (first *selected-text-observer*)))
             (if (member adapter '(:st :foot :rio)) (and *style-chart-view* :chart) :native-sgr))
            ((and (eq :tmux adapter) (typep transport 'tmux-pane-mixin)
                  (tmux-copy-policy-p probe environment config)) :pane)
            ((and (eq :alacritty adapter) (eq :m3-static (getf environment :render-profile))
                  (equal (third (assoc "alacritty" *selection-text-pins* :test #'equal))
                         (getf environment :package-store))
                  (eq :on-exit (getf (getf config :terminal-flags) :reference-grid)))
             :exit-grid)))))

(defun measured-without-report-p (assumed outcome)
  (and (eq outcome :fail)
       (or (and *screen-origin* (equal assumed *relative-report*))
           (and *rendition-reset-reader* (equal assumed *selective-erase-behaviour*))
           (and *origin-check* (equal assumed *cup-origin-behaviour*))
           (and *scroll-check* (equal assumed *cud-margin-behaviour*))
           (and *reset-position* (equal assumed *reset-origin-behaviour*))
           (and *timing-margins* (equal assumed *cuu-margin-behaviour*))
           (and *vt52-address-control* (equal assumed *vt52-address-behaviour*))
           (and *column-effects* (equal assumed *column-width-behaviour*))
           (and (or *placement-view* *column-control*) (equal assumed *cup-clamp-behaviour*))
           (and *wrap-view* (equal assumed *pending-wrap-behaviour*)))))

(defun unmet-assumption (behaviour outcomes)
  (dolist (assumed (behaviour-assumes behaviour))
    (let ((outcome (gethash assumed outcomes)))
      (when (and outcome (not (eq outcome :pass)) (not (measured-without-report-p assumed outcome)))
        (return (values assumed outcome))))))

(defun below-min-version-p (behaviour version)
  (let ((minimum (behaviour-min-version behaviour)))
    (and minimum version (minusp (version-compare version minimum)))))

(defun demo-case-p (case)
  (or (snapshot-ahead-p (append (ttest-case-setup case) (ttest-case-steps case)))
      (glyph-demo-test-p case)))

(declaim (ftype function presentation-evidence))

(defun check-glyph-demo-picture (case result)
  (unless (or (not (glyph-demo-test-p case))
              (and (eq :legacy (result-conformance result))
                   (member (result-outcome result) '(:not-applicable :unsupported :unobservable :refused-by-policy))
                   (null (result-visual result)))
              (presentation-evidence result))
    (control-fail "Selected glyph demo ~A did not acquire a picture of its authored scene" (ttest-case-id case)))
  result)

(defun blocked-reason (assumed outcome)
  (list :blocked-by-prerequisite (cons assumed (or outcome :not-run))))

(defun picture-only-result (result note reason)
  (setf (result-evidence result) (presentation-evidence result)
        (result-outcome result) :unobservable
        (result-conformance result) '(:outcome :unobservable :tier 1)
        (result-tier result) 1
        (result-unobservable-reason result) reason
        (result-observed result) nil
        (result-expected result) nil
        (result-note result) (join-notes (list note "the demo ran only to capture the screen"
                                               (result-note result))))
  result)

(defun run-unobservable-behaviour (session entry probe assumed outcome)
  (let ((behaviour (resolved-behaviour entry))
        (note (assumption-note assumed outcome))
        (reason (blocked-reason assumed outcome))
        (results '()))
    (dolist (case (resolved-tests entry))
      (if (demo-case-p case)
          (multiple-value-bind (result probe-after)
              (reset-then-run-case session case probe (behaviour-required behaviour)
                                   (resolved-context entry))
            (setf probe probe-after)
            (push (picture-only-result result note reason) results))
          (push (first (skipped-results (list case) :unobservable note reason)) results)))
    (values (nreverse results) probe)))

(defparameter *assumption-note-prefix* "assumes ")

(defun assumption-note (assumed outcome)
  (format nil "~A~A, which ~:[was not run~;came out ~:*~(~A~)~]" *assumption-note-prefix* assumed outcome))

(defun assumption-note-p (note)
  (and (stringp note)
       (>= (length note) (length *assumption-note-prefix*))
       (string= *assumption-note-prefix* note :end2 (length *assumption-note-prefix*))))

(defun explicit-detect-p (tests)
  (some (lambda (case)
          (some (lambda (test-step) (and (consp test-step) (eq (first test-step) :detect)))
                (append (ttest-case-setup case) (ttest-case-steps case))))
        tests))

(defun recorded-mode-absence (result detection probe)
  ;; The complete transaction must consist of the declared mode query,
  ;; one negative reply and the DA1 delivery check. Check the bytes too,
  ;; since a decoder can discard an invalid or incomplete control.
  (when (and (consp detection) (eq :decrqm (first detection))
             (not (detection-problem detection)) (eq :answered (getf probe :decrqm))
             (not (result-leaked result))
             (= 2 (count :tx (result-io result) :key (lambda (io) (getf io :direction))))
             (notany (lambda (io) (getf io :cleanup)) (result-io result)))
    (let* ((number (second detection))
           (request (mode-request-form (list :dec number)))
           (answer (fenced-report-bytes result probe request)))
      (loop for status in '(0 4)
            when (equalp answer (encode-form (list :csi (format nil "?~D;~D$" number status) #\y)))
              return (absent-mode-note number status)))))

(defun blocked-cursor-report-p (entry probe assumed outcome)
  ;; Only a report *about* the state can be missing independently of
  ;; how that state was set. Never use its absence to grade a feature
  ;; that merely uses the report as an observer.
  (let* ((rule (resolved-behaviour entry))
         (test (first (resolved-tests entry)))
         (steps (and test (ttest-case-steps test))))
    (and (or (member outcome '(:fail :unsupported :deviant))
             ;; On the pinned WezTerm build the wrap check can itself
             ;; be blocked by the CUP demo. Only ask about availability.
             (and *selected-wezterm-reports* (eq outcome :unobservable)
                  (equal assumed "dec-vt100/wrap/decawm-pending-wrap")))
         (member assumed '("dec-vt100/wrap/decawm-pending-wrap"
                           "dec-vt100/cursor/cup-honours-origin-mode") :test #'equal)
         (equal (behaviour-id rule) "dec-vt320/reports/deccir-reports-origin-and-wrap-flags")
         (eq t (behaviour-required rule)) (eq :none (behaviour-detection rule))
         (null (resolved-context entry)) (null (rest (resolved-tests entry)))
         (null (getf probe :max-level)) (eq :unanswered (getf probe :decrqpsr))
         (or *selected-wezterm-reports* (member (getf probe :level) '(1 2)))
         (assoc :expect-cursor-report steps)
         (not (or (ttest-case-setup test) (ttest-case-restore test)))
         (loop for (kind . args) in steps always
           (case kind
             (:expect-cursor-report
              (loop for (key value) on args by #'cddr
                    always (and (member key '(:origin :pending-wrap :ss2 :ss3)) (member value '(t nil)))))
             (:send (loop for form in args always
                      (or (and (eq :text (first form)) (print-readable-text-p (second form)))
                          (member form '((:esc "N") (:esc "O") (:csi "?7" #\h) (:csi "?6" #\h) (:csi "?6" #\l)
                                         (:csi "5;10" #\r) (:csi "2" #\J)) :test #'equal)
                          (and (eq :csi (first form)) (eql #\H (third form))
                               (every (lambda (c) (or (digit-char-p c) (char= c #\;))) (second form))))))
             (:snapshot (null args))
             (:show-observation t))))))

(defparameter *vt520-da2-expectation*
  '(:expect-reply (:csi :private ">" :params ((:one-of 64 65) :int (:one-of 0 1)) :final #\c)))

(defun blocked-da2-report-p (entry probe assumed outcome)
  ;; The required VT520 model reply is stricter than the general DA2
  ;; shape. Both cases ask the same question, without changing modes.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (steps (and test (ttest-case-steps test))))
    (and (member outcome '(:fail :unsupported))
         (equal assumed "dec-vt220/reports/da2-reply-shape")
         (equal (behaviour-assumes rule) (list assumed))
         (equal (behaviour-id rule) "dec-vt520/reports/da2-identifies-vt520")
         (eq t (behaviour-required rule)) (eq :none (behaviour-detection rule))
         (null (resolved-context entry)) (null (rest (resolved-tests entry)))
         (null (getf probe :max-level)) (eql 1 (getf probe :level))
         (member (getf probe :da1) '("?6c" "?1;0c") :test #'equal)
         (null (getf probe :da2)) (equal '(24 80) (getf probe :geometry))
         test (not (or (ttest-case-setup test) (ttest-case-restore test)))
         (case (ttest-case-slug test)
           (:da2 (equal steps (list '(:send (:csi ">" #\c)) *vt520-da2-expectation*)))
           (:demo
            (let ((send (second steps)) (show (fourth steps)))
              (and (equal (first steps) '(:send (:csi "2" #\J) (:csi "" #\H)))
                   (eq (first send) :send) (= (length send) 14)
                   (loop for (position text) on (rest send) by #'cddr
                         for row in '(1 3 4 5 7 10)
                         always (and (equal position (list :csi (format nil "~D;1" row) #\H))
                                     (eq (first text) :text) (= 2 (length text))
                                     (print-readable-text-p (second text)) (< (length (second text)) 80)))
                   (equal (car (last send)) '(:csi ">" #\c))
                   (equal (third steps) *vt520-da2-expectation*)
                   (eq :show-observation (first show))
                   (show-observation-arguments-p (rest show))
                   (equal '(8 1) (getf (rest show) :at))
                   (stringp (getf (rest show) :label)) (print-readable-text-p (getf (rest show) :label))
                   (equal (nthcdr 4 steps) '((:send (:csi "12;1" #\H)) (:snapshot))))))))))

(defun negative-da2-reply-p (test result probe)
  ;; DA1 cannot fence a DA2 query. Check the exact CPR at the end of
  ;; the last caption (or home), then separately verify DA1 on reset.
  (let* ((demo (eq (ttest-case-slug test) :demo))
         (steps (ttest-case-steps test))
         (events (case-wire-events result))
         (cleanup (nthcdr (length events) (result-io result)))
         (da (getf probe :da1))
         (id (concatenate 'vector #(27 91) (map 'vector #'char-code da)))
         (caption (when demo (second (first (last (second steps) 2)))))
         (cpr (if demo (list :csi (format nil "10;~D" (1+ (length caption))) #\R) '(:csi "1;1" #\R))))
    (and (not (result-leaked result))
         (equal (result-expected result) (cons :reply (rest *vt520-da2-expectation*)))
         (every (lambda (item) (eq t (getf item :cleanup))) cleanup)
         (equalp (join-octets (loop for item in cleanup when (eq :rx (getf item :direction))
                                     collect (getf item :octets)))
                 (join-octets (list (encode-form '(:csi "24;80" #\R)) id)))
         (loop for (kind . forms) in steps while (eq kind :send)
               always (equalp (pop events) (apply #'wire-event :tx forms)))
         (equalp (pop events) (wire-event :tx *cpr-request*))
         (multiple-value-bind (bytes tail) (reply-before-marker events (encode-form cpr))
           (and bytes
                (if demo
                    (and (equalp (first tail)
                                 (wire-event :tx '(:csi "8;1" #\H)
                                             (list :text (concatenate 'string (getf (rest (fourth steps)) :label)
                                                                      (observation-text (result-observed result))))))
                         (equalp (second tail) (wire-event :tx '(:csi "12;1" #\H)))
                         (equalp (third tail) (wire-event :tx *da1-request*))
                         (equalp (multiple-value-list (reply-before-marker (nthcdr 3 tail) id)) '(#() nil)))
                    (null tail))
                (case (result-outcome result)
                  (:unsupported (and (zerop (length bytes)) (equal '(:no-reply) (result-observed result))))
                  (:fail (and (equalp bytes id)
                              (equal (list :reply (concatenate 'string "CSI " da)) (result-observed result))))))))))

(defun low-level-status-request-p (probe)
  (let ((level (getf probe :level)))
    (and (member level '(1 2)) (null (getf probe :max-level))
         (eql (getf probe :da1-pp) (first (da1-parameters probe)))
         (eql level (da1-level (getf probe :da1-pp)))
         (direct-report-query-p :decrqss (make-step-env :probe probe) "\"p"))))

(defun level-report-test-p (entry)
  ;; Only the direct request for the VT320 setting, never a test
  ;; that uses this report as an observer of some other operation.
  (let* ((rule (resolved-behaviour entry))
         (test (first (resolved-tests entry)))
         (steps (and test (ttest-case-steps test))))
    (and (equal (behaviour-assumes rule) '("dec-vt220/level/decscl-performs-soft-reset"))
         (equal (behaviour-id rule) "dec-vt320/reports/decrqss-reports-conformance-level")
         (eq t (behaviour-required rule)) (eq :none (behaviour-detection rule))
         (null (resolved-context entry)) (null (rest (resolved-tests entry)))
         (equal (first steps) '(:send (:csi "63;1\"" #\p)))
         (null (ttest-case-setup test))
         (equal (ttest-case-restore test) '((:send (:decscl :probed))))
         (= 1 (count :expect-status steps :key #'first))
         (loop for (kind . args) in (rest steps) always
           (case kind
             (:expect-status (equal args '("\"p" :params (63 1))))
             (:send (loop for form in args always
                      (or (and (eq :text (first form)) (print-readable-text-p (second form)))
                          (equal form '(:csi "2" #\J))
                          (and (eq :csi (first form)) (eql #\H (third form))
                               (every (lambda (c) (or (digit-char-p c) (char= c #\;))) (second form))))))
             (:show-observation t)
             (:snapshot (null args)))))))

(defun blocked-level-report-p (entry probe assumed outcome)
  ;; A failed DECSCL reset prevents checking the selected level. A
  ;; terminal can still explicitly refuse or lack this report.
  (and (member outcome '(:fail :unsupported :deviant))
       (equal assumed "dec-vt220/level/decscl-performs-soft-reset")
       (level-report-test-p entry)
       (null (getf probe :max-level)) (getf probe :geometry)
       (member (getf probe :level) '(1 2 3 4 5))
       (or (and (eq :answered (getf probe :decrqss)) (control-strings-allowed-p probe))
           (low-level-status-request-p probe))))

(defparameter *contour-level-three-da1* "?65;1;3;4;6;7;8;9;15;18;21;22;28;29;32;52;314c")

(defun gated-level-report (entry probe subject environment config e2e)
  ;; Both builds answer the startup request for margins. The level
  ;; selector has a narrower scope. Do not infer this from silence.
  (when (and (level-report-test-p entry) (not (getf probe :max-level))
             (control-strings-allowed-p probe)
             (eq :answered (getf probe :decrqss)) (eq :answered (getf probe :decrqm))
             (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
             (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
             (equal '(24 80) (getf probe :geometry)) (equal '(24 80) (getf (getf e2e :startup) :geometry)))
    (cond
      ;; xterm 412 charproc.c CASE_DECSCL ignores level changes on a
      ;; VT102. misc.c do_dcs breaks out for "p below level 2.
      ((and (equal "xterm-102" subject) (equal "?6c" (getf probe :da1))
            (eql 1 (getf probe :level)) (eql 6 (getf probe :da1-pp))
            (eq :unanswered (getf probe :decrqpsr)) (equal "XTerm(412)" (getf probe :xtversion))
            (eq :xterm (getf environment :terminal)) (eq :xterm (getf config :terminal))
            (let ((pin (second (assoc :xterm *link-pins*))))
              (and pin (equal pin (getf environment :package-store))
                   (equal pin (getf (getf (getf config :render-policy) :terminal-package) :store)))))
       :xterm-102)
      ;; Contour 0.8.0.9335 vt/Functions.hpp assigns DECRQSS to VT420.
      ;; SupportedSequences::reset removes it after DECSCL 63.
      ((and (equal "contour" subject) (eql 65 (getf probe :da1-pp))
            (eq :answered (getf probe :decrqpsr))
            (contour-address-control-p probe environment config e2e))
       :contour))))

(defparameter *rejected-level-report-note*
  "The soft reset prerequisite did not pass. The terminal explicitly rejected the conformance level report (DECRQSS status 0). The selected level remains unknown.")

(defun rejected-level-report-p (result probe after)
  ;; A parsed empty payload alone could conceal a second or malformed
  ;; answer. Require just DCS 0 $ r ST before the original DA1 and the
  ;; same terminal identity and status route after reset and reprobe.
  (and (not (result-leaked result)) (eq :unsupported (result-outcome result))
       (equal (result-expected result) '(:status "\"p" :params (63 1)))
       (equal (result-observed result) '(:status "\"p" "" (:validity 0)))
       (equalp (first (case-wire-events result)) (wire-event :tx '(:csi "63;1\"" #\p)))
       (eq :answered (getf after :decrqss))
       (equal (getf after :da1) (getf probe :da1))
       (equalp (encode-form '(:dcs "0$r")) (fenced-report-bytes result probe '(:dcs "$q\"p")))))

(defun matching-calibration-checksums-p (request bytes)
  ;; The checksum probe can send several requests at once. Require one
  ;; complete reply per rectangle, with the same identifiers in order.
  (let ((queries (feed-parser (make-reply-parser) request))
        (replies (feed-parser (make-reply-parser) bytes)))
    (and queries (= (length queries) (length replies))
         (equalp request (join-octets (mapcar #'control-raw queries)))
         (equalp bytes (join-octets (mapcar #'control-raw replies)))
         (loop for q in queries for r in replies
               always (and (eq :csi (control-kind q)) (eql #\y (control-final q))
                           (equal "*" (control-intermediate q)) (equal "" (control-private q))
                           (= 6 (length (control-params q))) (every #'integerp (control-params q))
                           (checksum-reply-value r)
                           (equal (control-params r) (list (first (control-params q)))))))))

(defun verified-level-reprobe-p (result probe after &optional gate)
  ;; Restore, reset and probe identity in that order. The identity probe
  ;; uses CPR as its sentinel, the other way round from a cursor query.
  ;; Account for all subsequent bytes, including the optional print
  ;; calibration, so a late DCS cannot count as an absent report.
  (let* ((level (getf probe :level))
         (id (concatenate 'vector #(27 91) (map 'vector #'char-code (getf probe :da1))))
         (margins (and gate (encode-form '(:dcs "1$r1;24r"))))
         (events (loop for event in (result-io result)
                       when (and (getf event :cleanup)
                                 (not (and (eq :control (getf event :direction))
                                           (null (getf event :octets)) (getf after :print)
                                           (eq :screen-print (first (getf event :data))))))
                       collect (list (getf event :direction) (getf event :octets)))))
    (labels ((sent (&rest forms)
               (equalp (pop events) (apply #'wire-event :tx forms)))
             (received (&rest parts)
               (multiple-value-bind (bytes tail)
                   (reply-before-marker events (join-octets parts))
                 (setf events tail)
                 (equalp bytes #())))
             (fence (&optional reply)
               (and (sent *da1-request*) (received (or reply #()) id)))
             (policy (selector code key)
               (let ((items (getf (getf after :policy) key)))
                 (and (sent (list :osc selector))
                      (fence (when items
                               (encode-form (list :osc (format nil "~D;~{~A~^,~}" code items))))))))
             (calibrations ()
               (loop with previous while events for (direction bytes) = (pop events)
                     always (and (eq direction :tx)
                                 (if (equalp bytes (encode-form *da1-request*))
                                     (multiple-value-bind (reply tail) (reply-before-marker events id)
                                       (setf events tail)
                                       (prog1 (and reply
                                                   (if (eq gate :contour)
                                                       (and previous (matching-calibration-checksums-p previous reply))
                                                       (zerop (length reply))))
                                         (setf previous nil)))
                                     (setf previous bytes))))))
      (and (every (lambda (key) (equal (getf probe key) (getf after key)))
                  '(:da1 :da1-pp :level :max-level :geometry :decrqm :decrqss :decrqpsr))
           (eq (if (eq gate :contour) :answered :unanswered) (getf probe :decrqpsr))
           (member (getf probe :decrqm) '(:answered :unanswered))
           (or (= level 1) (sent (list :csi (format nil "~D;1\"" (+ 60 level)) #\p)))
           (fence)
           (or (= level 1) (sent '(:csi "!" #\p) '(:csi "0\"" #\q)))
           (apply #'sent *reset-forms*)
           (sent '(:csi "999;999" #\H)) (sent *cpr-request*)
           (fence (encode-form (list :csi (format nil "~{~D~^;~}" (getf probe :geometry)) #\R)))
           (sent '(:csi "1;1" #\H))
           (or (not (reset-report-allowed-p probe :decrqm))
               (and (sent (mode-request-form '(:dec 6))) (fence (encode-form '(:csi "?6;2$" #\y)))))
           (or (not gate) (and (sent '(:dcs "$qr")) (fence margins)))
           (sent *da1-request*) (sent *cpr-request*) (received id (encode-form '(:csi "1;1" #\R)))
           (sent (mode-request-form '(:dec 7)))
           (fence (when (reset-report-allowed-p probe :decrqm) (encode-form '(:csi "?7;1$" #\y))))
           (or (not (control-strings-allowed-p probe)) (and (sent '(:dcs "$qr")) (fence margins)))
           (sent '(:csi "1$" #\w))
           (fence (and (eq gate :contour) (encode-form '(:dcs "1$u1;1;1;@;@;@;0;2;@;BBBB"))))
           (or (not gate) (and (equal (getf probe :policy) (getf after :policy))
                               (equal (getf probe :decrqcra) (getf after :decrqcra))
                               (policy "60" 60 :allowed)
                               (policy "61;allowWindowOps" 61 :disallowed-window-ops)))
           (calibrations)))))

(defun absent-level-report-p (result probe after &optional gate)
  (and (eq :unobservable (result-outcome result)) (not (result-leaked result))
       (null (result-observed result))
       (equal (result-expected result) '(:status "\"p" :params (63 1)))
       (or gate (low-level-status-request-p probe))
       (equal (result-note result)
              (join-notes (list "DECRQSS not answered"
                                (format nil "reprobed after DECSCL: level ~D" (getf probe :level)))))
       (let ((events (case-wire-events result)))
         (and (equalp (first events) (wire-event :tx '(:csi "63;1\"" #\p)))
              (equalp (second events) (wire-event :tx *da1-request*))))
       (equalp #() (fenced-report-bytes result (if (eq gate :contour)
                                                   (list* :da1 *contour-level-three-da1* probe) probe)
                                        '(:dcs "$q\"p")))
       (verified-level-reprobe-p result probe after gate)))

(defun check-blocked-report (session entry probe assumed outcome &optional gate)
  ;; Exercise the authored request on a fresh instance, including its
  ;; ordinary reset and DA1 checks. Never pass a blocked case here.
  (multiple-value-bind (result after)
      (reset-then-run-case session (first (resolved-tests entry)) probe t nil)
    (cond ((or (result-leaked result) (eq (result-outcome result) :error)))
          ((and (blocked-da2-report-p entry probe assumed outcome)
                (negative-da2-reply-p (first (resolved-tests entry)) result probe))
           (setf (result-note result)
                 (if (eq (result-outcome result) :fail)
                     "The secondary identification request returned the primary identity before the cursor reply."
                     "The cursor reply arrived with no answer to the secondary identification request.")))
          ((and (eq :unsupported (result-outcome result))
                (equal '(:no-reply :da1) (result-observed result))
                (eq :cursor-report (first (result-expected result))))
           (setf (result-note result)
                 (concatenate 'string "The prerequisite for checking the flag value did not pass. " (result-note result))))
          ((rejected-level-report-p result probe after)
           (setf (result-note result) *rejected-level-report-note*))
          ((and (blocked-level-report-p entry probe assumed outcome)
                (absent-level-report-p result probe after gate))
           (setf result
                 (apply-report-verdict
                  result '(:unsupported (:no-reply :da1)
                           "The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown."))))
          (t
           (setf (result-outcome result) :unobservable
                 (result-conformance result) '(:outcome :unobservable :tier 1)
                 (result-unobservable-reason result) (blocked-reason assumed outcome)
                 (result-expected result) nil (result-observed result) nil
                 (result-note result) (assumption-note assumed outcome))))
    (values (list result) after)))

(defparameter *level-status-request* '(:dcs "$q\"p"))
(defparameter *contour-level-four-da1* "?65;1;3;4;6;7;8;9;15;18;21;22;29;32;52;314c")

(defun level-case-target (entry outcomes level)
  ;; Check the exact report-bearing steps. A demo can also draw ASCII,
  ;; show the observed answer and take a snapshot.
  (let* ((rule (resolved-behaviour entry)) (test (first (resolved-tests entry)))
         (id (behaviour-id rule)) (assumes (behaviour-assumes rule))
         (slug (and test (ttest-case-slug test)))
         (reset "dec-vt220/level/decscl-performs-soft-reset")
         (report "dec-vt320/reports/decrqss-reports-conformance-level")
         (cursor "dec-vt320/reports/deccir-reports-cursor-position")
         (dec "dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset")
         (ansi "dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset"))
    (when (and test (null (rest (resolved-tests entry))) (null (resolved-context entry))
               (eq :none (behaviour-detection rule)) (null (ttest-case-setup test))
               (member id '("dec-vt320/level/decscl-sixty-one-drops-vt300-reports"
                            "dec-vt420/level/decscl-sixty-four-selects-level-four"
                            "dec-vt520/level/decscl-sixty-five-selects-level-five") :test #'equal)
               (equal (ttest-case-restore test) '((:send (:decscl :probed))))
               (eq :pass (gethash reset outcomes)))
      (let ((steps
              (loop for (kind . args) in (case-steps test) append
                (case kind
                  (:send
                   (loop for form in args
                         unless (and (eq slug :demo)
                                     (or (and (eq (first form) :text) (print-readable-text-p (second form)))
                                         (equal form '(:csi "2" #\J))
                                         (and (eq (first form) :csi) (eql (third form) #\H)
                                              (every (lambda (c) (or (digit-char-p c) (char= c #\;)))
                                                     (second form)))))
                           collect form))
                  ((:show-observation :snapshot)
                   (unless (eq slug :demo) (return-from level-case-target nil)))
                  (t (list (cons kind args)))))))
        (cond
          ((and (eql level 2) (equal id "dec-vt320/level/decscl-sixty-one-drops-vt300-reports")
                (equal assumes (list reset cursor dec ansi)) (eq :pass (gethash dec outcomes))
                (eq :unsupported (gethash cursor outcomes)) (eq :unsupported (gethash ansi outcomes))
                (member slug '(:decrqm-dec :demo))
                (equal steps (append '((:csi "61\"" #\p))
                                     (when (eq slug :demo) '((:csi "1$" #\w) (:expect-no-reply)))
                                     '((:csi "?7$" #\p) (:expect-no-reply)))))
           61)
          ((and (equal assumes (list report))
                (ecase level
                  (2 (eq :fail (gethash report outcomes)))
                  ;; The level 3 selector may have been positively
                  ;; identified as unavailable. Both routes still
                  ;; require the live 5, 4, 5 calibration below.
                  (5 (member (gethash report outcomes) '(:unobservable :unsupported)))))
           (cond
             ((and (equal id "dec-vt420/level/decscl-sixty-four-selects-level-four")
                   (member slug '(:level-four :demo))
                   (equal steps '((:csi "64;1\"" #\p) (:expect-status "\"p" :params (64 1))))) 64)
             ((and (equal id "dec-vt520/level/decscl-sixty-five-selects-level-five")
                   (member slug '(:report :demo))
                   (equal steps '((:csi "65;1\"" #\p) (:expect-status "\"p" :params (65 1))))) 65))))))))

(defun selected-level-check (entry outcomes probe environment config e2e)
  (let* ((level (getf probe :level))
         (pin (second (assoc :xterm *link-pins*))))
    (when (and (not (getf probe :max-level)) (eq :answered (getf probe :decrqss))
               (eq :answered (getf probe :decrqm)) (control-strings-allowed-p probe)
               (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
               (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
               (equal '(24 80) (getf probe :geometry)) (equal '(24 80) (getf (getf e2e :startup) :geometry))
               (case level
                 (2 (and pin (eq :xterm (getf environment :terminal)) (eq :xterm (getf config :terminal))
                         (equal pin (getf environment :package-store))
                         (equal pin (getf (getf (getf config :render-policy) :terminal-package) :store))
                         (equal "XTerm(412)" (getf probe :xtversion))
                         (eql 62 (getf probe :da1-pp))))
                 (5 (contour-address-control-p probe environment config e2e))))
      (let ((target (level-case-target entry outcomes level)))
        (when target (make-level-check :target target))))))

(defun calibrate-level-report (session probe)
  ;; For xterm 412, do_dcs in misc.c returns vtXX_level at level 2
  ;; and above. Level 1 suppresses this selector. Require both edges
  ;; and the return to a positive answer before running the case.
  (labels ((status (facts value)
             (exact-control-reply session facts *level-status-request* (list :dcs value)))
           (switch (selection facts expected)
             (let ((start (length (session-ordered-io session))))
               (send-step-forms session (list selection))
               (multiple-value-bind (replies seen)
                   (session-query session (list *level-status-request*) :sentinel :da1 :all-controls t)
                 (let ((part (make-result :io (nthcdr start (session-ordered-io session)))))
                   (and seen (null (session-pending session)) (input-parser-complete-p (session-decoder session))
                        (if (zerop (length expected)) (null replies)
                            (and (= 1 (length replies)) (equalp expected (control-raw (first replies)))))
                        (equalp expected (fenced-report-bytes part facts *level-status-request*))))))))
    (ecase (getf probe :level)
      (2 (and (status probe "1$r62;1\"p")
              (switch '(:csi "61\"" #\p) probe #())
              (switch '(:decscl :probed) probe (encode-form '(:dcs "1$r62;1\"p")))))
      (5 (and (status probe "1$r65;1\"p")
              (switch '(:csi "64;1\"" #\p) (list* :da1 *contour-level-four-da1* probe)
                      (encode-form '(:dcs "1$r64;1\"p")))
              (switch '(:decscl :probed) probe (encode-form '(:dcs "1$r65;1\"p"))))))))

(defun level-observation-p (result probe after check)
  (let* ((target (level-check-target check)) (start (level-check-start check))
         (contour (eql 5 (getf probe :level)))
         (facts (if (and contour (= target 64)) (list* :da1 *contour-level-four-da1* probe) probe))
         (part (and start (make-result :io (nthcdr start (result-io result)))))
         (seen (result-observed result)) (want (result-expected result)))
    (and part (not (result-leaked result)) (eq :answered (getf after :decrqss))
         (eql (getf probe :level) (getf after :level))
         (equal (getf probe :da1) (getf after :da1))
         (equalp (first (case-wire-events part))
                 (wire-event :tx (list :csi (format nil "~D~A\"" target (if (= target 61) "" ";1")) #\p)))
         (if (= target 61)
             ;; No credit for silence on any of the three queries.
             (and (not contour) (eq :fail (result-outcome result)) (equal want '(:no-reply))
                  (loop with raw = (fenced-report-bytes part facts '(:csi "?7$" #\p))
                        for params in '("?7;1$" "?7;2$")
                        thereis (and (equal seen (list :reply (format nil "CSI ~Ay" params)))
                                     (equalp raw (encode-form (list :csi params #\y))))))
             ;; Only compare levels for which this instance just
             ;; returned an exact status. Never accept a constant 65.
             (and (member target '(64 65)) (equal want (list :status "\"p" :params (list target 1)))
                  (loop with raw = (fenced-report-bytes part facts *level-status-request*)
                        for reported in (if contour '(64 65) '(62))
                        for payload = (format nil "~D;1\"p" reported)
                        thereis (and (eq (if (= reported target) :pass :fail) (result-outcome result))
                                     (equal seen (list :status "\"p" payload '(:validity 1)))
                                     (equalp raw (encode-form (list :dcs (concatenate 'string "1$r" payload)))))))))))

(defun check-selected-level (session entry probe assumed outcome)
  (multiple-value-bind (result after)
      (reset-then-run-case session (first (resolved-tests entry)) probe t nil)
    (cond ((or (result-leaked result) (eq :error (result-outcome result))))
          ((level-observation-p result probe after *level-check*)
           (setf (result-note result)
                 (join-notes
                  (list (result-note result)
                        (cond ((= 61 (level-check-target *level-check*))
                               "The DEC mode query received a reply after switching to level 1. Missing cursor and ANSI reports did not count as successes.")
                              ((eql 5 (getf probe :level))
                               "This window reported levels 5, 4 and 5 in sequence before the test. The level 3 report remains unavailable.")
                              (t "This window reported level 2, stopped reporting at level 1 and reported level 2 again. It still reported level 2 after the requested switch."))))))
          (t
           (setf (result-outcome result) :unobservable (result-expected result) nil (result-observed result) nil
                 (result-conformance result) '(:outcome :unobservable :tier 1)
                 (result-unobservable-reason result) (blocked-reason assumed outcome)
                 (result-note result) (assumption-note assumed outcome))))
    (values (list result) after)))

(defun wezterm-edge-confirmed-p (view)
  (and (not (cursor-view-problem view))
       (equal (cursor-view-reference view)
              (append '(:edge-check :edge-bound :edge-write :edge-jump)
                      (when (= 5 (cursor-view-edge-row view)) '(:line-wide :line-normal))))))

(defun wezterm-edge-verdict (view result assumed prior)
  ;; The direct CUP case needs no substitution. A dependent case needs
  ;; all evidence in this instance, including the change to double width.
  (let ((row (cursor-view-edge-row view)))
    (cond ((or (result-leaked result) (eq :error (result-outcome result))))
          ((and (eq :pass (result-outcome result)) (wezterm-edge-confirmed-p view))
           (setf (result-outcome result) :fail (result-tier result) 2
                 (result-conformance result) '(:outcome :fail :tier 2)
                 (result-observed result) (list :cursor row 81)
                 (result-expected result) (list :cursor row 80)
                 (result-note result)
                 (concatenate 'string
                              (when (= row 5) "The line grew to double width and returned to single width. ")
                              "After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.")))
          ((or assumed (eq :pass (result-outcome result)))
           (setf (result-outcome result) :unobservable (result-tier result) 1
                 (result-conformance result) '(:outcome :unobservable :tier 1)
                 (result-unobservable-reason result) (when assumed (blocked-reason assumed prior))
                 (result-expected result) nil (result-observed result) nil
                 (result-note result) (if assumed (assumption-note assumed prior)
                                          "The report did not independently establish the last visible column.")))))
  result)

(defun line-erase-verdict (view result probe assumed)
  (let ((seen (result-observed result)))
    (cond ((or (result-leaked result) (eq :error (result-outcome result))))
          ((and (not (cursor-view-problem view))
                (equal '(:line-edge :line-wide :line-normal) (cursor-view-reference view))
                (equal '(:cursor 5 80) (result-expected result))
                (eq :cursor (first seen)) (= 3 (length seen))
                (every (lambda (n) (typep n '(integer 1 *))) (rest seen))
                (eq (if (equal seen (result-expected result)) :pass :fail) (result-outcome result))
                (equalp (encode-form (list :csi (format nil "~D;~D" (second seen) (third seen)) #\R))
                        (fenced-report-bytes result probe *cpr-request*)))
           (setf (result-tier result) 2
                 (result-conformance result) (list :outcome (result-outcome result) :tier 2)
                 (result-note result)
                 (join-notes (list (result-note result)
                                   "On row 5 the cursor grew from one cell to two before erasure. After erasure it filled one cell at column 80. The separate width report test failed."))))
          (t
           (setf (result-outcome result) :unobservable
                 (result-conformance result) '(:outcome :unobservable :tier 1)
                 (result-tier result) 1
                 (result-unobservable-reason result) (blocked-reason assumed :fail)
                 (result-expected result) nil (result-observed result) nil
                 (result-note result) (assumption-note assumed :fail))))
    result))

(defun run-blocked-behaviour (session entry probe assumed outcome &key selected)
  ;; Page memory, for example, can be ruled out by DECRQM even on a
  ;; terminal whose extended cursor report lacks the page number. Never
  ;; run setup, explicit :detect steps or the assertion on that basis.
  (let ((detection (behaviour-detection (resolved-behaviour entry))))
    (when (and (member outcome '(:fail :deviant :unsupported :unobservable :refused-by-policy :not-applicable))
               (consp detection) (eq :decrqm (first detection)) (not (detection-problem detection))
               (not (explicit-detect-p (resolved-tests entry)))
               (not (resolved-context entry))
               (getf probe :da1) (eq :answered (getf probe :decrqm))
               (member :decrqm (session-routes session probe))
               (not (session-pending session)) (not (session-outstanding session))
               (not (session-stale-replies session)) (not (session-input-transaction session))
               (input-parser-complete-p (session-decoder session))
               ;; A preceding case may have sent restore bytes. Finish
               ;; those before starting a new, independent transcript.
               (or (null (session-unanswered session))
                   (multiple-value-bind (prior seen) (session-query session nil :all-controls t)
                     (and seen (null prior) (null (session-pending session))
                          (input-parser-complete-p (session-decoder session))))))
      (session-clear-transcript session)
      (multiple-value-bind (replies seen)
          (session-query session (list (mode-request-form (list :dec (second detection))))
                         :sentinel :da1 :all-controls t)
        (when (and seen (= 1 (length replies)) (not (session-pending session)))
          (let* ((receipt (make-result :io (session-ordered-io session)))
                 (note (recorded-mode-absence receipt detection probe)))
            (when note
              (return-from run-blocked-behaviour
                (values (absent-feature-results session entry probe note) probe))))))))
  (if selected
      (values (skipped-results (resolved-tests entry) :unobservable
                               (assumption-note assumed outcome) (blocked-reason assumed outcome))
              probe)
      (run-unobservable-behaviour session entry probe assumed outcome)))

(defun run-cases (session entry probe detection)
  (let ((behaviour (resolved-behaviour entry))
        (results '()))
    (dolist (case (resolved-tests entry))
      (multiple-value-bind (result probe-after)
          (let ((*record-row-checks* (and (member case (behaviour-required-rows behaviour)) t)))
            (reset-then-run-case session case probe (behaviour-required behaviour)
                                 (resolved-context entry) detection))
        (setf probe probe-after)
        (push result results)))
    (values (nreverse results) probe)))

(defun audited-keyboard-stack-capacity (subject version)
  ;; Count the active entry as a slot. These are implementation limits,
  ;; not negotiated flags. Recheck the pinned source on each upgrade.
  (cdr (assoc (list (subject-id subject) version)
              '((("kitty" "0.50.0") . 8)
                ;; Both builds use FlagStack in src/terminal/kitty/key.zig.
                (("ghostty" "1.4.0") . 8)
                (("ghostty-vt" "0.1.0-unstable-2026-08-06") . 8)
                ;; terminal.h grid.kitty_kbd.flags and the wrap in csi.c.
                (("foot" "1.28.0") . 8)
                ;; rio-vt/src/crosswords/mod.rs, KEYBOARD_MODE_STACK_MAX_DEPTH.
                (("rio" "0.5.28") . 8)
                ;; src/vtbackend/input/InputGenerator.hpp, MaxStackDepth.
                (("contour" "0.8.0.9335") . 32)
                ;; term/src/terminalstate/performer.rs, PushKittyState.
                ;; The default configuration disables this stack.
                (("wezterm-kitty-keyboard" "0-unstable-2026-11-08") . 128)
                (("alacritty" "0.17.0") . 4096))
              :test #'equal)))

(defun subject-applicability-note (entry subject &optional version)
  (when subject
    (let* ((behaviour (resolved-behaviour entry))
           (config (subject-config subject))
           ;; These routes fix the character set even without an explicit
           ;; xterm-style resource. Use only the declared configuration.
           (vt100 (vt100-firmware-p subject))
           (encoding (or (getf config :input-encoding)
                         (cond (vt100 :7-bit)
                               ((or (eq (getf config :backend) :ghostty-vt)
                                    (eq (getf config :grid-observer) :tmux-capture-pane)) :utf-8))))
           (identity (or (getf config :identity-standard) (and vt100 :dec-vt100)))
           (scope (or (resolved-overridden-in entry) (behaviour-home behaviour))))
      (cond ((let ((capacity (getf (behaviour-requires-config behaviour) :keyboard-stack-capacity)))
               (and capacity (not (eql capacity (audited-keyboard-stack-capacity subject version)))))
             "fixture requires an independently audited matching keyboard stack capacity")
            ((and (eq encoding :7-bit) (member (behaviour-encoding-axis behaviour) '(:8-bit :utf-8)))
             "requires eight-bit or UTF-8 input on a seven-bit terminal")
            ((and (eq (behaviour-encoding-axis behaviour) :8-bit) (eq encoding :utf-8))
             "requires eight-bit input; subject is configured for UTF-8")
            ((and (eq (behaviour-encoding-axis behaviour) :utf-8) (eq encoding :8-bit))
             "requires UTF-8 input; subject is configured for eight-bit input")
            ((and identity
                  (eq :resolved (getf (behaviour-requires-config behaviour) :identity-standard))
                  (not (string= (catalog-id identity) scope)))
             (format nil "identity assertion is for ~A; subject is configured to identify as ~A"
                     scope (catalog-id identity)))))))

(defun run-behaviour (session entry probe outcomes version &optional subject)
  (let* ((behaviour (resolved-behaviour entry))
         (tests (resolved-tests entry))
         (required (behaviour-required behaviour))
         (detection (behaviour-detection behaviour))
         (inapplicable (subject-applicability-note entry subject version))
         (firmware (vt100-firmware-p subject))
         (*ris-quiet-seconds* (and firmware 10))
         ;; The VT100's 9600-baud line can still be sending the demo
         ;; when the first DA1 is queued. Avoid piling up six identical
         ;; identity requests while it drains. Keep the overall deadline.
         (*reset-resync-interval* (if firmware (max 1.0 *reset-resync-interval*) *reset-resync-interval*))
         (*kitty-tap-origin* (and subject (equal "kitty" (subject-id subject)))))
    (multiple-value-bind (results probe-after)
        (multiple-value-bind (assumed assumed-outcome) (unmet-assumption behaviour outcomes)
          (cond (inapplicable
                 (values (skipped-results tests :not-applicable inapplicable) probe))
                (assumed
                 (run-blocked-behaviour session entry probe assumed assumed-outcome))
                ((below-min-version-p behaviour version)
                 (values (skipped-results tests :not-applicable
                                          (format nil "subject version ~A is below :min-version ~A"
                                                  version (behaviour-min-version behaviour)))
                         probe))
                ((explicit-detect-p tests)
                 (run-cases session entry probe detection))
                (t
                 (multiple-value-bind (absent problem)
                     (handler-case (when detection
                                     (session-clear-transcript session)
                                     (detection-absent session detection
                                                       (probe-geometry-env session probe required)))
                       (ttest-error (condition) (values nil (ttest-error-message condition))))
                   (cond (problem
                          (values (skipped-results tests :error (format nil "detection failed: ~A" problem))
                                  probe))
                         (absent (values (absent-feature-results session entry probe absent) probe))
                         (t (run-cases session entry probe nil)))))))
      (when (some (lambda (id) (not (gethash id outcomes))) (behaviour-assumes behaviour))
        (dolist (result results)
          (setf (result-note result)
                (join-notes (list (result-note result) "assumption not checked in this run")))))
      (values results probe-after))))

(defun runnable-p (behaviour include-draft)
  (let ((status (behaviour-status behaviour)))
    (or (member status *runnable-statuses*)
        (and include-draft (member status '(:draft :disputed))))))

(defun start-probe (session no-probe max-level)
  (let ((probe (append (and (not no-probe) (remove-plist-key (session-probe session) :max-level))
                       (and max-level (list :max-level max-level)))))
    (when (getf probe :error)
      (error 'run-aborted :message (format nil "probe error: ~A" (getf probe :error))))
    (setf (session-probe-result session) probe)))

(defun with-assumed-behaviours (entries behaviour-ids)
  (let ((by-id (make-hash-table :test 'equal))
        (selected (make-hash-table :test 'equal)))
    (dolist (entry entries)
      (setf (gethash (behaviour-id (resolved-behaviour entry)) by-id) entry))
    (labels ((select (id)
               (let ((entry (gethash id by-id)))
                 (when (and entry (not (gethash id selected)))
                   (setf (gethash id selected) t)
                   (mapc #'select (behaviour-assumes (resolved-behaviour entry)))))))
      (mapc #'select behaviour-ids))
    (remove-if-not (lambda (entry) (gethash (behaviour-id (resolved-behaviour entry)) selected))
                   entries)))

(defun run-standard (catalog subject-id standard-id session
                     &key include-draft no-probe max-level (run-id (make-run-id)) only-behaviours
                       (nixpkgs (locked-nixpkgs-revision (catalog-root catalog)))
                       (catalog-rev (catalog-revision (catalog-root catalog))))
  (let* ((subject (find-subject catalog subject-id))
         (standard (find-standard catalog standard-id))
         (runnable (remove-if-not (lambda (entry)
                                    (runnable-p (resolved-behaviour entry) include-draft))
                                  (effective-behaviours catalog (standard-id standard)
                                                        :bindings (subject-claim-bindings subject (standard-id standard)))))
         (entries (if only-behaviours (with-assumed-behaviours runnable only-behaviours) runnable))
         (*rgb-placement-environment* (when (eq :ghostty-vt (getf (subject-config subject) :backend)) :library))
         (version (resolve-subject-version catalog subject))
         (probe (start-probe session (or no-probe (subject-no-probe subject)) max-level))
         (initial-probe probe)
         (outcomes (make-hash-table :test 'equal))
         (results '()))
    (dolist (entry (order-by-assumptions entries))
      (multiple-value-bind (behaviour-results probe-after)
          (run-behaviour session entry probe outcomes version subject)
        (setf probe probe-after
              (gethash (behaviour-id (resolved-behaviour entry)) outcomes)
              (or (combined-conformance-outcome behaviour-results) :unobservable))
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
              :declaration-scopes (declaration-scopes catalog subject (standard-id standard) entries)
              :include-draft (not (null include-draft))
              :max-level max-level
              :routes (session-routes session initial-probe)
              :probe (remove-plist-key initial-probe :da1-control)
              :standard-id (standard-id standard)
              :results (nreverse results))))

(defun selected-case-entry (catalog standard-id case-id &key include-draft bindings)
  (let ((matches
          (loop for entry in (effective-behaviours catalog standard-id :bindings bindings)
                when (runnable-p (resolved-behaviour entry) include-draft)
                  append (loop for case in (resolved-tests entry)
                               when (string= case-id (ttest-case-id case))
                                 collect (let ((selected (copy-resolved entry)))
                                           (setf (resolved-tests selected) (list case))
                                           selected)))))
    (unless (= 1 (length matches))
      (step-fail "selected case ~S must resolve exactly once, found ~D" case-id (length matches)))
    (first matches)))

(defun press-only-observation (config behaviour claims-release)
  (when (eq :core-press-only (getf (getf config :input-policy) :key-selection))
    (cond (claims-release :claimed-release)
          ((member behaviour '("kitty-keyboard-protocol/keyboard/release-event" "kitty-keyboard-protocol/keyboard/repeat-event")
                   :test #'equal)
           :requires-x-release)
          (t :press))))

(defun run-selected-case (catalog subject-id standard-id session case-id
                          &key include-draft no-probe max-level prerequisite-outcomes
                            initial-probe
                            (run-id (make-run-id))
                            (nixpkgs (locked-nixpkgs-revision (catalog-root catalog)))
                            (catalog-rev (catalog-revision (catalog-root catalog))) environment semantic-config e2e)
  (let* ((subject (find-subject catalog subject-id))
         (entry (selected-case-entry catalog standard-id case-id :include-draft include-draft
                                     :bindings (subject-claim-bindings subject standard-id)))
         (behaviour (resolved-behaviour entry))
         (outcomes (make-hash-table :test 'equal))
         (probe (selected-dcs-probe
                 (or initial-probe (start-probe session (or no-probe (subject-no-probe subject)) max-level))
                 (subject-id subject) max-level environment semantic-config e2e
                 (unless initial-probe (first (resolved-tests entry))))))
    (dolist (pair prerequisite-outcomes)
      (unless (and (consp pair) (stringp (car pair))
                   (member (cdr pair) (cons :not-applicable *outcome-severity*))
                   (not (nth-value 1 (gethash (car pair) outcomes))))
        (step-fail "invalid or duplicate prerequisite outcome ~S" pair))
      (setf (gethash (car pair) outcomes) (cdr pair)))
    (let* ((*selected-wezterm-reports*
             (and (getf e2e :source-hash)
                  (wezterm-report-build-p (subject-id subject) max-level probe environment)
                  (eq :wezterm (getf semantic-config :terminal))
                  (equal *wezterm-store* (getf (getf (getf semantic-config :render-policy) :terminal-package) :store))
                  (member (wezterm-config-options subject) '(nil (:enable-kitty-keyboard t)) :test #'equal)))
           (*selection-fence*
             (and (not initial-probe) (not max-level) (not *delivery-mutation*)
                  (session-controller session) (getf e2e :source-hash)
                  (equal (behaviour-id behaviour) "osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection")
                  (common-term-selection-p subject-id environment semantic-config probe)))
           (*kitty-reset-input* (and (session-controller session) (getf e2e :source-hash)
                                     (equal subject-id "kitty") (eq :kitty (getf environment :terminal))
                                     (eq :kitty (getf semantic-config :terminal))))
           (*appearance-control* (and (not (resolved-context entry)) (session-controller session)
                                      (selected-appearance-control case-id environment semantic-config e2e)))
           (*rgb-placement-environment* (and (rgb-placement-case-p case-id)
                                               (rgb-placement-scope run-id session environment semantic-config e2e)))
           (*selected-link-observer* (selected-link-observer (subject-id subject) (catalog-id standard-id)
                                                            (behaviour-id behaviour) max-level probe environment semantic-config))
           (*selected-link-session* (and *selected-link-observer* session))
           (*link-hint-view*
             (when (and (member (first *selected-link-observer*) '(:rio :foot)) (session-capture session)
                        (session-controller session) (control-capability-p (session-controller session) :screenshot)
                        (environment-p environment) (environment-pixels-p environment)
                        (eql 1 (getf environment :scale))
                        (case (first *selected-link-observer*)
                          (:rio (and (equal '(7 14) (getf environment :cell-size))
                                     (equal '(0 2 560 336) (getf environment :crop))))
                          (:foot (and (equal '(10 19) (getf environment :cell-size))
                                      (equal '(0 0 800 456) (getf environment :crop)))))
                        (equal (getf environment :semantic-config-sha256) (semantic-config-fingerprint semantic-config)))
               (make-cursor-view :session session :case-id case-id :size (getf environment :cell-size)
                                 :crop (getf environment :crop) :epoch (session-geometry-epoch session))))
           (origin (and (not *selected-link-observer*) (session-controller session)
                        (selected-screen-origin entry probe environment e2e outcomes max-level)))
           (*cursor-view* (and (not *selected-link-observer*)
                               (selected-cursor-view session entry max-level probe environment semantic-config e2e origin)))
           (*screen-origin* (and origin
                                 (or *cursor-view*
                                     (and (typep (session-transport session) 'tmux-pane-mixin)
                                          (pane-calibration probe)))
                                 origin))
           (*selected-text-observer* (and (not *screen-origin*) (not *selected-link-observer*) (getf e2e :source-hash)
                                          (or (not *cursor-view*)
                                              (assoc :cell (rest (assoc :expect-grid
                                                                         (case-steps (first (resolved-tests entry)))))))
                                          (selected-text-observer (subject-id subject) entry max-level probe
                                                                  environment semantic-config)))
           (*selected-text-session* (and *selected-text-observer* session))
           (*reverse-erase-rows* (and (not initial-probe) (not *delivery-mutation*)
                                   (selected-reverse-erase-rows entry e2e)))
           (*kitty-erase-read* nil)
           (*style-chart-view*
             (when (and (native-sgr-observer-p) (member (first *selected-text-observer*) '(:st :foot :rio)))
               (selected-style-chart-view session case-id environment semantic-config e2e)))
           (*xterm-protection-candidate*
             (selected-xterm-protection session entry max-level probe environment semantic-config e2e))
           (*xterm-protection-session* nil)
           (*xterm-space-case* (and (not initial-probe) (not *delivery-mutation*)
                                    (selected-xterm-spaces entry max-level probe environment semantic-config e2e)))
           (*xterm-space-session* nil)
           (*xterm-spaces-read* nil)
           (*xterm-print-view*
             (when (and (eq :xterm (first *selected-text-observer*)) (eq :8-bit (fifth *selected-text-observer*)))
               (make-cursor-view :session session :case-id case-id :size (getf environment :cell-size)
                                 :crop (getf environment :crop) :epoch (session-geometry-epoch session))))
           (*native-absolute-cursor*
             (and (eq :text (third *selected-text-observer*))
                  (native-absolute-cursor-reader (first *selected-text-observer*)
                                                 (case-steps (first (resolved-tests entry))))))
           (*text-calibration-error* nil)
           (*native-sgr-probe* nil)
           (*vt100-grid-proof* (when (and (eq :vt100 (first *selected-text-observer*))
                                          (or (fourth *selected-text-observer*) (native-sgr-observer-p)))
                                 (make-vt100-grid-proof :case-id case-id)))
           (*tmux-text-proof* (when (eq :tmux (first *selected-text-observer*))
                                (make-tmux-text-proof :case-id case-id :cell-size (getf environment :cell-size))))
           (*selected-link-grid* (and (native-link-observer-p)
                                      (equal (behaviour-id behaviour) "osc8-hyperlinks/parser/st-keeps-control-text-invisible")))
           (*selected-link-stimulus* (and (or (third *selected-link-observer*)
                                              (eq :osc8 (fifth *selected-text-observer*)))
                                          (selected-link-stimulus (first (resolved-tests entry)) session)))
           (*kitty-tap-terminfo* (getf e2e :terminfo))
           (*vt100-flow-taps*
             (and (session-controller session) (not initial-probe) (not max-level)
                  (not *delivery-mutation*) (isolated-vt100-p subject-id environment semantic-config e2e)
                  (member (behaviour-id behaviour)
                          '("kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map"
                            "kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix") :test #'equal)
                  (let ((flags (getf semantic-config :terminal-flags)))
                    (and (eq :tty-ixon (getf flags :flow-control))
                         (equal "1" (getf flags :vt100-xonxoff)) (eql 9600 (getf flags :line-rate))))))
           (*press-only-observation*
             (press-only-observation semantic-config (behaviour-id behaviour)
                                     (and (eq :core-press-only (getf (getf semantic-config :input-policy) :key-selection))
                                          (some (lambda (claim) (member "kitty-keyboard-protocol" (linearize catalog claim) :test #'equal))
                                                (subject-declared-claims subject)))))
           (*glyph-environment* (glyph-capture-environment environment semantic-config))
           (*glyph-context* (list :subject (subject-id subject)
                                  :goldens-directory (merge-pathnames "goldens/" (catalog-root catalog))))
           (*wrap-view* (and (not initial-probe) (not max-level) (not *cursor-view*)
                             (pending-wrap-control-p entry outcomes)
                             (case (getf environment :terminal)
                               (:kitty t) (:tmux (tmux-copy-policy-p probe environment semantic-config)))
                             (selected-movement-view session entry probe environment semantic-config e2e)))
           (*origin-check* (and (not initial-probe) (not max-level) (session-controller session)
                                (not *delivery-mutation*) (equal "contour" (subject-id subject))
                                (contour-address-control-p probe environment semantic-config e2e)
                                (selected-origin-check entry outcomes probe)))
           (*timing-margins* (and (not initial-probe) (not max-level) (session-controller session)
                                  (not *delivery-mutation*) (typep (session-transport session) 'tty-transport)
                                  (timing-margin-reader entry outcomes probe environment semantic-config e2e)))
           (*timing-margins-verified* nil)
           (*scroll-check*
             (and (not initial-probe) (not max-level) (session-controller session)
                  (not *delivery-mutation*) (typep (session-transport session) 'tty-transport)
                  (selected-scroll-check entry outcomes
                                         (margin-reader-profile probe environment semantic-config e2e))))
           (*reset-position*
             (and (not initial-probe) (not max-level) (not *delivery-mutation*)
                  (session-controller session) (typep (session-transport session) 'tty-transport)
                  (isolated-vt100-p (subject-id subject) environment semantic-config e2e)
                  (selected-reset-position entry outcomes probe)))
           (*column-control* (and *selected-wezterm-reports* (not initial-probe) (not max-level)
                                  (session-controller session)
                                  (typep (session-transport session) 'tty-transport)
                                  (column-report-control-p entry outcomes probe e2e) :pending))
           (*column-effects*
             (and (not initial-probe) (not max-level) (not *delivery-mutation*)
                  (session-controller session) (typep (session-transport session) 'tty-transport)
                  (selected-column-effects entry outcomes probe e2e)))
           (*column-response* nil)
           (*column-region* (and (member *column-effects* '(:margins :demo))
                                 (margin-reader-profile probe environment semantic-config e2e)))
           (*vt52-address-control* (and (not initial-probe) (not max-level)
                                       (equal "contour" (subject-id subject))
                                       (vt52-address-control-p entry outcomes)
                                       (contour-address-control-p probe environment semantic-config e2e)
                                       :pending))
           (*placement-view* (and *selected-wezterm-reports* (not initial-probe) (not max-level)
                                  (not *cursor-view*)
                                  (placement-control-p entry outcomes)
                                  (selected-movement-view session entry probe environment semantic-config e2e)))
           (*rendition-reset-reader*
             (and (not initial-probe) (not max-level) (not *delivery-mutation*)
                  (session-controller session) (typep (session-transport session) 'tty-transport)
                  (independent-rendition-reader entry outcomes probe environment semantic-config e2e
                                                (session-transport session))))
           (unmet (find-if (lambda (id) (let ((outcome (gethash id outcomes)))
                                           (not (or (eq :pass outcome) (measured-without-report-p id outcome)))))
                          (behaviour-assumes behaviour)))
           (report-gate
             (and (not initial-probe) (not max-level) (not *delivery-mutation*) (session-controller session)
                  (gated-level-report entry probe subject-id environment semantic-config e2e)))
           (*level-check*
             (and unmet (not initial-probe) (not max-level) (not *delivery-mutation*)
                  (session-controller session)
                  (selected-level-check entry outcomes probe environment semantic-config e2e)))
           (*wezterm-edge-view*
             (and *selected-wezterm-reports* (not initial-probe) (not max-level)
                  (not *delivery-mutation*) (not *cursor-view*) (session-controller session)
                  (typep (session-transport session) 'tty-transport)
                  (let* ((row (selected-wezterm-edge entry outcomes))
                         (view (and row (selected-movement-view session entry probe environment semantic-config e2e))))
                    (when view (setf (cursor-view-edge-row view) row) view))))
           (line-reader
             (and (equal unmet "dec-vt100/lines/decdwl-halves-line-width")
                  (eq :fail (gethash unmet outcomes))
                  (eq :pass (gethash "ecma-48/reports/cpr-reply" outcomes))
                  (equal (behaviour-assumes behaviour) (list "ecma-48/reports/cpr-reply" unmet))
                  (not initial-probe) (not *cursor-view*) (getf probe :da1)
                  (line-erase-reader entry probe environment semantic-config e2e)))
           (*line-erase-view*
             (and line-reader
                  (selected-cursor-view session entry max-level probe environment semantic-config e2e nil t)))
           (results (cond ((not unmet)
                           (multiple-value-bind (measured after)
                               (run-behaviour session entry probe outcomes
                                              (resolve-subject-version catalog subject) subject)
                             (if (and (eq report-gate :contour) (= 1 (length measured))
                                      (eq :pass (gethash "dec-vt220/level/decscl-performs-soft-reset" outcomes))
                                      (absent-level-report-p (first measured) probe after report-gate))
                                 (list (apply-report-verdict
                                        (first measured)
                                        '(:unsupported (:no-reply :da1)
                                          "Contour answered the identity checks after DECSCL 63 but sent no level report. This build enables DECRQSS from level 4. The selected level remains unknown.")))
                                 measured)))
                          (*level-check* (check-selected-level session entry probe unmet (gethash unmet outcomes)))
                          (*wezterm-edge-view*
                           (list (reset-then-run-case session (first (resolved-tests entry)) probe t nil)))
                          (*line-erase-view*
                           (list (line-erase-verdict *line-erase-view*
                                                     (reset-then-run-case session (first (resolved-tests entry)) probe t nil)
                                                     probe unmet)))
                          ((and (not initial-probe) (not max-level) (eql 1 (getf e2e :schema))
                                (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
                                (not (getf e2e :session-cases))
                                (session-controller session)
                                (or (blocked-cursor-report-p entry probe unmet (gethash unmet outcomes))
                                    (blocked-da2-report-p entry probe unmet (gethash unmet outcomes))
                                    (blocked-level-report-p entry probe unmet (gethash unmet outcomes))))
                           (check-blocked-report session entry probe unmet (gethash unmet outcomes)
                                                 (and (eq report-gate :xterm-102) report-gate)))
                          (t (run-blocked-behaviour session entry probe unmet (gethash unmet outcomes) :selected t)))))
      (dolist (result results)
        (when *wezterm-edge-view*
          (wezterm-edge-verdict *wezterm-edge-view* result unmet (gethash unmet outcomes)))
        (when (and *rendition-reset-reader* (member (result-outcome result) '(:pass :fail)))
          (setf (result-note result) (join-notes (list (result-note result) *rendition-reset-note*))))
        (when *kitty-erase-read*
          (setf (result-note result)
                (join-notes (list (result-note result)
                                  "A marker in column 49 made Kitty export the erased spaces and their styles. The cursor and original cells agreed before and after the marker."))))
        (when *xterm-spaces-read*
          (setf (result-note result)
                (join-notes
                 (list (result-note result)
                       (if (eq *xterm-space-case* :written)
                           "The printed sentence included the space before the highlighted letters. Plain and styled spaces were checked separately."
                           "A marker in column 49 made xterm include the erased cells in the print. Plain and styled spaces were checked separately.")))))
        (when *origin-check*
          (cond ((origin-check-confirmed *origin-check*)
                 (setf (result-note result)
                       (join-notes
                        (list (result-note result)
                              "The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed."))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *cup-origin-behaviour* :fail)))))
        (when *scroll-check*
          (cond ((scroll-check-confirmed *scroll-check*)
                 (setf (result-note result)
                       (join-notes
                        (list (result-note result)
                              (if (eq (scroll-check-kind *scroll-check*) :full)
                                  "Cursor jumps in origin mode showed six rows without the empty margin command and all 24 rows with it. The separate cursor-down test failed."
                                  "The cursor moved when the invalid region was requested. The two position reports came before any cursor-down command.")))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *cud-margin-behaviour* :fail)))))
        (when *reset-position*
          (cond ((and (eq :fail (result-outcome result)) (reset-position-confirmed *reset-position*))
                 (setf (result-note result)
                       (join-notes
                        (list (result-note result)
                              (format nil "The soft reset request moved the cursor from ~D,~D to ~{~D,~D~}. The VT100 reported both positions before any more text was sent."
                                      (reset-position-row *reset-position*) (reset-position-col *reset-position*)
                                      (reset-position-moved *reset-position*))))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *reset-origin-behaviour* :fail)))))
        (when *timing-margins*
          (cond (*timing-margins-verified*
                 (setf (result-note result)
                       (join-notes (list (result-note result)
                                         (if (eq :answered (getf probe :decrqm))
                                             "Mode reports and cursor jumps verified origin mode and the scrolling region outside the timed interval. The separate cursor-up test failed."
                                             "Cursor jumps in a six-row region and on the full screen verified the margins and origin mode outside the timed interval. The separate cursor-up test failed.")))))
                ((and (eq (result-outcome result) :unobservable)
                      (equal (result-note result) (assumption-note *cuu-margin-behaviour* :fail)))
                 (setf (result-unobservable-reason result) (blocked-reason *cuu-margin-behaviour* :fail)))))
        (when *vt52-address-control*
          (cond ((eq *vt52-address-control* :confirmed)
                 (setf (result-note result)
                       (join-notes (list (result-note result)
                                         "Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed."))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *vt52-address-behaviour* :fail)))))
        (when *wrap-view*
          (cond ((cursor-view-reference *wrap-view*)
                 (setf (result-note result)
                       (join-notes (list (result-note result)
                                         "A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed."))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *pending-wrap-behaviour* :fail)))))
        (when *column-control*
          (cond ((integerp *column-control*)
                 (setf (result-note result)
                       (join-notes (list (result-note result)
                                         (format nil "The cursor report and tty both measured ~D columns in this window. The separate test of writing at the right edge failed."
                                                 *column-control*)))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *cup-clamp-behaviour* :fail)))))
        (when *column-effects*
          (cond (*column-response*
                 (setf (result-note result)
                       (join-notes
                        (list (result-note result)
                              (if (eq *column-response* :reported)
                                  "Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects."
                                  "A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.")))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *column-width-behaviour* :fail)))))
        (when *placement-view*
          (cond ((cursor-view-reference *placement-view*)
                 (setf (result-note result)
                       (join-notes (list (result-note result)
                                         "Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed."))))
                ((eq (result-outcome result) :unobservable)
                 (setf (result-unobservable-reason result) (blocked-reason *cup-clamp-behaviour* :fail)))))
        (when (and *screen-origin* (not unmet) (member (result-outcome result) '(:pass :fail)))
          (setf (result-note result)
                (join-notes (list (result-note result)
                                  (cond ((eq *screen-origin* :side-margins)
                                         "The margin test used its own report route. The separate check of relative cursor reporting failed.")
                                        (*cursor-view* "Measured on two matching screen images without a cursor report")
                                        (t "Measured directly in the tmux pane without a cursor report"))))))
        (setf (result-subject result) (subject-id subject)
              (result-run-id result) run-id))
      (when e2e
        (loop for case in (resolved-tests entry)
              for result = (find (ttest-case-id case) results :key #'result-test-id :test #'equal)
              when result do (check-glyph-demo-picture case result)))
      (let ((frames (cond (*cursor-view* (reverse (cursor-view-frames *cursor-view*)))
                          (*wrap-view* (reverse (cursor-view-frames *wrap-view*)))
                          (*placement-view* (reverse (cursor-view-frames *placement-view*)))
                          (*wezterm-edge-view* (reverse (cursor-view-frames *wezterm-edge-view*)))
                          (*line-erase-view* (reverse (cursor-view-frames *line-erase-view*)))
                          (*link-hint-view* (reverse (cursor-view-frames *link-hint-view*)))
                          (*style-chart-view* (reverse (cursor-view-frames *style-chart-view*)))
                          (*xterm-print-view* (reverse (cursor-view-frames *xterm-print-view*)))
                          (*tmux-text-proof* (nreverse (tmux-text-proof-evidence *tmux-text-proof*)))
                          (*vt100-grid-proof* (vt100-grid-proof-evidence *vt100-grid-proof*)))))
        (when frames
          (let ((result (first results)))
            (setf (result-evidence result) (append (result-evidence result) frames)))))
      (make-run :id run-id :subject (subject-id subject)
                :version (resolve-subject-version catalog subject)
                :nixpkgs nixpkgs :catalog-rev catalog-rev :max-level max-level
                :declaration-scopes (declaration-scopes catalog subject (catalog-id standard-id) (list entry))
                :routes (append (session-routes session probe)
                                (when (and *cursor-view* (cursor-view-reference *cursor-view*)
                                           (not (member :grid (session-routes session probe))))
                                  '(:grid))
                                (when (some (lambda (result) (and (consp (result-observed result)) (eq :glyph (first (result-observed result))))) results)
                                  '(:glyph))
                                (when (some (lambda (result) (getf (glyph-scaled-result-observation result) :executed)) results)
                                  '(:glyph-scaled)))
                :probe (append (remove-plist-key probe :da1-control)
                               (when (and *selected-text-observer* (not (native-sgr-observer-p)))
                                 (list :native-text (first *selected-text-observer*)))
                               (when (eq :acute (fifth *selected-text-observer*)) '(:text-accent :acute))
                               (when (eq :xterm (first *selected-text-observer*))
                                 (list :print-encoding (fifth *selected-text-observer*)))
                               (when *xterm-protection-session* '(:print-protection :xterm-412))
                               (when *xterm-spaces-read* (list :print-spaces *xterm-space-case*))
                               (when *kitty-erase-read* (list :kitty-erase-rows *reverse-erase-rows*))
                               (when *rendition-reset-reader* (list :rendition-reset *rendition-reset-reader*))
                               (when (and *line-erase-view* (member (result-outcome (first results)) '(:pass :fail)))
                                 (list :line-width line-reader))
                               (when (and *level-check* (member (result-outcome (first results)) '(:pass :fail)))
                                 (list :level-control (ecase (getf probe :level)
                                                        (2 '(2 1 2)) (5 '(5 4 5)))))
                               (when (and *wrap-view* (cursor-view-reference *wrap-view*))
                                 '(:pending-wrap :screen))
                               (when (eq *vt52-address-control* :confirmed) '(:vt52-addressing :cursor))
                               (when *timing-margins-verified*
                                 (list :reset-margins *timing-margins* :reset-origin
                                       (if (eq :answered (getf probe :decrqm)) :decrqm :saved)))
                               (when (and *origin-check* (origin-check-confirmed *origin-check*))
                                 (list :origin-reports (origin-check-operation *origin-check*)))
                               (when (and *scroll-check* (scroll-check-confirmed *scroll-check*))
                                 (list :scroll-region (scroll-check-kind *scroll-check*)))
                               (when (and *reset-position* (reset-position-confirmed *reset-position*))
                                 (list :reset-motion (list (list (reset-position-row *reset-position*)
                                                                (reset-position-col *reset-position*))
                                                          (reset-position-moved *reset-position*))))
                               (when (integerp *column-control*) (list :tty-columns *column-control*))
                               (when *column-response* (list :column-request *column-response*))
                               (when (and *column-response* *column-region*
                                          (eq :pass (result-outcome (first results))))
                                 (list :column-margins *column-region*))
                               (when (and *placement-view* (cursor-view-reference *placement-view*))
                                 '(:cursor-placement :screen))
                               (when (and *wezterm-edge-view* (wezterm-edge-confirmed-p *wezterm-edge-view*)
                                          (eq :fail (result-outcome (first results))))
                                 '(:cursor-placement :wezterm-edge))
                               (when *native-absolute-cursor* (list :absolute-cursor *native-absolute-cursor*))
                               (when (and *cursor-view* (cursor-view-reference *cursor-view*))
                                 (cond ((rgb-placement-case-p case-id) '(:absolute-cursor :graphics))
                                       ((eq :printer (cursor-view-ascii-grid *cursor-view*)) '(:printer-grid :ascii))
                                       ((eq :deletion (cursor-view-ascii-grid *cursor-view*)) '(:absolute-cursor :deletion))
                                       ((cursor-view-tab-adapter *cursor-view*) '(:absolute-cursor :tabs))
                                       ((cursor-view-firmware-p *cursor-view*) '(:absolute-cursor :vt100))
                                       (t '(:absolute-cursor :steady))))
                               (when *native-sgr-probe* (list :native-sgr *native-sgr-probe*))
                               (when (fourth *selected-text-observer*)
                                 (list :text-graphics (fourth *selected-text-observer*)))
                               (when (native-link-observer-p) (list :native-dump (first *selected-link-observer*))))
                :standard-id (standard-id (find-standard catalog standard-id))
                :environment environment :e2e e2e :results results))))

(defun merge-declaration-scopes (shards)
  (when (some #'run-declaration-scopes shards)
    (let ((rows nil))
      (dolist (shard shards (nreverse rows))
        (let* ((id (result-behaviour-id (first (run-results shard))))
               (row (assoc id (run-declaration-scopes shard) :test #'equal))
               (old (assoc id rows :test #'equal)))
          (unless (and row (or (not old) (equal old row)))
            (step-fail "missing or incompatible declaration scope for ~A" id))
          (unless old (push row rows)))))))

(defun aggregate-case-shards (shards expected-case-ids &key run-id environment e2e)
  (unless (and shards (= (length expected-case-ids) (length (remove-duplicates expected-case-ids :test #'equal))))
    (step-fail "aggregation requires shards and unique expected case ids"))
  (let* ((first (first shards))
         (aggregate (copy-run first))
         (by-id (make-hash-table :test 'equal)))
    (dolist (shard shards)
      (unless (and (= 1 (length (run-results shard)))
                   (every (lambda (accessor) (equal (funcall accessor first) (funcall accessor shard)))
                          (list #'run-subject #'run-standard-id #'run-version #'run-catalog-rev #'run-nixpkgs)))
        (step-fail "incompatible case shard"))
      (let* ((result (first (run-results shard))) (id (result-test-id result)))
        (unless (and (member id expected-case-ids :test #'equal) (not (gethash id by-id)))
          (step-fail "duplicate or unexpected shard case ~S" id))
        (setf (gethash id by-id) result)))
    (unless (= (hash-table-count by-id) (length expected-case-ids))
      (step-fail "missing case shard"))
    (setf (run-id aggregate) (or run-id (run-id first))
          (run-declaration-scopes aggregate) (merge-declaration-scopes shards)
          (run-environment aggregate) environment
          (run-e2e aggregate) (append e2e (list :instances
                                               (mapcar (lambda (shard)
                                                         (list :id (run-id shard) :probe (run-probe shard)
                                                               :case (result-test-id (first (run-results shard)))
                                                               :environment (run-environment shard)
                                                               :e2e (run-e2e shard))) shards)))
          (run-results aggregate)
          (mapcar (lambda (id)
                    (let ((result (copy-result (gethash id by-id))))
                      (setf (result-run-id result) (run-id aggregate)) result)) expected-case-ids))
    aggregate))

(defun remove-plist-key (plist key)
  (loop for (k v) on plist by #'cddr
        unless (eq k key)
          append (list k v)))

(defun behaviour-outcomes (run &optional (combine #'combined-scored-outcome))
  (let ((grouped '()))
    (dolist (result (run-results run))
      (let ((entry (assoc (result-behaviour-id result) grouped :test #'string=)))
        (if entry
            (push result (cdr entry))
            (push (list (result-behaviour-id result) result) grouped))))
    (mapcar (lambda (entry) (cons (car entry) (or (funcall combine (cdr entry)) :unobservable)))
            (nreverse grouped))))
