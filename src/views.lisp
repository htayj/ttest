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
