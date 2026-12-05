(in-package #:ttest)

(defstruct (synthetic-mame-set-audit
            (:constructor make-synthetic-mame-set-audit (set verdict &optional limitation)))
  (set :unknown :type keyword :read-only t)
  (verdict :unknown :type (member :good :best-available :failed :unknown) :read-only t)
  (limitation nil :type (member nil :vt240-known-undumped :unknown) :read-only t))

(defun synthetic-mame-audit-coverage (target records)
  "Check classified synthetic records only. Return :COVERED and a set/disposition
alist, or :HOLD, a reason, and the affected set. The VT240 known-undumped
classification denotes the six documented no-good-dump-known entries only.
Coverage is not firmware admission and says nothing about BIOS membership."
  (let ((required (ecase target
                    (:vt52 '(:vt52))
                    (:vt240 '(:vt240 :lk201 :upd7220))))
        (observed nil))
    (dolist (record records)
      (check-type record synthetic-mame-set-audit)
      (let* ((set (synthetic-mame-set-audit-set record))
             (verdict (synthetic-mame-set-audit-verdict record))
             (limitation (synthetic-mame-set-audit-limitation record)))
        (flet ((hold (reason)
                 (return-from synthetic-mame-audit-coverage (values :hold reason set))))
          (unless (member set required) (hold :wrong-set))
          (when (assoc set observed) (hold :duplicate-set))
          (push (cons set
                      (ecase verdict
                        (:failed (hold :failed-audit))
                        (:unknown (hold :unknown-verdict))
                        (:good
                         (when limitation (hold :unexpected-limitation))
                         :good)
                        (:best-available
                         (unless (and (eq target :vt240) (eq set :vt240)
                                      (eq limitation :vt240-known-undumped))
                           (hold :unaccepted-best-available))
                         :best-available-known-undumped)))
                observed))))
    (values :covered
            (loop for set in required
                  collect (or (assoc set observed)
                              (return-from synthetic-mame-audit-coverage
                                (values :hold :missing-set set)))))))
