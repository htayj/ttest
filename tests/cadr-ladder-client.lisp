(load (merge-pathnames "cadr-ladder.lisp" *load-truename*))
(in-package #:ttest)

(defun synthetic-client (codec start)
  (sb-thread:wait-on-semaphore start :timeout 5)
  (let* ((host (open-chaos-host :address #xa629 :subnet #xa6 :reserved-addresses nil :bridge-address #xa620
                                :bridge-host "127.0.0.1" :bridge-port 21104 :local-host "127.0.0.1" :local-port 21105
                                :retransmit-interval 1/10))
         (framer (make-framer :telnet :role :client)))
    (unwind-protect
         (let ((conn (chaos-connect host #xa62a (symbol-name codec) :timeout 8)) (deadline (deadline-after 14))
               (received (make-array 256 :element-type 'octet :fill-pointer 0)))
           (when (eq codec :supdup)
             (let ((block #(63 63 59 0 0 0  0 0 0 0 0 7  0 0 0 0 0 32  0 0 0 0 0 24  0 0 0 0 1 15  0 0 0 0 0 0)))
               (loop for i from 0 below (length block) by 9 do (chaos-write conn (subseq block i (+ i 9))))))
           (loop for chunk = (chaos-read conn :timeout (min 1/10 (cadr-ladder-left deadline))) do
             (cond ((eq :eof chunk) (return))
                   ((eq :closed chunk) (error "Premature close"))
                   ((vectorp chunk)
                    (if (eq codec :supdup)
                        (map nil (lambda (b) (assert (vector-push b received))) chunk)
                        (dolist (event (frame-feed framer chunk))
                          (case (first event)
                            (:send (chaos-write conn (second event)))
                            (:data (assert (vector-push (second event) received)))
                            (:newline (assert (vector-push 10 received)))))))))
           (assert (eq :closed (chaos-finish conn :user :seen 1 :timeout 3)))
           received)
      (close-chaos-host host))))

(defun sample-gate ()
  (write-line "sample") (finish-output)
  (let ((count (parse-integer (read-line)))) (values (not (minusp count)) nil (max count 0))))

(defun run-synthetic-peer (config codec python dispatcher)
  (let* ((start (sb-thread:make-semaphore))
         (client (sb-thread:make-thread (lambda () (synthetic-client codec start))))
         (grid nil) (handshake nil) (accepted nil) (refused nil) (status nil))
    (cadr-ladder config codec python dispatcher #'sample-gate
                 (lambda (event value)
                   (case event
                     (:listening (sb-thread:signal-semaphore start))
                     (:status (when value (setf status t)))
                     (:accepted (setf accepted value))
                     (:negotiated (setf handshake value))
                     (:challenge (setf grid value))
                     (:refused (setf refused value)))) :timeout 20)
    (assert (and status (eq codec (first accepted)) (second accepted) (zerop (third accepted))
                 (plusp (fifth accepted)) (>= refused 4) (= 16 (getf (rest handshake) :remote-window))))
    (if (eq codec :supdup)
        (assert (= 24 (getf (first handshake) :tcmxv)))
        (assert (equal (first handshake) '((:local 1 :on) (:remote 3 :on)))))
    (let ((actual (sb-thread:join-thread client :timeout 2 :default nil))
          (expected (append (when (eq codec :supdup) '(84 84 69 83 84 136))
                            (loop for row in (append (list *cadr-ladder-register* *cadr-ladder-register*) grid)
                                  append (map 'list #'char-code row) collect (if (eq codec :supdup) #o207 10)))))
      (assert (and (= 4 (length grid)) (every (lambda (row) (and (= 16 (length row)) (every (lambda (c) (find c "# ")) row))) grid)
                   (equalp actual (coerce expected 'vector)))))))

(defun run-negative-peer (config dead python dispatcher)
  (let ((client nil) (accepted nil))
    (handler-case
        (progn
          (cadr-ladder config :supdup python dispatcher #'sample-gate
                       (lambda (event value)
                         (declare (ignore value))
                         (case event
                           (:listening
                            (when dead
                              (setf client (sb-thread:make-thread
                                            (lambda ()
                                              (let ((host (open-chaos-host :address #xa629 :subnet #xa6 :reserved-addresses nil
                                                                           :bridge-address #xa620 :bridge-host "127.0.0.1"
                                                                           :bridge-port 21104 :local-host "127.0.0.1" :local-port 21105)))
                                                (unwind-protect (chaos-connect host #xa62a "SUPDUP" :timeout 3)
                                                  (sb-bsd-sockets:socket-close (chaos-host-socket host)))))))))
                           (:accepted (setf accepted t))
                           ((:negotiated :registration :challenge) (error "Rung after dead peer"))))
                       :timeout (if dead 10 1/4))
          (error "Missing deadline"))
      (cadr-ladder-expired () (assert (eql accepted dead))))
    (when client (assert (sb-thread:join-thread client :timeout 1 :default nil)))))

(destructuring-bind (config protocol python dispatcher) (uiop:command-line-arguments)
  (cond ((string= protocol "EXPIRED") (run-negative-peer config nil python dispatcher))
        ((string= protocol "DEAD") (run-negative-peer config t python dispatcher))
        (t (run-synthetic-peer config (if (string= protocol "TELNET") :telnet :supdup) python dispatcher))))
