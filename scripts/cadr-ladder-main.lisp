(load (merge-pathnames "cadr-ladder.lisp" *load-truename*))
(in-package #:ttest)

(defun cadr-main-say (&rest words)
  (format t "~{~A~^ ~}~%" words)
  (finish-output))

(defun cadr-main-ask (&rest words)
  (apply #'cadr-main-say words)
  (let ((line (read-line *standard-input* nil "")))
    (unless (<= (length line) 64) (error "Invalid launcher reply"))
    line))

(defun cadr-main-flag (value)
  (if value 1 0))

(defun cadr-main-sample ()
  (let ((words (uiop:split-string (cadr-main-ask "sample") :separator " ")))
    (unless (and (= 3 (length words)) (every (lambda (w) (and (plusp (length w)) (every #'digit-char-p w))) words))
      (error "Invalid gate sample"))
    (destructuring-bind (active elapsed rfcs) (mapcar #'parse-integer words)
      (values (= active 1) elapsed rfcs))))

(defun cadr-main-negotiated (codec value)
  (destructuring-bind (outcome &key remote-window) value
    (declare (ignore remote-window))
    (if (eq codec :supdup)
        (cadr-main-say "negotiated" (getf outcome :count) (getf outcome :tcmxh) (getf outcome :tcmxv))
        (cadr-main-say "negotiated"
                       (cadr-main-flag (equal '(:local 1 :on) (assoc :local outcome)))
                       (cadr-main-flag (equal '(:remote 3 :on) (assoc :remote outcome)))))))

(defun cadr-main-ladder (config codec python dispatcher timeout)
  (cadr-ladder config codec python dispatcher #'cadr-main-sample
               (lambda (event value)
                 (ecase event
                   (:listening (cadr-main-say "listening"))
                   (:status (cadr-main-say "status" (cadr-main-flag value)))
                   (:accepted (destructuring-bind (codec matched length elapsed rfcs) value
                                (declare (ignore codec))
                                (cadr-main-say "accepted" (cadr-main-flag matched) length elapsed rfcs)))
                   (:negotiated (cadr-main-negotiated codec value))
                   (:registration (cadr-main-say "registration"))
                   (:challenge (unless (string= "read" (apply #'cadr-main-ask "challenge"
                                                              (mapcar (lambda (row) (substitute #\. #\Space row)) value)))
                                 (error "Reader not finished")))
                   (:refused (cadr-main-say "refused" value))))
               :timeout timeout))

(defun cadr-main-acceptance (config python dispatcher)
  (uiop:run-program (list python "-I" dispatcher "--check-netns") :error-output nil)
  (unless (string= (cadr-main-ask "verified") "proceed") (error "Missing acceptance release"))
  (multiple-value-bind (source options names) (cadr-ladder-config config)
    (declare (ignore source))
    (let ((host (apply #'open-chaos-host :keepalive-interval nil :retransmit-interval 1 options)))
      (unwind-protect
           (flet ((ask (contact)
                    (handler-case (chaos-simple host (chaos-host-bridge-address host) contact :timeout 4)
                      (chaos-error () nil))))
             (let* ((status (ask "STATUS")) (time (ask "TIME")) (local (get-universal-time)) (uptime (ask "UPTIME"))
                    (answers (and status time uptime (>= (length status) 32) (>= (length time) 4) (>= (length uptime) 4))))
               (cadr-main-say "acceptance" (cadr-main-flag answers)
                              (cadr-main-flag (and answers (member (chaos-status-name status) names :test #'string=)))
                              (cadr-main-flag (and answers (< (abs (- (chaos-octets-u32 time) local)) 30))))))
        (close-chaos-host host)))))

(handler-case
    (destructuring-bind (mode config python dispatcher &optional timeout) (uiop:command-line-arguments)
      (cond ((string= mode "ACCEPTANCE") (cadr-main-acceptance config python dispatcher))
            ((member mode '("SUPDUP" "TELNET") :test #'string=)
             (cadr-main-ladder config (if (string= mode "SUPDUP") :supdup :telnet) python dispatcher
                               (parse-integer timeout)))
            (t (error "Invalid peer mode"))))
  (cadr-ladder-expired () (cadr-main-say "expired") (uiop:quit 3))
  (error () (cadr-main-say "failed") (uiop:quit 1)))
