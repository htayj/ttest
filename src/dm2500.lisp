(in-package #:ttest)

(defparameter *dm2500-rows* 24)
(defparameter *dm2500-columns* 80)
(defparameter *dm2500-address-byte* 12)
(defparameter *dm2500-address-bias* 96)
(defparameter *dm2500-pad-byte* 255)

(defparameter *dm2500-functions*
  '((:home 2) (:bell 7) (:back 8) (:down 10) (:return 13) (:bright 14) (:protect 15)
    (:insert-delete-mode 16) (:erase-to-end-of-line 23) (:cancel 24) (:up 26)
    (:forward 28) (:roll 29) (:master-reset 30) (:master-reset-alternate 31)))

(defparameter *dm2500-terminfo*
  '((:clear 30 30 127) (:home 2) (:el 23) (:cuu1 26) (:cuf1 28) (:cub1 8) (:cud1 10) (:ind 10)
    (:bel 7) (:smso 14) (:rmso 24 29) (:smdc 16) (:rmdc 24 29) (:smir 16) (:rmir 255 255 24 29)
    (:dch1 16 8 24 29) (:dl1 16 26 24 29) (:ich1 16 28 24 29) (:il1 16 10 24 29 24 29)))

(defun dm2500-address (row col)
  (unless (and (typep row 'integer) (typep col 'integer)
               (<= 1 row *dm2500-rows*) (<= 1 col *dm2500-columns*))
    (protocol-fail "DM2500 addresses rows 1-~D and columns 1-~D, not ~S"
                   *dm2500-rows* *dm2500-columns* (list row col)))
  (list *dm2500-address-byte*
        (logxor *dm2500-address-bias* (1- col))
        (logxor *dm2500-address-bias* (1- row))))

(defun dm2500-octets (name &rest arguments)
  (cond ((eq name :address) (apply #'dm2500-address arguments))
        (arguments (protocol-fail "DM2500 function ~S takes no arguments" name))
        ((assoc name *dm2500-functions*) (rest (assoc name *dm2500-functions*)))
        ((assoc name *dm2500-terminfo*) (rest (assoc name *dm2500-terminfo*)))
        (t (protocol-fail "Unknown DM2500 function ~S" name))))

(defun dm2500-function-name (byte)
  (first (find byte *dm2500-functions* :key #'second)))

(defun dm2500-parse (octets)
  (let ((operations '()) (text '()) (address nil))
    (flet ((flush ()
             (when text
               (push (list :text (coerce (nreverse text) 'string)) operations)
               (setf text '())))
           (emit (operation) (push operation operations)))
      (loop for byte across (coerce octets 'vector) do
        (unless (typep byte '(unsigned-byte 8)) (protocol-fail "DM2500 output must be octets, not ~S" byte))
        (cond ((and address (member byte '(24 30 31)))
               (setf address nil)
               (flush)
               (emit (list :address-cancelled))
               (emit (list :function (dm2500-function-name byte))))
              ((and address (= byte *dm2500-address-byte*))
               (setf address :column))
              ((eq address :column)
               (setf address (logxor *dm2500-address-bias* byte)))
              (address
               (emit (list :address (1+ (logxor *dm2500-address-bias* byte)) (1+ address)))
               (setf address nil))
              ((= byte *dm2500-address-byte*)
               (flush)
               (setf address :column))
              ((<= 32 byte 126) (push (code-char byte) text))
              (t (flush)
                 (emit (cond ((dm2500-function-name byte) (list :function (dm2500-function-name byte)))
                             ((= byte *dm2500-pad-byte*) (list :pad))
                             (t (list :ignored byte)))))))
      (flush)
      (when address (emit (list :address-incomplete)))
      (nreverse operations))))

(defclass dm2500-encoding () ())

(defun dm2500-text-p (string)
  (and (stringp string) (every (lambda (char) (<= 32 (char-code char) 126)) string)))

(defmethod encode ((encoding dm2500-encoding) form)
  (unless (and (consp form) (proper-list-p form))
    (protocol-fail "~S is not a DM2500 form" form))
  (case (first form)
    (:text (unless (and (= 2 (length form)) (dm2500-text-p (second form)))
             (protocol-fail "DM2500 text is printable ASCII only, not ~S" form))
           (encode-form form))
    (:bytes (encode-form form))
    (:repeat (multiple-value-bind (count repeated) (repeat-form-parts form)
               (join-octets (loop repeat count append (mapcar (lambda (inner) (encode encoding inner)) repeated)))))
    (t (protocol-fail "A DM2500 takes text and raw bytes, not the ECMA-48 form ~S" form))))

(defmethod make-decoder ((encoding dm2500-encoding)) (list :dm2500 :no-reports))

(defmethod decode ((encoding dm2500-encoding) decoder octets)
  (declare (ignore decoder))
  (when (plusp (length octets))
    (protocol-fail "A Datamedia 2500 sends no reports; ~D unexpected octet~:P arrived" (length octets)))
  '())

(register-encoding :dm2500 'dm2500-encoding)

(defparameter *strict-send-encodings* '(:dm2500))

(defun encoded-send-problems (catalog)
  (let ((problems '()) (seen (make-hash-table :test 'equal)))
    (loop for id in (catalog-standard-order catalog)
          for standard = (gethash id (catalog-standards catalog))
          when (and standard (member (standard-encoding standard) *strict-send-encodings*))
            do (let ((encoding (find-encoding (standard-encoding standard))))
                 (dolist (entry (ignore-errors (effective-behaviours catalog id)))
                   (dolist (test (resolved-tests entry))
                     (dolist (form (append (send-forms (ttest-case-setup test)) (send-forms (ttest-case-steps test))
                                           (send-forms (ttest-case-restore test))))
                       (handler-case (encode encoding form)
                         (protocol-error (condition)
                           (let ((key (list (ttest-case-id test) (standard-encoding standard) form)))
                             (unless (gethash key seen)
                               (setf (gethash key seen) t)
                               (push (make-problem :severity :error :where (ttest-case-id test)
                                                   :message (format nil "~(~S~) standard ~A cannot send ~S: ~A"
                                                                    (standard-encoding standard) id form condition))
                                     problems))))))))))
    (nreverse problems)))
