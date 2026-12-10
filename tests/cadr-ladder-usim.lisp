(load (merge-pathnames "cadr-ladder.lisp" *load-truename*))
(in-package #:ttest)

(destructuring-bind (contact path) (uiop:command-line-arguments)
  (let ((host (open-chaos-host :address #xa629 :subnet #xa6 :reserved-addresses nil :bridge-address #xa620
                               :bridge-host "127.0.0.1" :bridge-port 21104 :local-host "127.0.0.1" :local-port 21105
                               :retransmit-interval 1/10))
        (framer (make-framer :telnet :role :client))
        (line (make-string-output-stream)))
    (unwind-protect
         (with-open-file (log path :direction :output :if-exists :supersede)
           (flet ((end ()
                    (write-line (get-output-stream-string line) log)
                    (finish-output log)))
             (let ((conn (chaos-connect host #xa62a contact :timeout 8)) (deadline (deadline-after 30)))
               (when (string= contact "SUPDUP")
                 (chaos-write conn (coerce #(63 63 59 0 0 0  0 0 0 0 0 7  0 0 0 0 0 32  0 0 0 0 0 24  0 0 0 0 1 15  0 0 0 0 0 0)
                                           '(vector octet))))
               (loop for chunk = (chaos-read conn :timeout (min 1/10 (cadr-ladder-left deadline))) do
                 (cond ((eq :eof chunk) (return))
                       ((eq :closed chunk) (error "Premature close"))
                       ((vectorp chunk)
                        (if (string= contact "SUPDUP")
                            (loop for b across chunk do
                              (if (< 31 b 127) (write-char (code-char b) line) (end)))
                            (dolist (event (frame-feed framer chunk))
                              (case (first event)
                                (:send (chaos-write conn (second event)))
                                (:data (write-char (code-char (second event)) line))
                                (:newline (end))))))))
               (chaos-finish conn :user :seen 1 :timeout 3))))
      (close-chaos-host host))))
