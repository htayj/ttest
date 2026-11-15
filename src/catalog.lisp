(in-package #:ttest)

(defparameter *standard-statuses* '(:stub :draft :active))

(defparameter *behaviour-statuses*
  '(:stub :draft :verified :verified-provisional :disputed :misattributed))

(defparameter *c0-names*
  '(:nul :bel :bs :ht :lf :vt :ff :cr :so :si :can :sub :esc :del))

(defun catalog-id (id)
  (etypecase id
    (string (string-downcase id))
    (symbol (string-downcase (symbol-name id)))))

(defun catalog-fail (where control &rest arguments)
  (let ((message (apply #'format nil control arguments)))
    (error 'catalog-error
           :message message
           :problems (list (make-problem :severity :error :message message :where where)))))

(defun find-standard (catalog id)
  (or (gethash (catalog-id id) (catalog-standards catalog))
      (catalog-fail id "unknown standard ~A" id)))

(defun find-behaviour (catalog id)
  (or (gethash (catalog-id id) (catalog-behaviours catalog))
      (catalog-fail id "unknown behaviour ~A" id)))

(defun find-subject (catalog id)
  (or (gethash (catalog-id id) (catalog-subjects catalog))
      (catalog-fail id "unknown subject ~A" id)))

(defun note-duplicate (catalog kind id)
  (push (list kind id) (catalog-duplicates catalog)))

(defun add-unique (catalog table kind id item)
  (if (nth-value 1 (gethash id table))
      (note-duplicate catalog kind id)
      (setf (gethash id table) item)))

(defun catalog-add (catalog item &optional file)
  (etypecase item
    (standard
     (add-unique catalog (catalog-standards catalog) :standard (standard-id item) item)
     (pushnew (standard-id item) (catalog-standard-order catalog) :test #'string=))
    (behaviour
     (let ((id (behaviour-id item)))
       (unless (nth-value 1 (gethash id (catalog-behaviours catalog)))
         (setf (gethash (behaviour-home item) (catalog-behaviours-by-home catalog))
               (append (gethash (behaviour-home item) (catalog-behaviours-by-home catalog))
                       (list item)))
         (when file
           (setf (gethash id (catalog-locations catalog)) file)))
       (add-unique catalog (catalog-behaviours catalog) :behaviour id item)))
    (override
     (let ((existing (gethash (override-in item) (catalog-overrides catalog))))
       (if (find (override-of item) existing :key #'override-of :test #'string=)
           (note-duplicate catalog :override
                           (format nil "~A in ~A" (override-of item) (override-in item)))
           (setf (gethash (override-in item) (catalog-overrides catalog))
                 (append existing (list item))))
       (when file
         (setf (gethash (format nil "override:~A:~A" (override-in item) (override-of item))
                        (catalog-locations catalog))
               file))))
    (subject
     (add-unique catalog (catalog-subjects catalog) :subject (subject-id item) item))
    (source
     (add-unique catalog (catalog-sources catalog) :source (source-id item) item))
    (versions
     (if (catalog-versions catalog)
         (note-duplicate catalog :versions "versions")
         (setf (catalog-versions catalog) item))))
  catalog)

(defun finish-catalog (catalog)
  (setf (catalog-standard-order catalog) (reverse (catalog-standard-order catalog)))
  (loop for subject being the hash-values of (catalog-subjects catalog)
        unless (subject-version subject)
          do (setf (subject-version subject) (resolve-subject-version catalog subject)))
  catalog)

(defun catalog-from-forms (forms &key (require-presentation t))
  (let ((catalog (make-catalog :require-presentation require-presentation)))
    (dolist (form forms)
      (catalog-add catalog (parse-data-form form nil)))
    (finish-catalog catalog)))

(defun system-root ()
  (asdf:system-source-directory "ttest"))

(defun sorted-files (root pattern)
  (sort (directory (merge-pathnames pattern root)) #'string< :key #'namestring))

(defun load-data-file (catalog pathname allowed-type)
  (dolist (form (read-data-file pathname))
    (let ((item (parse-data-form form pathname)))
      (unless (typep item allowed-type)
        (data-fail pathname form "a ~(~A~) form does not belong in this file" (type-of item)))
      (catalog-add catalog item pathname))))

(defun load-required-file (catalog root name allowed-type)
  (let ((pathname (merge-pathnames name root)))
    (unless (probe-file pathname)
      (data-fail pathname nil "missing catalog file"))
    (load-data-file catalog pathname allowed-type)))

(defparameter *catalog-root* nil)

(defun load-catalog (&optional (root (system-root)))
  (let* ((root (or *catalog-root* root))
         (catalog (make-catalog :root root)))
    (load-required-file catalog root "standards/index.lisp" 'standard)
    (load-required-file catalog root "standards/sources.lisp" 'source)
    (dolist (file (sorted-files root "standards/*/sources.lisp"))
      (load-data-file catalog file 'source))
    (let ((registry (merge-pathnames "standards/functions.lisp" root)))
      (when (probe-file registry)
        (load-function-registry catalog registry)))
    (dolist (file (sorted-files root "standards/*/behaviours/*.lisp"))
      (load-data-file catalog file 'behaviour))
    (dolist (file (sorted-files root "standards/*/overrides.lisp"))
      (load-data-file catalog file 'override))
    (dolist (file (sorted-files root "subjects/*.lisp"))
      (unless (string= (pathname-name file) "versions")
        (load-data-file catalog file 'subject)))
    (let ((versions (merge-pathnames "subjects/versions.lisp" root)))
      (when (probe-file versions)
        (load-data-file catalog versions 'versions)))
    (dolist (file (sorted-files root "standards/*/verification.lisp"))
      (load-verification-file catalog file))
    (finish-catalog catalog)))

(defun resolve-subject-version (catalog subject)
  (let ((subject (if (subject-p subject) subject (find-subject catalog subject)))
        (versions (catalog-versions catalog)))
    (or (subject-version subject)
        (and versions
             (subject-nixpkgs-attr subject)
             (cdr (assoc (subject-nixpkgs-attr subject) (versions-attrs versions)
                         :test #'string=))))))

(defun c3-merge (sequences where)
  (let ((sequences (remove nil sequences))
        (result '()))
    (loop while sequences
          do (let ((candidate
                     (loop for sequence in sequences
                           for head = (first sequence)
                           unless (some (lambda (other)
                                          (member head (rest other) :test #'string=))
                                        sequences)
                             return head)))
               (unless candidate
                 (catalog-fail where "inconsistent includes hierarchy below ~A: no C3 linearisation"
                               where))
               (push candidate result)
               (setf sequences
                     (remove nil (mapcar (lambda (sequence)
                                           (if (string= (first sequence) candidate)
                                               (rest sequence)
                                               sequence))
                                         sequences)))))
    (nreverse result)))

(defun linearize (catalog id &key (edge-holds-p (constantly t)))
  (let ((memo (make-id-table)))
    (labels ((linearise (id visiting)
               (or (gethash id memo)
                   (progn
                     (when (member id visiting :test #'string=)
                       (catalog-fail id "includes cycle through ~A" id))
                     (let* ((parents (mapcar #'edge-target
                                             (remove-if-not edge-holds-p
                                                            (standard-includes
                                                             (find-standard catalog id)))))
                            (parent-orders (mapcar (lambda (parent)
                                                     (linearise parent (cons id visiting)))
                                                   parents)))
                       (setf (gethash id memo)
                             (cons id (c3-merge (append parent-orders (list parents)) id))))))))
      (linearise (catalog-id id) '()))))

(defun version-parts (version)
  (let ((text (princ-to-string version)))
    (loop for start = 0 then (1+ end)
          for end = (position #\. text :start start)
          for part = (subseq text start end)
          collect (or (parse-integer part :junk-allowed t) part)
          while end)))

(defun version-compare (a b)
  (loop with left-parts = (version-parts a)
        with right-parts = (version-parts b)
        while (or left-parts right-parts)
        do (let* ((left (if left-parts (pop left-parts) 0))
                  (right (if right-parts (pop right-parts) 0))
                  (order (cond ((and (integerp left) (integerp right))
                               (signum (- left right)))
                              (t (let ((left (princ-to-string left))
                                       (right (princ-to-string right)))
                                   (cond ((string< left right) -1)
                                         ((string> left right) 1)
                                         (t 0)))))))
             (unless (zerop order)
               (return-from version-compare order))))
  0)

(defun when-comparison (operator values)
  (let ((test (cond ((string= operator "=") #'zerop)
                    ((string= operator "/=") (lambda (order) (/= 0 order)))
                    ((string= operator "<") #'minusp)
                    ((string= operator "<=") (lambda (order) (<= order 0)))
                    ((string= operator ">") #'plusp)
                    ((string= operator ">=") (lambda (order) (>= order 0))))))
    (cond ((member :unknown values) :unknown)
          (t (and test
                  (notany #'null values)
                  (loop for (left right) on values
                        while right
                        always (funcall test (version-compare left right))))))))

(defun known-true-p (value)
  (and value (not (eq value :unknown))))

(defun when-and (values)
  (cond ((member nil values) nil)
        ((member :unknown values) :unknown)
        (t t)))

(defun when-or (values)
  (cond ((some #'known-true-p values) t)
        ((member :unknown values) :unknown)
        (t nil)))

(defun when-not (value)
  (if (eq value :unknown) :unknown (not value)))

(defun evaluate-when (form bindings)
  (cond ((keywordp form) (getf bindings form :unknown))
        ((atom form) form)
        (t (let ((operator (symbol-name (first form)))
                 (arguments (rest form)))
             (flet ((evaluate (argument) (evaluate-when argument bindings)))
               (cond ((string= operator "AND") (when-and (mapcar #'evaluate arguments)))
                     ((string= operator "OR") (when-or (mapcar #'evaluate arguments)))
                     ((string= operator "NOT") (when-not (evaluate (first arguments))))
                     ((member operator '("=" "/=" "<" "<=" ">" ">=") :test #'string=)
                      (when-comparison operator (mapcar #'evaluate arguments)))
                     (t (catalog-fail nil "unknown :when operator ~A" operator))))))))

(defun when-holds-p (predicate bindings)
  (or (null predicate) (known-true-p (evaluate-when predicate bindings))))

(defun own-behaviours (catalog id)
  (gethash id (catalog-behaviours-by-home catalog)))

(defun behaviour-function-names (behaviour)
  (handler-case (sequence-names (behaviour-sequences behaviour))
    (protocol-error (condition)
      (catalog-fail (behaviour-id behaviour) "~A: ~A"
                    (behaviour-id behaviour) (ttest-error-message condition)))))

(defun edge-admits-p (edge behaviour)
  (and (or (null (edge-functions edge))
           (intersection (behaviour-function-names behaviour)
                         (edge-functions edge)
                         :test #'string=))
       (not (member (behaviour-id behaviour) (edge-except edge) :test #'string=))))

(defun admissions (catalog id bindings memo)
  (multiple-value-bind (known found) (gethash id memo)
    (when found
      (return-from admissions known)))
  (let ((seen (make-id-table))
        (result '()))
    (flet ((admit (behaviour provenance context)
             (unless (gethash (behaviour-id behaviour) seen)
               (setf (gethash (behaviour-id behaviour) seen) t)
               (push (list behaviour provenance context) result))))
      (dolist (behaviour (own-behaviours catalog id))
        (when (when-holds-p (behaviour-when behaviour) bindings)
          (admit behaviour (list id) nil)))
      (dolist (edge (remove-if-not (lambda (edge) (when-holds-p (edge-when edge) bindings))
                                   (standard-includes (find-standard catalog id))))
        (loop for (behaviour provenance context) in (admissions catalog (edge-target edge)
                                                                bindings memo)
              when (and (edge-admits-p edge behaviour)
                        (not (intersection provenance (edge-without edge) :test #'string=)))
                do (admit behaviour
                          (cons id provenance)
                          (or context (and (edge-under edge) edge))))))
    (setf (gethash id memo) (nreverse result))))

(defun applicable-overrides (catalog behaviour-id order)
  (loop for standard-id in order
        for override = (find behaviour-id (gethash standard-id (catalog-overrides catalog))
                             :key #'override-of :test #'string=)
        when override
          collect override))

(defun override-conflicts (catalog id)
  (let* ((order (linearize catalog id))
         (effective (mapcar (lambda (entry) (behaviour-id (resolved-behaviour entry)))
                            (effective-behaviours catalog id)))
         (overriders (make-id-table))
         (conflicts '()))
    (dolist (standard-id order)
      (dolist (override (gethash standard-id (catalog-overrides catalog)))
        (when (member (override-of override) effective :test #'string=)
          (push standard-id (gethash (override-of override) overriders)))))
    (dolist (of effective (nreverse conflicts))
      (let* ((candidates (reverse (gethash of overriders)))
             (nearest (remove-if (lambda (candidate)
                                   (some (lambda (other)
                                           (and (string/= other candidate)
                                                (member candidate (linearize catalog other)
                                                        :test #'string=)))
                                         candidates))
                                 candidates)))
        (when (rest nearest)
          (push (cons of nearest) conflicts))))))

(defun authoring-rank (catalog behaviour order)
  (list (or (position (behaviour-home behaviour) order :test #'string=) (length order))
        (position behaviour (own-behaviours catalog (behaviour-home behaviour)))))

(defun rank< (left right)
  (loop for a in left
        for b in right
        do (cond ((< a b) (return t))
                 ((> a b) (return nil)))))

(defun check-bindings (catalog id bindings closure)
  (let ((declared (loop for standard-id in closure
                        append (mapcar #'parameter-spec-name
                                       (standard-parameters (find-standard catalog standard-id))))))
    (loop for (name nil) on bindings by #'cddr
          unless (member name declared)
            do (catalog-fail id "binding ~S names no parameter declared in eff(~A) (~{~S~^ ~})"
                             name id declared))))

(defun effective-behaviours (catalog id &key bindings)
  (let* ((id (catalog-id id))
         (closure (linearize catalog id))
         (order (progn
                  (check-bindings catalog id bindings closure)
                  (linearize catalog id
                             :edge-holds-p (lambda (edge) (when-holds-p (edge-when edge) bindings)))))
         (entries (stable-sort (copy-list (admissions catalog id bindings (make-id-table)))
                               #'rank<
                               :key (lambda (entry) (authoring-rank catalog (first entry) order)))))
    (loop for (behaviour provenance context) in entries
          for overrides = (applicable-overrides catalog (behaviour-id behaviour) order)
          collect (flet ((nearest (override-field behaviour-field)
                           (or (some override-field overrides)
                               (funcall behaviour-field behaviour))))
                    (make-resolved :behaviour behaviour
                                   :tests (nearest #'override-tests #'behaviour-tests)
                                   :provenance provenance
                                   :overridden-in (and overrides (override-in (first overrides)))
                                   :context context
                                   :plain-title (nearest #'override-plain-title
                                                         #'behaviour-plain-title)
                                   :explain (nearest #'override-explain #'behaviour-explain)
                                   :you-should-see (nearest #'override-you-should-see
                                                            #'behaviour-you-should-see)
                                   :exemplar (nearest #'override-exemplar
                                                      #'behaviour-exemplar))))))

(defun c0-name-p (x)
  (member x *c0-names*))

(defun name-options-p (options)
  (or (null options)
      (and (= 2 (length options))
           (eq (first options) :name)
           (stringp (second options)))))

(defun variadic-form-valid-p (form element-p named-count)
  (let* ((arguments (rest form))
         (position (position :name arguments))
         (elements (if position (subseq arguments 0 position) arguments)))
    (and elements
         (every element-p elements)
         (or (null position)
             (and (name-options-p (nthcdr position arguments))
                  (or (null named-count) (= named-count (length elements))))))))

(defun sequence-form-problem (form)
  (if (not (and (consp form) (proper-list-p form)))
      (format nil "~S is not a sequence form" form)
      (let ((valid
              (case (first form)
                (:csi (and (<= 3 (length form))
                           (stringp (second form))
                           (characterp (third form))
                           (<= #x40 (char-code (third form)) #x7e)
                           (name-options-p (cdddr form))))
                (:esc (and (<= 2 (length form))
                           (typep (second form) '(or string character))
                           (name-options-p (cddr form))))
                ((:dcs :osc :apc) (and (<= 2 (length form))
                                       (stringp (second form))
                                       (name-options-p (cddr form))))
                (:text (and (= 2 (length form)) (stringp (second form))))
                (:c0 (variadic-form-valid-p form #'c0-name-p 1))
                (:bytes (variadic-form-valid-p form (lambda (x) (typep x '(unsigned-byte 8))) nil))
                (:repeat (and (<= 3 (length form)) (typep (second form) '(integer 0))))
                (:decscl (decscl-form-p form))
                (t (return-from sequence-form-problem
                     (format nil "unknown sequence form ~S" form))))))
        (cond ((not valid) (format nil "malformed ~A form ~S" (first form) form))
              ((eq (first form) :repeat) (some #'sequence-form-problem (cddr form)))))))

(defparameter *step-kinds*
  '(:send :expect-cursor :expect-reply :expect-no-reply :expect-grid :snapshot :show-observation
    :via :expect-mode :expect-status :expect-invalid-status :expect-cursor-report :expect-tab-stops
    :expect-checksum :detect))

(defparameter *assertion-step-kinds*
  '(:expect-cursor :expect-reply :expect-no-reply :expect-grid :expect-mode :expect-status
    :expect-invalid-status :expect-cursor-report :expect-tab-stops :expect-checksum))

(defparameter *step-routes* '(:cpr :grid :checksum :decrqm :decrqss :decrqpsr :reply))

(defparameter *step-mode-states*
  '(:set :reset :permanently-set :permanently-reset :not-recognised))

(defparameter *rendition-names* '(:bold :underline :blink :reverse :protected :invisible))

(defun send-forms (steps)
  (loop for step-form in steps
        when (and (consp step-form) (eq (first step-form) :send))
          append (rest step-form)))

(defun cursor-position-spec-p (spec)
  (or (integerp spec)
      (and (consp spec)
           (proper-list-p spec)
           (member (first spec) '(:rows :cols))
           (typep (rest spec) '(or null (cons integer null))))))

(defun grid-clause-p (clause)
  (and (consp clause)
       (proper-list-p clause)
       (destructuring-bind (kind &rest arguments) clause
         (case kind
           (:row (and (= 2 (length arguments))
                      (cursor-position-spec-p (first arguments))
                      (stringp (second arguments))))
           (:cell (and (or (= 3 (length arguments))
                           (and (= 5 (length arguments))
                                (eq :attrs (fourth arguments))
                                (proper-list-p (fifth arguments))
                                (subsetp (fifth arguments) *rendition-names*)))
                       (cursor-position-spec-p (first arguments))
                       (cursor-position-spec-p (second arguments))
                       (stringp (third arguments))))
           (:cursor (and (= 2 (length arguments))
                         (every #'cursor-position-spec-p arguments)))))))

(defun uses-grid-steps-p (tests)
  (some (lambda (test)
          (some (lambda (step-form) (and (consp step-form) (eq :expect-grid (first step-form))))
                (append (ttest-case-setup test) (ttest-case-steps test))))
        tests))

(defun spacer-cell-clauses (step-form)
  (and (consp step-form)
       (eq :expect-grid (first step-form))
       (proper-list-p step-form)
       (remove-if-not (lambda (clause)
                        (and (grid-clause-p clause)
                             (eq :cell (first clause))
                             (string= "" (fourth clause))))
                      (rest step-form))))

(defun snapshot-name-p (name)
  (and (stringp name)
       (plusp (length name))
       (every (lambda (char) (or (alphanumericp char) (find char "-_"))) name)))

(defun recognized-plist-p (value keys)
  (and (proper-list-p value) (evenp (length value))
       (let ((seen nil))
         (loop for (key) on value by #'cddr
               always (and (member key keys) (not (member key seen)) (push key seen))))))

(defun animation-options-p (value)
  (and (consp value)
       (recognized-plist-p value '(:frames :interval-ms :period-ms :region))
       (typep (getf value :frames) '(integer 2 601))
       (typep (getf value :interval-ms) '(integer 10 1000))
       (typep (getf value :period-ms) '(integer 1 30000))
       (let ((region (getf value :region)))
         (and (proper-list-p region) (= 4 (length region))
              (every (lambda (n) (typep n '(integer 0 16384))) region)
              (plusp (third region)) (plusp (fourth region))))
       (>= (* (1- (getf value :frames)) (getf value :interval-ms))
           (* 2 (getf value :period-ms)))))

(defun snapshot-problem (step-form arguments)
  (cond ((not (recognized-plist-p arguments '(:name :video :animation)))
         (format nil "~S takes unique :name, :video or :animation options" step-form))
        ((and (member :name arguments) (not (snapshot-name-p (getf arguments :name))))
         "snapshot :name must be a non-empty safe name")
        ((and (member :video arguments) (not (typep (getf arguments :video) '(integer 1))))
         "snapshot :video must be positive milliseconds")
        ((and (member :animation arguments) (member :video arguments))
         "snapshot :video and :animation are mutually exclusive")
        ((and (member :animation arguments) (not (animation-options-p (getf arguments :animation))))
         "snapshot :animation needs bounded :frames, :interval-ms, :period-ms and pixel :region; cover two full periods")))

(defun show-observation-problem (step-form arguments)
  (if (not (and (evenp (length arguments))
                (loop for (key) on arguments by #'cddr always (member key '(:at :label)))))
      (format nil "~S takes :at (ROW COL) and :label \"TEXT\"" step-form)
      (destructuring-bind (&key (at nil at-p) (label "")) arguments
        (cond ((not (and at-p
                         (proper-list-p at)
                         (= 2 (length at))
                         (every #'cursor-position-spec-p at)))
               (format nil "~S needs :at (ROW COL), each an integer or (:rows [N]) / (:cols [N])"
                       step-form))
              ((not (stringp label))
               (format nil "~S: :label must be a string" step-form))))))

(defun assertion-step-p (step-form)
  (and (consp step-form)
       (or (member (first step-form) *assertion-step-kinds*)
           (and (eq :via (first step-form))
                (proper-list-p step-form)
                (rest step-form)
                (every (lambda (group)
                         (and (consp group) (proper-list-p group)
                              (some #'assertion-step-p (rest group))))
                       (rest step-form))))))

(defun step-route-spec-p (spec)
  (if (listp spec)
      (and spec (proper-list-p spec) (every (lambda (route) (member route *step-routes*)) spec))
      (member spec *step-routes*)))

(defun step-mode-state-p (state)
  (or (member state *step-mode-states*)
      (and (consp state) (proper-list-p state) (eq :one-of (first state)) (rest state)
           (every (lambda (inner) (member inner *step-mode-states*)) (rest state)))))

(defun keyword-arguments-p (arguments allowed)
  (and (proper-list-p arguments)
       (evenp (length arguments))
       (loop for (key) on arguments by #'cddr always (member key allowed))))

(defun step-rectangle-p (rectangle)
  (and (proper-list-p rectangle) (= 4 (length rectangle))
       (every #'cursor-position-spec-p rectangle)))

(defun status-params-problem (params)
  (cond ((and (consp params) (eq :sgr-set (first params)))
         (unless (and (proper-list-p params)
                      (every (lambda (item)
                               (or (typep item '(integer 0))
                                   (and (consp item) (proper-list-p item)
                                        (member (first item) '(38 48 58))
                                        (case (second item)
                                          (5 (and (= 3 (length item))
                                                  (typep (third item) '(integer 0))))
                                          (2 (and (or (= 5 (length item))
                                                      (and (= 6 (length item))
                                                           (member (third item) '(nil 0))))
                                                  (every (lambda (n) (typep n '(integer 0)))
                                                         (if (= 6 (length item))
                                                             (cdddr item) (cddr item)))))))))
                             (rest params)))
           (format nil ":params (:sgr-set …) takes SGR numbers or colour groups, not ~S" params)))
        (t (handler-case (progn (check-pattern (list :csi :params params)) nil)
             (protocol-error (condition) (ttest-error-message condition))))))

(defun via-problem (step-form groups)
  (cond ((null groups)
         (format nil "~S needs one or more (ROUTE-SPEC STEP…) groups" step-form))
        (t (loop for group in groups
                 thereis (cond ((not (and (consp group) (proper-list-p group) (rest group)))
                                (format nil "~S: a :via group is (ROUTE-SPEC STEP…), not ~S" step-form group))
                               ((not (step-route-spec-p (first group)))
                                (format nil "~S: ~S is not a route or list of routes (~{~(~S~)~^ ~})"
                                        step-form (first group) *step-routes*))
                               (t (loop for inner in (rest group)
                                        thereis (if (and (consp inner)
                                                         (member (first inner) '(:via :snapshot :show-observation :detect)))
                                                    (format nil "~S: a :via group may not nest :via, :snapshot, :show-observation or :detect (found ~(~S~))"
                                                            step-form (first inner))
                                                    (step-problem inner)))))))))

(defun cursor-report-problem (step-form arguments)
  (if (not (and arguments
                (keyword-arguments-p arguments '(:row :col :page :origin :pending-wrap :protected :ss2 :ss3 :attrs :gl :gr
                                                 :g0 :g1 :g2 :g3 :charset-sizes))))
      (format nil "~S takes one or more of :row :col :page :origin :pending-wrap :protected :ss2 :ss3 :attrs :gl :gr :g0 :g1 :g2 :g3 :charset-sizes"
              step-form)
      (destructuring-bind (&key (row 1) (col 1) (page 1) origin pending-wrap attrs (gl 0) (gr 0)
                             g0 g1 g2 g3 charset-sizes protected ss2 ss3)
          arguments
        (declare (ignore origin pending-wrap protected ss2 ss3))
        (cond ((not (and (cursor-position-spec-p row) (cursor-position-spec-p col)))
               (format nil "~S: :row and :col take position specs" step-form))
              ((not (typep page '(integer 1)))
               (format nil "~S: :page must be a positive integer" step-form))
              ((not (and (proper-list-p attrs)
                         (subsetp attrs '(:bold :underline :blink :reverse))))
               (format nil "~S: :attrs is a list of :bold :underline :blink :reverse" step-form))
              ((not (and (typep gl '(integer 0 3)) (typep gr '(integer 0 3))))
               (format nil "~S: :gl and :gr are 0 to 3" step-form))
              ((notevery (lambda (designator) (typep designator '(or null string)))
                         (list g0 g1 g2 g3))
               (format nil "~S: :g0 … :g3 are designator strings such as \"B\" or \"0\"" step-form))
              ((not (or (null charset-sizes)
                        (and (proper-list-p charset-sizes) (= 4 (length charset-sizes))
                             (every (lambda (size) (member size '(94 96))) charset-sizes))))
               (format nil "~S: :charset-sizes is a list of four 94s and 96s" step-form))))))

(defun checksum-problem (step-form arguments)
  (if (not (and arguments
                (step-rectangle-p (first arguments))
                (keyword-arguments-p (rest arguments) '(:equals :differs-from :reply-shape))))
      (format nil "~S needs RECT (TOP LEFT BOTTOM RIGHT) and one of :equals (:rect …), :differs-from (:rect …) or :reply-shape t"
              step-form)
      (let ((options (rest arguments)))
        (cond ((/= 1 (/ (length options) 2))
               (format nil "~S takes exactly one of :equals, :differs-from and :reply-shape" step-form))
              ((getf options :reply-shape)
               (unless (eq t (getf options :reply-shape))
                 (format nil "~S: :reply-shape takes t" step-form)))
              (t (let ((other (or (getf options :equals) (getf options :differs-from))))
                   (unless (and (consp other) (eq :rect (first other)) (step-rectangle-p (rest other)))
                     (format nil "~S: compare with (:rect TOP LEFT BOTTOM RIGHT)" step-form))))))))

(defun tab-stops-problem (step-form arguments)
  (let ((columns (first arguments)))
    (unless (and (= 1 (length arguments))
                 (proper-list-p columns)
                 (or (and (= 2 (length columns)) (eq :every (first columns))
                          (typep (second columns) '(integer 1)))
                     (every #'cursor-position-spec-p columns)))
      (format nil "~S takes one list of columns, or (:every N)" step-form))))

(defun snapshot-step-p (step-form)
  (and (consp step-form) (eq (first step-form) :snapshot)))

(defun case-steps (test)
  (append (ttest-case-setup test) (ttest-case-steps test)))

(defun demo-test-p (test)
  (some #'snapshot-step-p (case-steps test)))

(defun snapshot-names (test)
  (loop for step-form in (case-steps test)
        when (snapshot-step-p step-form)
          collect (getf (rest step-form) :name)))

(defun duplicate-snapshot-problem (test)
  (loop for (name . later) on (snapshot-names test)
        when (member name later :test #'equal)
          return (format nil "two (:snapshot~@[ :name ~S~]) steps would write the same capture file; ~
                              give each snapshot in a test its own :name"
                         name)))

(defun observation-order-problem (test)
  (loop for step-form in (case-steps test)
        for asserted = (assertion-step-p step-form) then (or asserted (assertion-step-p step-form))
        when (and (consp step-form) (eq (first step-form) :show-observation) (not asserted))
          return (format nil "~S comes before any assertion, so there is nothing to show"
                         step-form)))

(defun step-problem (step-form)
  (if (not (and (consp step-form) (proper-list-p step-form)
                (member (first step-form) *step-kinds*)))
      (format nil "~S is not a test step (~{~(~S~)~^, ~})" step-form *step-kinds*)
      (destructuring-bind (kind &rest arguments) step-form
        (ecase kind
          (:send nil)
          (:expect-cursor
           (unless (and (= 2 (length arguments)) (every #'cursor-position-spec-p arguments))
             (format nil "~S needs ROW and COL, each an integer or (:rows [N]) / (:cols [N])"
                     step-form)))
          (:expect-reply
           (if (/= 1 (length arguments))
               (format nil "~S takes exactly one reply pattern" step-form)
               (handler-case (progn (check-pattern (first arguments)) nil)
                 (protocol-error (condition) (ttest-error-message condition)))))
          (:expect-no-reply
           (when arguments
             (format nil "~S takes no arguments" step-form)))
          (:expect-grid
           (unless (and arguments (every #'grid-clause-p arguments))
             (format nil "~S needs one or more (:row R TEXT), (:cell R C TEXT) or (:cursor R C) clauses"
                     step-form)))
          (:snapshot (snapshot-problem step-form arguments))
          (:show-observation (show-observation-problem step-form arguments))
          (:via (via-problem step-form arguments))
          (:expect-mode
           (destructuring-bind (&optional mode state &rest more) arguments
             (unless (and (null more)
                          (consp mode) (proper-list-p mode) (= 2 (length mode))
                          (member (first mode) '(:dec :ansi))
                          (typep (second mode) '(integer 0))
                          (step-mode-state-p state))
               (format nil "~S needs (:dec N) or (:ansi N) and a state (~{~(~S~)~^ ~} or (:one-of …))"
                       step-form *step-mode-states*))))
          (:expect-status
           (let ((selector (first arguments))
                 (options (rest arguments)))
             (cond ((not (and (stringp selector) (plusp (length selector))
                              (keyword-arguments-p options '(:params :final :private :intermediate))))
                    (format nil "~S needs a SELECTOR string and optional :params :final :private :intermediate"
                            step-form))
                   ((not (typep (getf options :final) '(or null character)))
                    (format nil "~S: :final must be a character" step-form))
                   ((not (every (lambda (key) (typep (getf options key) '(or null string)))
                                '(:private :intermediate)))
                    (format nil "~S: :private and :intermediate must be strings" step-form))
                   ((getf options :params)
                    (status-params-problem (getf options :params))))))
          (:expect-invalid-status
           (unless (and (= 1 (length arguments)) (stringp (first arguments)) (plusp (length (first arguments))))
             (format nil "~S takes one SELECTOR string" step-form)))
          (:expect-cursor-report (cursor-report-problem step-form arguments))
          (:expect-tab-stops (tab-stops-problem step-form arguments))
          (:expect-checksum (checksum-problem step-form arguments))
          (:detect
           (when arguments
             (format nil "~S takes no arguments" step-form)))))))

(defun doc-citation-ids (sources)
  (loop for citation in (if (proper-list-p sources) sources (list sources))
        collect (if (and (consp citation) (eq (first citation) :doc) (second citation))
                    (catalog-id (second citation))
                    citation)))

(defun sorted-hash-keys (table)
  (sort (loop for key being the hash-keys of table collect key) #'string<))

(defun all-behaviours (catalog)
  (loop for home in (sorted-hash-keys (catalog-behaviours-by-home catalog))
        append (own-behaviours catalog home)))

(defun all-overrides (catalog)
  (loop for in in (sorted-hash-keys (catalog-overrides catalog))
        append (gethash in (catalog-overrides catalog))))

(defun directory-standard-id (file levels-up)
  (and file
       (catalog-id (car (last (pathname-directory file) levels-up)))))

(defun validate-catalog (catalog)
  (let ((problems '()))
    (labels ((report (severity where control &rest arguments)
               (push (make-problem :severity severity
                                   :message (apply #'format nil control arguments)
                                   :where where)
                     problems))
             (error-at (where control &rest arguments)
               (apply #'report :error where control arguments))
             (known-standard-p (id) (gethash id (catalog-standards catalog)))
             (known-behaviour-p (id) (gethash id (catalog-behaviours catalog)))
             (check-sources (where sources)
               (dolist (citation (doc-citation-ids sources))
                 (cond ((not (stringp citation))
                        (error-at where "malformed source citation ~S" citation))
                       ((not (gethash citation (catalog-sources catalog)))
                        (error-at where "source :doc ~A is not in sources.lisp" citation)))))
             (check-forms (where forms)
               (dolist (form forms)
                 (let ((problem (sequence-form-problem form)))
                   (when problem (error-at where "~A" problem)))))
             (check-tests (where tests)
               (let ((slugs '()))
                 (dolist (test tests)
                   (when (member (ttest-case-slug test) slugs)
                     (error-at where "duplicate test slug ~S" (ttest-case-slug test)))
                   (push (ttest-case-slug test) slugs)
                   (dolist (problem (list (observation-order-problem test)
                                          (duplicate-snapshot-problem test)))
                     (when problem (error-at (ttest-case-id test) "~A" problem)))
                   (dolist (step-form (append (ttest-case-setup test) (ttest-case-steps test)
                                              (ttest-case-restore test)))
                     (let ((problem (step-problem step-form)))
                       (when problem (error-at (ttest-case-id test) "~A" problem)))
                     (dolist (clause (spacer-cell-clauses step-form))
                       (report :warning (ttest-case-id test)
                               "~S matches only the right half of a wide character; an empty cell is \" \""
                               clause)))
                   (check-forms (ttest-case-id test) (send-forms (ttest-case-setup test)))
                   (check-forms (ttest-case-id test) (send-forms (ttest-case-steps test)))
                   (check-forms (ttest-case-id test) (send-forms (ttest-case-restore test))))))
             (check-exemplar (where exemplar)
               (let ((system (exemplar-system exemplar)))
                 (when (and system (not (gethash system (catalog-subjects catalog))))
                   (error-at where ":exemplar :system ~A is not a subject in subjects/" system))))
             (check-presentation (where plain-title explain you-should-see exemplar tests)
               (when (catalog-require-presentation catalog)
                 (loop for (key value) on (list :plain-title plain-title
                                                :explain explain
                                                :you-should-see you-should-see
                                                :exemplar exemplar)
                       by #'cddr
                       unless value
                         do (error-at where "missing ~(~S~): every behaviour that is not a :stub needs ~
                                             :plain-title, :explain, :you-should-see and :exemplar"
                                      key))
                 (let ((demos (remove-if-not #'demo-test-p tests)))
                   (if (null demos)
                       (error-at where "no demo test: no test has a (:snapshot …) step")
                       (dolist (demo demos)
                         (unless (some #'assertion-step-p (case-steps demo))
                           (error-at (ttest-case-id demo)
                                     "the demo test makes no assertion (~{~(~S~)~^, ~})"
                                     *assertion-step-kinds*)))))))
             (check-eff (where id)
               (handler-case (progn (effective-behaviours catalog id) t)
                 (catalog-error (condition)
                   (error-at where "~A" (ttest-error-message condition))
                   nil))))
      (loop for (kind id) in (reverse (catalog-duplicates catalog))
            do (error-at id "duplicate ~(~A~) id ~A" kind id))
      (dolist (id (catalog-standard-order catalog))
        (let ((standard (gethash id (catalog-standards catalog))))
          (unless (member (standard-status standard) *standard-statuses*)
            (error-at id "bad standard :status ~S" (standard-status standard)))
          (dolist (edge (standard-includes standard))
            (unless (known-standard-p (edge-target edge))
              (error-at id "includes unknown standard ~A" (edge-target edge)))
            (dolist (except (edge-except edge))
              (unless (known-behaviour-p except)
                (report :warning id ":except names unknown behaviour ~A" except)))
            (check-forms id (remove nil (list (edge-enter edge) (edge-exit edge)))))
          (check-sources id (standard-sources standard))))
      (when (every (lambda (id)
                     (every #'known-standard-p
                            (mapcar #'edge-target
                                    (standard-includes (gethash id (catalog-standards catalog))))))
                   (catalog-standard-order catalog))
        (dolist (id (catalog-standard-order catalog))
          (when (check-eff id id)
            (loop for (of . standards) in (override-conflicts catalog id)
                  do (error-at id "~A is overridden by ~{~A~^ and ~}, none of which includes the others; ~A must override it to resolve the conflict"
                               of standards id)))))
      (dolist (behaviour (all-behaviours catalog))
        (let* ((id (behaviour-id behaviour))
               (origin (behaviour-origin behaviour))
               (directory-id (directory-standard-id (gethash id (catalog-locations catalog)) 2)))
          (unless (known-standard-p (behaviour-home behaviour))
            (error-at id "home ~A is not a standard" (behaviour-home behaviour)))
          (when (and directory-id (string/= directory-id (behaviour-home behaviour)))
            (error-at id "authored under standards/~A/ but its home is ~A"
                      directory-id (behaviour-home behaviour)))
          (dolist (origin-id (cond ((stringp origin) (list origin))
                                   ((consp origin) (rest origin))))
            (unless (known-standard-p origin-id)
              (error-at id "origin ~A is not a standard" origin-id)))
          (let ((alternative (behaviour-alternative-to behaviour)))
            (when (and alternative (not (known-behaviour-p alternative)))
              (error-at id ":alternative-to unknown behaviour ~A" alternative)))
          (dolist (assumed (behaviour-assumes behaviour))
            (unless (known-behaviour-p assumed)
              (error-at id ":assumes unknown behaviour ~A" assumed)))
          (unless (member (behaviour-status behaviour) *behaviour-statuses*)
            (error-at id "bad behaviour :status ~S" (behaviour-status behaviour)))
          (unless (behaviour-tests behaviour)
            (report :warning id "behaviour has no tests"))
          (check-forms id (behaviour-sequences behaviour))
          (check-tests id (behaviour-tests behaviour))
          (check-exemplar id (behaviour-exemplar behaviour))
          (unless (eq :stub (behaviour-status behaviour))
            (check-presentation id (behaviour-plain-title behaviour) (behaviour-explain behaviour)
                                (behaviour-you-should-see behaviour) (behaviour-exemplar behaviour)
                                (behaviour-tests behaviour)))
          (when (and (uses-grid-steps-p (behaviour-tests behaviour))
                     (not (member :grid (behaviour-observability behaviour))))
            (error-at id "tests use :expect-grid but :observability ~S does not list :grid"
                      (behaviour-observability behaviour)))
          (check-sources id (behaviour-sources behaviour))))
      (dolist (override (all-overrides catalog))
        (let* ((in (override-in override))
               (of (override-of override))
               (where (format nil "override of ~A in ~A" of in))
               (directory-id (directory-standard-id
                              (gethash (format nil "override:~A:~A" in of)
                                       (catalog-locations catalog))
                              1)))
          (when (and directory-id (string/= directory-id in))
            (error-at where "authored under standards/~A/ but :in is ~A" directory-id in))
          (cond ((not (known-standard-p in))
                 (error-at where ":in names unknown standard ~A" in))
                ((not (known-behaviour-p of))
                 (error-at where ":of names unknown behaviour ~A" of))
                (t (let ((effective (ignore-errors (effective-behaviours catalog in))))
                     (unless (find of effective
                                   :key (lambda (entry) (behaviour-id (resolved-behaviour entry)))
                                   :test #'string=)
                       (error-at where "~A is not in eff(~A)" of in)))))
          (check-tests where (override-tests override))
          (check-sources where (override-sources override))
          (check-exemplar where (override-exemplar override))
          (when (override-tests override)
            (check-presentation where (override-plain-title override) (override-explain override)
                                (override-you-should-see override) (override-exemplar override)
                                (override-tests override)))))
      (loop for id being the hash-keys of (catalog-subjects catalog)
              using (hash-value subject)
            do (dolist (claim (subject-declared-claims subject))
                 (unless (known-standard-p claim)
                   (error-at id "declared claim ~A is not a standard" claim)))
               (when (and (catalog-require-presentation catalog)
                          (not (and (subject-plain-title subject) (subject-explain subject))))
                 (error-at id "missing :plain-title or :explain: every subject needs both, so pages can say what it is"))))
    (append (nreverse problems) (graph-problems catalog) (registry-problems catalog)
            (verification-problems catalog))))

(defun check-catalog (catalog)
  (let* ((problems (validate-catalog catalog))
         (errors (remove :warning problems :key #'problem-severity)))
    (when errors
      (error 'catalog-error
             :problems errors
             :message (format nil "catalog has ~D error~:P:~{~%  ~A~}"
                              (length errors)
                              (mapcar (lambda (problem)
                                        (format nil "~@[~A: ~]~A"
                                                (problem-where problem)
                                                (problem-message problem)))
                                      errors))))
    (values catalog problems)))
