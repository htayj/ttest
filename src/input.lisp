(in-package #:ttest)

(defun input-controls (octets)
  (let* ((parser (make-reply-parser)) (controls (feed-parser parser octets)))
    (when (and (input-parser-complete-p parser)
               (equalp octets (join-octets (mapcar #'control-raw controls))))
      (values controls t))))

(defun input-resize-report-p (expectation octets pixels)
  (multiple-value-bind (controls complete) (input-controls octets)
    (let* ((control (first controls))
           (params (and control (control-params control)))
           (bases (mapcar (lambda (p) (if (consp p) (first p) p)) params))
           (wanted-pixels (if (eq (getf (cdddr expectation) :pixels) :zero) '(0 0) pixels)))
      (and complete (= 1 (length controls))
           (match-reply '(:csi :final #\t) control)
           (= 5 (length params))
           (every (lambda (p) (if (consp p)
                                 (every (lambda (n) (or (null n) (typep n '(integer 0)))) p)
                                 (typep p '(integer 0)))) params)
           (every #'integerp bases)
           (= (first bases) 48) (plusp (second bases)) (plusp (third bases))
           (= (second bases) (second expectation)) (= (third bases) (third expectation))
           wanted-pixels (equal (cdddr bases) wanted-pixels)))))

(defun match-input (expectation octets &key pixels)
  (case (first expectation)
    (:bytes (equalp octets (coerce (rest expectation) '(vector (unsigned-byte 8)))))
    (:utf8 (equalp octets (sb-ext:string-to-octets (second expectation) :external-format :utf-8)))
    (:one-of (some (lambda (alternative) (match-input alternative octets :pixels pixels)) (rest expectation)))
    (:reports
     (multiple-value-bind (controls complete) (input-controls octets)
       (and complete (= (length controls) (length (rest expectation)))
            (every (lambda (pattern control)
                     (and (reply-control-p control) (match-reply pattern control)))
                   (rest expectation) controls))))
    (:resize-report (input-resize-report-p expectation octets pixels))
    (t (control-fail "Unknown input expectation"))))

(defstruct (input-transaction (:constructor %make-input-transaction))
  session (buffer (make-array 0 :element-type '(unsigned-byte 8) :adjustable t :fill-pointer 0))
  (actions nil) (io nil) (holds nil) (start (get-internal-real-time))
  (last-activity (get-internal-real-time)) (ended-p nil) cleanup-result (cleaning-p nil)
  (failure nil) (max-bytes 65536))

(defun input-record (transaction direction data)
  (setf (input-transaction-io transaction)
        (nconc (input-transaction-io transaction)
               (list (list :ms (round (* 1000 (/ (- (get-internal-real-time) (input-transaction-start transaction))
                                               internal-time-units-per-second)))
                           :direction direction :data data :cleanup (input-transaction-cleaning-p transaction))))))

(defun input-record-action-completion (transaction action ack)
  (let ((data (list :action action :ack ack)))
    (session-observe-io (input-transaction-session transaction) :control :data data
                        (input-transaction-cleaning-p transaction))
    (input-record transaction :control data)))

(defun input-check-active (transaction)
  (unless (and (not (input-transaction-ended-p transaction))
               (eq transaction (session-input-transaction (input-transaction-session transaction))))
    (control-fail "Input transaction is not active")))

(defun input-pump (transaction &optional (timeout 0))
  (input-check-active transaction)
  (let ((bytes (session-raw-read (input-transaction-session transaction) timeout)))
    (when (plusp (length bytes))
      (input-record transaction :rx bytes)
      (setf (input-transaction-last-activity transaction) (get-internal-real-time))
      (when (> (+ (length bytes) (length (input-transaction-buffer transaction)))
               (input-transaction-max-bytes transaction))
        (setf (input-transaction-failure transaction) :error)
        (control-fail "Raw input buffer overflow"))
      (map nil (lambda (byte) (vector-push-extend byte (input-transaction-buffer transaction))) bytes))
    bytes))

(defun input-boundary-query (session forms &key allow-focus-in)
  (unless (and (null (session-pending session))
               (input-parser-complete-p (session-decoder session)))
    (control-fail "Cannot establish a clean input boundary"))
  (multiple-value-bind (controls seen) (session-query session forms :all-controls t)
    (unless (and seen (null (session-pending session))
                 (input-parser-complete-p (session-decoder session))
                 (or (null controls)
                     (and allow-focus-in (= 1 (length controls))
                          (equalp #(27 91 73) (control-raw (first controls))))))
      (control-fail "Cannot establish a clean input boundary"))
    controls))

(defun session-input-begin (session)
  (when (session-input-transaction session) (control-fail "Nested input transaction"))
  (when (session-input-fault session) (control-fail "Input session requires instance destruction"))
  (handler-case
      (input-boundary-query session nil)
    (error (condition)
      (setf (session-input-fault session) (princ-to-string condition))
      (error condition)))
  (let ((transaction (%make-input-transaction :session session)))
    (setf (session-input-transaction session) transaction)
    (handler-case
        (progn
          (when (plusp (length (input-pump transaction))) (control-fail "Late bytes at input entry"))
          transaction)
      (error (condition)
        (setf (session-input-transaction session) nil
              (session-input-fault session) (princ-to-string condition))
        (error condition)))))

(defun input-action-capability (action)
  (case (getf action :kind)
    (:press (case (getf action :event) (:repeat :key-repeat) ((:hold-on :hold-off) :escape-hold) (otherwise :key)))
    (:keyboard-fixture :key)
    (:paste (ecase (getf action :selection) (:primary :paste-primary) (:clipboard :paste-clipboard)))
    (:mouse (if (eq (first (getf action :at)) :pixel) :mouse-pixel :mouse))
    (:focus :focus) (:resize :resize)))

(defgeneric transport-action-unavailable-reason (transport action)
  (:documentation "Why this transport cannot express ACTION before any input is sent, or NIL.")
  (:method (transport action)
    (declare (ignore transport action))
    nil))

(defun input-action-unavailable (session action)
  (let* ((controller (session-controller session))
         (transport (session-transport session))
         (capability (input-action-capability action))
         (inexpressible (and (null controller) (transport-action-unavailable-reason transport action))))
    (cond
      ((and controller capability (not (control-capability-p controller capability)))
       (list :status :unavailable :capability capability
             :reason (format nil "Controller action capability ~S is unavailable" capability)))
      ((and (null controller) (typep transport 'tty-transport))
       (list :status :unavailable :capability capability
             :reason "run through ttest e2e" :needs-interaction t))
      ((and (null controller) capability
            (not (member capability (transport-input-capabilities transport))))
       (list :status :unavailable :capability capability
             :reason (format nil "Library input capability ~S is unavailable" capability)))
      (inexpressible (list :status :unavailable :capability capability :reason inexpressible)))))

(defvar *press-only-observation* nil)

(defun input-core-compat-state (sample state group)
  ;; A core-only X client sees the locked layout as a compatibility
  ;; modifier. Require both the server's map and its live state immediately
  ;; before this event. A physically held copy of that modifier is ambiguous.
  (when (and (vectorp sample) (= 5 (length sample)))
    (let ((mask (aref sample 3)))
      (and (eql 1 group) (eql group (aref sample 0)) (eql group (aref sample 1))
           (typep state '(unsigned-byte 8)) (eql state (aref sample 2))
           (typep mask '(integer 1 255)) (zerop (logand state mask))
           (eql (logior state mask) (aref sample 4))
           (aref sample 4)))))

(defun input-press-only-events-p (observed)
  (let* ((stimulus (getf observed :stimulus)) (delivery (getf observed :delivery))
         (expected (getf stimulus :events)) (events (getf delivery :events))
         (compat (getf delivery :core-compat))
         (rows (getf delivery :deliveries)) (window (getf delivery :window)))
    (and (eq t (getf observed :focus)) (eq t (getf delivery :complete)) (eql 0 (getf delivery :unexpected))
         (plusp (length expected)) (= (length expected) (length events)) (typep window '(integer 1))
         (or (null compat)
             (and (equal "second-group" (getf stimulus :fixture)) (not (getf delivery :proved))
                  (vectorp compat) (= (length compat) (length events))
                  (loop for sample across compat for event across events
                        always (and (input-core-compat-state sample (aref event 4) (aref event 5))
                                    (= (aref sample 3) (aref (aref compat 0) 3))))))
         (= (length rows) (count 1 events :key (lambda (row) (aref row 1))))
         (loop for want across expected for event across events for i from 0
               for down = (aref event 1) for row = (find i rows :key (lambda (r) (aref r 0))) always
               (and (= (aref want 0) (aref event 0)) (= (aref want 1) down (aref event 3))
                    (if (= 1 down)
                        (and row (= window (aref row 1) (aref row 2)) (= 0 (aref row 5))
                             (= (aref event 2) (aref row 6))
                             (= (if compat (aref (aref compat i) 4) (aref event 4)) (aref row 3))
                             (= (if compat 0 (aref event 5)) (aref row 4)))
                        (not row)))))))

(defun input-verified-key-ack (ack)
  (let ((observed (getf ack :observed)))
    (cond ((or (not (eq :ok (getf ack :status))) (not (getf observed :stimulus))) ack)
          ((and *press-only-observation* (input-press-only-events-p observed))
           (if (eq :requires-x-release *press-only-observation*)
               (list :status :unavailable :observed observed :reason "The owned window does not select core KeyRelease events")
               ack))
          ((and (eq t (getf observed :focus)) (eq t (getf (getf observed :delivery) :proved))) ack)
          (t (list :status :unavailable :observed observed :reason "No passive delivery proof for the focused terminal")))))

(defun input-dispatch (transaction action)
  (let* ((session (input-transaction-session transaction))
         (controller (session-controller session))
         (kind (getf action :kind))
         (unavailable (input-action-unavailable session action)))
    (cond
      (unavailable unavailable)
      (controller
       (case kind
         (:focus (control-request controller :focus (list :target (getf action :target))))
         (:resize (control-request controller :resize (list :rows (getf action :rows) :cols (getf action :cols))))
         ((:release-all :finish-input :finish-case) (control-request controller kind nil))
         (:press (input-verified-key-ack (control-request controller :inject (list :action action))))
         (t (control-request controller :inject (list :action action)))))
      ((eq kind :finish-input) '(:status :ok :observed nil))
      (t (transport-inject (session-transport session) action)))))

(defun input-update-holds (transaction action &optional check-only)
  (let* ((kind (getf action :kind)) (event (getf action :event))
         (hold (case kind
                 (:press (list :key (getf action :key) (getf action :mods)))
                 (:mouse (when (getf action :button) (list :button (getf action :button))))))
         (held (and hold (member hold (input-transaction-holds transaction) :test #'equal))))
    (when hold
      (when (or (and (member event '(:up :repeat)) (not held))
                (and (eq event :down) held))
        (control-fail "Unmatched input hold/release/repeat"))
      (unless check-only
        (case event
          (:down (push hold (input-transaction-holds transaction)))
          (:up (setf (input-transaction-holds transaction)
                     (remove hold (input-transaction-holds transaction) :test #'equal))))))))

(defun session-input-action (transaction action)
  (input-check-active transaction)
  (input-update-holds transaction action t)
  (handler-case
      (let* ((session (input-transaction-session transaction))
             (resize (eq :resize (getf action :kind)))
             (external-resize (and (session-controller session) resize))
             (previous-dimensions (when resize (transport-dimensions (session-transport session))))
             (previous-epoch (session-geometry-epoch session))
             (*control-input-pump* (lambda () (input-pump transaction)))
             (ack (input-dispatch transaction action)))
        (when (and resize (eq :ok (getf ack :status)))
          (if external-resize
              (session-reconcile-external-resize session action ack previous-dimensions previous-epoch)
              (session-reconcile-library-geometry session ack previous-dimensions)))
        (input-pump transaction)
        (setf (input-transaction-last-activity transaction) (get-internal-real-time))
        (input-record-action-completion transaction action ack)
        (push (list :action action :ack ack) (input-transaction-actions transaction))
        (case (getf ack :status)
          (:ok (input-update-holds transaction action))
          (:unavailable (setf (input-transaction-failure transaction)
                              (if (getf ack :needs-interaction) :needs-interaction :unobservable)))
          (t (setf (input-transaction-failure transaction) :error)))
        ack)
    (error (condition) (setf (input-transaction-failure transaction) :error) (error condition))))

(defun vt100-flow-key-p (key modifiers)
  (and (member key '(:q :s)) (member :control modifiers)))

(defun vt100-flow-tap-byte (action)
  (when (and (eq :press (getf action :kind)) (eq :tap (getf action :event))
             (null (getf action :locks))
             (member (getf action :mods) '((:control) (:control :alt) (:control :shift)) :test #'equal))
    (case (getf action :key) (:q #x11) (:s #x13))))

(defvar *vt100-flow-byte* nil)
(defparameter *vt100-resume-action* '(:kind :press :key :q :mods (:control) :event :tap))

(defun call-with-vt100-flow-tap (session byte measure)
  ;; common/pty.c checks the slave's VSTART and VSTOP three times per
  ;; simulated second. Disable both while the host is quiet. IXON stays
  ;; set, so restoring the original characters also restores throttling.
  ;; A delay is not proof that the simulator noticed. Require the actual
  ;; DC1 or DC3 on the wire before accepting a comparison.
  (let* ((fd (tty-open-fd (session-transport session)))
         (saved (sb-posix:tcgetattr fd))
         (raw (sb-posix:tcgetattr fd))
         (chars (sb-posix:termios-cc raw)))
    (flet ((check (stage expected)
             (let* ((current (sb-posix:tcgetattr fd)) (cc (sb-posix:termios-cc current)))
               (unless (and (logtest sb-posix:ixon (sb-posix:termios-iflag current))
                            (not (logtest (logior sb-posix:icanon sb-posix:echo sb-posix:isig)
                                          (sb-posix:termios-lflag current)))
                            (= (sb-posix:termios-iflag current) (sb-posix:termios-iflag saved))
                            (= (sb-posix:termios-lflag current) (sb-posix:termios-lflag saved))
                            (equalp cc (sb-posix:termios-cc expected)))
                 (control-fail "Unexpected VT100 tty settings at ~A" stage))
               (session-observe-io session :control :data
                                   (list :vt100-flow stage :ixon t :vstart (aref cc sb-posix:vstart)
                                         :vstop (aref cc sb-posix:vstop)) nil))))
      (unless (and (= #x11 (aref chars sb-posix:vstart)) (= #x13 (aref chars sb-posix:vstop)))
        (control-fail "VT100 input did not start with XON/XOFF enabled"))
      (check :before saved)
      (setf (aref chars sb-posix:vstart) 0 (aref chars sb-posix:vstop) 0
            (sb-posix:termios-cc raw) chars)
      (unwind-protect
           (progn
             (sb-posix:tcsetattr fd sb-posix:tcsanow raw)
             (sleep 1)
             (check :tap raw)
             (multiple-value-prog1 (let ((*vt100-flow-byte* byte)) (funcall measure))
               (check :after raw)))
        (sb-posix:tcsetattr fd sb-posix:tcsanow saved)
        (sleep 0.7)
        (check :restored saved)))))

(defvar *kitty-reset-input* nil)

(defun kitty-reset-action-p (action)
  (let ((mods (getf action :mods)))
    (and (eq :press (getf action :kind)) (eq :delete (getf action :key))
         (eq :tap (getf action :event)) (not (getf action :locks))
         (= 2 (length mods)) (subsetp '(:control :shift) mods))))

(defun restore-input-after-reset (transport)
  ;; Kitty's clear_terminal reset calls Child.reset_termios_state on the
  ;; master. Canonical input then withholds both key bytes and DA1. Use
  ;; TCSANOW on our own slave, never TCSAFLUSH or a synthetic newline.
  (let* ((fd (tty-open-fd transport)) (state (sb-posix:tcgetattr fd)))
    (when (logtest sb-posix:icanon (sb-posix:termios-lflag state))
      (sb-posix:tcsetattr fd sb-posix:tcsanow (make-raw-termios state (tty-transport-flow-control transport)))
      (when (logtest sb-posix:icanon (sb-posix:termios-lflag (sb-posix:tcgetattr fd)))
        (control-fail "The terminal reset left input in canonical mode"))
      t)))

(defun input-collect-quiet (transaction timeout-ms quiet-ms)
  (let* ((deadline (deadline-after (/ timeout-ms 1000)))
         (transport (session-transport (input-transaction-session transaction)))
         (reset (and *kitty-reset-input* (typep transport 'tty-transport)
                     (kitty-reset-action-p (getf (first (input-transaction-actions transaction)) :action)))))
    (loop
      ;; Wait for the full quiet interval after a change, within the
      ;; original deadline. The application may react after the X event.
      (when (and reset (restore-input-after-reset transport))
        (setf (input-transaction-last-activity transaction) (get-internal-real-time)))
      (input-pump transaction (min 0.005 (seconds-until deadline)))
      (let ((quiet (/ (- (get-internal-real-time) (input-transaction-last-activity transaction))
                      internal-time-units-per-second)))
        (when (>= quiet (/ quiet-ms 1000)) (return t)))
      (unless (plusp (seconds-until deadline))
        (setf (input-transaction-failure transaction) :error)
        (control-fail "Input did not become quiet before deadline"))
      (sleep 0.001))))

(defun input-measured-pixels (session)
  (let* ((dimensions (transport-dimensions (session-transport session)))
         (pixels (or (and (session-controller session)
                          (controller-text-pixels (session-controller session)))
                     (and (getf dimensions :pixel-height) (getf dimensions :pixel-width)
                          (list (getf dimensions :pixel-height) (getf dimensions :pixel-width)))
                     (getf (session-probe-result session) :text-pixels))))
    (when (and (listp pixels) (= 2 (length pixels))
               (every (lambda (n) (typep n '(integer 0))) pixels))
      pixels)))

(defun session-input-expect (transaction expectation timeout-ms quiet-ms max-bytes)
  (input-check-active transaction)
  (unless (and (<= 1 timeout-ms 5000) (<= 10 quiet-ms 1000) (<= quiet-ms timeout-ms) (<= 0 max-bytes 65536))
    (control-fail "Invalid input observation bounds"))
  (setf (input-transaction-max-bytes transaction) max-bytes)
  (when (> (length (input-transaction-buffer transaction)) max-bytes)
    (setf (input-transaction-failure transaction) :error)
    (control-fail "Raw input exceeds segment bound"))
  (input-collect-quiet transaction timeout-ms quiet-ms)
  (let* ((session (input-transaction-session transaction))
         (actual (copy-seq (input-transaction-buffer transaction)))
         (reconciled (session-finish-geometry session))
         (pixels (input-measured-pixels session))
         (missing-pixels (and (eq (first expectation) :resize-report)
                             (eq (getf (cdddr expectation) :pixels) :measured) (null pixels)))
         (missing-flow (and *vt100-flow-byte* (not (find *vt100-flow-byte* actual))))
         (outcome (or (input-transaction-failure transaction)
                      (cond ((or missing-flow missing-pixels (null expectation)) :unobservable)
                            ((match-input expectation actual :pixels pixels) :pass)
                            (t :fail)))))
    (declare (ignore reconciled))
    (setf (fill-pointer (input-transaction-buffer transaction)) 0
          (input-transaction-max-bytes transaction) 65536)
    (when (eq outcome :fail) (setf (input-transaction-failure transaction) :fail))
    (append (list :outcome outcome :expected expectation :actual actual
                  :actions (reverse (input-transaction-actions transaction)) :timeout-ms timeout-ms :quiet-ms quiet-ms)
            (when missing-flow
              (list :reason "The serial input did not confirm delivery of the flow control byte")))))

(defun vt100-resume-p (transaction)
  (and (eql #x13 *vt100-flow-byte*)
       (session-controller (input-transaction-session transaction))
       (let ((tap (first (input-transaction-actions transaction))))
         (and (eq :ok (getf (getf tap :ack) :status))
              (eql #x13 (vt100-flow-tap-byte (getf tap :action)))))))

(defun check-vt100-resume (transaction ack)
  ;; The comparison is closed and its bytes have been consumed. Require
  ;; a separately delivered Ctrl+Q and only its DC1 in the cleanup buffer.
  (let* ((session (input-transaction-session transaction))
         (actual (copy-seq (input-transaction-buffer transaction)))
         (observed (getf ack :observed)))
    (session-observe-io session :control :data
                        (list :vt100-flow :resume :action *vt100-resume-action* :ack ack :actual actual) t)
    (unless (and (eq :ok (getf ack :status)) (eq t (getf observed :focus))
                 (equal "q" (getf (getf observed :stimulus) :action-key))
                 (eq t (getf (getf observed :delivery) :proved)) (equalp #(17) actual))
      (control-fail "Could not verify Ctrl+Q after the VT100 Ctrl+S tap"))
    (setf (fill-pointer (input-transaction-buffer transaction)) 0)))

(defun session-input-end (transaction)
  (when (input-transaction-ended-p transaction)
    (return-from session-input-end (input-transaction-cleanup-result transaction)))
  (let* ((session (input-transaction-session transaction))
         (leaked nil) (reason nil)
         (*control-input-pump* (lambda () (input-pump transaction))))
    (unwind-protect
         (handler-case
             (progn
               (setf (input-transaction-cleaning-p transaction) t (input-transaction-max-bytes transaction) 65536)
               (when (and (input-transaction-holds transaction) (not (input-transaction-failure transaction)))
                 (setf leaked t reason "Held input escaped the block"))
               (let* ((resume (vt100-resume-p transaction))
                      (ack (input-dispatch transaction
                                           (list :kind (if (or leaked (input-transaction-holds transaction)
                                                              (member (input-transaction-failure transaction) '(:fail :error)))
                                                           :release-all :finish-input)))))
                 (unless (eq (getf ack :status) :ok)
                   (setf leaked t reason (or (getf ack :reason) "Input cleanup unavailable")))
                 (setf (input-transaction-last-activity transaction) (get-internal-real-time))
                 (input-collect-quiet transaction 1000 (if resume 300 100))
                 (when resume (check-vt100-resume transaction ack)))
               (when (plusp (length (input-transaction-buffer transaction)))
                 (setf leaked t reason (or reason "Late input arrived after the final segment")))
               (unless leaked
                 (setf (session-input-transaction session) nil
                       (session-unanswered session) nil)
                 (let ((*control-input-pump* nil))
                   (multiple-value-bind (replies seen) (session-query session nil)
                     (unless (and seen (null replies) (null (session-pending session))
                                  (input-parser-complete-p (session-decoder session)))
                       (setf leaked t reason "Input resynchronization failed"))))))
           (error (condition)
             (setf leaked t reason (princ-to-string condition))
             (let ((*control-input-pump* (lambda () (ignore-errors (input-pump transaction)))))
               (ignore-errors (input-dispatch transaction '(:kind :release-all))))))
      (setf (session-input-transaction session) nil (input-transaction-ended-p transaction) t))
    (when (or leaked (eq (input-transaction-failure transaction) :error))
      (setf (session-input-fault session) (or reason "Input transaction failed")))
    (setf (input-transaction-cleanup-result transaction)
          (list :outcome (if leaked :error :pass) :leaked leaked :reason reason))))

