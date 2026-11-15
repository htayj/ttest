(in-package #:ttest/tests)

(defun seq-octets (&rest items)
  (let ((octets '()))
    (dolist (item items)
      (etypecase item
        (integer (push item octets))
        (character (push (char-code item) octets))
        (string (loop for character across item do (push (char-code character) octets)))))
    (coerce (nreverse octets) '(simple-array (unsigned-byte 8) (*)))))

(defconstant +test-esc+ 27)

(define-test sequences)

(define-test encode-returns-octet-vector
  :parent sequences
  (of-type (simple-array (unsigned-byte 8) (*)) (t::encode-form '(:text "a")))
  (of-type (simple-array (unsigned-byte 8) (*)) (t::encode-forms '()))
  (is equalp (seq-octets) (t::encode-forms '())))

(define-test encode-csi
  :parent sequences
  (is equalp (seq-octets +test-esc+ "[5;10H") (t::encode-form '(:csi "5;10" #\H)))
  (is equalp (seq-octets +test-esc+ "[?2l") (t::encode-form '(:csi "?2" #\l)))
  (is equalp (seq-octets +test-esc+ "[!p") (t::encode-form '(:csi "!" #\p)))
  (is equalp (seq-octets +test-esc+ "[c") (t::encode-form '(:csi "" #\c)))
  (is equalp (seq-octets +test-esc+ "[Pl;PcH") (t::encode-form '(:csi "Pl;Pc" #\H :name "CUP")))
  (is equalp (seq-octets +test-esc+ "[38:2::1:2:3m") (t::encode-form '(:csi "38:2::1:2:3" #\m))))

(define-test encode-csi-rejects-bad-shapes
  :parent sequences
  (fail (t::encode-form '(:csi "1")) t::protocol-error)
  (fail (t::encode-form '(:csi 1 #\H)) t::protocol-error)
  (fail (t::encode-form '(:csi "1" "H")) t::protocol-error)
  (fail (t::encode-form '(:csi "1" #\1)) t::protocol-error)
  (fail (t::encode-form '(:csi "1" #\H :title "x")) t::protocol-error)
  (fail (t::encode-form '(:csi "1" #\H :name)) t::protocol-error)
  (fail (t::encode-form '(:csi "1" #\H :name nil)) t::protocol-error))

(define-test encode-esc
  :parent sequences
  (is equalp (seq-octets +test-esc+ "7") (t::encode-form '(:esc #\7)))
  (is equalp (seq-octets +test-esc+ "(B") (t::encode-form '(:esc "(B")))
  (is equalp (seq-octets +test-esc+ "<") (t::encode-form '(:esc #\< :name "DECANM")))
  (fail (t::encode-form '(:esc 7)) t::protocol-error)
  (fail (t::encode-form '(:esc)) t::protocol-error))

(define-test encode-control-strings
  :parent sequences
  (is equalp (seq-octets +test-esc+ "P$qm" +test-esc+ "\\") (t::encode-form '(:dcs "$qm")))
  (is equalp (seq-octets +test-esc+ "]11;?" +test-esc+ "\\") (t::encode-form '(:osc "11;?")))
  (is equalp (seq-octets +test-esc+ "_Gi=1" +test-esc+ "\\") (t::encode-form '(:apc "Gi=1")))
  (is equalp (seq-octets +test-esc+ "]2;" #xc3 #xa9 +test-esc+ "\\") (t::encode-form '(:osc "2;é")))
  (fail (t::encode-form '(:dcs #\q)) t::protocol-error)
  (fail (t::encode-form '(:osc "a" "b")) t::protocol-error))

(define-test encode-text
  :parent sequences
  (is equalp (seq-octets "AB") (t::encode-form '(:text "AB")))
  (is equalp (seq-octets #xe2 #x82 #xac) (t::encode-form '(:text "€")))
  (is equalp (seq-octets #xf0 #x9f #x98 #x80) (t::encode-form (list :text (string (code-char #x1f600)))))
  (is equalp (seq-octets) (t::encode-form '(:text "")))
  (fail (t::encode-form '(:text #\a)) t::protocol-error)
  (fail (t::encode-form '(:text "a" "b")) t::protocol-error))

(define-test encode-c0
  :parent sequences
  (is equalp (seq-octets 0 7 8 9 10 11 12 13 14 15 24 26 27 127)
      (t::encode-form '(:c0 :nul :bel :bs :ht :lf :vt :ff :cr :so :si :can :sub :esc :del)))
  (is equalp (seq-octets) (t::encode-form '(:c0)))
  (fail (t::encode-form '(:c0 :bell)) t::protocol-error)
  (fail (t::encode-form '(:c0 7)) t::protocol-error))

(define-test encode-bytes
  :parent sequences
  (is equalp (seq-octets 0 155 255) (t::encode-form '(:bytes 0 155 255)))
  (fail (t::encode-form '(:bytes 256)) t::protocol-error)
  (fail (t::encode-form '(:bytes -1)) t::protocol-error)
  (fail (t::encode-form '(:bytes "a")) t::protocol-error))

(define-test encode-repeat
  :parent sequences
  (is equalp (seq-octets "xyxyxy") (t::encode-form '(:repeat 3 (:text "x") (:text "y"))))
  (is equalp (seq-octets) (t::encode-form '(:repeat 0 (:text "x"))))
  (is equalp (seq-octets "a" 13 "a" 13) (t::encode-form '(:repeat 2 (:repeat 1 (:text "a") (:c0 :cr)))))
  (fail (t::encode-form '(:repeat -1 (:text "x"))) t::protocol-error)
  (fail (t::encode-form '(:repeat "2" (:text "x"))) t::protocol-error)
  (fail (t::encode-form '(:repeat 2 (:bogus))) t::protocol-error))

(define-test encode-forms-concatenates
  :parent sequences
  (is equalp (seq-octets +test-esc+ "[1;1H" "ok" 13 10 +test-esc+ "[6n")
      (t::encode-forms '((:csi "1;1" #\H) (:text "ok") (:c0 :cr :lf) (:csi "6" #\n))))
  (fail (t::encode-forms '(:text "a")) t::protocol-error)
  (fail (t::encode-forms '((:text "a") . (:text "b"))) t::protocol-error))

(define-test encode-rejects-unknown-forms
  :parent sequences
  (fail (t::encode-form '(:bogus "x")) t::protocol-error)
  (fail (t::encode-form :csi) t::protocol-error)
  (fail (t::encode-form '()) t::protocol-error)
  (fail (t::encode-form '("csi" "1" #\H)) t::protocol-error)
  (fail (t::encode-form '(:text . "a")) t::protocol-error))

(define-test sequence-names
  :parent sequences
  (is equal '("CUP") (t::sequence-names '((:csi "Pl;Pc" #\H :name "CUP"))))
  (is equal '("CUP" "DECSTBM" "DECSC")
      (t::sequence-names '((:csi "Pl;Pc" #\H :name "cup")
                           (:text "x")
                           (:repeat 2 (:csi "Pt;Pb" #\r :name "DECSTBM"))
                           (:esc #\7 :name decsc)
                           (:csi "1" #\H :name "CUP"))))
  (is equal '() (t::sequence-names '((:csi "6" #\n) (:c0 :bel) (:bytes 1))))
  (fail (t::sequence-names '((:bogus))) t::protocol-error)
  (fail (t::sequence-names '((:csi "1" #\H :name))) t::protocol-error))

(define-test named-c0-and-bytes
  :parent sequences
  (is equalp (seq-octets 8) (t::encode-form '(:c0 :bs :name "BS")))
  (is equalp (seq-octets 155 54 110) (t::encode-form '(:bytes 155 54 110 :name "DSR")))
  (is equal '("BS" "DSR")
      (t::sequence-names '((:c0 :bs :name bs) (:repeat 2 (:bytes 155 54 110 :name "dsr")))))
  (dolist (form '((:c0 :bs :cr :name "BS") (:c0 :name "BS") (:c0 :bs :name)
                  (:c0 :bs :name nil) (:bytes :name "BS") (:bytes 8 :name "BS" 9)
                  (:bytes 8 :name nil)))
    (fail (t::encode-form form) 't::protocol-error)
    (fail (t::sequence-names (list form)) 't::protocol-error)))

(define-test named-controls-reach-the-registry
  :parent sequences
  (let ((catalog (registry-of (list (fn "BS" :ecma-48))
                             (standard-form :ecma-48)
                             '(behaviour :id "ecma-48/c0/backspace" :origin :ecma-48 :status :draft
                               :sequences ((:c0 :bs :name "BS")))
                             '(behaviour :id "ecma-48/c0/raw-backspace" :origin :ecma-48 :status :draft
                               :sequences ((:bytes 8 :name "BS"))))))
    (is = 2 (length (t::behaviours-naming catalog "BS")))
    (let ((text (with-output-to-string (out) (t::print-function-behaviours catalog "BS" out))))
      (true (search "ecma-48/c0/backspace" text))
      (true (search "ecma-48/c0/raw-backspace" text)))))
