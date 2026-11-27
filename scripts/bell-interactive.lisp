(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:pathname-parent-directory-pathname
                                            (uiop:pathname-directory-pathname *load-truename*))))
(asdf:load-system "ttest/bell-admission")
(in-package #:ttest)

(destructuring-bind (subject work receipt &optional (row "order")) (rest sb-ext:*posix-argv*)
  (let ((kind (cond ((equal row "hold") :hold) ((equal row "order") :order) (t (control-fail "Unknown interactive row")))))
    (sb-ext:exit :code (funcall (cond ((equal subject "plan9port-9term") #'bell-9term-generation)
                                      ((and (eq kind :order) (equal subject "acme-win")) #'bell-acme-generation)
                                      (t (control-fail "No requested row on this Bell subject")))
                                work receipt :typed t :observe
                                (lambda (context)
                                  (write-data-forms
                                   (list (ecase kind (:order (bell-order-probe context))
                                                     (:hold (bell-hold-probe (e2e-context-value context :bell-transport)))))
                                   (merge-pathnames "interactive.lisp" (uiop:ensure-directory-pathname work)) :if-exists :error))))))
