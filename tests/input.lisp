(in-package #:ttest/tests)

(define-test input)
(define-test input-resize-normalization :parent input)
(define-test input-lifetimes :parent input)

(defun resize-octets (body)
  (t::encode-form (list :text (format nil "~C[~A" #\Esc body))))

(define-test input-resize-colon-fields
  :parent input-resize-normalization
  (dolist (body '("48;24;80;456;800t" "48:1;24;80;456;800t" "48;24:1;80;456;800t"
                  "48;24;80:2;456;800t" "48;24;80;456:3;800t" "48;24;80;456;800:4t"
                  "48::2;24:;80:1;456:7:8;800:0t"))
    (true (t::match-input '(:resize-report 24 80 :pixels :measured) (resize-octets body) :pixels '(456 800))))
  (dolist (body '("48;24;80;456;800tX" "48;24;80;456;800;0t" "48;24;80;456t"
                  ":1;24;80;456;800t" "48;:1;80;456;800t" "48;24;;456;800t"
                  "48;24;80;:2;800t" "48;24;80;456;:1t" "48;0;80;456;800t"
                  "48;24;0;456;800t" "48;24;80;-1;800t" "48;24;80;456;800:xt"
                  "48;24;80;456;800t?" "48;24;80;456;800"))
    (false (t::match-input '(:resize-report 24 80 :pixels :measured) (resize-octets body) :pixels '(456 800))))
  (let ((bytes (resize-octets "48;24;80;456;800t")))
    (false (t::match-input '(:resize-report 24 80 :pixels :measured) (t::join-octets (list bytes bytes)) :pixels '(456 800))))
  (true (t::match-input '(:resize-report 24 80 :pixels :zero) (resize-octets "48;24;80;0;0t")))
  (false (t::match-input '(:resize-report 24 80 :pixels :measured) (resize-octets "48;24;80;456;800t")))
  (false (t::match-reply '(:csi :params (48 24 80 :int :int) :final #\t)
                        (first (t::feed-parser (t::make-reply-parser) (resize-octets "48:1;24;80;456;800t"))))))

(define-test input-exact-stream
  :parent input
  (true (t::match-input '(:bytes 3 27 91 49 59 50 82) #(3 27 91 49 59 50 82)))
  (false (t::match-input '(:bytes 3) #(3 0)))
  (true (t::match-input '(:bytes) #()))
  (true (t::match-input '(:one-of (:bytes 65) (:utf8 "λ")) (sb-ext:string-to-octets "λ" :external-format :utf-8)))
  (true (t::match-input '(:reports (:csi :params (24 80) :final #\R)) (resize-octets "24;80R")))
  (dolist (bytes (list (resize-octets "24;80Rtext") (t::join-octets (list #(3) (resize-octets "24;80R")))
                        (resize-octets "24;80R") (resize-octets "24;80R")))
    (false (t::match-input '(:reports (:csi :params (1 2) :final #\R)) bytes))))

(defclass input-test-transport (t::scripted-transport)
  ((events :initform nil :accessor input-test-events)
   (focus :initform :terminal :accessor input-test-focus)
   (reply :initarg :reply :initform #(3 27 91 49 59 50 82) :accessor input-test-reply)
   (late :initform nil :accessor input-test-late)))

(defmethod t::transport-input-capabilities ((transport input-test-transport))
  (declare (ignore transport))
  '(:key :mouse :focus :paste-primary :resize))

(defun input-test-queue (transport bytes)
  (setf (t::scripted-transport-readable transport)
        (t::join-octets (list (t::scripted-transport-readable transport) bytes))))

(defmethod t::transport-inject ((transport input-test-transport) action)
  (push action (input-test-events transport))
  (case (getf action :kind)
    (:focus (setf (input-test-focus transport) (getf action :target))
            (input-test-queue transport (if (eq (getf action :target) :sink) #(27 91 79) #(27 91 73))))
    ((:press :mouse :paste) (input-test-queue transport (input-test-reply transport)))
    (:release-all (setf (input-test-reply transport) #())))
  '(:status :ok :observed (:delivered t)))

(defmethod t::transport-read :before ((transport input-test-transport) timeout)
  (declare (ignore timeout))
  (when (input-test-late transport)
    (input-test-queue transport (shiftf (input-test-late transport) nil))))

(defun make-input-test-transport (&key (reply #(3 27 91 49 59 50 82)))
  (make-instance 'input-test-transport :reply reply :chunk-size 1
                 :responder (lambda (bytes)
                              (if (equalp bytes (t::encode-form '(:csi "" #\c)))
                                  (t::encode-form '(:csi "?1;2" #\c)) #()))))

(define-test input-arm-etx-and-tail
  :parent input-lifetimes
  (let ((transport (make-input-test-transport)))
    (t::with-transport (transport transport)
      (let* ((session (make-instance 't::session :transport transport))
             (transaction (t::session-input-begin session)))
        (is eq transaction (t::session-input-transaction session))
        (fail (t::session-receive session 0) t::protocol-error)
        (is eq :ok (getf (t::session-input-action transaction '(:kind :press :key :c :mods (:control) :event :tap)) :status))
        (is eq :pass (getf (t::session-input-expect transaction '(:bytes 3 27 91 49 59 50 82) 100 10 100) :outcome))
        (is = 1 (length (t::scripted-transport-written transport)))
        (is eq :pass (getf (t::session-input-end transaction) :outcome))
        (false (t::session-input-transaction session))
        (is = 2 (length (t::scripted-transport-written transport)))
        (true (t::input-transaction-io transaction))))))

(define-test tied-action-completion-order
  :parent input
  (let ((transport (make-input-test-transport :reply #(42))))
    (t::with-transport (transport transport)
      (let* ((session (make-instance 't::session :transport transport))
             (transaction (t::session-input-begin session)))
        (dolist (event '(:down :up))
          (t::session-input-action transaction (list :kind :press :event event :key :a)))
        (dolist (entry (t::session-io session)) (setf (getf (cdr entry) :ms) 1))
        (let ((chunks (last (t::session-ordered-io session) 4)))
          (is equal '(:rx :control :rx :control) (mapcar (lambda (chunk) (getf chunk :direction)) chunks))
          (loop for (rx completion) on chunks by #'cddr for event in '(:down :up)
                do (is equalp #(42) (getf rx :octets))
                   (is eq event (getf (getf (getf completion :data) :action) :event))))
        (is eq :pass (getf (t::session-input-expect transaction '(:bytes 42 42) 100 10 100) :outcome))
        (is eq :pass (getf (t::session-input-end transaction) :outcome))))))

(define-test focus-enable-notification-boundary
  :parent input-lifetimes
  (dolist (notification '(#() #(27 91 73) #(27 91 79) #(27 91 73 0) #(88 27 91 73) #(27 91 73 27 91 73)))
    (let* ((setup '(:csi "?1004" #\h))
           (transport (make-instance 'input-test-transport :chunk-size 1
                       :responder (lambda (bytes)
                                    (cond ((equalp bytes (t::encode-form setup)) notification)
                                          ((equalp bytes (t::encode-form '(:csi "" #\c)))
                                           (t::encode-form '(:csi "?1;2" #\c)))
                                          (t #()))))))
      (t::with-transport (transport transport)
        (let ((session (make-instance 't::session :transport transport)))
          (if (member notification '(#() #(27 91 73)) :test #'equalp)
              (progn (is eq :pass (t::send-step-forms session (list setup)))
                     (let ((transaction (t::session-input-begin session)))
                       (t::session-input-action transaction '(:kind :focus :target :sink))
                       (is eq :pass (getf (t::session-input-expect transaction '(:bytes 27 91 79) 100 10 100) :outcome))
                       (is eq :pass (getf (t::session-input-end transaction) :outcome))))
              (fail (t::send-step-forms session (list setup)) t::protocol-error)))))))

(define-test input-focus-and-multisegment
  :parent input-lifetimes
  (let ((transport (make-input-test-transport :reply #(65))))
    (t::with-transport (transport transport)
      (let ((session (make-instance 't::session :transport transport)))
        (dolist (target '(:sink :terminal))
          (let ((transaction (t::session-input-begin session)))
            (t::session-input-action transaction (list :kind :focus :target target))
            (is eq :pass (getf (t::session-input-expect transaction (if (eq target :sink) '(:bytes 27 91 79) '(:bytes 27 91 73)) 100 10 100) :outcome))
            (is eq :pass (getf (t::session-input-end transaction) :outcome))
            (is eq target (input-test-focus transport))))
        (let ((transaction (t::session-input-begin session)))
          (t::session-input-action transaction '(:kind :mouse :event :down :button :left :at (:cell 2 4) :mods ()))
          (is eq :pass (getf (t::session-input-expect transaction '(:bytes 65) 100 10 100) :outcome))
          (true (t::input-transaction-holds transaction))
          (t::session-raw-send session '(:text "host response"))
          (t::session-input-action transaction '(:kind :mouse :event :up :button :left :at (:cell 2 4) :mods ()))
          (is eq :pass (getf (t::session-input-expect transaction '(:bytes 65) 100 10 100) :outcome))
          (false (t::input-transaction-holds transaction))
          (is eq :pass (getf (t::session-input-end transaction) :outcome)))))))

(define-test input-after-tty-reset
  :parent input
  (let ((action '(:kind :press :key :delete :event :tap :mods (:shift :control))))
    (true (t::kitty-reset-action-p action))
    (false (t::kitty-reset-action-p (list* :event :up action)))
    (false (t::kitty-reset-action-p (list* :mods '(:alt :control) action)))
    (false (t::kitty-reset-action-p (list* :locks '(:num-lock) action)))
    (with-pty (master path slave)
      (t::with-transport (transport (make-instance 't::tty-transport :path path))
        (let* ((session (make-instance 't::session :transport transport))
               (transaction (t::%make-input-transaction :session session :actions (list (list :action action))))
               (bytes (session-bytes 27 91 51 59 54 126)))
          (setf (t::session-input-transaction session) transaction)
          (false (t::restore-input-after-reset transport))
          (sb-posix:tcsetattr master sb-posix:tcsanow (t::tty-transport-saved-termios transport))
          (true (canonical-p slave))
          (sb-unix:unix-write master bytes 0 (length bytes))
          (let ((t::*kitty-reset-input* nil))
            (t::input-collect-quiet transaction 1000 20)
            (true (canonical-p slave))
            (is = 0 (length (t::input-transaction-buffer transaction))))
          (let ((t::*kitty-reset-input* t))
            (t::input-collect-quiet transaction 1000 20)
            (false (canonical-p slave))
            (is equalp bytes (t::input-transaction-buffer transaction)))))
      (true (canonical-p slave)))))

(define-test input-late-and-overflow
  :parent input-lifetimes
  (let ((transport (make-input-test-transport :reply #(65 66))))
    (t::with-transport (transport transport)
      (let* ((session (make-instance 't::session :transport transport))
             (transaction (t::session-input-begin session)))
        (t::session-input-action transaction '(:kind :press :key :a :mods () :event :tap))
        (is eq :fail (getf (t::session-input-expect transaction '(:bytes 65) 100 10 100) :outcome))
        (setf (input-test-late transport) #(27 91 79))
        (true (getf (t::session-input-end transaction) :leaked)))
      (let* ((session (make-instance 't::session :transport transport))
             (transaction (t::session-input-begin session)))
        (setf (input-test-reply transport) #(65 66))
        (t::session-input-action transaction '(:kind :press :key :a :mods () :event :tap))
        (fail (t::session-input-expect transaction '(:bytes 65) 100 10 1) t::protocol-error)
        (t::session-input-end transaction)))))

(define-test input-hold-boundary
  :parent input-lifetimes
  (let ((transport (make-input-test-transport :reply #())))
    (t::with-transport (transport transport)
      (let* ((session (make-instance 't::session :transport transport))
             (transaction (t::session-input-begin session)))
        (fail (t::session-input-action transaction '(:kind :press :key :a :mods () :event :up)) t::protocol-error)
        (t::session-input-action transaction '(:kind :press :key :a :mods () :event :down))
        (is eq :pass (getf (t::session-input-expect transaction '(:bytes) 100 10 100) :outcome))
        (true (getf (t::session-input-end transaction) :leaked))
        (true (find :release-all (input-test-events transport) :key (lambda (a) (getf a :kind))))))))

(define-test input-preflight-unavailable-repeat
  :parent input-lifetimes
  (dolist (controller (list nil (t::%make-controller :capabilities '(:key t))))
    (let ((transport (make-input-test-transport :reply #(65))))
      (t::with-transport (transport transport)
        (let ((session (make-instance 't::session :transport transport :controller controller)))
          (multiple-value-bind (outcome observed expected note)
              (t::perform-input-block session
                                      '((:send (:text "must not send"))
                                        (:press :a :event :down)
                                        (:expect-input (:bytes 65))
                                        (:press :a :event :repeat)
                                        (:expect-input (:bytes 65))
                                        (:press :a :event :up)
                                        (:expect-input (:bytes 65))) nil)
            (is eq :unobservable outcome)
            (is eq :key-repeat (getf (rest observed) :unavailable))
            (is equal '(:input) expected)
            (true (search "KEY-REPEAT" note)))
          (false (input-test-events transport))
          (false (t::scripted-transport-written transport))
          (false (t::session-input-transaction session))
          (false (t::session-input-fault session)))))))

(defclass input-noisy-transport (input-test-transport)
  ((noisy :initform nil :accessor input-noisy-p)))

(defmethod t::transport-read :before ((transport input-noisy-transport) timeout)
  (declare (ignore timeout))
  (when (input-noisy-p transport) (input-test-queue transport #(65))))

(define-test input-timeout-boundaries
  :parent input-lifetimes
  (let ((allow-replies t))
    (t::with-transport
        (transport (make-instance 'input-noisy-transport
                                  :responder (lambda (bytes)
                                               (declare (ignore bytes))
                                               (if allow-replies (t::encode-form '(:csi "?1;2" #\c)) #()))))
      (let ((session (make-instance 't::session :transport transport :timeout 0.03)))
        (setf allow-replies nil)
        (fail (t::session-input-begin session) t::protocol-error)
        (false (t::session-input-transaction session))
        (fail (t::session-input-begin session) t::protocol-error)
        (setf allow-replies t session (make-instance 't::session :transport transport :timeout 0.03))
        (let ((transaction (t::session-input-begin session)))
          (setf (input-noisy-p transport) t)
          (fail (t::session-input-expect transaction '(:bytes) 30 10 65536) t::protocol-error)
          (setf (input-noisy-p transport) nil)
          (true (getf (t::session-input-end transaction) :leaked))
          (true (getf (t::session-input-end transaction) :leaked)))
        (fail (t::session-input-begin session) t::protocol-error)
        (setf session (make-instance 't::session :transport transport :timeout 0.03))
        (let ((transaction (t::session-input-begin session)))
          (is eq :pass (getf (t::session-input-expect transaction '(:bytes) 30 10 65536) :outcome))
          (setf allow-replies nil)
          (true (getf (t::session-input-end transaction) :leaked)))))))

(defclass input-cleanup-fault-transport (input-test-transport) ())

(defmethod t::transport-inject ((transport input-cleanup-fault-transport) action)
  (if (eq (getf action :kind) :release-all)
      (error 't::protocol-error :message "Injected cleanup failure")
      (call-next-method)))

(define-test input-fault-isolation
  :parent input-lifetimes
  (dolist (late '(#(27 91 79) #(97)))
    (let ((transport (make-input-test-transport :reply #())))
      (t::with-transport (transport transport)
        (let* ((session (make-instance 't::session :transport transport))
               (transaction (t::session-input-begin session)))
          (is eq :pass (getf (t::session-input-expect transaction '(:bytes) 100 10 100) :outcome))
          (setf (input-test-late transport) late)
          (true (getf (t::session-input-end transaction) :leaked))
          (true (find-if (lambda (entry) (and (eq :rx (getf entry :direction)) (getf entry :cleanup)))
                         (t::input-transaction-io transaction)))
          (fail (t::session-input-begin session) t::protocol-error)
          (false (t::session-input-transaction session))))))
  (let ((transport (make-instance 'input-cleanup-fault-transport :reply #()
                                  :responder (lambda (bytes)
                                               (declare (ignore bytes))
                                               (t::encode-form '(:csi "?1;2" #\c))))))
    (t::with-transport (transport transport)
      (let* ((session (make-instance 't::session :transport transport))
             (transaction (t::session-input-begin session)))
        (t::session-input-action transaction '(:kind :press :key :a :mods () :event :down))
        (let ((result (t::session-input-end transaction)))
          (true (getf result :leaked))
          (is equal result (t::session-input-end transaction)))
        (fail (t::session-input-begin session) t::protocol-error)))))

(define-test input-negative-and-unavailable
  :parent input-lifetimes
  (let ((transport (make-input-test-transport :reply #())))
    (t::with-transport (transport transport)
      (let ((session (make-instance 't::session :transport transport)))
        (let ((transaction (t::session-input-begin session)))
          (t::session-input-action transaction '(:kind :press :key :a :mods () :event :tap))
          (is eq :fail (getf (t::session-input-expect transaction '(:bytes 97) 100 10 100) :outcome))
          (is eq :pass (getf (t::session-input-end transaction) :outcome)))
        (let ((transaction (t::session-input-begin session)))
          (is eq :unavailable (getf (t::session-input-action transaction '(:kind :paste :text "a" :selection :clipboard)) :status))
          (is eq :unobservable (getf (t::session-input-expect transaction '(:bytes 97) 100 10 100) :outcome))
          (is eq :pass (getf (t::session-input-end transaction) :outcome)))))))

(defun vt100-keyboard-dialect-transport (dialect fault)
  (let ((ansi (eq dialect :dec)))
    (make-instance 'input-test-transport :chunk-size 1 :responder
      (lambda (bytes)
        (loop for control in (t::feed-parser (t::make-reply-parser) bytes)
              for raw = (t::control-raw control)
              when (equalp raw #(27 60)) do (setf ansi t)
              when (equalp raw #(27 91 63 50 108)) do (setf ansi nil)
              when (equalp raw #(27 91 63 50 104)) do (setf ansi (eq dialect :dec)))
        (if (and ansi (equalp bytes #(27 91 99)))
            (ecase fault
              (:none #(27 91 63 49 59 50 99)) (:missing #())
              (:dirty #(88 27 91 63 49 59 50 99)) (:tail #(27 91 63 49 59 50 99 0)))
            #())))))

(defun vt100-keyboard-fence (case phase dialect fault &optional extra)
  (let ((transport (vt100-keyboard-dialect-transport dialect fault)))
    (t::with-transport (transport transport)
      (let ((session (make-instance 't::session :transport transport)))
        (ecase phase
          (:entry
           (loop for step in (t::case-steps case) until (eq :input (first step))
                 when (eq :send (first step)) do (t::send-step-forms session (rest step))))
          (:restore (t::perform-restore session case)))
        (when extra (t::send-step-forms session extra))
        (handler-case (list (getf (t::session-input-end (t::session-input-begin session)) :outcome)
                            (input-test-events transport))
          (t::protocol-error () (list :refused (input-test-events transport))))))))

(define-test vt100-keyboard-ansi-boundaries
  :parent input-lifetimes
  (let ((catalog (t::load-catalog (t::system-root))))
    (dolist (name '("decckm-selects-cursor-encoding" "deckpam-selects-application-keypad"
                    "deckpnm-restores-numeric-keypad"))
      (let ((cases (t::behaviour-tests
                    (t::find-behaviour catalog (concatenate 'string "dec-vt100/keyboard/" name)))))
        (is equal '(:scored :demo) (mapcar #'t::ttest-case-slug cases))
        (dolist (case cases)
          (dolist (phase '(:entry :restore))
            (dolist (dialect '(:urxvt :dec))
              (dolist (fault '(:none :missing :dirty :tail))
                (destructuring-bind (outcome events) (vt100-keyboard-fence case phase dialect fault)
                  (is eq (if (eq fault :none) :pass :refused) outcome)
                  (false events))))
            (is eq :refused (first (vt100-keyboard-fence case phase :urxvt :none '((:csi "?2" #\h)))))
            (is eq :pass (first (vt100-keyboard-fence case phase :dec :none '((:csi "?2" #\h)))))))))))
