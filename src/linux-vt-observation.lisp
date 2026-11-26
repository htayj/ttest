(in-package #:ttest)

(defgeneric transport-linux-vt-observation (transport kind arguments))

(defmethod transport-linux-vt-observation (transport kind arguments)
  (declare (ignore transport kind arguments))
  (values nil nil))

(defun linux-vt-printable-ascii-p (text)
  (and (stringp text) (plusp (length text))
       (every (lambda (ch) (<= 32 (char-code ch) 126)) text)))

(defun linux-vt-observation-problem (step)
  (unless (and (= 2 (length step))
               (let ((clause (second step)))
                 (and (consp clause) (well-formed-list-p clause)
                      (case (first clause)
                        (:paste-mode
                         (and (= 2 (length clause)) (member (second clause) '(0 1))))
                        (:selection-paste
                         (and (= 3 (length clause)) (linux-vt-printable-ascii-p (second clause))
                              (= 8 (length (second clause)))
                              (member (third clause) '(:wrapped :unwrapped))))
                        (:vcsa-cells
                         (and (<= 4 (length clause) 5)
                              (typep (second clause) '(integer 1 255))
                              (typep (third clause) '(integer 1 255))
                              (linux-vt-printable-ascii-p (fourth clause))
                              (or (= 4 (length clause)) (typep (fifth clause) '(unsigned-byte 8)))))))))
    (format nil "~S needs (:paste-mode 0-or-1), (:selection-paste EIGHT-ASCII :wrapped-or-:unwrapped), or (:vcsa-cells ROW COL ASCII [ATTR])" step)))

(defun expect-linux-vt-observation (session arguments env)
  (declare (ignore env))
  (let ((problem (linux-vt-observation-problem (cons :expect-linux-vt arguments))))
    (when problem (step-fail "~A" problem)))
  (destructuring-bind ((kind &rest operands)) arguments
    (let ((expected (ecase kind
                      (:paste-mode (first operands))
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
