(in-package #:ttest/tests)

(define-test chaos)

(defparameter *chaos-fake-bridge-address* #o123040)

(defparameter *chaos-test-subnet* #o246)

(defparameter *chaos-test-reserved-addresses* '(#o123030 #o123031 #o123032))

(defun chaos-network-arguments (&key (bridge-port 9))
  (list :subnet *chaos-test-subnet*
        :reserved-addresses *chaos-test-reserved-addresses*
        :bridge-address *chaos-fake-bridge-address*
        :bridge-port bridge-port))

(defun chaos-bytes (&rest values)
  (coerce values '(simple-array (unsigned-byte 8) (*))))

(defun chaos-wire-word (octets offset)
  (logior (ash (aref octets offset) 8) (aref octets (1+ offset))))

(defun chaos-random-octets (count seed)
  (let ((state (sb-ext:seed-random-state seed))
        (result (make-array count :element-type '(unsigned-byte 8))))
    (dotimes (i count) (setf (aref result i) (random 256 state)))
    (replace result #(0 255 13 10 28 13 0 255 10))
    result))

(defstruct chaos-fake-bridge
  socket
  port
  (routes (make-hash-table :synchronized t))
  (lock (sb-thread:make-mutex))
  (log '())
  (counters (make-hash-table :test 'equal :synchronized t))
  random-state
  (loss 0)
  (duplicate 0)
  (reorder 0)
  held
  (held-at 0)
  stop
  thread
  (boot (get-universal-time)))

(defun chaos-fake-count (bridge key)
  (sb-thread:with-mutex ((chaos-fake-bridge-lock bridge))
    (incf (gethash key (chaos-fake-bridge-counters bridge) 0))))

(defun chaos-fake-counter (bridge key)
  (gethash key (chaos-fake-bridge-counters bridge) 0))

(defun chaos-fake-log-count (bridge opcode source)
  (sb-thread:with-mutex ((chaos-fake-bridge-lock bridge))
    (count-if (lambda (entry) (and (= opcode (first entry)) (= source (second entry))))
              (chaos-fake-bridge-log bridge))))

(defun chaos-fake-send (bridge octets endpoint)
  (sb-bsd-sockets:socket-send (chaos-fake-bridge-socket bridge) octets (length octets) :address endpoint))

(defun chaos-fake-send-to (bridge octets address)
  (chaos-fake-send bridge octets (gethash address (chaos-fake-bridge-routes bridge))))

(defun chaos-fake-release-held (bridge &key stale)
  (let ((held (chaos-fake-bridge-held bridge)))
    (when (and held (or (not stale) (> (- (get-internal-real-time) (chaos-fake-bridge-held-at bridge))
                                       (floor internal-time-units-per-second 100))))
      (setf (chaos-fake-bridge-held bridge) nil)
      (apply #'chaos-fake-send bridge held))))

(defun chaos-fake-forward (bridge octets endpoint)
  (let ((state (chaos-fake-bridge-random-state bridge)))
    (cond ((< (random 1.0 state) (chaos-fake-bridge-loss bridge))
           (chaos-fake-count bridge :lost))
          ((and (null (chaos-fake-bridge-held bridge)) (< (random 1.0 state) (chaos-fake-bridge-reorder bridge)))
           (chaos-fake-count bridge :reordered)
           (setf (chaos-fake-bridge-held bridge) (list octets endpoint)
                 (chaos-fake-bridge-held-at bridge) (get-internal-real-time)))
          (t
           (chaos-fake-send bridge octets endpoint)
           (when (< (random 1.0 state) (chaos-fake-bridge-duplicate bridge))
             (chaos-fake-count bridge :duplicated)
             (chaos-fake-send bridge octets endpoint))
           (chaos-fake-release-held bridge)))))

(defun chaos-fake-u32 (value)
  (chaos-bytes (ldb (byte 8 0) value) (ldb (byte 8 8) value) (ldb (byte 8 16) value) (ldb (byte 8 24) value)))

(defun chaos-fake-answer (bridge octets endpoint)
  (let* ((packet (t::chaos-decode octets))
         (contact (and packet (t::chaos-octets-ascii (t::chaos-packet-data packet))))
         (data (cond ((equal contact "STATUS")
                      (let ((name (make-array 32 :element-type '(unsigned-byte 8) :initial-element 0)))
                        (replace name (t::chaos-ascii-octets "FAKE-BRIDGE"))
                        name))
                     ((equal contact "TIME") (chaos-fake-u32 (get-universal-time)))
                     ((equal contact "UPTIME")
                      (chaos-fake-u32 (* 60 (- (get-universal-time) (chaos-fake-bridge-boot bridge))))))))
    (when (and data (= 1 (t::chaos-packet-opcode packet)))
      (chaos-fake-count bridge (intern contact :keyword))
      (chaos-fake-count bridge (list :status-from (t::chaos-packet-source packet)))
      (chaos-fake-send bridge
                 (t::chaos-encode (t::make-chaos-packet :opcode 5
                                                        :destination (t::chaos-packet-source packet)
                                                        :destination-index (t::chaos-packet-source-index packet)
                                                        :source *chaos-fake-bridge-address*
                                                        :data data
                                                        :hardware-destination (t::chaos-packet-source packet)
                                                        :hardware-source *chaos-fake-bridge-address*))
                 endpoint))))

(defun chaos-fake-handle (bridge octets address port)
  (when (>= (length octets) 26)
    (let ((opcode (aref octets 4))
          (destination (chaos-wire-word octets 8))
          (source (chaos-wire-word octets 12))
          (endpoint (list (copy-seq address) port)))
      (sb-thread:with-mutex ((chaos-fake-bridge-lock bridge))
        (push (list opcode source destination) (chaos-fake-bridge-log bridge)))
      (setf (gethash source (chaos-fake-bridge-routes bridge)) endpoint)
      (if (= destination *chaos-fake-bridge-address*)
          (chaos-fake-answer bridge octets endpoint)
          (let ((route (gethash destination (chaos-fake-bridge-routes bridge))))
            (if route
                (chaos-fake-forward bridge octets route)
                (chaos-fake-count bridge :unroutable)))))))

(defun chaos-fake-loop (bridge)
  (let ((buffer (make-array 2048 :element-type '(unsigned-byte 8)))
        (fd (sb-bsd-sockets:socket-file-descriptor (chaos-fake-bridge-socket bridge))))
    (loop until (chaos-fake-bridge-stop bridge)
          do (sb-sys:wait-until-fd-usable fd :input 0.005d0 nil)
             (loop
               (multiple-value-bind (data length address port)
                   (handler-case (sb-bsd-sockets:socket-receive (chaos-fake-bridge-socket bridge) buffer nil)
                     (sb-bsd-sockets:socket-error () nil))
                 (unless data (return))
                 (chaos-fake-handle bridge (subseq buffer 0 length) address port)))
             (chaos-fake-release-held bridge :stale t))))

(defun start-chaos-fake-bridge (&key (loss 0) (duplicate 0) (reorder 0) (seed 1))
  (let ((socket (make-instance 'sb-bsd-sockets:inet-socket :type :datagram :protocol :udp)))
    (sb-bsd-sockets:socket-bind socket #(127 0 0 1) 0)
    (setf (sb-bsd-sockets:non-blocking-mode socket) t)
    (let ((bridge (make-chaos-fake-bridge :socket socket
                                    :port (nth-value 1 (sb-bsd-sockets:socket-name socket))
                                    :random-state (sb-ext:seed-random-state seed)
                                    :loss loss :duplicate duplicate :reorder reorder)))
      (setf (chaos-fake-bridge-thread bridge)
            (sb-thread:make-thread #'chaos-fake-loop :name "fake chaos bridge" :arguments (list bridge)))
      bridge)))

(defun stop-chaos-fake-bridge (bridge)
  (setf (chaos-fake-bridge-stop bridge) t)
  (sb-thread:join-thread (chaos-fake-bridge-thread bridge) :default nil :timeout 5)
  (sb-bsd-sockets:socket-close (chaos-fake-bridge-socket bridge)))

(defmacro with-chaos-fake-bridge ((var &rest arguments) &body body)
  `(let ((,var (start-chaos-fake-bridge ,@arguments)))
     (unwind-protect (progn ,@body)
       (stop-chaos-fake-bridge ,var))))

(defun open-chaos-test-host (bridge address &rest arguments)
  (apply #'t::open-chaos-host
         :address address
         :bridge-host "127.0.0.1"
         :local-host "127.0.0.1"
         (append arguments
                 (chaos-network-arguments :bridge-port (chaos-fake-bridge-port bridge))
                 (list :retransmit-interval 1/50 :probe-interval 1/10
                       :random-state (sb-ext:seed-random-state address)))))

(defun chaos-registered-p (bridge &rest addresses)
  (every (lambda (address) (gethash address (chaos-fake-bridge-routes bridge))) addresses))

(defun chaos-pump-until (hosts predicate &optional (timeout 5))
  (let ((deadline (t::deadline-after timeout)))
    (loop
      (when (funcall predicate) (return t))
      (unless (plusp (t::seconds-until deadline)) (return nil))
      (dolist (host hosts) (t::chaos-pump host :wait 1/1000)))))

(defmacro with-chaos-pair ((bridge client-host server-host &rest bridge-arguments) &body body)
  `(with-chaos-fake-bridge (,bridge ,@bridge-arguments)
     (let ((,client-host (open-chaos-test-host ,bridge #o123051))
           (,server-host (open-chaos-test-host ,bridge #o123052)))
       (unwind-protect
            (progn
              (true (chaos-pump-until (list ,client-host ,server-host)
                                (lambda () (chaos-registered-p ,bridge #o123051 #o123052))))
              ,@body)
         (t::close-chaos-host ,client-host)
         (t::close-chaos-host ,server-host)))))

(defun chaos-open-pair (client-host server-host contact &optional (arguments ""))
  (let ((listener (or (gethash contact (t::chaos-host-listeners server-host))
                      (t::chaos-listen server-host contact)))
        (client (t::chaos-request-connection client-host #o123052 contact :arguments arguments))
        (server nil))
    (chaos-pump-until (list client-host server-host)
                (lambda ()
                  (setf server (or server (t::chaos-accept listener)))
                  (and server (t::chaos-conn-established server)
                       (eq :open (t::chaos-conn-state client)))))
    (values client server)))

(defun chaos-read-all (connection reader-hosts &key (timeout 5) count)
  (let ((chunks '())
        (total 0)
        (deadline (t::deadline-after timeout)))
    (loop
      (when (and count (>= total count)) (return))
      (let ((input (t::chaos-read connection :timeout 0)))
        (cond ((vectorp input) (push input chunks) (incf total (length input)))
              ((member input '(:eof :closed)) (return))
              ((not (plusp (t::seconds-until deadline))) (return))
              (t (dolist (host reader-hosts) (t::chaos-pump host :wait 1/1000))))))
    (t::join-octets (nreverse chunks))))

(define-test chaos-golden-vectors
  :parent chaos
  (let ((rfc (t::make-chaos-packet :opcode 1 :destination #o123040 :source #o123051 :source-index 100
                                   :number 1 :data (t::chaos-ascii-octets "STATUS")
                                   :hardware-destination #o123040 :hardware-source #o123051)))
    (is equalp (chaos-bytes 1 1 0 0  1 0 0 6 #xA6 #x20 0 0 #xA6 #x29 0 #x64 0 1 0 0
                       #x54 #x53 #x54 #x41 #x53 #x55  #xA6 #x20 #xA6 #x29  #x6A #x16)
        (t::chaos-encode rfc)))
  (let ((ans (t::chaos-decode (chaos-bytes 1 1 0 0  5 0 0 4 #xA6 #x29 0 #x64 #xA6 #x20 0 0 0 0 0 0
                                      #x34 #x56 #xEC #x12  #xA6 #x29 #xA6 #x20  #x41 #x9A))))
    (true ans)
    (is = 5 (t::chaos-packet-opcode ans))
    (is = #o123051 (t::chaos-packet-destination ans))
    (is = 100 (t::chaos-packet-destination-index ans))
    (is = #o123040 (t::chaos-packet-source ans))
    (is equalp (chaos-bytes #x56 #x34 #x12 #xEC) (t::chaos-packet-data ans))
    (is = #xEC123456 (t::chaos-octets-u32 (t::chaos-packet-data ans))))
  (let ((odd (t::chaos-encode (t::make-chaos-packet :opcode #o200 :data (chaos-bytes 1 2 3)))))
    (is equalp (chaos-bytes 2 1 0 3) (subseq odd 20 24))
    (is = 3 (ldb (byte 12 0) (chaos-wire-word odd 6)))
    (is equalp (chaos-bytes 1 2 3) (t::chaos-packet-data (t::chaos-decode odd))))
  (let ((sts (t::chaos-encode (t::make-chaos-packet :opcode 7 :data (t::chaos-words-octets #x1234 13)))))
    (is equalp (chaos-bytes #x12 #x34 0 13) (subseq sts 20 24)))
  (is = 4 (t::pkn- 2 65534))
  (is = -4 (t::pkn- 65534 2))
  (is = 1 (t::pkn+ 65535 2)))

(define-test chaos-decode-negatives
  :parent chaos
  (let ((good (t::chaos-encode (t::make-chaos-packet :opcode #o200 :destination #o123052 :source #o123051
                                                     :data (chaos-bytes 9 8 7 6)))))
    (true (t::chaos-decode good))
    (let ((bad (copy-seq good)))
      (setf (aref bad 21) (logxor (aref bad 21) 1))
      (is eq :checksum (nth-value 1 (t::chaos-decode bad))))
    (let ((bad (copy-seq good)))
      (setf (aref bad 1) 2)
      (is eq :chudp-header (nth-value 1 (t::chaos-decode bad))))
    (is eq :short (nth-value 1 (t::chaos-decode (subseq good 0 20))))
    (is eq :length (nth-value 1 (t::chaos-decode (subseq good 0 (- (length good) 1)))))
    (let ((bad (copy-seq good)))
      (setf (aref bad 7) 200)
      (let ((sum (t::chaos-checksum bad 4 (- (length bad) 2))))
        (setf (aref bad (- (length bad) 2)) (ldb (byte 8 8) sum)
              (aref bad (- (length bad) 1)) (ldb (byte 8 0) sum)))
      (is eq :length (nth-value 1 (t::chaos-decode bad)))))
  (flet ((refused (address bridge-host &rest overrides)
           (fail (apply #'t::open-chaos-host :address address :bridge-host bridge-host :keepalive-interval nil
                        (append overrides (chaos-network-arguments)))
                 t::chaos-error)))
    (refused #o123031 "127.0.0.1")
    (refused #o123040 "127.0.0.1")
    (refused #o123000 "127.0.0.1")
    (refused #o001051 "127.0.0.1")
    (refused #o123051 "bridge.example")
    (refused #o123051 "127.0.0.1" :bridge-address #o001040)
    (refused #o123051 "127.0.0.1" :subnet 0)
    (refused #o123051 "127.0.0.1" :subnet 256)
    (refused #o123051 "127.0.0.1" :bridge-port 0)
    (refused #o123051 "127.0.0.1" :bridge-port 65536)
    (refused #o123051 "127.0.0.1" :reserved-addresses #o123030)))

(defun chaos-omitting (key)
  (let ((arguments (chaos-network-arguments)))
    (loop for (name value) on arguments by #'cddr
          unless (eq name key) append (list name value))))

(defun chaos-refusal-text (thunk)
  (handler-case (progn (funcall thunk) nil)
    (t::chaos-error (condition) (princ-to-string condition))))

(define-test chaos-required-network-arguments
  :parent chaos
  (dolist (key '(:subnet :reserved-addresses :bridge-address :bridge-port))
    (let ((host-text (chaos-refusal-text
                      (lambda ()
                        (apply #'t::open-chaos-host :address #o123051 :bridge-host "127.0.0.1"
                               :keepalive-interval nil (chaos-omitting key)))))
          (acceptance-text (chaos-refusal-text
                            (lambda ()
                              (apply #'t::chaos-bridge-acceptance :address #o123051 :bridge-host "127.0.0.1"
                                     :expected-name "FAKE-BRIDGE" (chaos-omitting key))))))
      (is string= (format nil "Missing required Chaos argument ~S" key) host-text)
      (is string= (format nil "Missing required Chaos argument ~S" key) acceptance-text)))
  (dolist (key '(:subnet :bridge-address :bridge-port))
    (is string= (format nil "Missing required Chaos argument ~S" key)
        (chaos-refusal-text
         (lambda ()
           (apply #'t::open-chaos-host :address #o123051 :bridge-host "127.0.0.1" :keepalive-interval nil
                  key nil (chaos-network-arguments)))))))

(define-test chaos-simple-transactions
  :parent chaos
  (with-chaos-pair (bridge a b)
    (is string= "FAKE-BRIDGE" (t::chaos-status-name (t::chaos-simple a *chaos-fake-bridge-address* "STATUS" :timeout 2)))
    (true (< (abs (- (t::chaos-octets-u32 (t::chaos-simple a *chaos-fake-bridge-address* "TIME" :timeout 2))
                     (get-universal-time)))
             3))
    (true (integerp (t::chaos-octets-u32 (t::chaos-simple a *chaos-fake-bridge-address* "UPTIME" :timeout 2))))
    (let ((connection (t::chaos-request-connection a #o123052 "STATUS" :simple t)))
      (true (chaos-pump-until (list a b) (lambda () (eq :answered (t::chaos-conn-state connection)))))
      (is string= "TTEST-123052" (t::chaos-status-name (t::chaos-conn-answer connection))))
    (let ((connection (t::chaos-request-connection a #o123052 "NAME")))
      (true (chaos-pump-until (list a b) (lambda () (not (eq :rfc-sent (t::chaos-conn-state connection))))))
      (is eq :closed (t::chaos-conn-state connection))
      (is string= "No server for NAME" (t::chaos-conn-reason connection)))))

(define-test chaos-keepalive
  :parent chaos
  (with-chaos-fake-bridge (bridge)
    (let ((host (open-chaos-test-host bridge #o123053 :keepalive-interval 1/20)))
      (unwind-protect
           (let ((start (get-internal-real-time)))
             (true (chaos-pump-until (list host)
                                     (lambda () (<= 5 (+ (t::chaos-host-counter host :keepalive-answered)
                                                         (t::chaos-host-counter host :stray-ans))))))
             (let ((intervals (floor (* 20 (- (get-internal-real-time) start)) internal-time-units-per-second))
                   (sent (t::chaos-host-counter host :keepalive-sent)))
               (true (<= 5 (chaos-fake-counter bridge (list :status-from #o123053))))
               (true (<= sent (+ 2 intervals)))
               (is = sent (t::chaos-host-counter host :sent))))
        (t::close-chaos-host host)))))

(define-test chaos-listen-and-read-ahead
  :parent chaos
  (with-chaos-pair (bridge a b)
    (multiple-value-bind (client server) (chaos-open-pair a b "TELNET" "ARG 1")
      (is eq :open (t::chaos-conn-state client))
      (is eq :open (t::chaos-conn-state server))
      (is string= "TELNET" (t::chaos-conn-contact server))
      (is string= "ARG 1" (t::chaos-conn-arguments server))
      (t::chaos-write client (t::chaos-ascii-octets (format nil "HELLO~C~CWORLD" #\Return #\Linefeed)))
      (let ((first nil))
        (chaos-pump-until (list a b) (lambda () (setf first (t::chaos-read server :max 3))))
        (is equalp (t::chaos-ascii-octets "HEL") first))
      (t::chaos-unread server (t::chaos-ascii-octets "EL"))
      (is equalp (t::chaos-ascii-octets (format nil "ELLO~C~CWORLD" #\Return #\Linefeed))
          (t::chaos-read server :max 100))
      (t::chaos-write server (chaos-bytes 0 255 13 10 28))
      (is equalp (chaos-bytes 0 255 13 10 28) (chaos-read-all client (list a b) :timeout 2 :count 5))
      (let ((rfc (find-if (lambda (entry) (and (= 1 (first entry)) (= #o123051 (second entry))
                                               (= #o123052 (third entry))))
                          (chaos-fake-bridge-log bridge))))
        (true rfc))
      (let ((duplicate (t::chaos-encode (t::make-chaos-packet :opcode 1 :destination #o123052 :source #o123051
                                                              :source-index (t::chaos-conn-index client)
                                                              :number (t::chaos-conn-receipt server)
                                                              :data (t::chaos-ascii-octets "TELNET ARG 1"))))
            (before (t::chaos-host-counter b :duplicate-rfc)))
        (chaos-fake-send-to bridge duplicate #o123052)
        (true (chaos-pump-until (list b) (lambda () (< before (t::chaos-host-counter b :duplicate-rfc)))))
        (is eq nil (t::chaos-accept (gethash "TELNET" (t::chaos-host-listeners b))))))))

(defun chaos-injected (server opcode number data &key (source #o123051) source-index (destination #o123052)
                                                destination-index)
  (t::chaos-encode (t::make-chaos-packet :opcode opcode
                                         :destination destination
                                         :destination-index (or destination-index (t::chaos-conn-index server))
                                         :source source
                                         :source-index (or source-index (t::chaos-conn-remote-index server))
                                         :number number
                                         :acknowledgement (t::chaos-conn-send-number server)
                                         :data data)))

(defun chaos-inject-and-count (bridge host octets counter)
  (let ((before (t::chaos-host-counter host counter)))
    (chaos-fake-send-to bridge octets (t::chaos-host-address host))
    (chaos-pump-until (list host) (lambda () (< before (t::chaos-host-counter host counter))) 2)))

(define-test chaos-packet-negatives
  :parent chaos
  (with-chaos-pair (bridge a b)
    (multiple-value-bind (client server) (chaos-open-pair a b "SUPDUP")
      (declare (ignore client))
      (let* ((next (t::pkn+ (t::chaos-conn-receipt server) 1))
             (good (chaos-injected server #o200 next (chaos-bytes 65))))
        (let ((bad (copy-seq good)))
          (setf (aref bad 20) (logxor (aref bad 20) #x40))
          (true (chaos-inject-and-count bridge b bad :checksum)))
        (true (chaos-inject-and-count bridge b (chaos-injected server #o200 next (chaos-bytes 65) :destination #o123053)
                                :wrong-destination))
        (let ((los-before (t::chaos-host-counter b :los-sent)))
          (true (chaos-inject-and-count bridge b (chaos-injected server #o200 next (chaos-bytes 65) :source #o001051)
                                  :non-private-source))
          (is = los-before (t::chaos-host-counter b :los-sent)))
        (let ((stranger (make-instance 'sb-bsd-sockets:inet-socket :type :datagram :protocol :udp))
              (before (t::chaos-host-counter b :foreign-peer)))
          (unwind-protect
               (progn
                 (sb-bsd-sockets:socket-bind stranger #(127 0 0 1) 0)
                 (sb-bsd-sockets:socket-send stranger good (length good)
                                             :address (list #(127 0 0 1) (t::chaos-host-local-port b)))
                 (true (chaos-pump-until (list b) (lambda () (< before (t::chaos-host-counter b :foreign-peer))) 2)))
            (sb-bsd-sockets:socket-close stranger)))
        (is eq nil (t::chaos-read server))
        (true (chaos-inject-and-count bridge b
                                      (chaos-injected server #o200 (t::pkn+ next (+ 1 (t::chaos-conn-window server)))
                                                      (chaos-bytes 90))
                                      :out-of-window))
        (is eq nil (t::chaos-read server))
        (true (chaos-inject-and-count bridge b (chaos-injected server #o200 (t::pkn+ next 1) (chaos-bytes 66))
                                      :received))
        (is eq nil (t::chaos-read server))
        (chaos-fake-send-to bridge good #o123052)
        (is equalp (chaos-bytes 65 66) (chaos-read-all server (list b) :timeout 1 :count 2))
        (let ((sts-before (chaos-fake-log-count bridge 7 #o123052)))
          (true (chaos-inject-and-count bridge b good :duplicate))
          (true (chaos-pump-until (list b) (lambda () (< sts-before (chaos-fake-log-count bridge 7 #o123052))) 2)))
        (let ((los-before (chaos-fake-log-count bridge 9 #o123052)))
          (true (chaos-inject-and-count bridge b (chaos-injected server #o200 1 (chaos-bytes 1) :destination-index 7777)
                                        :los-sent))
          (true (chaos-pump-until (list b) (lambda () (< los-before (chaos-fake-log-count bridge 9 #o123052))) 2)))
        (true (chaos-inject-and-count bridge b (chaos-injected server 9 0 (t::chaos-ascii-octets "spoof")
                                                   :source-index (t::pkn+ (t::chaos-conn-remote-index server) 1))
                                :stray-los))
        (is eq :open (t::chaos-conn-state server))
        (true (chaos-inject-and-count bridge b (chaos-injected server 9 0 (t::chaos-ascii-octets "Test lossage"))
                                      :los-received))
        (is eq :lost (t::chaos-conn-state server))
        (is string= "Test lossage" (t::chaos-conn-reason server))
        (fail (t::chaos-read server) t::chaos-error)
        (fail (t::chaos-write server (chaos-bytes 1)) t::chaos-error)))))

(defun chaos-stream-server (listener payload)
  (handler-case
      (let ((connection (t::chaos-accept listener :timeout 20))
            (chunks '()))
        (t::chaos-write connection payload)
        (let ((ended (t::chaos-finish connection :server :timeout 60 :linger 2
                                                          :sink (lambda (octets) (push octets chunks)))))
          (list :received (t::join-octets (nreverse chunks)) :ended ended
                :contact (t::chaos-conn-contact connection))))
    (error (condition) (list :error (princ-to-string condition)))))

(defun chaos-stream-client (host payload seed)
  (let ((connection (t::chaos-connect host #o123052 "SUPDUP" :timeout 20))
        (state (sb-ext:seed-random-state seed))
        (chunks '())
        (deadline (t::deadline-after 60)))
    (t::chaos-write connection payload)
    (loop
      (let ((input (t::chaos-read connection :max (1+ (random 700 state)) :timeout 1/10)))
        (cond ((eq input :eof) (return))
              ((vectorp input)
               (if (and (> (length input) 4) (zerop (random 4 state)))
                   (let ((keep (random (length input) state)))
                     (push (subseq input 0 keep) chunks)
                     (t::chaos-unread connection (subseq input keep)))
                   (push input chunks)))
              ((not (plusp (t::seconds-until deadline))) (error "stream client timed out")))))
    (let ((ended (t::chaos-finish connection :user :timeout 60 :seen 1)))
      (list :received (t::join-octets (nreverse chunks)) :ended ended))))

(defun chaos-run-stream (a b &key (size 65536))
  (let* ((up (chaos-random-octets size 11))
         (down (chaos-random-octets size 12))
         (listener (t::chaos-listen b "SUPDUP"))
         (thread (sb-thread:make-thread #'chaos-stream-server :name "chaos stream server"
                                                        :arguments (list listener down)))
         (client (handler-case (chaos-stream-client a up 5)
                   (error (condition) (list :error (princ-to-string condition)))))
         (server (sb-thread:join-thread thread :default '(:error "server thread timed out") :timeout 90)))
    (values client server up down)))

(define-test chaos-stream-clean
  :parent chaos
  (with-chaos-pair (bridge a b)
    (multiple-value-bind (client server up down) (chaos-run-stream a b :size 8192)
      (is eq nil (getf client :error))
      (is eq nil (getf server :error))
      (is equalp down (getf client :received))
      (is equalp up (getf server :received))
      (is eq :closed (getf client :ended))
      (is eq :cls (getf server :ended)))))

(define-test chaos-stream-faults
  :parent chaos
  (with-chaos-fake-bridge (bridge :loss 0.1 :duplicate 0.05 :reorder 0.1 :seed 7)
    (let ((a (open-chaos-test-host bridge #o123051 :first-packet-number 65530))
          (b (open-chaos-test-host bridge #o123052 :first-packet-number 65500)))
      (unwind-protect
           (progn
             (true (chaos-pump-until (list a b) (lambda () (chaos-registered-p bridge #o123051 #o123052))))
             (multiple-value-bind (client server up down) (chaos-run-stream a b)
               (is eq nil (getf client :error))
               (is eq nil (getf server :error))
               (is = 65536 (length (getf client :received)))
               (true (equalp down (getf client :received)))
               (true (equalp up (getf server :received)))
               (is string= "SUPDUP" (getf server :contact))
               (is eq :closed (getf client :ended))
               (true (member (getf server :ended) '(:cls :timeout :lost)))
               (true (plusp (chaos-fake-counter bridge :lost)))
               (true (plusp (chaos-fake-counter bridge :duplicated)))
               (true (plusp (chaos-fake-counter bridge :reordered)))
               (true (plusp (+ (t::chaos-host-counter a :retransmitted) (t::chaos-host-counter b :retransmitted))))
               (true (plusp (+ (t::chaos-host-counter a :duplicate) (t::chaos-host-counter b :duplicate))))))
        (t::close-chaos-host a)
        (t::close-chaos-host b)))))

(defstruct (chaos-script (:constructor %make-chaos-script))
  socket
  host
  (log '()))

(defun open-chaos-script (&rest arguments)
  (let ((socket (make-instance 'sb-bsd-sockets:inet-socket :type :datagram :protocol :udp))
        (opened nil))
    (unwind-protect
         (progn
           (sb-bsd-sockets:socket-bind socket #(127 0 0 1) 0)
           (setf (sb-bsd-sockets:non-blocking-mode socket) t)
           (let ((host (apply #'t::open-chaos-host
                              (append arguments
                                      (chaos-network-arguments
                                       :bridge-port (nth-value 1 (sb-bsd-sockets:socket-name socket)))
                                      (list :address #o123051
                                            :bridge-host "127.0.0.1"
                                            :local-host "127.0.0.1"
                                            :keepalive-interval nil
                                            :retransmit-interval 1/50)))))
             (setf opened t)
             (%make-chaos-script :socket socket :host host)))
      (unless opened (sb-bsd-sockets:socket-close socket)))))

(defmacro with-chaos-script ((script host &rest arguments) &body body)
  `(let* ((,script (open-chaos-script ,@arguments))
          (,host (chaos-script-host ,script)))
     (unwind-protect (progn ,@body)
       (t::close-chaos-host ,host)
       (sb-bsd-sockets:socket-close (chaos-script-socket ,script)))))

(defun chaos-script-drain (script)
  (let ((buffer (make-array 2048 :element-type '(unsigned-byte 8))))
    (loop
      (multiple-value-bind (data length)
          (handler-case (sb-bsd-sockets:socket-receive (chaos-script-socket script) buffer nil)
            (sb-bsd-sockets:socket-error () nil))
        (unless data (return))
        (push (list :opcode (aref buffer 4)
                    :count (ldb (byte 12 0) (chaos-wire-word buffer 6))
                    :destination (chaos-wire-word buffer 8)
                    :destination-index (chaos-wire-word buffer 10)
                    :source (chaos-wire-word buffer 12)
                    :source-index (chaos-wire-word buffer 14)
                    :number (chaos-wire-word buffer 16)
                    :acknowledgement (chaos-wire-word buffer 18)
                    :wire (subseq buffer 20 (- length 6)))
              (chaos-script-log script))))))

(defun chaos-script-sent (script opcode &optional number)
  (remove-if-not (lambda (packet)
                   (and (= opcode (getf packet :opcode))
                        (or (null number) (= number (getf packet :number)))))
                 (reverse (chaos-script-log script))))

(defun chaos-script-await (script opcode &key number (count 1) (timeout 5))
  (let ((deadline (t::deadline-after timeout)))
    (loop
      (chaos-script-drain script)
      (let ((found (chaos-script-sent script opcode number)))
        (when (>= (length found) count) (return (first (last found)))))
      (unless (plusp (t::seconds-until deadline)) (return nil))
      (t::chaos-pump (chaos-script-host script) :wait 1/1000))))

(defun chaos-script-quiet (script seconds)
  (chaos-pump-until (list (chaos-script-host script)) (constantly nil) seconds)
  (chaos-script-drain script)
  (reverse (chaos-script-log script)))

(defun chaos-script-forget (script)
  (chaos-script-drain script)
  (setf (chaos-script-log script) '()))

(defun chaos-script-deliver (script &rest fields)
  (let* ((host (chaos-script-host script))
         (before (t::chaos-host-counter host :received))
         (octets (t::chaos-encode (apply #'t::make-chaos-packet
                                         (append fields (list :destination #o123051 :source #o123050))))))
    (sb-bsd-sockets:socket-send (chaos-script-socket script) octets (length octets)
                                :address (list #(127 0 0 1) (t::chaos-host-local-port host)))
    (chaos-pump-until (list host) (lambda () (< before (t::chaos-host-counter host :received))))))

(defun chaos-script-text (packet)
  (let ((wire (getf packet :wire)))
    (map 'string (lambda (i) (code-char (aref wire (logxor i 1))))
         (loop for i from 0 below (getf packet :count) collect i))))

(define-test chaos-server-rules
  :parent chaos
  (with-chaos-script (script host :first-packet-number 65535 :probe-interval 3600)
    (let ((listener (t::chaos-listen host "SUPDUP")))
      (true (chaos-script-deliver script :opcode 1 :source-index 7 :number 100
                                         :data (t::chaos-ascii-octets "SUPDUP")))
      (let* ((server (t::chaos-accept listener))
             (index (t::chaos-conn-index server))
             (opn (chaos-script-await script 2)))
        (flet ((deliver (opcode number acknowledgement &optional (data (chaos-bytes)))
                 (chaos-script-deliver script :opcode opcode :destination-index index :source-index 7
                                              :number number :acknowledgement acknowledgement :data data)))
          (is = 65535 (getf opn :number))
          (is = 100 (getf opn :acknowledgement))
          (is = #o123050 (getf opn :destination))
          (is = 7 (getf opn :destination-index))
          (is = index (getf opn :source-index))
          (is equalp (chaos-bytes 0 100 0 16) (getf opn :wire))
          (t::chaos-write server (chaos-bytes 0 255 13))
          (true (chaos-script-await script 2 :count 3))
          (is eq nil (chaos-script-sent script #o200))
          (is eq nil (chaos-script-sent script 6))
          (chaos-script-forget script)
          (true (deliver 7 101 65535 (chaos-bytes 255 255 3 0)))
          (let ((dat (chaos-script-await script #o200)))
            (is = 0 (getf dat :number))
            (is = 100 (getf dat :acknowledgement))
            (is = 3 (getf dat :count))
            (is equalp (chaos-bytes 255 0 0 13) (getf dat :wire)))
          (chaos-script-forget script)
          (t::chaos-write server (chaos-random-octets (* 5 488) 3))
          (true (chaos-script-await script #o200 :number 2 :count 2))
          (true (chaos-script-await script #o200 :number 0))
          (is = 488 (getf (first (chaos-script-sent script #o200 1)) :count))
          (is eq nil (chaos-script-sent script #o200 3))
          (is eq nil (chaos-script-sent script 2))
          (true (deliver 7 101 65535 (chaos-bytes 2 0 3 0)))
          (chaos-script-forget script)
          (is eq nil (chaos-script-quiet script 1/10))
          (true (deliver 7 101 1 (chaos-bytes 2 0 3 0)))
          (true (chaos-script-await script #o200 :number 4))
          (true (chaos-script-sent script #o200 3))
          (is eq nil (chaos-script-sent script #o200 5))
          (true (deliver #o200 101 4 (chaos-bytes 0 255 13 10 28)))
          (true (chaos-script-await script #o200 :number 5))
          (is equalp (chaos-bytes 0 255 13 10 28) (t::chaos-read server))
          (chaos-script-forget script)
          (true (deliver 6 102 5))
          (let ((sts (chaos-script-await script 7)))
            (is = 101 (getf sts :acknowledgement))
            (is equalp (chaos-bytes 0 101 0 16) (getf sts :wire)))
          (chaos-script-forget script)
          (loop for number from 102 to 106
                do (true (deliver #o200 number 5 (chaos-bytes number)))
                   (when (= number 106)
                     (is eq nil (chaos-script-quiet script 1/20)))
                   (is equalp (chaos-bytes number) (t::chaos-read server)))
          (let ((sts (chaos-script-await script 7)))
            (is = 106 (getf sts :acknowledgement))
            (is equalp (chaos-bytes 0 106 0 16) (getf sts :wire)))
          (chaos-script-forget script)
          (setf (t::chaos-host-probe-interval host) 1/50
                (t::chaos-conn-next-probe server) 0)
          (is eq nil (chaos-script-quiet script 1/10))
          (t::chaos-write server (chaos-bytes 9))
          (true (chaos-script-await script 6 :count 2))
          (true (deliver 7 107 6 (chaos-bytes 6 0 3 0)))
          (chaos-script-forget script)
          (is eq nil (chaos-script-quiet script 1/10))
          (setf (t::chaos-host-idle-probe host) 1/20)
          (true (chaos-script-await script 6 :count 2))
          (is eq :open (t::chaos-conn-state server))
          (setf (t::chaos-host-give-up host) 1/5)
          (true (chaos-pump-until (list host) (lambda () (eq :incomplete (t::chaos-conn-state server)))))
          (fail (t::chaos-read server) t::chaos-error))))))

(define-test chaos-user-rules
  :parent chaos
  (with-chaos-script (script host :first-packet-number 300 :probe-interval 3600)
    (let* ((client (t::chaos-request-connection host #o123050 "TELNET" :arguments "X Y"))
           (index (t::chaos-conn-index client))
           (rfc (chaos-script-await script 1 :count 2)))
      (flet ((deliver (opcode number acknowledgement &optional (data (chaos-bytes)) (to index) (from 9))
               (chaos-script-deliver script :opcode opcode :destination-index to :source-index from
                                            :number number :acknowledgement acknowledgement :data data)))
        (is = 300 (getf rfc :number))
        (is = #o123050 (getf rfc :destination))
        (is = 0 (getf rfc :destination-index))
        (is = index (getf rfc :source-index))
        (is = 10 (getf rfc :count))
        (is equalp (t::chaos-ascii-octets "ETNLTEX Y ") (getf rfc :wire))
        (true (deliver 2 500 300 (chaos-bytes 44 1 2 0)))
        (is eq :open (t::chaos-conn-state client))
        (let ((sts (chaos-script-await script 7)))
          (is = 9 (getf sts :destination-index))
          (is = 500 (getf sts :acknowledgement))
          (is equalp (chaos-bytes 1 244 0 16) (getf sts :wire)))
        (chaos-script-forget script)
        (true (deliver 2 500 300 (chaos-bytes 44 1 2 0)))
        (true (chaos-script-await script 7))
        (chaos-script-quiet script 1/10)
        (is eq nil (chaos-script-sent script 9))
        (is eq nil (chaos-script-sent script 1))
        (is eq :open (t::chaos-conn-state client))
        (t::chaos-write client (chaos-random-octets (* 3 488) 4))
        (true (chaos-script-await script #o200 :number 302 :count 2))
        (true (chaos-script-sent script #o200 301))
        (is eq nil (chaos-script-sent script #o200 303))
        (is eq nil (chaos-script-sent script 6))
        (chaos-script-forget script)
        (true (deliver 12 501 302))
        (true (chaos-script-await script #o200 :number 303))
        (is eq nil (chaos-script-sent script 7))
        (is eq :eof (t::chaos-read client))
        (is = 501 (getf (chaos-script-await script 7) :acknowledgement))
        (true (deliver 3 502 303 (t::chaos-ascii-octets "bye")))
        (is eq :closed (t::chaos-read client))
        (is string= "bye" (t::chaos-conn-reason client))
        (fail (t::chaos-write client (chaos-bytes 1)) t::chaos-error)
        (chaos-script-forget script)
        (true (deliver #o200 502 303 (chaos-bytes 1)))
        (let ((los (chaos-script-await script 9)))
          (is = #o123050 (getf los :destination))
          (is = 9 (getf los :destination-index))
          (is = index (getf los :source-index)))
        (true (deliver 6 502 303))
        (true (deliver 2 500 300 (chaos-bytes 44 1 2 0)))
        (chaos-script-drain script)
        (is = 3 (length (chaos-script-sent script 9)))
        (chaos-script-forget script)
        (true (deliver 9 502 303 (t::chaos-ascii-octets "stray")))
        (true (deliver 11 0 0))
        (true (deliver 13 0 0 (chaos-bytes 1 2)))
        (is eq nil (chaos-script-quiet script 1/20))
        (let* ((pending (t::chaos-request-connection host #o123050 "SUPDUP"))
               (pending-index (t::chaos-conn-index pending)))
          (true (deliver 6 0 0 (chaos-bytes) pending-index))
          (chaos-script-drain script)
          (is eq nil (chaos-script-sent script 9))
          (true (deliver 5 0 0 (chaos-bytes 1 2 3) pending-index 0))
          (is eq :answered (t::chaos-conn-state pending))
          (is equalp (chaos-bytes 1 2 3) (t::chaos-conn-answer pending))
          (chaos-script-forget script)
          (is eq nil (chaos-script-quiet script 1/10)))
        (let ((simple (t::chaos-request-connection host #o123050 "TIME" :simple t)))
          (chaos-script-forget script)
          (true (deliver 2 1 0 (chaos-bytes 0 0 1 0) (t::chaos-conn-index simple) 11))
          (is = 11 (getf (chaos-script-await script 3) :destination-index))
          (is eq :closed (t::chaos-conn-state simple)))
        (let ((early (t::chaos-request-connection host #o123050 "SUPDUP")))
          (chaos-script-forget script)
          (true (deliver #o200 1 0 (chaos-bytes 1) (t::chaos-conn-index early)))
          (true (chaos-script-await script 9))
          (is eq :rfc-sent (t::chaos-conn-state early)))))))

(define-test chaos-refusals
  :parent chaos
  (with-chaos-script (script host)
    (fail (t::chaos-request-connection host #o001051 "SUPDUP") t::chaos-error)
    (fail (t::chaos-request-connection host #o123000 "SUPDUP") t::chaos-error)
    (fail (t::chaos-request-connection host #o123050 "supdup") t::chaos-error)
    (fail (t::chaos-request-connection host #o123050 "SUPDUP" :arguments (make-string 488 :initial-element #\A))
          t::chaos-error)
    (is = 0 (hash-table-count (t::chaos-host-connections host)))
    (is = 0 (t::chaos-host-counter host :sent))
    (true (chaos-script-deliver script :opcode 1 :source-index 5 :number 1 :data (chaos-bytes 70 200 255 79)))
    (let ((cls (chaos-script-await script 3)))
      (is = 5 (getf cls :destination-index))
      (is string= "No server for F??O" (chaos-script-text cls)))
    (chaos-script-forget script)
    (true (chaos-script-deliver script :opcode 1 :source-index 6 :number 1
                                       :data (t::chaos-octets (make-list 488 :initial-element 65))))
    (let ((cls (chaos-script-await script 3)))
      (is = 6 (getf cls :destination-index))
      (true (<= (getf cls :count) 488))
      (is = 0 (search "No server for AAAA" (chaos-script-text cls))))
    (chaos-script-forget script)
    (true (chaos-script-deliver script :opcode 1 :source-index 8 :number 1 :data (chaos-bytes)))
    (is = 8 (getf (chaos-script-await script 3) :destination-index))
    (true (chaos-script-deliver script :opcode 1 :destination-index 4 :source-index 8 :number 1
                                       :data (t::chaos-ascii-octets "SUPDUP")))
    (true (chaos-script-await script 9))
    (true (chaos-script-deliver script :opcode 0 :source-index 8))
    (true (chaos-script-await script 9 :count 2))
    (is = 0 (t::chaos-host-counter host :rfc-received)))
  (fail (apply #'t::open-chaos-host :address #o123051 :bridge-host "127.0.0.1" :keepalive-interval nil
               :name (string (code-char 233)) (chaos-network-arguments))
        t::chaos-error))
