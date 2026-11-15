(in-package #:ttest/tests)

(define-test ghostty-vt)

(defun ghostty-text (octets)
  (map 'string #'code-char octets))

(defmacro with-ghostty-transport ((var &rest initargs) &body body)
  `(t::with-transport (,var (make-instance 't::ghostty-vt-transport ,@initargs))
     ,@body))

(defun ghostty-feed (transport &rest forms)
  (t::transport-write transport (t::encode-forms forms)))

(define-test ghostty-vt-replies
  :parent ghostty-vt
  (with-ghostty-transport (transport)
    (is = 0 (length (t::transport-read transport 0)))
    (ghostty-feed transport '(:csi "3;7" #\H) '(:csi "6" #\n))
    (is string= (format nil "~C[3;7R" #\Esc) (ghostty-text (t::transport-read transport 0)))
    (is = 0 (length (t::transport-read transport 0)))
    (ghostty-feed transport '(:csi "" #\c) '(:csi "6" #\n))
    (is string= (format nil "~C[?62;22c~:*~C[3;7R" #\Esc)
        (ghostty-text (t::transport-read transport 0)))))

(define-test ghostty-vt-grid
  :parent ghostty-vt
  (with-ghostty-transport (transport :rows 5 :cols 10)
    (ghostty-feed transport '(:text "hello") '(:csi "3;10" #\H) '(:text "x"))
    (let ((grid (t::transport-grid transport)))
      (is = 5 (length (t::grid-rows grid)))
      (is = 10 (length (svref (t::grid-rows grid) 0)))
      (is string= "hello" (t::grid-row-text grid 1))
      (is string= "x" (t::grid-cell grid 3 10))
      (is string= " " (t::grid-cell grid 2 1))
      (is equal '(3 10) (t::grid-cursor grid))
      (is eq nil (t::grid-cell grid 6 1)))
    (ghostty-feed transport '(:text "yé"))
    (let ((grid (t::transport-grid transport)))
      (is string= "yé" (t::grid-row-text grid 4))
      (is equal '(4 3) (t::grid-cursor grid)))))

(define-test ghostty-vt-wide-characters
  :parent ghostty-vt
  (with-ghostty-transport (transport :rows 3 :cols 4)
    (ghostty-feed transport '(:text "漢x"))
    (let ((grid (t::transport-grid transport)))
      (is equalp #("漢" "" "x" " ") (svref (t::grid-rows grid) 0))
      (is string= "漢x" (t::grid-row-text grid 1)))
    (let ((session (make-instance 't::session :transport transport)))
      (is eq :pass (t::perform-steps session '((:expect-grid (:row 1 "漢x")
                                                              (:cell 1 1 "漢")
                                                              (:cell 1 2 "")
                                                              (:cell 1 4 " ")))
                                     '(3 4) t)))))

(define-test ghostty-vt-lifecycle
  :parent ghostty-vt
  (let ((transport (make-instance 't::ghostty-vt-transport)))
    (fail (t::transport-write transport (t::encode-form '(:text "x"))) 't::transport-error)
    (t::transport-open transport)
    (fail (t::transport-open transport) 't::transport-error)
    (t::transport-close transport)
    (t::transport-close transport)
    (fail (t::transport-grid transport) 't::transport-error)))

(define-test ghostty-vt-run-matches-known
  :parent ghostty-vt
  (let* ((catalog (t::load-catalog))
         (known (t::read-known (merge-pathnames "results/ghostty-vt/known.lisp" (t::system-root))))
         (run (with-ghostty-transport (transport)
                (t::run-standard catalog "ghostty-vt" "dec-vt102"
                                 (make-instance 't::session :transport transport)
                                 :include-draft t :run-id "test-run"
                                 :nixpkgs "test-nixpkgs" :catalog-rev "test-rev"))))
    (is equal '() (t::compare-known run known))
    (is equal '(24 80) (getf (t::run-probe run) :geometry))
    (true (some (lambda (result) (= 2 (t::result-tier result))) (t::run-results run)))))
