(in-package #:ttest)

(defparameter *fake-firmware-program-file* "tests/fake-mame-ttest.py")

(defun fake-firmware-program-entry ()
  (let ((file (namestring (merge-pathnames *fake-firmware-program-file* (system-root)))))
    (list :f4-fake-mame :argv (list *serve-python* "-I" "-B" file) :file file :store nil
          :sha256 (e2e-sha256-file file) :revision "synthetic" :version "synthetic" :subject-program "mame-vt52"
          :synthetic t :screen :raster :identify '((:mame-vt52 . "1b2f4b"))
          :subject "f4-fake-firmware"
          :subject-config '(:e2e-adapter :mame-vt52 :firmware-program :f4-fake-mame :driver "vt52" :slot "eia"))))

(setf *firmware-programs*
      (cons (fake-firmware-program-entry) (remove :f4-fake-mame *firmware-programs* :key #'car)))

(defun firmware-cells-problem (step)
  (let ((arguments (rest step)))
    (unless (and (proper-list-p arguments) (= 3 (length arguments))
                 (destructuring-bind (row col text) arguments
                   (and (typep row '(integer 1 24)) (typep col '(integer 1 80)) (stringp text) (plusp (length text))
                        (<= (+ col (length text)) 81) (every (lambda (char) (<= 33 (char-code char) 126)) text))))
      (format nil "Malformed firmware cell observation ~S" step))))

(defun firmware-fixture-read-cell (session row col)
  (session-send session (list :bytes 31 (+ 31 row) (+ 31 col)))
  (setf (session-unanswered session) nil)
  (let ((reply (firmware-read-exact session 2)))
    (unless (eql 31 (first reply)) (protocol-fail "Unexpected synthetic readback reply"))
    (code-char (second reply))))

(defun expect-firmware-cells (session arguments env)
  (declare (ignore env))
  (let ((problem (firmware-cells-problem (cons :expect-firmware-cells arguments))))
    (when problem (step-fail "~A" problem)))
  (destructuring-bind (row col text) arguments
    (if (typep session 'firmware-vt52-session)
        (let ((actual (coerce (loop for index below (length text)
                                    collect (firmware-fixture-read-cell session row (+ col index)))
                              'string)))
          (values (if (string= actual text) :pass :fail) (list :firmware-cells row col actual)
                  (list :firmware-cells row col text) nil 1))
        (values :unobservable nil (list :firmware-cells row col text) "no synthetic firmware readback" 1))))

(register-observation-kind :expect-firmware-cells #'firmware-cells-problem #'expect-firmware-cells)
