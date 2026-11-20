(in-package #:ttest)

(defun e2e-adapter-lock-regression ()
  (let ((display (parse-integer (uiop:getenv "DISPLAY") :start 1 :junk-allowed t))
        (context (make-e2e-context)) (checks 0))
    (assert (<= (parse-integer (uiop:getenv "TTEST_E2E_DISPLAY_MIN")) display
                (parse-integer (uiop:getenv "TTEST_E2E_DISPLAY_MAX"))))
    (e2e-x11-command '("setxkbmap" "-layout" "us,gb"))
    (unwind-protect
         (dolist (mods '(0 16 2 18))
           (dolist (group '(0 1))
             (dolist (fault '(nil t))
               (e2e-x11-command (list "ttest-e2e-xevent" "--restore-locks"
                                     (princ-to-string mods) (princ-to-string group)))
               (let ((before (e2e-x11-lock-state)) (failed nil))
                 (assert (equal before (list :locked-mods mods :locked-group group)))
                 (handler-case
                     (e2e-x11-call-with-preserved-locks
                      context (lambda ()
                                (e2e-x11-command '("xdotool" "key" "KP_1"))
                                (when fault (error "Injected action failure"))))
                   (error () (setf failed t)))
                 (assert (eq fault failed))
                 (assert (equal before (e2e-x11-lock-state)))
                 (assert (zerop (getf (e2e-x11-input-state) :keys-held)))
                 (format t "LOCK-RESTORED ~S fault=~S proof=~S~%" before fault
                         (e2e-context-value context :x11-lock-restoration))
                 (incf checks)))))
      (e2e-x11-stop context)
      (e2e-x11-command '("ttest-e2e-xevent" "--restore-locks" "0" "0")))
    (e2e-x11-assert-input-released)
    (format t "LOCK REGRESSION: ~D passed, 0 failed~%" checks)))

(defun e2e-adapter-lock-rollback-regression ()
  (let* ((context (make-e2e-context :window-class "LockRollback"))
         (target (e2e-launch-owned-program '("ttest-e2e-xevent" "LockRollback") :context context :output nil))
         (request (symbol-function 'e2e-x11-request))
         (misrestore t))
    (unwind-protect
         (progn
           (e2e-x11-discover context)
           (assert (eq :ok (getf (e2e-x11-action nil context '(:kind :focus :target :terminal)) :status)))
           (e2e-x11-command '("ttest-e2e-xevent" "--restore-locks" "0" "0"))
           (unwind-protect
                (progn
                  (setf (symbol-function 'e2e-x11-request)
                        (lambda (ctx args &rest options)
                          (when (and misrestore (equal (first args) "restore-locks"))
                            (assert (plusp (getf (e2e-x11-input-state) :keys-held)))
                            (setf misrestore nil args '("restore-locks" 0 1)))
                          (apply request ctx args options)))
                  (let ((ack (e2e-x11-action nil context '(:kind :press :key :a :event :down))))
                    (assert (and (eq :error (getf ack :status))
                                 (search "XKB locks changed" (getf ack :reason))))))
             (setf (symbol-function 'e2e-x11-request) request))
           (assert (not misrestore))
           (assert (zerop (getf (e2e-x11-input-state) :keys-held))))
      (unwind-protect (e2e-x11-stop context) (e2e-stop-process target)))
    (assert (equal '(:locked-mods 0 :locked-group 0) (e2e-x11-lock-state)))))

(defun e2e-adapter-held-lock-regression ()
  (let ((display (parse-integer (uiop:getenv "DISPLAY") :start 1 :junk-allowed t))
        (context (make-e2e-context)) (checks 0))
    (assert (<= (parse-integer (uiop:getenv "TTEST_E2E_DISPLAY_MIN")) display
                (parse-integer (uiop:getenv "TTEST_E2E_DISPLAY_MAX"))))
    (e2e-x11-command '("setxkbmap" "-layout" "us,gb"))
    (unwind-protect
         (dolist (mods '(0 16 2 18))
           (dolist (group '(0 1))
             (dolist (key '("KP_1" "KP_Enter"))
               (dolist (fault '(nil t))
                 (e2e-x11-command (list "ttest-e2e-xevent" "--restore-locks"
                                       (princ-to-string mods) (princ-to-string group)))
                 (let ((before (e2e-x11-lock-state)) (failed nil))
                   (assert (equal before (list :locked-mods mods :locked-group group)))
                   (handler-case
                       (unwind-protect
                            (progn
                              (e2e-x11-call-with-preserved-locks
                               context (lambda () (e2e-x11-device context :key key t)))
                              (assert (plusp (getf (e2e-x11-input-state) :keys-held)))
                              (when fault (error "Injected held-key failure")))
                         (e2e-x11-release-all context))
                     (error () (setf failed t)))
                   (assert (eq fault failed))
                   (assert (equal before (e2e-x11-lock-state)))
                   (assert (zerop (getf (e2e-x11-input-state) :keys-held)))
                   (assert (null (e2e-context-value context :x11-held-keys)))
                   (format t "HELD-LOCK-RESTORED ~S key=~S fault=~S~%" before key fault)
                   (incf checks))))))
      (e2e-x11-release-all context)
      (e2e-x11-stop context)
      (e2e-x11-command '("ttest-e2e-xevent" "--restore-locks" "0" "0")))
    (e2e-adapter-lock-rollback-regression)
    (incf checks)
    (e2e-x11-assert-input-released)
    (format t "HELD LOCK REGRESSION: ~D passed, 0 failed~%" checks)))
