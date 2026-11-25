(in-package #:ttest)

(defun bell-byte-form-p (form)
  (and (consp form) (proper-list-p form)
       (case (first form)
         (:text (and (= 2 (length form)) (stringp (second form))))
         (:bytes (every (lambda (b) (typep b '(unsigned-byte 8))) (rest form))))))

(defun bell-step-problem (step)
  (destructuring-bind (kind &optional expected &rest options) step
    (unless (and (bell-byte-form-p expected)
                 (case kind
                   (:expect-child-input (null options))
                   (:expect-transcript
                    (or (null options) (equal options '(:guard-crossing t))
                        (and (= 2 (length options)) (eq :across-reads (first options))
                             (let ((parts (second options)))
                               (and (proper-list-p parts) (= 4 (length parts))
                                    (every #'bell-byte-form-p (subseq parts 0 3))
                                    (every (lambda (f) (plusp (length (encode-form f)))) (subseq parts 0 3))
                                    (stringp (fourth parts)) (plusp (length (fourth parts))))))))))
      (format nil "Invalid console observation ~S" step))))

(dolist (kind '(:expect-transcript :expect-child-input))
  (let ((operation kind))
    (register-observation-kind kind #'bell-step-problem
      (lambda (session arguments env)
        (declare (ignore env))
        (let ((transport (session-transport session)))
          (when (bell-step-problem (cons operation arguments)) (step-fail "Invalid console observation"))
          (if (transcript-admitted-p transport)
              (transcript-observe transport operation arguments)
              (values :unobservable nil nil "Requires an admitted console transcript fixture")))))))
