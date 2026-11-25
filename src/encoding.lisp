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

(defun find-encoding (name)
  (case name
    (:plan9-cons (make-instance 'plan9-cons-encoding))
    (:ecma-48 (make-instance 'ecma-48-encoding))
    (t (error 'ttest-error :message (format nil "Unknown encoding ~S" name)))))
