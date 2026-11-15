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

(defun find-encoding (name)
  (case name
    (:ecma-48 (make-instance 'ecma-48-encoding))
    (t (error 'ttest-error :message (format nil "Unknown encoding ~S" name)))))
