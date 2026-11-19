(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_RESOURCE_ROOT"))))
(asdf:load-system :ttest/e2e)
(in-package #:ttest)

(defun resource-native-wait (function)
  (loop with deadline = (deadline-after 8)
        for value = (funcall function) when value return value
        do (unless (plusp (seconds-until deadline)) (error "Native resource fixture timed out")) (sleep 0.01)))

(let* ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_RESOURCE_OUT")))
       (helper (uiop:getenv "TTEST_RESOURCE_POINTER"))
       (records nil))
  (assert helper)
  (dolist (mode '(:stdin-close :compositor-death))
    (let* ((work (merge-pathnames (format nil "~(~A~)/" mode) root))
           (context (make-e2e-context :work-directory work :fontconfig (uiop:getenv "TTEST_E2E_FONTCONFIG")))
           (pointer nil) (receiver nil)
           (pointer-log (merge-pathnames "logs/pointer.log" work))
           (receiver-log (merge-pathnames "logs/receiver.log" work)))
      (unwind-protect
           (progn
             (e2e-start-wayland context)
             (setf pointer (e2e-launch-owned-program (e2e-wayland-command context (list helper "35" "28"))
                             :input :stream :output pointer-log :error-output :output))
             (resource-native-wait (lambda () (search "device remains alive" (uiop:read-file-string pointer-log))))
             (setf receiver (e2e-launch-owned-program
                             (e2e-wayland-command context '("ttest-e2e-wayland-receiver" "ttest-resource-native"))
                             :input nil :output receiver-log :error-output :output))
             (resource-native-wait (lambda () (search "committed " (uiop:read-file-string receiver-log))))
             (ecase mode
               (:stdin-close
                (close (uiop:process-info-input pointer))
                (resource-native-wait (lambda () (not (uiop:process-alive-p pointer))))
                (assert (zerop (uiop:wait-process pointer)))
                (assert (uiop:process-alive-p (e2e-context-value context :wayland-process))))
               (:compositor-death
                (let ((children (e2e-process-children
                                  (e2e-process-identity (uiop:process-info-pid (e2e-context-value context :wayland-process))))))
                  (assert (= 1 (length children)))
                  (e2e-signal-process (first children) sb-posix:sigkill))
                (resource-native-wait (lambda () (and (not (uiop:process-alive-p pointer))
                                                      (not (uiop:process-alive-p receiver)))))
                (assert (= 1 (uiop:wait-process pointer)))
                (assert (= 1 (uiop:wait-process receiver)))))
             (push (list :mode mode :status :done :pointer-exit (uiop:wait-process pointer)
                         :stdin-held-open (eq mode :compositor-death)) records))
        (when (and pointer (open-stream-p (uiop:process-info-input pointer)))
          (close (uiop:process-info-input pointer)))
        (unwind-protect (e2e-stop-process receiver)
          (unwind-protect (e2e-stop-process pointer) (e2e-stop-wayland context))))))
  (write-data-forms (list (list :fixture :native-resource-death :status :done :records (reverse records)))
                    (merge-pathnames "result.lisp" root) :if-exists :error)
  (format t "~&Native stdin-close and compositor-death checks passed.~%"))
