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

(define-test ghostty-vt-grid-attributes
  :parent ghostty-vt
  (with-ghostty-transport (transport :rows 3 :cols 8)
    (ghostty-feed transport '(:csi "1;4;5;7;8" #\m) '(:csi "1\"" #\q) '(:text "A")
                  '(:csi "0" #\m) '(:csi "0\"" #\q) '(:text "B"))
    (let* ((session (make-instance 't::session :transport transport))
           (env (t::make-step-env :geometry '(3 8) :routes (t::session-routes session))))
      (true (member :grid-attributes (t::env-routes env)))
      (is eq :fail (t::expect-grid session '((:cell 1 2 "B" :attrs (:bold))) env))
      (setf (t::env-forced-routes env) '(:grid-attributes))
      (is eq :pass (t::expect-grid session
                                   '((:cell 1 1 "A" :attrs (:bold :underline :blink :reverse :protected :invisible))
                                     (:cell 1 2 "B" :attrs ())) env))
      (is eq :fail (t::expect-grid session '((:cell 1 1 "A" :attrs ())) env))
      (is eq :unobservable (t::expect-grid session '((:cell 4 1 " " :attrs ())) env)))))

(define-test ghostty-vt-plain-checksum-cells
  :parent ghostty-vt
  (with-ghostty-transport (transport)
    (let* ((session (make-instance 't::session :transport transport))
           (env (t::make-step-env :geometry '(24 80) :routes (t::session-routes session))))
      (flet ((read-cell (clause)
               (t::perform-via session (list (list :checksum (list :expect-grid clause))) env)))
        (ghostty-feed transport '(:csi "3;1" #\H) '(:csi "1;4;5;7" #\m) '(:text "R"))
        (multiple-value-bind (outcome observed expected note tier) (read-cell '(:cell 3 1 "R"))
          (is eq :fail outcome)
          (is equal '(:grid (:cell 3 1 "R" :attrs (:bold :underline :blink :reverse))) observed)
          (is equal '(:grid (:cell 3 1 "R" :attrs ())) expected)
          (true (search "libghostty-vt" note))
          (is = 2 tier))
        (ghostty-feed transport '(:csi "3;1" #\H) '(:csi "0" #\m) '(:text "R"))
        (is eq :pass (read-cell '(:cell 3 1 "R")))
        (is eq :fail (read-cell '(:cell 3 1 "A")))
        (ghostty-feed transport '(:csi "1\"" #\q) '(:text "R"))
        (is eq :fail (read-cell '(:cell 3 2 "R")))
        (dolist (clause '((:cell 3 1 "R" :attrs (:reverse)) (:row 3 "RR") (:cell 3 2 "λ")))
          (is eq :unobservable (read-cell clause)))
        (is eq :unobservable (t::perform-via session '((:checksum (:expect-checksum 1 1 1 1))) env))))))

(define-test ghostty-vt-independent-attributes
  :parent ghostty-vt
  (with-ghostty-transport (transport :rows 2 :cols 8)
    (dolist (sgr '("1" "4" "5" "7" "8"))
      (ghostty-feed transport (list :csi sgr #\m) '(:text "X") '(:csi "0" #\m)))
    (ghostty-feed transport '(:csi "1\"" #\q) '(:text "X") '(:csi "0\"" #\q) '(:text "X"))
    (is equalp #((:bold) (:underline) (:blink) (:reverse) (:invisible) (:protected) nil nil)
        (svref (t::grid-attributes (t::transport-grid transport)) 0))))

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
         (subject (t::find-subject catalog "ghostty-vt")))
    (dolist (standard (t::subject-declared-claims subject))
      (let* ((known-path (format nil "results/ghostty-vt/known-~A.lisp" standard))
             (known (t::read-known (merge-pathnames known-path (t::system-root))))
             (run (with-ghostty-transport (transport)
                    (t::run-standard catalog "ghostty-vt" standard
                                     (make-instance 't::session :transport transport)
                                     :include-draft t :run-id "test-run"
                                     :nixpkgs "test-nixpkgs" :catalog-rev "test-rev"))))
        (is equal '() (t::compare-known run known))
        (is equal '(24 80) (getf (t::run-probe run) :geometry))
        (true (some (lambda (result) (= 2 (t::result-tier result))) (t::run-results run)))))))

(defun ghostty-snapshot (directory steps &key (rows 4) (cols 8))
  (with-ghostty-transport (transport :rows rows :cols cols)
    (let ((session (make-instance 't::session
                                  :transport transport
                                  :capture (t::make-capture :run-file (capture-run-file directory)))))
      (t::run-case session (runner-case "s/g/b#demo" steps) (list :geometry (list rows cols))))))

(define-test ghostty-vt-snapshot-writes-text-and-svg
  :parent ghostty-vt
  (with-capture-directory (directory)
    (let ((result (ghostty-snapshot directory '((:send (:csi "2" #\J) (:csi "" #\H) (:text "a<b&\"c"))
                                                (:send (:csi "3;2" #\H) (:text "漢x"))
                                                (:expect-cursor 3 5)
                                                (:snapshot)))))
      (is eq :pass (t::result-outcome result))
      (is eq nil (t::result-note result))
      (is equal '((:kind :txt :path "run-x.lisp.evidence/s/g/b--demo.txt")
                  (:kind :svg :path "run-x.lisp.evidence/s/g/b--demo.svg"))
          (t::result-evidence result))
      (is string= (format nil "4 rows x 8 columns; cursor at row 3, column 5~%~
                               +--------+~%|a<b&\"c  |~%|        |~%| 漢x    |~%|        |~%+--------+~%")
          (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo.txt"))
      (let ((svg (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo.svg"))
            (first-svg nil))
        (true (search "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"96\" height=\"96\" viewBox=\"0 0 96 96\"" svg))
        (true (search "<rect width=\"96\" height=\"96\" fill=\"#1d1f21\"/>" svg))
        (true (search "<rect x=\"48\" y=\"48\" width=\"10\" height=\"20\" fill=\"#e0e0e0\"/>" svg))
        (true (search "<text x=\"18\" y=\"23\" fill=\"#e0e0e0\" xml:space=\"preserve\">&lt;</text>" svg))
        (true (search ">&amp;</text>" svg))
        (true (search ">&quot;</text>" svg))
        (true (search "<text x=\"18\" y=\"63\" fill=\"#e0e0e0\" xml:space=\"preserve\">漢</text>" svg))
        (true (search "<text x=\"38\" y=\"63\" fill=\"#e0e0e0\" xml:space=\"preserve\">x</text>" svg))
        (is = 8 (occurrences "<text " svg))
        (setf first-svg svg)
        (ghostty-snapshot directory '((:send (:csi "2" #\J) (:csi "" #\H) (:text "a<b&\"c"))
                                      (:send (:csi "3;2" #\H) (:text "漢x"))
                                      (:snapshot)))
        (is string= first-svg (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo.svg"))))))

(define-test ghostty-vt-snapshot-marks-the-cursor-cell
  :parent ghostty-vt
  (with-capture-directory (directory)
    (ghostty-snapshot directory '((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "ab") (:csi "1;2" #\H))
                                  (:snapshot :name "cursor")))
    (let ((svg (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo-cursor.svg")))
      (true (search "<rect x=\"18\" y=\"8\" width=\"10\" height=\"20\" fill=\"#e0e0e0\"/>" svg))
      (true (search "<text x=\"18\" y=\"23\" fill=\"#1d1f21\" xml:space=\"preserve\">b</text>" svg))
      (true (search "<text x=\"8\" y=\"23\" fill=\"#e0e0e0\" xml:space=\"preserve\">a</text>" svg)))))
