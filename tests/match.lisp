(in-package #:ttest/tests)

(defun parsed-reply (&rest items)
  (first (parse-chunks (apply #'seq-octets items))))

(defun match-result (pattern control)
  (multiple-value-list (t::match-reply pattern control)))

(define-test match)

(define-test match-kind
  :parent match
  (let ((da1 (parsed-reply +test-esc+ "[?6c")))
    (is equal '(t ()) (match-result '(:csi :private "?" :final #\c) da1))
    (is equal '(nil ()) (match-result '(:dcs :private "?" :final #\c) da1))
    (is equal '(t ()) (match-result '(:c0 :payload :bel) (parsed-reply 7)))
    (is equal '(nil ()) (match-result '(:c0 :payload :bel) (parsed-reply 13)))
    (is equal '(t ()) (match-result '(:esc :final #\7) (parsed-reply +test-esc+ "7")))
    (is equal '(t ()) (match-result '(:text :payload "ok") (parsed-reply "ok")))))

(define-test match-private
  :parent match
  (is equal '(nil ()) (match-result '(:csi :final #\c) (parsed-reply +test-esc+ "[?6c")))
  (is equal '(nil ()) (match-result '(:csi :private ">" :final #\c) (parsed-reply +test-esc+ "[?6c")))
  (is equal '(t ()) (match-result '(:csi :final #\R) (parsed-reply +test-esc+ "[24;80R")))
  (is equal '(nil ()) (match-result '(:csi :private "?" :final #\R) (parsed-reply +test-esc+ "[24;80R"))))

(define-test match-intermediate-and-final
  :parent match
  (let ((decrpm (parsed-reply +test-esc+ "[?6;2$y")))
    (is equal '(t ()) (match-result '(:csi :private "?" :intermediate "$" :final #\y) decrpm))
    (is equal '(nil ()) (match-result '(:csi :private "?" :final #\y) decrpm))
    (is equal '(nil ()) (match-result '(:csi :private "?" :intermediate "$" :final #\p) decrpm))
    (is equal '(t ()) (match-result '(:csi :private "?" :intermediate "$") decrpm))))

(define-test match-params-literals
  :parent match
  (let ((cpr (parsed-reply +test-esc+ "[24;80R"))
        (cup-default (parsed-reply +test-esc+ "[;5H")))
    (is equal '(t ()) (match-result '(:csi :params (24 80) :final #\R) cpr))
    (is equal '(nil ()) (match-result '(:csi :params (24 79) :final #\R) cpr))
    (is equal '(nil ()) (match-result '(:csi :params (24) :final #\R) cpr))
    (is equal '(nil ()) (match-result '(:csi :params (24 80 1) :final #\R) cpr))
    (is equal '(t ()) (match-result '(:csi :params (nil 5)) cup-default))
    (is equal '(nil ()) (match-result '(:csi :params (0 5)) cup-default))
    (is equal '(t ()) (match-result '(:csi :params () :final #\c) (parsed-reply +test-esc+ "[c")))
    (is equal '(nil ()) (match-result '(:csi :params () :final #\c) (parsed-reply +test-esc+ "[0c")))))

(define-test match-params-omitted-matches-any
  :parent match
  (is equal '(t ()) (match-result '(:csi :final #\R) (parsed-reply +test-esc+ "[1;2;3R")))
  (is equal '(t ()) (match-result '(:csi :final #\R) (parsed-reply +test-esc+ "[R"))))

(define-test match-params-int
  :parent match
  (is equal '(t (24 80)) (match-result '(:csi :params (:int :int) :final #\R) (parsed-reply +test-esc+ "[24;80R")))
  (is equal '(nil ()) (match-result '(:csi :params (:int :int) :final #\R) (parsed-reply +test-esc+ "[;80R")))
  (is equal '(nil ()) (match-result '(:csi :params (:int) :final #\m) (parsed-reply +test-esc+ "[4:3m"))))

(define-test match-params-any
  :parent match
  (is equal '(t (nil 80)) (match-result '(:csi :params (:any :int)) (parsed-reply +test-esc+ "[;80R")))
  (is equal '(t ((4 3))) (match-result '(:csi :params (:any)) (parsed-reply +test-esc+ "[4:3m")))
  (is equal '(nil ()) (match-result '(:csi :params (:any)) (parsed-reply +test-esc+ "[m"))))

(define-test match-params-rest
  :parent match
  (let ((da1 (parsed-reply +test-esc+ "[?1;2;4c")))
    (is equal '(t (1 (2 4))) (match-result '(:csi :private "?" :params (:int :*) :final #\c) da1))
    (is equal '(t ((1 2 4))) (match-result '(:csi :private "?" :params (:*) :final #\c) da1))
    (is equal '(t (())) (match-result '(:csi :private "?" :params (6 :*) :final #\c)
                                      (parsed-reply +test-esc+ "[?6c")))
    (is equal '(nil ()) (match-result '(:csi :private "?" :params (6 :*) :final #\c) da1))
    (is equal '(t (())) (match-result '(:csi :params (:*)) (parsed-reply +test-esc+ "[c")))))

(define-test match-params-one-of
  :parent match
  (let ((pattern '(:csi :private "?" :params (1 (:one-of 0 2)) :final #\c)))
    (is equal '(t (2)) (match-result pattern (parsed-reply +test-esc+ "[?1;2c")))
    (is equal '(t (0)) (match-result pattern (parsed-reply +test-esc+ "[?1;0c")))
    (is equal '(nil ()) (match-result pattern (parsed-reply +test-esc+ "[?1;4c")))
    (is equal '(nil ()) (match-result pattern (parsed-reply +test-esc+ "[?1c"))))
  (is equal '(t (nil)) (match-result '(:csi :params ((:one-of nil 1) 5)) (parsed-reply +test-esc+ "[;5H"))))

(define-test match-params-colon-groups
  :parent match
  (let ((sgr (parsed-reply +test-esc+ "[38:2::10:20:30m")))
    (is equal '(t (10 20 30)) (match-result '(:csi :params ((38 2 nil :int :int :int)) :final #\m) sgr))
    (is equal '(t ((nil 10 20 30))) (match-result '(:csi :params ((38 2 :*)) :final #\m) sgr))
    (is equal '(nil ()) (match-result '(:csi :params ((38 5 :*)) :final #\m) sgr))
    (is equal '(nil ()) (match-result '(:csi :params (38) :final #\m) sgr))
    (is equal '(nil ()) (match-result '(:csi :params ((38 :*)) :final #\m) (parsed-reply +test-esc+ "[38m")))))

(define-test match-payload-exact
  :parent match
  (let ((xtversion (parsed-reply +test-esc+ "P>|XTerm(412)" +test-esc+ "\\")))
    (is equal '(t ()) (match-result '(:dcs :private ">" :final #\| :payload "XTerm(412)") xtversion))
    (is equal '(nil ()) (match-result '(:dcs :private ">" :final #\| :payload "XTerm(413)") xtversion))
    (is equal '(nil ()) (match-result '(:dcs :private ">" :final #\| :payload "xterm(412)") xtversion))))

(define-test match-payload-str
  :parent match
  (is equal '(t ("XTerm(412)")) (match-result '(:dcs :private ">" :final #\| :payload (:str))
                                             (parsed-reply +test-esc+ "P>|XTerm(412)" +test-esc+ "\\")))
  (is equal '(t (1 "0m")) (match-result '(:dcs :params (:int) :intermediate "$" :final #\r :payload (:str))
                                       (parsed-reply +test-esc+ "P1$r0m" +test-esc+ "\\")))
  (is equal '(nil ()) (match-result '(:c0 :payload (:str)) (parsed-reply 7))))

(define-test match-payload-prefix
  :parent match
  (let ((osc (parsed-reply +test-esc+ "]11;rgb:ffff/0000/8080" 7)))
    (is equal '(t ("ffff/0000/8080")) (match-result '(:osc :payload (:prefix "11;rgb:")) osc))
    (is equal '(nil ()) (match-result '(:osc :payload (:prefix "10;rgb:")) osc))
    (is equal '(t ("")) (match-result '(:osc :payload (:prefix "11;rgb:ffff/0000/8080")) osc))
    (is equal '(nil ()) (match-result '(:osc :payload (:prefix "11;rgb:ffff/0000/8080/")) osc))))

(define-test match-bindings-order
  :parent match
  (is equal '(t (0 "m"))
      (match-result '(:dcs :params ((:one-of 0 1)) :intermediate "$" :final #\r :payload (:prefix "0"))
                    (parsed-reply #x90 "0$r0m" #x9c))))

(define-test match-rejects-bad-patterns
  :parent match
  (let ((control (parsed-reply +test-esc+ "[?6c")))
    (fail (t::match-reply '(:bogus) control) t::protocol-error)
    (fail (t::match-reply :csi control) t::protocol-error)
    (fail (t::match-reply '(:csi :private) control) t::protocol-error)
    (fail (t::match-reply '(:csi :colour "?") control) t::protocol-error)
    (fail (t::match-reply '(:csi :final #\c :final #\c) control) t::protocol-error)
    (fail (t::match-reply '(:csi :private ?) control) t::protocol-error)
    (fail (t::match-reply '(:csi :final "c") control) t::protocol-error)
    (fail (t::match-reply '(:csi :params (:* 1)) control) t::protocol-error)
    (fail (t::match-reply '(:csi :params (:float)) control) t::protocol-error)
    (fail (t::match-reply '(:csi :params ((:one-of :int))) control) t::protocol-error)
    (fail (t::match-reply '(:csi :params ((1 (2)))) control) t::protocol-error)
    (fail (t::match-reply '(:csi :params 6) control) t::protocol-error)
    (fail (t::match-reply '(:csi :payload (:regex "x")) control) t::protocol-error)
    (fail (t::match-reply '(:csi :payload (:prefix)) control) t::protocol-error)
    (fail (t::match-any '(:bogus) '()) t::protocol-error)))

(define-test match-any
  :parent match
  (let* ((controls (parse-chunks (seq-octets "x" +test-esc+ "[?1;2c" +test-esc+ "[24;80R" +test-esc+ "[?6c")))
         (da1 (second controls)))
    (multiple-value-bind (control bindings)
        (t::match-any '(:csi :private "?" :params (:int :*) :final #\c) controls)
      (is eq da1 control)
      (is equal '(1 (2)) bindings))
    (multiple-value-bind (control bindings)
        (t::match-any '(:csi :params (:int :int) :final #\R) controls)
      (is eq (third controls) control)
      (is equal '(24 80) bindings))
    (is equal '(nil ()) (multiple-value-list (t::match-any '(:dcs :final #\|) controls)))
    (is equal '(nil ()) (multiple-value-list (t::match-any '(:csi) '())))))

(define-test match-private-any
  :parent match
  (is equal '(t (6)) (match-result '(:csi :private :any :params (:int) :final #\c)
                                   (parsed-reply +test-esc+ "[?6c")))
  (is equal '(t (1)) (match-result '(:csi :private :any :params (:int) :final #\c)
                                   (parsed-reply +test-esc+ "[1c")))
  (is equal '(nil ()) (match-result '(:csi :private :any :final #\c)
                                    (parsed-reply +test-esc+ "[1R")))
  (fail (t::match-reply '(:csi :private :some) (parsed-reply +test-esc+ "[1c")) 't::protocol-error))

(define-test match-framing-and-alternatives
  :parent match
  (dolist (kind '(:7-bit :8-bit))
    (let ((reply (if (eq kind :7-bit) (parsed-reply 27 "[1;2R") (parsed-reply #x9b "1;2R"))))
      (true (t::match-reply (list :csi :introducer kind :final #\R) reply))
      (false (t::match-reply (list :csi :introducer (if (eq kind :7-bit) :8-bit :7-bit)) reply))))
  (dolist (ending (list (list :st 27 "\\") (list :st #x9c) (list :bel 7)))
    (let ((reply (apply #'parsed-reply 27 "]title" (rest ending))))
      (true (t::match-reply (list :osc :terminator (first ending) :payload "title") reply))
      (false (t::match-reply (list :osc :terminator (if (eq (first ending) :st) :bel :st)) reply))))
  (true (t::match-reply '(:dcs :final #\r :terminator :st) (parsed-reply 27 "Prhello" 27 "\\")))
  (let ((pattern '(:or (:dcs :final #\r :payload "wrong")
                       (:dcs :final #\r :payload (:hex 8)))))
    (is equal '(t ("01aB9efF")) (match-result pattern (parsed-reply 27 "Pr01aB9efF" 27 "\\")))
    (dolist (payload '("01aB9ef" "01aB9efF0" "01aB9egF" "01aB9e F"))
      (false (t::match-reply pattern (parsed-reply 27 "Pr" payload 27 "\\")))))
  (dolist (pattern '((:or) (:or (:bogus)) (:dcs :payload (:hex 0))
                     (:csi :terminator :st) (:csi :introducer :bad)))
    (fail (t::check-pattern pattern) 't::protocol-error)))

(define-test match-sgr-rendition-reset-order
  :parent match
  (let ((pattern '(:dcs :params (1) :intermediate "$" :final #\r :payload (:sgr-rendition 2))))
    (dolist (payload '("2m" "0;22;2m" "1;22;2m" "2;2m" ";2m"))
      (true (t::match-reply pattern (parsed-reply +test-esc+ "P1$r" payload +test-esc+ "\\"))))
    (dolist (payload '("2;22m" "2;0m" "1;2m" "0;22;1m" "2;31m" "2:1m" "-2m" "2mX"))
      (false (t::match-reply pattern (parsed-reply +test-esc+ "P1$r" payload +test-esc+ "\\"))))
    (false (t::match-reply pattern (parsed-reply +test-esc+ "P0$r2m" +test-esc+ "\\")))
    (false (t::match-reply '(:dcs :params (1) :intermediate "$" :final #\r :payload "2m")
                            (parsed-reply +test-esc+ "P1$r0;22;2m" +test-esc+ "\\")))
    (fail (t::check-pattern '(:csi :payload (:sgr-rendition 2))))
    (fail (t::check-pattern '(:dcs :params (1) :intermediate "$" :final #\r :payload (:sgr-rendition 31))))))

(define-test match-sgr-rendition-permanent-resets
  :parent match
  (loop for set in '(1 2 3 4 5 7 8 9)
        for reset in '(22 22 23 24 25 27 28 29)
        do (let ((pattern (list :dcs :params '(1) :intermediate "$" :final #\r
                               :payload (list :sgr-rendition set))))
             (true (t::match-reply pattern (parsed-reply +test-esc+ "P1$r"
                     (format nil "0;~D;~Dm" reset set) +test-esc+ "\\")))
             (false (t::match-reply pattern (parsed-reply +test-esc+ "P1$r"
                      (format nil "0;~D;~Dm" set reset) +test-esc+ "\\"))))))
