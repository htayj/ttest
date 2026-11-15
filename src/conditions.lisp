(in-package #:ttest)

(define-condition ttest-error (error)
  ((message :initarg :message :initform "" :reader ttest-error-message))
  (:report (lambda (condition stream)
             (write-string (ttest-error-message condition) stream))))

(define-condition data-error (ttest-error)
  ((file :initarg :file :initform nil :reader data-error-file)
   (form :initarg :form :initform nil :reader data-error-form))
  (:report (lambda (condition stream)
             (format stream "~@[~A: ~]~A~@[~%  in ~S~]"
                     (data-error-file condition)
                     (ttest-error-message condition)
                     (data-error-form condition)))))

(define-condition catalog-error (ttest-error)
  ((problems :initarg :problems :initform nil :reader catalog-error-problems)))

(define-condition transport-error (ttest-error) ())

(define-condition protocol-error (ttest-error) ())

(define-condition run-aborted (error)
  ((message :initarg :message :initform "" :reader run-aborted-message))
  (:report (lambda (condition stream)
             (write-string (run-aborted-message condition) stream))))
