(in-package #:ttest)

(defgeneric transport-linux-vt-observation (transport kind arguments))

(defmethod transport-linux-vt-observation (transport kind arguments)
  (declare (ignore transport kind arguments))
  (values nil nil))

(defun linux-vt-printable-ascii-p (text)
  (and (stringp text) (plusp (length text))
       (every (lambda (ch) (<= 32 (char-code ch) 126)) text)))

(defun linux-vt-cell-position-p (row col)
  (and (typep row '(integer 1 48)) (typep col '(integer 1 128))))

(defun linux-vt-rgb-p (rgb)
  (and (well-formed-list-p rgb) (= 3 (length rgb))
       (every (lambda (n) (typep n '(unsigned-byte 8))) rgb)))

(defun linux-vt-observation-problem (step)
  (unless (and (= 2 (length step))
               (let ((clause (second step)))
                 (and (consp clause) (well-formed-list-p clause)
                      (destructuring-bind (kind &rest args) clause
                        (destructuring-bind (&optional a b c d e) (subseq args 0 (min 5 (length args)))
                          (case kind
                            (:paste-mode (and (= 1 (length args)) (member a '(0 1))))
                            (:selection-paste (and (= 2 (length args)) (linux-vt-printable-ascii-p a)
                                                   (= 8 (length a)) (member b '(:wrapped :unwrapped))))
                            (:vcsa-cells (and (<= 3 (length args) 4) (linux-vt-cell-position-p a b)
                                              (linux-vt-printable-ascii-p c)
                                              (or (= 3 (length args)) (typep d '(unsigned-byte 8)))))
                            (:vcsa-glyph (and (= 3 (length args)) (linux-vt-cell-position-p a b)
                                              (typep c '(unsigned-byte 8))))
                            (:palette (and (= 2 (length args)) (typep a '(integer 0 15)) (linux-vt-rgb-p b)))
                            (:pixel-cell (and (= 5 (length args)) (linux-vt-cell-position-p a b)
                                              (linux-vt-printable-ascii-p c) (= 1 (length c))
                                              (linux-vt-rgb-p d) (linux-vt-rgb-p e)))
                            (:function-key (and (= 2 (length args)) (typep a '(integer 1 5))
                                                (consp b) (well-formed-list-p b)
                                                (every (lambda (n) (typep n '(unsigned-byte 8))) b)))))))))
    (format nil "Malformed Linux VT observation ~S" step)))

(defun expect-linux-vt-observation (session arguments env)
  (declare (ignore env))
  (let ((problem (linux-vt-observation-problem (cons :expect-linux-vt arguments))))
    (when problem (step-fail "~A" problem)))
  (destructuring-bind ((kind &rest operands)) arguments
    (let ((expected (ecase kind
                      (:paste-mode (first operands))
                      (:vcsa-glyph (third operands))
                      ((:palette :function-key) (second operands))
                      (:pixel-cell :match)
                      (:selection-paste
                       (let ((sample (map 'list #'char-code (first operands))))
                         (if (eq :wrapped (second operands))
                             (append '(27 91 50 48 48 126) sample '(27 91 50 48 49 126))
                             sample)))
                      (:vcsa-cells (if (fourth operands) (cddr operands) (third operands))))))
      (multiple-value-bind (actual available reason) (transport-linux-vt-observation (session-transport session) kind operands)
        (values (cond ((not available) :unobservable) ((equal actual expected) :pass) (t :fail))
                (and available (list kind actual)) (list kind expected)
                (unless available (or reason "guest Linux VT observation is unavailable")) 2)))))

(register-observation-kind :expect-linux-vt #'linux-vt-observation-problem #'expect-linux-vt-observation)
