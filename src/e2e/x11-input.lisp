(in-package #:ttest)

(defparameter *e2e-x11-extended-fixture-keys*
  (append (loop for n from 13 to 35 collect (intern (format nil "F~D" n) :keyword))
          '(:kp-separator :hyper-left :meta-left :media-play-pause)))

(defun e2e-x11-extended-fixture-key-p (key)
  (and (member key *e2e-x11-extended-fixture-keys*) t))

(defparameter *e2e-x11-baseline-setxkbmap-argv*
  '("setxkbmap" "-layout" "us" "-option" "" "-option" "srvrkeys:none"))

(defparameter *e2e-x11-keyboard-fixtures*
  '((:hyper-meta :keymap "hyper-meta.xkb")
    (:extended-keys :keymap "extended-keys.xkb")
    (:second-group :keymap "second-group.xkb" :locked-group 1)
    (:autorepeat :repeat (:key :escape :delay 250 :interval 50))
    (:multi-codepoint
     :gap "An X11 key event carries one keysym and XKB keymaps cannot bind a string; committing several code points from one key needs an input method or compose sequence, which is more than one key event")))

(defun e2e-x11-key-designation (key)
  (cdr (assoc key *control-xkb-key-symbols*)))

(defmethod e2e-extended-key-mapped-p ((adapter symbol) key modifiers)
  (let ((registration (gethash adapter *e2e-adapters*)))
    (and registration (eq :x11 (getf registration :display)) (not (eq adapter :vt100))
         (e2e-x11-key-designation key)
         (every (lambda (mod) (assoc mod *control-xkb-chord-keys*)) modifiers)
         t)))

(defun e2e-x11-owner (context)
  (or (e2e-context-value context :xinput-owner) context))

(defun e2e-x11-read-reply (line operation)
  (let ((form (handler-case (let ((*read-eval* nil) (*package* (find-package :common-lisp)))
                              (read-from-string line))
                (error () nil))))
    (unless (and (proper-list-p form) (evenp (length form))
                 (loop for key in form by #'cddr always (keywordp key)))
      (control-fail "Malformed X11 helper reply to ~A" operation))
    form))

(defun e2e-x11-request-form (context args)
  (e2e-x11-read-reply (e2e-x11-request context args) (first args)))

(defun e2e-x11-xkb-state (context)
  (let ((state (e2e-x11-request-form context '("xkb-state"))))
    (unless (and (recognized-plist-p state '(:mods :base-mods :latched-mods :locked-mods :group :base-group
                                             :latched-group :locked-group :num-lock-mask))
                 (loop for (nil value) on state by #'cddr always (typep value '(integer 0 255))))
      (control-fail "Invalid XKB state reply"))
    state))

(defun e2e-x11-keyboard-digest (context)
  (let ((digest (e2e-x11-request-form context '("keyboard-digest"))))
    (unless (and (recognized-plist-p digest '(:sha256 :repeat-keys :repeat-delay :repeat-interval :per-key-repeat :groups))
                 (sha256-string-p (getf digest :sha256))
                 (stringp (getf digest :per-key-repeat)) (= 64 (length (getf digest :per-key-repeat))))
      (control-fail "Invalid keyboard digest reply"))
    digest))

(defun e2e-x11-keyboard-state (context)
  (let ((digest (e2e-x11-keyboard-digest context)) (state (e2e-x11-xkb-state context)))
    (list :sha256 (getf digest :sha256) :repeat-keys (getf digest :repeat-keys)
          :repeat-delay (getf digest :repeat-delay) :repeat-interval (getf digest :repeat-interval)
          :per-key-repeat (getf digest :per-key-repeat) :groups (getf digest :groups)
          :locked-mods (getf state :locked-mods) :locked-group (getf state :locked-group)
          :latched-mods (getf state :latched-mods) :base-mods (getf state :base-mods))))

(defvar *e2e-calibration-keymap* nil)

(defun e2e-x11-levels (context keycode group)
  (if *e2e-calibration-keymap*
      (e2e-display-value (list :levels *e2e-calibration-keymap* group keycode)
                         (lambda () (e2e-x11-read-levels context keycode group)))
      (e2e-x11-read-levels context keycode group)))

(defun e2e-x11-read-levels (context keycode group)
  (let ((reply (e2e-x11-request-form context (list "levels" keycode group))))
    (unless (and (recognized-plist-p reply '(:keycode :group :modmap :num-lock-mask :levels))
                 (eql keycode (getf reply :keycode)) (eql group (getf reply :group))
                 (typep (getf reply :modmap) '(integer 0 255))
                 (typep (getf reply :num-lock-mask) '(integer 0 255))
                 (proper-list-p (getf reply :levels)) (= 5 (length (getf reply :levels))))
      (control-fail "Invalid key level reply"))
    reply))

(defun e2e-x11-level-name (levels state)
  (second (second (assoc state (getf levels :levels)))))

(defun e2e-x11-active-fixture (context)
  (first (e2e-context-value (e2e-x11-owner context) :x11-fixture)))

(defun e2e-x11-calibrate-key (context key)
  (let ((designation (e2e-x11-key-designation key)))
    (unless designation (return-from e2e-x11-calibrate-key (values nil "no X11 key designation")))
    (destructuring-bind (name &optional num-lock) designation
      (let* ((found (e2e-x11-request-form context (list "find" name 0)))
             (codes (getf found :keycodes)))
        (unless (and (recognized-plist-p found '(:keysym :group :keycodes)) (proper-list-p codes)
                     (every (lambda (code) (typep code '(integer 8 255))) codes))
          (control-fail "Invalid keysym search reply"))
        (unless codes
          (return-from e2e-x11-calibrate-key
            (values nil (format nil "keysym ~A is on no key at the base level of the active keyboard policy" name))))
        (let* ((keycode (first codes))
               (levels (e2e-x11-levels context keycode 0))
               (group (getf (e2e-x11-xkb-state context) :group))
               (active (if (zerop group) levels (e2e-x11-levels context keycode group)))
               (mask (getf levels :num-lock-mask)))
          (unless (equal name (e2e-x11-level-name levels 0))
            (return-from e2e-x11-calibrate-key
              (values nil (format nil "keycode ~D does not translate to ~A at the base level" keycode name))))
          (when (and num-lock (or (zerop mask) (not (equal num-lock (e2e-x11-level-name levels mask)))))
            (return-from e2e-x11-calibrate-key
              (values nil (format nil "keycode ~D does not produce ~A with Num Lock" keycode num-lock))))
          (list :key key :keysym name :keysym-code (getf found :keysym) :keycode keycode :candidates codes
                :modmap (getf levels :modmap) :num-lock-mask mask :levels (getf levels :levels)
                :group group :active-levels (getf active :levels) :fixture (e2e-x11-active-fixture context)))))))

(defun e2e-x11-calibration (context key)
  (let* ((owner (e2e-x11-owner context))
         (cache (or (e2e-context-value owner :x11-calibration)
                    (setf (e2e-context-value owner :x11-calibration) (make-hash-table)))))
    (multiple-value-bind (entry present) (gethash key cache)
      (unless present
        (setf entry (multiple-value-bind (record reason) (e2e-x11-calibrate-key context key) (cons record reason))
              (gethash key cache) entry))
      (values (car entry) (cdr entry)))))

(defun e2e-x11-chord-calibration (context mod)
  (let ((reasons nil))
    (dolist (key (cdr (assoc mod *control-xkb-chord-keys*))
                 (values nil (format nil "no key carries ~(~A~) under the active keyboard policy (~{~A~^; ~})"
                                     mod (reverse reasons))))
      (multiple-value-bind (record reason) (e2e-x11-calibration context key)
        (if record (return (values record nil)) (push reason reasons))))))

(defun e2e-x11-action-events (context action)
  (let ((roles nil))
    (flet ((resolve (role key calibration reason)
             (unless calibration
               (return-from e2e-x11-action-events
                 (values nil (format nil "no admitted stimulus on this adapter for ~(~A~): ~A" key reason))))
             (push (list role calibration) roles)
             calibration))
      (let* ((locks (loop for lock in (getf action :locks)
                          collect (multiple-value-call #'resolve lock lock (e2e-x11-calibration context lock))))
             (mods (loop for mod in (getf action :mods)
                         collect (multiple-value-call #'resolve mod mod (e2e-x11-chord-calibration context mod))))
             (main (multiple-value-call #'resolve :key (getf action :key)
                     (e2e-x11-calibration context (getf action :key))))
             (event (getf action :event :tap)))
        (flet ((tap (record) (list (list record :down :lock) (list record :up :lock))))
          (values (append (loop for record in locks append (tap record))
                          (loop for record in mods collect (list record :down :modifier))
                          (unless (eq event :up) (list (list main :down :key)))
                          (unless (eq event :down) (list (list main :up :key)))
                          (loop for record in (reverse mods) collect (list record :up :modifier))
                          (loop for record in (reverse locks) append (tap record)))
                  (reverse roles)))))))

(defun e2e-x11-record-path (context)
  (merge-pathnames "xrecord.lisp" (e2e-context-value (e2e-x11-owner context) :work-directory)))

(defun e2e-x11-record-pump (context)
  (let* ((owner (e2e-x11-owner context))
         (path (e2e-x11-record-path owner))
         (offset (e2e-context-value owner :x11-record-offset 0))
         (records (or (e2e-context-value owner :x11-record-events)
                      (setf (e2e-context-value owner :x11-record-events)
                            (make-array 64 :adjustable t :fill-pointer 0)))))
    (when (probe-file path)
      (with-open-file (in path :external-format :latin-1)
        (file-position in offset)
        (let* ((text (make-string (- (file-length in) offset)))
               (count (read-sequence text in))
               (end (position #\Newline text :end count :from-end t)))
          (when end
            (dolist (line (e2e-x11-lines (subseq text 0 (1+ end))))
              (let ((form (handler-case (let ((*read-eval* nil) (*package* (find-package :common-lisp)))
                                          (read-from-string line))
                            (error () (control-fail "Malformed passive X11 record")))))
                (unless (and (consp form) (member (first form) '(:ready :device :delivered :error))
                             (evenp (length (rest form))))
                  (control-fail "Malformed passive X11 record"))
                (when (eq :error (first form)) (control-fail "Passive X11 observer failed: ~S" form))
                (vector-push-extend form records)))
            (setf (e2e-context-value owner :x11-record-offset) (+ offset end 1))))))
    records))

(defun e2e-x11-start-record (context)
  (let* ((path (e2e-x11-record-path context))
         (pin (if (e2e-context-value context :render-policy)
                  (find "ttest-e2e-xrecord" (getf (e2e-policy-data context) :helper-pins)
                        :key (lambda (pin) (getf pin :program)) :test #'equal)
                  (e2e-program-pin "ttest-e2e-xrecord"))))
    (unless pin (control-fail "Passive X11 observer missing from render policy"))
    (when (e2e-context-value context :x11-record-process) (control-fail "Passive X11 observer already running"))
    (setf (e2e-context-value context :x11-record-process)
          (e2e-launch-owned-program (list (getf pin :file) "7200") :output path
                                    :error-output (merge-pathnames "xrecord.stderr" (e2e-context-value context :work-directory))))
    (e2e-calibration-wait (lambda () (find :ready (e2e-x11-record-pump context) :key #'first)) 5)))

(defun e2e-x11-stop-record (context)
  (let ((process (e2e-context-value context :x11-record-process)))
    (when process
      (e2e-stop-process process)
      (setf (e2e-context-value context :x11-record-process) nil))))

(defun e2e-x11-record-mark (context)
  (unless (e2e-context-value (e2e-x11-owner context) :x11-record-process)
    (control-fail "No passive X11 observer for this instance"))
  (unless (uiop:process-alive-p (e2e-context-value (e2e-x11-owner context) :x11-record-process))
    (control-fail "Passive X11 observer exited"))
  (length (e2e-x11-record-pump context)))

(defun e2e-x11-occurrence-deliveries (delivered identity occurrence)
  (let ((streams nil))
    (dolist (d delivered)
      (when (equal identity (list (getf d :keycode) (getf d :event) (getf d :time)))
        (let* ((key (list (getf d :client) (getf d :route) (getf d :window)))
               (stream (assoc key streams :test #'equal)))
          (if stream (push d (cdr stream)) (push (list key d) streams)))))
    (loop for (nil . items) in (reverse streams)
          for item = (nth occurrence (reverse items))
          when item collect item)))

(defun e2e-x11-delivered-state (delivered device key)
  (getf (if (eq :xi2-header (getf delivered :route)) device delivered) key))

(defun e2e-x11-route-number (row)
  (ecase (getf row :route) (:core 0) (:xi2 1) (:xi2-header 2)))

(defun e2e-x11-delivery-state-p (delivered device expected)
  (let ((sample (getf expected :core-compat)) (state (getf expected :state)) (group (getf expected :group)))
    (if sample
        (and (eq :core (getf delivered :route)) (eql 0 (getf delivered :group))
             (eql (getf delivered :state) (input-core-compat-state sample state group))
             (integerp (getf delivered :state)))
        (and (eql (e2e-x11-delivered-state delivered device :state) state)
             (eql (e2e-x11-delivered-state delivered device :group) group)))))

(defun e2e-x11-match-delivery (records injected window &key repeat-keycode)
  (let ((devices (remove :device records :key #'first :test-not #'eq))
        (delivered (mapcar #'rest (remove :delivered records :key #'first :test-not #'eq)))
        (compat (getf (first injected) :core-compat))
        (pending injected) (bound nil) (repeats 0) (unexpected 0) (held nil))
    (dolist (device devices)
      (let* ((plist (rest device)) (code (getf plist :keycode)) (event (getf plist :event)) (next (first pending)))
        (cond ((and next (eql code (getf next :keycode)) (eq event (getf next :event)))
               ;; Check the raw XKB device state even on the releases that
               ;; the core-only window did not select.
               (when (and compat
                          (not (and (eql (getf plist :state) (getf next :state))
                                    (eql (getf plist :group) (getf next :group)))))
                 (incf unexpected))
               (push (cons (pop pending) plist) bound)
               (if (eq event :down) (push code held) (setf held (remove code held))))
              ((and repeat-keycode (eql code repeat-keycode) (eq event :down) (member code held))
               (incf repeats))
              (t (incf unexpected)))))
    (let* ((rows nil) (deliveries nil) (repeat-deliveries 0) (matched nil) (index -1)
           (events
             (loop with seen = nil
                   for (expected . device) in (reverse bound)
                   for identity = (list (getf device :keycode) (getf device :event) (getf device :time))
                   for matches = (e2e-x11-occurrence-deliveries delivered identity (count identity seen :test #'equal))
                   for terminal = (remove-if-not (lambda (d) (eql window (getf d :top))) matches)
                   for elsewhere = (remove-if (lambda (d) (eql window (getf d :top))) matches)
                   for state-ok = (every (lambda (d) (e2e-x11-delivery-state-p d device expected)) terminal)
                   for ok = (and terminal (null elsewhere) state-ok
                                 (every (lambda (d) (and (not (getf d :synthetic)) (integerp (getf d :client))
                                                         (eql (getf d :owner-client) (getf d :client)))) terminal))
                   do (incf index)
                      (push identity seen)
                      (dolist (d matches)
                        (push d matched)
                        (push (vector index (getf d :top) (getf d :window) (e2e-x11-delivered-state d device :state)
                                      (e2e-x11-delivered-state d device :group)
                                      (e2e-x11-route-number d) (getf d :time))
                              deliveries))
                   collect (vector (getf device :keycode) (if (eq :down (getf device :event)) 1 0)
                                   (getf device :time) (if ok 1 0) (getf expected :state) (getf expected :group))
                   do (push ok rows))))
      (when repeat-keycode
        (setf repeat-deliveries
              (count-if (lambda (d) (and (eql (getf d :keycode) repeat-keycode) (eq :down (getf d :event))
                                         (eql window (getf d :top))
                                         (notany (lambda (b) (and (eql (getf (cdr b) :time) (getf d :time))
                                                                  (eql (getf (cdr b) :keycode) repeat-keycode)))
                                                 bound)))
                        delivered)))
      (incf unexpected (length (set-difference delivered matched :test #'eq)))
      (list* :window window
            :proved (and (not compat) (null pending) (zerop unexpected) (= (length rows) (length injected)) (every #'identity rows)
                         (consp deliveries)
                         t)
            :complete (null pending) :unexpected unexpected :repeats repeats :repeat-deliveries repeat-deliveries
            :events (coerce events 'vector) :deliveries (coerce (nreverse deliveries) 'vector)
            (when compat (list :core-compat (map 'vector (lambda (step) (getf step :core-compat)) injected)))))))

(defun e2e-x11-delivery-ready-p (result expected-deliveries)
  (and (getf result :complete)
       (ecase expected-deliveries
         (:all
          (loop for i below (length (getf result :events))
                always (find i (getf result :deliveries) :key (lambda (row) (aref row 0)))))
         (:press-only
          (loop for event across (getf result :events) for i from 0
                always (or (zerop (aref event 1))
                           (find i (getf result :deliveries) :key (lambda (row) (aref row 0))))))
         (:none t))))

(defun e2e-x11-delivery (context mark injected window &key (timeout 2) repeat-keycode (expected-deliveries :all))
  (let ((deadline (deadline-after timeout)) (result nil))
    (loop
      (let* ((records (coerce (subseq (e2e-x11-record-pump context) mark) 'list)))
        (setf result (e2e-x11-match-delivery records injected window :repeat-keycode repeat-keycode))
        (when (e2e-x11-delivery-ready-p result expected-deliveries)
          (sleep (if (eq expected-deliveries :none) 0.1 0.05))
          (return (e2e-x11-match-delivery (coerce (subseq (e2e-x11-record-pump context) mark) 'list)
                                          injected window :repeat-keycode repeat-keycode)))
        (unless (plusp (seconds-until deadline)) (return result))
        (sleep 0.005)))))

(defun e2e-x11-keycode-device (context keycode down)
  (e2e-x11-device context :key keycode down))

(defun e2e-x11-repeat-keycode (context)
  (let ((fixture (e2e-context-value (e2e-x11-owner context) :x11-fixture)))
    (when (eq :autorepeat (first fixture)) (getf (rest fixture) :keycode))))

(defun e2e-x11-lock-mask (record)
  (if (eq (getf record :key) :caps-lock) 2 (getf record :num-lock-mask)))

(defun e2e-x11-window-number (context)
  (let ((id (getf (e2e-context-value context :window) :id)))
    (or (and (stringp id) (every #'digit-char-p id) (plusp (length id)) (parse-integer id))
        (and (integerp id) id)
        (control-fail "No X11 window number for delivery matching"))))

(defun e2e-x11-core-compat (context state group)
  (let* ((reply (e2e-x11-request-form context '("xkb-core-compat")))
         (keys '(:group :locked-group :mods :mask :compat-state))
         (sample (map 'vector (lambda (key) (getf reply key)) keys)))
    (unless (and (recognized-plist-p reply keys) (input-core-compat-state sample state group))
      (control-fail "Cannot establish the core client's locked XKB group: ~S" reply))
    sample))

(defun e2e-x11-inject (context events &key (window (e2e-x11-window-number context)))
  (let* ((state (e2e-x11-xkb-state context))
         (locked (getf state :locked-mods))
         (group (getf state :group))
         (compat (and (eq :core-press-only (e2e-context-value context :x11-key-selection))
                      (eq :second-group (e2e-x11-active-fixture context))
                      (not (e2e-context-value context :xinput-owner))))
         (mark (e2e-x11-record-mark context))
         (taps (make-hash-table)) (held-keys nil)
         (initial-mask (logior (getf state :base-mods) (getf state :latched-mods)))
         (injected nil) (lock-proofs nil))
    (dolist (step events)
      (destructuring-bind (record event role) step
        (let ((keycode (getf record :keycode)) (lock-mask (e2e-x11-lock-mask record)))
          (when (and (eq role :lock) (eq event :down))
            (unless (and (plusp lock-mask)
                         (eq (zerop (gethash keycode taps 0)) (zerop (logand locked lock-mask))))
              (control-fail "Lock ~(~A~) was not in its expected state during the compound action" (getf record :key))))
          (push (list :keycode keycode :event event :group group
                      :state (reduce #'logior held-keys :key #'cdr :initial-value (logior initial-mask locked)))
                injected)
          (when compat
            (setf (getf (first injected) :core-compat)
                  (e2e-x11-core-compat context (getf (first injected) :state) group)))
          ;; Keep the whole chord inside one passive delivery check.
          (when (and *e2e-x11-modifier-settle-ms* (eq role :key) (eq event :down))
            (sleep (/ *e2e-x11-modifier-settle-ms* 1000)))
          (e2e-x11-keycode-device context keycode (eq event :down))
          (when (eq role :key)
            (let ((delay (if (eq event :down) *e2e-x11-tap-hold-ms* *e2e-x11-modifier-settle-ms*)))
              (when delay (sleep (/ delay 1000)))))
          (if (eq event :down)
              (pushnew (cons keycode (getf record :modmap)) held-keys :key #'car)
              (if (assoc keycode held-keys)
                  (setf held-keys (remove keycode held-keys :key #'car))
                  (setf initial-mask (logandc2 initial-mask (getf record :modmap)))))
          (when (and (eq role :lock) (eq event :up))
            (let ((count (incf (gethash keycode taps 0)))
                  (after (getf (e2e-x11-xkb-state context) :locked-mods)))
              (push (list locked after) lock-proofs)
              (unless (eq (oddp count) (plusp (logand after lock-mask)))
                (control-fail "Server lock state did not follow the compound lock action"))
              (setf locked after))))))
    (values mark (nreverse injected) (nreverse lock-proofs) window)))

(defun e2e-x11-stimulus-record (context action roles events lock-proofs)
  (list :instance (e2e-context-value (e2e-x11-owner context) :run-id)
        :ordinal (e2e-context-value (e2e-x11-owner context) :x11-action-ordinal 0)
        :fixture (let ((fixture (e2e-x11-active-fixture context))) (when fixture (control-enum-name fixture)))
        :keys (map 'vector (lambda (role)
                             (destructuring-bind (name record) role
                               (vector (control-enum-name name) (control-enum-name (getf record :key))
                                       (getf record :keycode) (getf record :keysym-code) (getf record :modmap))))
                   roles)
        :events (map 'vector (lambda (step) (vector (getf (first step) :keycode) (if (eq (second step) :down) 1 0)))
                     events)
        :locks (map 'vector (lambda (proof) (coerce proof 'vector)) lock-proofs)
        :action-key (control-enum-name (getf action :key))))

(defun e2e-x11-press (context action)
  ;; Sending a key we cannot passively prove would leave unread bytes on the
  ;; PTY when :expect-input is skipped. The calibration receiver has its own
  ;; window and core event selection.
  (when (and (not *e2e-preflight-ascii*)
             (eq :none (e2e-context-value context :x11-key-selection)))
    (return-from e2e-x11-press
      '(:status :unavailable :observed nil
        :reason "No passive delivery proof for the focused terminal")))
  (when (member (getf action :event) '(:hold-on :hold-off))
    (return-from e2e-x11-press
      (let ((target (e2e-context-value context :x11-hold-target)))
        (if (and target (getf (e2e-ready-capabilities context) :escape-hold))
            (e2e-x11-held-escape context action :paired :auto :target target)
            '(:status :unavailable :observed nil :reason "No independent held Escape calibration")))))
  (when (eq (getf action :event) :repeat)
    (return-from e2e-x11-press '(:status :unavailable :observed nil :reason "Server repeats are observable during a verified hold; no terminal repeat action or PTY report has been admitted")))
  (when (and (e2e-x11-extended-fixture-key-p (getf action :key))
             (null (e2e-context-value context :xinput-owner))
             (null (e2e-x11-active-fixture context))
             (e2e-context-value (e2e-x11-owner context) :x11-keyboard-baseline)
             (null (e2e-context-value context :x11-held-keys)))
    (let ((ack (e2e-x11-install-fixture context :extended-keys)))
      (unless (eq :ok (getf ack :status))
        (return-from e2e-x11-press ack))))
  (multiple-value-bind (events roles) (e2e-x11-action-events context action)
    (unless events (return-from e2e-x11-press (list :status :unavailable :observed nil :reason roles)))
    (let ((completed nil))
      (unwind-protect
           (multiple-value-bind (mark injected lock-proofs window) (e2e-x11-inject context events)
             (let ((delivery (e2e-x11-delivery
                              context mark injected window
                              :repeat-keycode (e2e-x11-repeat-keycode context)
                              :expected-deliveries
                              (if (e2e-context-value context :xinput-owner)
                                  :all
                                  (case (e2e-context-value (e2e-x11-owner context) :x11-key-selection)
                                    (:core-press-only :press-only)
                                    (:none :none)
                                    (t :all))))))
               (setf completed t)
               (list :status :ok
                     :observed (list :focus (e2e-x11-focused-p context)
                                     :stimulus (e2e-x11-stimulus-record context action roles events lock-proofs)
                                     :delivery delivery))))
        (unless completed (ignore-errors (e2e-x11-release-all context)))))))

(defun e2e-x11-modifier-keycode (context mod)
  (multiple-value-bind (record reason) (e2e-x11-chord-calibration context mod)
    (unless record (control-fail "X11 modifier ~(~A~) is not calibrated: ~A" mod reason))
    (getf record :keycode)))

(defun e2e-x11-named-keycode (context key)
  (multiple-value-bind (record reason) (e2e-x11-calibration context key)
    (unless record (control-fail "X11 key ~(~A~) is not calibrated: ~A" key reason))
    (getf record :keycode)))

(defun e2e-x11-release-keycodes (keycodes)
  (when keycodes
    (let* ((helper (or (find-if (lambda (directory) (probe-file (merge-pathnames "ttest-e2e-xinput" directory)))
                                (mapcar #'uiop:ensure-directory-pathname
                                        (uiop:split-string (uiop:getenv "PATH") :separator ":")))
                       (control-fail "Missing X11 input helper for release")))
           (output (uiop:run-program (list (namestring (merge-pathnames "ttest-e2e-xinput" helper)))
                                     :input (make-string-input-stream
                                             (format nil "~{keycode up ~D~%~}" keycodes))
                                     :output :string :error-output nil)))
      (unless (= (length keycodes) (count "ok" (e2e-x11-lines output) :test #'equal))
        (control-fail "X11 keycode release was not acknowledged")))))

(defun e2e-x11-baseline-path (context)
  (e2e-context-value (e2e-x11-owner context) :keyboard-baseline))

(defun e2e-x11-check-keyboard-baseline (context)
  (let ((state (e2e-x11-keyboard-state context)) (path (e2e-x11-baseline-path context)))
    (unless (and (eql 0 (getf state :locked-mods)) (eql 0 (getf state :locked-group))
                 (eql 0 (getf state :latched-mods)) (eql 0 (getf state :base-mods))
                 (null (getf state :repeat-keys)))
      (control-fail "Keyboard state violates the default fixture policy: ~S" state))
    (cond ((null path))
          ((probe-file path)
           (let ((baseline (first (read-data-file path))))
             (unless (equal baseline state)
               (control-fail "Keyboard state differs from this display's baseline: a fixture survived (~S -> ~S)"
                             baseline state))))
          (t (write-data-forms (list state) path :if-exists :error)))
    (setf (e2e-context-value (e2e-x11-owner context) :x11-keyboard-baseline) state)))

(defun e2e-x11-fixture-definition (name)
  (or (cdr (assoc name *e2e-x11-keyboard-fixtures*)) (control-fail "Unknown keyboard fixture ~S" name)))

(defun e2e-x11-xkb-command (context arguments)
  (let ((root (e2e-x11-request context '("xkb-root"))))
    (unless (and root (probe-file root)) (control-fail "Missing pinned XKB data root"))
    (multiple-value-bind (output errors status)
        (e2e-x11-command
         (append (list "xkbcomp" "-w" "0" "-I"
                       (format nil "-I~A" (namestring (merge-pathnames "scripts/xkb/" (system-root))))
                       (format nil "-I~A" root))
                 arguments)
         :ignore-error-status t)
      (unless (eql status 0)
        (control-fail "Could not install XKB fixture (exit ~D): ~A" status
                      (subseq errors 0 (min 640 (length errors)))))
      output)))

(defun e2e-x11-verify-fixture (context name definition state)
  (let ((baseline (e2e-context-value (e2e-x11-owner context) :x11-keyboard-baseline)))
    (when (equal (getf state :sha256) (getf baseline :sha256))
      (control-fail "Keyboard fixture ~(~A~) did not change the server keyboard" name))
    (ecase name
      (:hyper-meta
       (loop for (key mask) in '((:hyper-right 32) (:meta-right 128) (:super-left 64) (:alt-left 8))
             for record = (e2e-x11-calibration context key)
             unless (and record (eql mask (getf record :modmap)))
               do (control-fail "Keyboard fixture hyper-meta did not give ~(~A~) modifier ~D" key mask)))
      (:extended-keys
       (loop for (key mask) in '((:hyper-left 32) (:meta-left 128) (:super-left 64) (:alt-left 8))
             for record = (e2e-x11-calibration context key)
             unless (and record (eql mask (getf record :modmap)))
               do (control-fail "Keyboard fixture extended-keys did not give ~(~A~) modifier ~D" key mask))
       (dolist (key *e2e-x11-extended-fixture-keys*)
         (multiple-value-bind (record reason) (e2e-x11-calibration context key)
           (unless (and record (= 1 (length (getf record :candidates))))
             (control-fail "Keyboard fixture extended-keys did not uniquely calibrate ~(~A~)~@[: ~A~]"
                           key reason)))))
      (:second-group
       (unless (and (eql (getf definition :locked-group) (getf state :locked-group)) (= 2 (length (getf state :groups))))
         (control-fail "Keyboard fixture second-group did not lock the second layout group")))
      (:autorepeat
       (let ((repeat (getf definition :repeat)))
         (unless (and (eq t (getf state :repeat-keys)) (eql (getf repeat :delay) (getf state :repeat-delay))
                      (eql (getf repeat :interval) (getf state :repeat-interval))
                      (equal (e2e-x11-repeat-mask (e2e-x11-named-keycode context (getf repeat :key)))
                             (getf state :per-key-repeat)))
           (control-fail "Keyboard fixture autorepeat was not read back from the server")))))))

(defun e2e-x11-repeat-mask (keycode)
  (let ((bytes (make-array 32 :initial-element 0)))
    (setf (aref bytes (floor keycode 8)) (ash 1 (mod keycode 8)))
    (format nil "~{~(~2,'0x~)~}" (coerce bytes 'list))))

(defun e2e-x11-install-fixture (context name)
  (let* ((owner (e2e-x11-owner context))
         (definition (e2e-x11-fixture-definition name)))
    (when (getf definition :gap)
      (return-from e2e-x11-install-fixture
        (list :status :unavailable :observed nil :reason (format nil "No admitted fixture route: ~A" (getf definition :gap)))))
    (when (e2e-context-value owner :x11-fixture) (control-fail "A keyboard fixture is already installed"))
    (when (e2e-context-value context :x11-held-keys) (control-fail "Keyboard fixture cannot change while keys are held"))
    (unless (e2e-context-value owner :x11-keyboard-baseline) (control-fail "No verified keyboard baseline"))
    (let ((baseline (e2e-x11-keyboard-state context)))
      (unless (equal baseline (e2e-context-value owner :x11-keyboard-baseline))
        (control-fail "Keyboard state left its baseline before the fixture"))
      (setf (e2e-context-value owner :x11-fixture) (list name :installing t)
            (e2e-context-value owner :x11-calibration) nil)
      (let ((keymap (getf definition :keymap)) (repeat (getf definition :repeat)) (extra nil))
        (when keymap
          (e2e-x11-xkb-command context (list (namestring (merge-pathnames (format nil "scripts/xkb/keymap/~A" keymap) (system-root)))
                                             (uiop:getenv "DISPLAY")))
          (when (getf definition :locked-group)
            (e2e-x11-mutate context "restore-locks" (getf baseline :locked-mods) (getf definition :locked-group))))
        (when repeat
          (let ((keycode (e2e-x11-named-keycode context (getf repeat :key))))
            (e2e-x11-mutate context "repeat-set" 1 (getf repeat :delay) (getf repeat :interval) (e2e-x11-repeat-mask keycode))
            (setf extra (list :keycode keycode))))
        (setf (e2e-context-value owner :x11-calibration) nil)
        (let ((state (e2e-x11-keyboard-state context)))
          (e2e-x11-verify-fixture context name definition state)
          (setf (e2e-context-value owner :x11-fixture) (list* name :state state extra)
                (e2e-context-value owner :x11-calibration) nil)
          (list :status :ok :observed (list :focus (e2e-x11-focused-p context)
                                            :fixture (list :name (control-enum-name name) :sha256 (getf state :sha256)
                                                           :baseline (getf baseline :sha256)
                                                           :locked-group (getf state :locked-group)
                                                           :instance (e2e-context-value owner :run-id)
                                                           :ordinal (e2e-context-value owner :x11-action-ordinal 0)
                                                           :repeat-keycode (getf extra :keycode)))))))))

(defun e2e-x11-restore-fixture (context)
  (let* ((owner (e2e-x11-owner context))
         (fixture (e2e-context-value owner :x11-fixture))
         (baseline (e2e-context-value owner :x11-keyboard-baseline)))
    (when fixture
      (let ((definition (e2e-x11-fixture-definition (first fixture))))
        (when (getf definition :keymap)
          (e2e-x11-command *e2e-x11-baseline-setxkbmap-argv*))
        (e2e-x11-mutate context "repeat-set" (if (getf baseline :repeat-keys) 1 0) (getf baseline :repeat-delay)
                        (getf baseline :repeat-interval) (getf baseline :per-key-repeat))
        (e2e-x11-mutate context "restore-locks" (getf baseline :locked-mods) (getf baseline :locked-group))
        (setf (e2e-context-value owner :x11-calibration) nil)
        (let ((state (e2e-x11-keyboard-state context)))
          (unless (equal state baseline)
            (control-fail "Keyboard fixture ~(~A~) restoration was not verified: ~S -> ~S" (first fixture) baseline state)))
        (setf (e2e-context-value owner :x11-fixture) nil)
        (push (list :fixture (first fixture) :restored t) (e2e-context-value owner :x11-fixture-log))))
    t))

(defun e2e-x11-hold-target (proof records)
  ;; With focus on the top-level X window, the pointer may move delivery
  ;; into a child such as xterm's text pane after the Shift probe. Bind the
  ;; entire hold to the probed client, top level and event route.
  (let* ((targets (loop for (kind . row) in records when (eq kind :delivered)
                        collect (list (getf row :top) (e2e-x11-route-number row) (getf row :client))))
         (target (first targets)))
    (and (eq t (getf proof :proved)) (integerp (third target))
         (eql (getf proof :window) (first target))
         (= (length (getf proof :deliveries)) (length targets))
         (every (lambda (other) (equal target other)) targets)
         target)))

(defun e2e-x11-held-count (requests records code target repeatp paired
                           &optional destination)
  (let* ((devices (loop for (kind . row) in records when (eq kind :device) collect row))
         (delivered (loop for (kind . row) in records when (eq kind :delivered) collect row))
         (count (- (length devices) 2))
         (window (if destination (getf (first delivered) :window) target))
         (route (if destination (second destination) 0))
         ;; With XKB detectable autorepeat a client sees only the presses.
         ;; Other core clients receive a matching release before EACH repeat.
         ;; Choose one pattern for the entire stream and verify every event.
         (paired (if (eq paired :auto)
                     (and (eql 0 route) (> (length delivered) (length devices)))
                     paired)))
    (when (and (= 2 (length requests)) (equal (mapcar #'second requests) '(:down :up))
               (every (lambda (r) (= code (first r))) requests)
               (typep window '(integer 1))
               (or (not destination) (and (eql target (first destination)) (integerp (third destination))))
               (<= 7/10 (/ (- (third (second requests)) (third (first requests))) internal-time-units-per-second) 2)
               (= (length records) (+ (length devices) (length delivered)))
               (if repeatp (<= 1 count 40) (zerop count))
               (<= 700 (- (getf (car (last devices)) :time) (getf (first devices) :time)) 2000)
               (loop for (row . tail) on devices always
                 (and (or (null tail) (< (getf row :time) (getf (first tail) :time)))
                      (eq (if tail :down :up) (getf row :event))))
               (every (lambda (r) (and (= code (getf r :keycode)) (= 0 (getf r :state) (getf r :group)))) devices)
               (loop for d in delivered
                     for device = (find (getf d :time) devices :key (lambda (r) (getf r :time)))
                     always (and device (eql code (getf d :keycode))
                                 (eql target (getf d :top)) (eql window (getf d :window))
                                 (integerp (getf d :client)) (eql (getf d :client) (getf d :owner-client))
                                 (or (not destination) (eql (third destination) (getf d :client)))
                                 (eql (getf d :client) (getf (first delivered) :client))
                                 (not (getf d :synthetic))
                                 (member (getf d :route) '(:core :xi2 :xi2-header))
                                 (eql route (e2e-x11-route-number d))
                                 (eql 0 (e2e-x11-delivered-state d device :state))
                                 (eql 0 (e2e-x11-delivered-state d device :group))))
               (equal (loop for d in delivered collect (list (getf d :event) (getf d :time)))
                      (loop for d in devices for i from 0 for time = (getf d :time)
                            when (and paired (<= 1 i count)) collect (list :up time)
                            collect (list (getf d :event) time))))
      count)))

(defun e2e-x11-held-escape (context action &key paired target)
  (let* ((repeatp (eq (getf action :event) :hold-on)) (window (e2e-x11-window-number context))
         (baseline (e2e-context-value (e2e-x11-owner context) :x11-keyboard-baseline)) (fixture nil))
    (unless (and baseline (equal baseline (e2e-x11-keyboard-state context)) (e2e-x11-focused-p context)
                 (not (e2e-x11-active-fixture context)) (null (e2e-context-value context :x11-held-keys))
                 (eq :escape (getf action :key)) (null (getf action :mods)) (null (getf action :locks)))
      (control-fail "Held Escape requires the focused, calibrated baseline"))
    (unwind-protect
         (progn
           (when repeatp
             (let ((ack (e2e-x11-install-fixture context :autorepeat)))
               (unless (eq :ok (getf ack :status)) (control-fail "Autorepeat fixture unavailable"))
               (setf fixture (getf (getf ack :observed) :fixture))))
           (multiple-value-bind (events roles) (e2e-x11-action-events context action)
             (unless events (return-from e2e-x11-held-escape (list :status :unavailable :observed nil :reason roles)))
             (let* ((mark (e2e-x11-record-mark context)) (code (getf (caar events) :keycode)) (requests nil))
               (flet ((inject (direction)
                        (push (list code direction (get-internal-real-time)) requests)
                        (e2e-x11-keycode-device context code (eq direction :down))))
                 (unwind-protect (progn (inject :down) (sleep 0.725)) (inject :up)))
               (setf requests (nreverse requests))
               (e2e-calibration-wait
                (lambda () (let ((rows (subseq (e2e-x11-record-pump context) mark)))
                             (and (find-if (lambda (r) (and (eq :device (first r)) (eq :up (getf (rest r) :event)))) rows)
                                  (find-if (lambda (r) (and (eq :delivered (first r)) (eq :up (getf (rest r) :event))
                                                            (= window (getf (rest r) :top)))) rows)))) 2)
               (sleep 0.05)
               (let* ((records (coerce (subseq (e2e-x11-record-pump context) mark) 'list))
                      (count (e2e-x11-held-count requests records code window repeatp paired target))
                      (device (loop for (kind . r) in records when (eq kind :device) collect r))
                      (delivered (loop for (kind . r) in records when (eq kind :delivered) collect r)))
                 (unless (and count (e2e-x11-focused-p context))
                   (control-fail "Held Escape delivery was not proved: ~S ~S" requests records))
                 (list :status :ok :observed
                       (append (when fixture (list :fixture fixture))
                               (list :focus t :stimulus (e2e-x11-stimulus-record context action roles events nil)
                                     :delivery (list :proved t :complete t :window window :unexpected 0
                                                     :repeats count :repeat-deliveries count
                                                     :request-times (map 'vector #'third requests)
                                                     :events (map 'vector (lambda (r) (vector code (if (eq :down (getf r :event)) 1 0)
                                                                                               (getf r :time) 1 0 0)) device)
                                                     :deliveries (map 'vector (lambda (r) (vector (position (getf r :time) device
                                                                                                            :key (lambda (d) (getf d :time)))
                                                                                                  window (getf r :window) 0 0
                                                                                                  (e2e-x11-route-number r)
                                                                                                  (getf r :time))) delivered)))))))))
      (when repeatp (e2e-x11-restore-fixture context)))))

(defun e2e-x11-case-keys (context)
  (remove-duplicates
   (loop for (key mods locks) in (e2e-context-value (e2e-x11-owner context) :x11-case-stimuli)
         append (append (list key) locks
                        (loop for mod in mods append (cdr (assoc mod *control-xkb-chord-keys*)))))
   :from-end t))

(defun e2e-x11-calibrate-case-keys (receiver log)
  (let ((*e2e-calibration-keymap* (and *e2e-display-scope* (getf (e2e-x11-keyboard-digest receiver) :sha256))))
    (e2e-x11-prove-case-keys receiver log)))

(defun e2e-x11-prove-case-keys (receiver log)
  (loop for key in (e2e-x11-case-keys receiver)
        collect
        (multiple-value-bind (record reason) (e2e-x11-calibration receiver key)
          (if (null record)
              (list :key key :absent reason)
              (let* ((mark (with-open-file (in log) (file-length in)))
                     (ack (e2e-x11-action nil receiver (list :kind :press :key key :mods () :event :tap)))
                     (code (getf record :keycode)) (keysym (getf record :keysym-code))
                     (events
                       (loop for direction in '(:down :up)
                             collect (e2e-calibration-wait
                                      (lambda ()
                                        (find-if (lambda (event)
                                                   (and (eq :key (first event)) (not (getf (rest event) :synthetic))
                                                        (eq direction (getf (rest event) :event))
                                                        (eql code (getf (rest event) :keycode))
                                                        (eql keysym (getf (rest event) :keysym))))
                                                 (e2e-xevent-records log mark)))
                                      5))))
                (unless (and (eq :ok (getf ack :status)) (getf (getf (getf ack :observed) :delivery) :proved))
                  (control-fail "Calibrated key ~(~A~) was not delivered to the receiver: ~S" key ack))
                (list :key key :keysym (getf record :keysym) :keycode code :modmap (getf record :modmap)
                      :candidates (getf record :candidates) :events events))))))

(defun e2e-x11-key-selection (context)
  (let ((reply (e2e-x11-request context (list "key-selection" (e2e-x11-window-number context)))))
    (cond ((equal reply "core") :core)
          ((equal reply "none") :none)
          (t (control-fail "Could not read the terminal's core key selection")))))

(defun e2e-x11-proved-key-selection (selection delivery)
  (when (eq t (getf delivery :proved))
    (case selection
      (:core :core)
      (:none (let ((rows (getf delivery :deliveries)))
               (when (and (vectorp rows) (plusp (length rows))
                          (every (lambda (row) (member (aref row 5) '(1 2))) rows))
                 :xi2))))))

(defun e2e-x11-delivery-proof (context receiver action)
  (let* ((terminal (e2e-x11-window-number context))
         (selection (e2e-x11-key-selection context))
         (shift (multiple-value-bind (record reason) (e2e-x11-calibration context :shift-left)
                  (or record (control-fail "Control key Shift_L is not calibrated: ~A" reason))))
         (events (list (list shift :down :modifier) (list shift :up :modifier))))
    (flet ((probe (target)
             (unless (equal (e2e-x11-request context '("focus-get"))
                            (princ-to-string (if (eq target :terminal) terminal (e2e-x11-window-number receiver))))
               (control-fail "Delivery probe focus is not on the ~(~A~)" target))
             (multiple-value-bind (mark injected) (e2e-x11-inject receiver events :window terminal)
               (let ((delivery (e2e-x11-delivery
                                receiver mark injected terminal
                                :timeout (if (eq target :terminal) 2 0.5)
                                :expected-deliveries :all)))
                 (when (and (eq target :terminal) (e2e-context-value context :escape-hold))
                   (setf (e2e-context-value context :x11-hold-target)
                         (e2e-x11-hold-target delivery
                                              (coerce (subseq (e2e-x11-record-pump receiver) mark) 'list))))
                 (list :focus target :delivery delivery)))))
      (let ((positive (probe :terminal)))
        (funcall action '(:kind :focus :target :terminal))
        (let ((negative (probe :receiver)))
          (funcall action '(:kind :focus :target :sink))
          (let ((proved-selection (e2e-x11-proved-key-selection selection (getf positive :delivery))))
            (unless proved-selection
              (control-fail "Control key delivery to the terminal was not passively proved: ~S" positive))
            (let ((delivery (getf negative :delivery)))
              (unless (and (getf delivery :complete) (not (getf delivery :proved))
                           (zerop (getf delivery :unexpected))
                           (loop for index below 2 always (find index (getf delivery :deliveries) :key (lambda (row) (aref row 0))))
                           (every (lambda (row) (eql (e2e-x11-window-number receiver) (aref row 1))) (getf delivery :deliveries)))
                (control-fail "A stimulus with focus elsewhere produced a terminal delivery record: ~S" negative)))
            (setf (e2e-context-value (e2e-x11-owner context) :x11-key-selection) proved-selection)
            (list :delivery-proof (list :control-key :shift-left :keycode (getf shift :keycode) :key-selection proved-selection
                                        :terminal positive :wrong-window negative))))))))
