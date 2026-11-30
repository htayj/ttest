(in-package #:ttest)

(defgeneric encode (encoding form))

(defgeneric make-decoder (encoding))

(defgeneric decode (encoding decoder octets))

(defclass ecma-48-encoding () ())

(defmethod encode ((encoding ecma-48-encoding) form)
  (encode-form form))

(defmethod make-decoder ((encoding ecma-48-encoding))
  (make-reply-parser))

(defmethod decode ((encoding ecma-48-encoding) decoder octets)
  (feed-parser decoder octets))

(defclass plan9-cons-encoding () ())

(defmethod encode ((encoding plan9-cons-encoding) form)
  (unless (and (consp form) (member (first form) '(:bytes :text)))
    (protocol-fail "Console transcripts take raw bytes or exact text, not ~S" form))
  (encode-form form))

(defmethod make-decoder ((encoding plan9-cons-encoding)) nil)

(defmethod decode ((encoding plan9-cons-encoding) decoder octets)
  (declare (ignore decoder octets))
  (protocol-fail "Console input must be observed on the fixture channel"))

(defvar *encoding-classes* nil)

(defun register-encoding (name class)
  (unless (and (keywordp name) (symbolp class) (typep (find-class class nil) 'standard-class)
               (compute-applicable-methods #'encode (list (make-instance class) nil)))
    (error 'ttest-error :message (format nil "Invalid encoding registration ~S" name)))
  (setf *encoding-classes* (acons name class (remove name *encoding-classes* :key #'car))))

(register-encoding :ecma-48 'ecma-48-encoding)
(register-encoding :plan9-cons 'plan9-cons-encoding)

(defun find-encoding (name)
  (let ((entry (assoc name *encoding-classes*)))
    (unless entry (error 'ttest-error :message (format nil "Unknown encoding ~S" name)))
    (make-instance (cdr entry))))
