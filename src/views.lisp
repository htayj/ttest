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

(defun projected-score-row (score set projection)
  (let ((rows (getf score set)))
    (ecase projection
      ((:direct :closure) (first rows))
      (:own (let ((label (format nil "~A (own)" (getf score :standard))))
              (or (find label rows :test #'equal :key (lambda (row) (getf row :label)))
                  (error "Missing ~A row in ~A score set" label set)))))))

(defun target-accounting (catalog subject standard-id projection statuses results)
  "Account for a bound target using current score :behaviours, one entry per ID."
  (let* ((id (catalog-id standard-id))
         (bindings (subject-claim-bindings subject id))
         (by-id (make-id-table))
         (selected 0) (measured nil))
    (dolist (entry results)
      (setf (gethash (getf entry :id) by-id) entry))
    (dolist (resolved (effective-behaviours catalog id :bindings bindings))
      (let* ((behaviour (resolved-behaviour resolved))
             (override (resolved-overridden-in resolved)))
        (when (and (ecase projection
                     ((:direct :closure) t)
                     (:own (equal id (or override (behaviour-home behaviour)))))
                   (member (effective-status catalog behaviour override) statuses))
          (incf selected)
          (let ((entry (gethash (behaviour-id behaviour) by-id)))
            (when entry
              (remhash (behaviour-id behaviour) by-id)
              (push (list (if (or (getf entry :partial-family)
                                  (every #'uncounted-scaled-result-p (getf entry :results)))
                              :unobservable (getf entry :outcome))
                          (behaviour-required behaviour)) measured))))))
    (let* ((row (score-row id measured))
           (n (getf row :n)) (na (getf row :not-applicable)) (definite (getf row :determinable))
           (outside (loop for entry being the hash-values of by-id
                          count (and (member (getf entry :status) statuses)
                                     (or (not (eq projection :own)) (equal id (getf entry :row)))
                                     (not (getf entry :partial-family))
                                     (notevery #'uncounted-scaled-result-p (getf entry :results))))))
      (list :selected selected :not-applicable na :never-run (- selected n)
            :indeterminate (- n na definite) :definite definite :pass (getf row :pass)
            :outside-target outside))))

(defun target-measured-share (accounting)
  (ratio-or-nil (getf accounting :definite)
                (- (getf accounting :selected) (getf accounting :not-applicable))))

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
