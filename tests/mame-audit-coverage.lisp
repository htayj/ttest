(in-package #:ttest/tests)

(parachute:define-test mame-audit-coverage
  (flet ((check-case (expected target &rest records)
           (parachute:is equal expected
                         (multiple-value-list
                          (t::synthetic-mame-audit-coverage
                           target (mapcar (lambda (record)
                                            (apply #'t::make-synthetic-mame-set-audit record))
                                          records))))))
    (check-case '(:covered ((:vt52 . :good))) :vt52
                '(:vt52 :good))
    (check-case '(:covered ((:vt240 . :best-available-known-undumped)
                            (:lk201 . :good) (:upd7220 . :good))) :vt240
                '(:upd7220 :good) '(:vt240 :best-available :vt240-known-undumped)
                '(:lk201 :good))
    (check-case '(:covered ((:vt240 . :good) (:lk201 . :good) (:upd7220 . :good))) :vt240
                '(:vt240 :good) '(:lk201 :good) '(:upd7220 :good))
    (check-case '(:hold :missing-set :vt52) :vt52)
    (check-case '(:hold :missing-set :vt240) :vt240
                '(:lk201 :good) '(:upd7220 :good))
    (check-case '(:hold :missing-set :lk201) :vt240
                '(:vt240 :good) '(:upd7220 :good))
    (check-case '(:hold :missing-set :upd7220) :vt240
                '(:vt240 :good) '(:lk201 :good))
    (check-case '(:hold :duplicate-set :vt52) :vt52
                '(:vt52 :good) '(:vt52 :good))
    (check-case '(:hold :duplicate-set :lk201) :vt240
                '(:vt240 :good) '(:lk201 :good) '(:upd7220 :good) '(:lk201 :good))
    (check-case '(:hold :wrong-set :vt52) :vt240
                '(:vt240 :good) '(:lk201 :good) '(:upd7220 :good) '(:vt52 :good))
    (check-case '(:hold :wrong-set :unknown) :vt52
                '(:unknown :good))
    (check-case '(:hold :failed-audit :lk201) :vt240
                '(:vt240 :good) '(:lk201 :failed) '(:upd7220 :good))
    (check-case '(:hold :unknown-verdict :vt52) :vt52
                '(:vt52 :unknown))
    (check-case '(:hold :unaccepted-best-available :vt240) :vt240
                '(:vt240 :best-available) '(:lk201 :good) '(:upd7220 :good))
    (check-case '(:hold :unaccepted-best-available :vt240) :vt240
                '(:vt240 :best-available :unknown) '(:lk201 :good) '(:upd7220 :good))
    (check-case '(:hold :unaccepted-best-available :lk201) :vt240
                '(:vt240 :good) '(:lk201 :best-available :vt240-known-undumped) '(:upd7220 :good))
    (check-case '(:hold :unaccepted-best-available :vt52) :vt52
                '(:vt52 :best-available :vt240-known-undumped))
    (check-case '(:hold :unexpected-limitation :vt240) :vt240
                '(:vt240 :good :vt240-known-undumped) '(:lk201 :good) '(:upd7220 :good)))
  (parachute:fail (t::synthetic-mame-audit-coverage :unknown nil) type-error)
  (parachute:fail (t::synthetic-mame-audit-coverage :vt52 '((:vt52 :good))) type-error))
