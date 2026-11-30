(in-package #:ttest)

(defparameter *reset-timing-keys* '(:reset :start-ms :requests :interval-ms :limit-ms :quiet-ms))

(defparameter *reset-timing-flow-controls* '(:dc1 :dc3))

(defun reset-timing-problem (step)
  (let ((arguments (rest step)))
    (unless (and (proper-list-p arguments)
                 (= (length arguments) (* 2 (length *reset-timing-keys*)))
                 (loop for (key) on arguments by #'cddr
                       always (and (member key *reset-timing-keys*) (= 1 (count key arguments)))))
      (return-from reset-timing-problem
        (format nil "~S needs exactly ~{~(~S~)~^ ~}" step *reset-timing-keys*)))
    (destructuring-bind (&key reset start-ms requests interval-ms limit-ms quiet-ms) arguments
      (cond ((not (member reset '(t nil))) (format nil "~S: :reset must be t or nil" step))
            ((not (and (typep start-ms '(integer 0 30000)) (typep requests '(integer 1 32))
                       (typep interval-ms '(integer 1 5000)) (typep limit-ms '(integer 1 60000))
                       (typep quiet-ms '(integer 1 10000))))
             (format nil "~S: a schedule value is out of range" step))
            ((>= (+ start-ms (* (1- requests) interval-ms)) limit-ms)
             (format nil "~S: the last request is not sent inside the limit" step))))))

(defun reset-timing-deadline (origin ms)
  (+ origin (round (* ms internal-time-units-per-second) 1000)))

(defun reset-timing-summary (reset requests limit-ms replies first-reply silence)
  (format nil "~D of ~D CPR replies within ~D ms ~:[without~;after~] RIS; ~:[no reply~;first reply at ~:*~D ms~]; ~
               silent for ~D ms before the end of the quiet boundary"
          (length replies) requests limit-ms reset first-reply silence))

(defun expect-reset-timing (session arguments env)
  (declare (ignore env))
  (let ((problem (reset-timing-problem (cons :expect-reset-timing arguments))))
    (when problem (step-fail "~A" problem)))
  (when (or (session-input-transaction session) (typep (session-encoding session) 'plan9-cons-encoding))
    (step-fail ":expect-reset-timing needs an ordinary terminal session outside an input transaction"))
  (destructuring-bind (&key reset start-ms requests interval-ms limit-ms quiet-ms) arguments
    (let ((expected (list :reset-timing :reset reset :start-ms start-ms :requests requests
                          :interval-ms interval-ms :limit-ms limit-ms :quiet-ms quiet-ms)))
      (when (typep session 'no-report-session)
        (return-from expect-reset-timing
          (values :unobservable nil expected "the route answers no reports, so no reset or request was sent")))
      (multiple-value-bind (stray fenced) (session-query session '())
        (cond ((not fenced)
               (return-from expect-reset-timing
                 (values :unobservable nil expected "the fence before the timed window was not answered")))
              (stray
               (return-from expect-reset-timing
                 (values :unobservable (reply-observation stray) expected
                         "replies were pending before the timed window")))))
      (unless (and (not (session-pending session)) (not (session-outstanding session))
                   (not (session-stale-replies session)) (not (session-unanswered session))
                   (input-parser-complete-p (session-decoder session))
                   (zerop (length (ordered-fence-read session 0))))
        (setf (session-ordered-fence-state session) :blocked)
        (protocol-fail "Cannot start the reset timing window with pending replies or an unverified epoch"))
      (let ((origin (get-internal-real-time)) (parser (make-reply-parser)) (size 0)
            (reset-ms nil) (sent '()) (replies '()) (late '()) (unaccounted '()) (flow '()) (reads '())
            (first-reply nil) (last-rx nil) (boundary nil) (quiet nil) (finished nil))
        (labels ((emit (form)
                   (setf (session-ordered-fence-state session) nil)
                   (session-send session form)
                   (setf (session-ordered-fence-state session) :blocked))
                 (classify (control ms phase)
                   (let ((position (cpr-position control)))
                     (cond ((and (eq :c0 (control-kind control))
                                 (member (control-payload control) *reset-timing-flow-controls*))
                            (push (list ms (control-payload control)) flow))
                           ((and position (eq phase :window) (<= ms limit-ms) (< (length replies) (length sent)))
                            (unless first-reply (setf first-reply ms))
                            (push (cons ms position) replies))
                           ((and position (< (+ (length replies) (length late)) (length sent)))
                            (push (cons ms position) late))
                           (t (push (list ms (copy-seq (control-raw control))) unaccounted)))))
                 (take (stop phase)
                   (let ((bytes (ordered-fence-read session (seconds-until stop))))
                     (if (zerop (length bytes))
                         (when (plusp (seconds-until stop)) (sleep (min (seconds-until stop) 1/1000)))
                         (let ((ms (elapsed-ms origin)))
                           (push bytes reads)
                           (when (> (incf size (length bytes)) 65536)
                             (protocol-fail "Reset timing window exceeded 65536 bytes"))
                           (setf last-rx ms)
                           (dolist (control (feed-parser parser bytes)) (classify control ms phase)))))))
          (unwind-protect
               (let ((limit (reset-timing-deadline origin limit-ms)))
                 (setf (session-ordered-fence-state session) :blocked)
                 (when reset
                   (emit '(:esc "c"))
                   (setf reset-ms (elapsed-ms origin)))
                 (loop
                   (loop for now = (get-internal-real-time)
                         while (and (< (length sent) requests)
                                    (< now limit)
                                    (>= now (reset-timing-deadline origin (+ start-ms (* (length sent) interval-ms)))))
                         do (emit *cpr-request*)
                            (push (elapsed-ms origin) sent))
                   (when (or (= (length replies) requests) (>= (get-internal-real-time) limit))
                     (return))
                   (take (if (< (length sent) requests)
                             (min limit (reset-timing-deadline origin (+ start-ms (* (length sent) interval-ms))))
                             limit)
                         :window))
                 (setf boundary (elapsed-ms origin))
                 (let ((stop (deadline-after (/ quiet-ms 1000))) (before (length reads)))
                   (loop do (take stop :quiet) while (plusp (seconds-until stop)))
                   (setf quiet (= before (length reads))))
                 (setf finished t))
            (setf (session-unanswered session) nil
                  (session-ordered-fence-state session)
                  (if (and finished quiet (input-parser-complete-p parser)) :drained :blocked))))
        (let* ((end (elapsed-ms origin))
               (silence (- end (or last-rx 0)))
               (record (list :reset reset :reset-ms reset-ms :sent-ms (reverse sent)
                             :replies (reverse replies) :first-reply-ms first-reply :accounted (length replies)
                             :requests requests :late (reverse late) :unaccounted (reverse unaccounted)
                             :flow (reverse flow) :boundary-ms boundary :quiet-ms quiet-ms :quiet quiet
                             :silence-ms silence :end-ms end))
               (observed (list* :reset-timing :bytes (join-octets (reverse reads)) record))
               (summary (reset-timing-summary reset requests limit-ms replies first-reply silence)))
          (session-observe-io session :control :data (cons :reset-timing-window record) nil)
          (cond (unaccounted
                 (values :unobservable observed expected
                         (format nil "unaccounted reply bytes at ~{~D~^, ~} ms; ~A"
                                 (mapcar #'first (reverse unaccounted)) summary)))
                (late
                 (values :unobservable observed expected
                         (format nil "CPR replies after the ~D ms limit at ~{~D~^, ~} ms; ~A"
                                 limit-ms (mapcar #'first (reverse late)) summary)))
                ((not quiet)
                 (values :unobservable observed expected
                         (format nil "bytes arrived inside the ~D ms quiet boundary; ~A" quiet-ms summary)))
                ((not (input-parser-complete-p parser))
                 (values :unobservable observed expected
                         (format nil "the window ended inside an unfinished reply; ~A" summary)))
                ((< (length replies) requests)
                 (values :unobservable observed expected summary))
                (t (values :pass observed expected nil 1))))))))

(register-observation-kind :expect-reset-timing #'reset-timing-problem #'expect-reset-timing)
