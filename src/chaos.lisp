(in-package #:ttest)

(define-condition chaos-error (transport-error) ())

(defun chaos-fail (control &rest arguments)
  (error 'chaos-error :message (apply #'format nil control arguments)))

(defparameter *chaos-opcodes*
  '((:rfc . 1) (:opn . 2) (:cls . 3) (:fwd . 4) (:ans . 5) (:sns . 6) (:sts . 7)
    (:rut . 8) (:los . 9) (:lsn . 10) (:mnt . 11) (:eof . 12) (:unc . 13) (:dat . #o200)))

(defconstant +chaos-max-data+ 488)

(defun chaos-opcode (name)
  (or (cdr (assoc name *chaos-opcodes*)) (error "Unknown Chaos opcode ~S" name)))

(defun chaos-opcode-name (code)
  (cond ((>= code #o300) :dat16)
        ((>= code #o200) :dat)
        (t (or (car (rassoc code *chaos-opcodes*)) :unknown))))

(defun pkn+ (number delta)
  (ldb (byte 16 0) (+ number delta)))

(defun pkn- (a b)
  (let ((difference (ldb (byte 16 0) (- a b))))
    (if (logbitp 15 difference) (- difference 65536) difference)))

(defun chaos-now ()
  (/ (get-internal-real-time) internal-time-units-per-second))

(defun chaos-octets (sequence)
  (coerce sequence '(simple-array (unsigned-byte 8) (*))))

(defun chaos-ascii-octets (string)
  (chaos-octets (map 'vector (lambda (char)
                               (let ((code (char-code char)))
                                 (if (< code 128) code (chaos-fail "Non-ASCII character in ~S" string))))
                     string)))

(defun chaos-octets-ascii (octets)
  (map 'string #'code-char octets))

(defun chaos-reason-octets (text)
  (chaos-octets (map 'vector (lambda (char)
                               (let ((code (char-code char)))
                                 (if (< 31 code 127) code (char-code #\?))))
                     (subseq text 0 (min +chaos-max-data+ (length text))))))

(defun chaos-words-octets (&rest words)
  (let ((octets (make-array (* 2 (length words)) :element-type '(unsigned-byte 8))))
    (loop for word in words
          for offset from 0 by 2
          do (setf (aref octets offset) (ldb (byte 8 0) word)
                   (aref octets (1+ offset)) (ldb (byte 8 8) word)))
    octets))

(defun chaos-octets-word (octets index)
  (let ((offset (* 2 index)))
    (when (< (1+ offset) (length octets))
      (logior (aref octets offset) (ash (aref octets (1+ offset)) 8)))))

(defun chaos-octets-u32 (octets)
  (unless (= 4 (length octets))
    (chaos-fail "Expected a 4-octet answer, got ~D octets" (length octets)))
  (loop for i from 0 below 4 sum (ash (aref octets i) (* 8 i))))

(defun chaos-address-string (address)
  (format nil "~O" address))

(defun chaos-parse-address (address)
  (etypecase address
    (integer address)
    (string (parse-integer address :radix 8))))

(defun chaos-subnet-host-p (subnet address)
  (and (= (ldb (byte 8 8) address) subnet)
       (/= 0 (ldb (byte 8 0) address))))

(defun chaos-ipv4 (host)
  (let ((octets (etypecase host
                  (string (mapcar (lambda (part)
                                    (and (plusp (length part)) (every #'digit-char-p part) (parse-integer part)))
                                  (uiop:split-string host :separator ".")))
                  (vector (coerce host 'list)))))
    (unless (and (= 4 (length octets)) (every (lambda (octet) (typep octet '(integer 0 255))) octets))
      (chaos-fail "Not a numeric IPv4 address: ~S" host))
    (chaos-octets octets)))

(defstruct chaos-packet
  (opcode 0)
  (forwarding 0)
  (destination 0)
  (destination-index 0)
  (source 0)
  (source-index 0)
  (number 0)
  (acknowledgement 0)
  (data (empty-octets))
  (hardware-destination 0)
  (hardware-source 0))

(defun chaos-checksum (octets start end)
  (let ((sum 0))
    (loop for offset from start below end by 2
          do (incf sum (logior (ash (aref octets offset) 8) (aref octets (1+ offset)))))
    (loop while (> sum #xffff)
          do (setf sum (+ (logand sum #xffff) (ash sum -16))))
    (logxor sum #xffff)))

(defun chaos-encode (packet)
  (let* ((data (chaos-packet-data packet))
         (count (length data))
         (padded (+ count (logand count 1)))
         (octets (make-array (+ 4 16 padded 6) :element-type '(unsigned-byte 8) :initial-element 0)))
    (when (> count +chaos-max-data+)
      (chaos-fail "Chaos packet data of ~D octets exceeds ~D" count +chaos-max-data+))
    (flet ((word (offset value)
             (setf (aref octets offset) (ldb (byte 8 8) value)
                   (aref octets (1+ offset)) (ldb (byte 8 0) value))))
      (replace octets #(1 1 0 0))
      (word 4 (ash (chaos-packet-opcode packet) 8))
      (word 6 (logior (ash (chaos-packet-forwarding packet) 12) count))
      (word 8 (chaos-packet-destination packet))
      (word 10 (chaos-packet-destination-index packet))
      (word 12 (chaos-packet-source packet))
      (word 14 (chaos-packet-source-index packet))
      (word 16 (chaos-packet-number packet))
      (word 18 (chaos-packet-acknowledgement packet))
      (dotimes (i count)
        (setf (aref octets (+ 20 (logxor i 1))) (aref data i)))
      (word (+ 20 padded) (chaos-packet-hardware-destination packet))
      (word (+ 22 padded) (chaos-packet-hardware-source packet))
      (word (+ 24 padded) (chaos-checksum octets 4 (+ 24 padded))))
    octets))

(defun chaos-decode (octets &optional (length (length octets)))
  (flet ((word (offset)
           (logior (ash (aref octets offset) 8) (aref octets (1+ offset)))))
    (cond ((< length 26) (values nil :short))
          ((mismatch #(1 1 0 0) octets :end2 4) (values nil :chudp-header))
          ((oddp length) (values nil :length))
          ((/= 0 (chaos-checksum octets 4 length)) (values nil :checksum))
          (t
           (let* ((count (ldb (byte 12 0) (word 6)))
                  (padded (+ count (logand count 1))))
             (if (or (> count +chaos-max-data+) (/= length (+ 4 16 padded 6)))
                 (values nil :length)
                 (let ((data (make-array count :element-type '(unsigned-byte 8))))
                   (dotimes (i count)
                     (setf (aref data i) (aref octets (+ 20 (logxor i 1)))))
                   (make-chaos-packet :opcode (ldb (byte 8 8) (word 4))
                                      :forwarding (ldb (byte 4 12) (word 6))
                                      :destination (word 8)
                                      :destination-index (word 10)
                                      :source (word 12)
                                      :source-index (word 14)
                                      :number (word 16)
                                      :acknowledgement (word 18)
                                      :data data
                                      :hardware-destination (word (+ 20 padded))
                                      :hardware-source (word (+ 22 padded))))))))))

(defstruct (chaos-host (:constructor %make-chaos-host))
  address
  name
  socket
  bridge-endpoint
  bridge-address
  subnet
  reserved-addresses
  local-port
  (connections (make-hash-table))
  (listeners (make-hash-table :test 'equal))
  (keepalives (make-hash-table))
  (counters (make-hash-table))
  (window 16)
  (retransmit-interval 1/2)
  (probe-interval 5)
  (idle-probe 60)
  (give-up 90)
  keepalive-interval
  (next-keepalive 0)
  last-keepalive-answer
  (last-index 0)
  first-packet-number
  (random-state (make-random-state t))
  (output-limit 1048576)
  (buffer (make-array 2048 :element-type '(unsigned-byte 8))))

(defstruct (chaos-connection (:conc-name chaos-conn-))
  host
  index
  state
  contact
  arguments
  remote-address
  (remote-index 0)
  simple
  answer
  reason
  window
  (remote-window 1)
  (send-number 0)
  (remote-ack 0)
  (send-queue '())
  (output '())
  (output-offset 0)
  (output-size 0)
  established
  opn-number
  (receipt 0)
  (read-ack 0)
  (ack-sent 0)
  (out-of-order (make-hash-table))
  (inbox '())
  (buffer (empty-octets))
  (buffer-start 0)
  (last-received 0)
  (next-retransmit 0)
  (next-probe 0))

(defstruct chaos-listener
  host
  contact
  (pending '()))

(defun chaos-count (host key)
  (incf (gethash key (chaos-host-counters host) 0)))

(defun chaos-host-counter (host key)
  (gethash key (chaos-host-counters host) 0))

(defun chaos-remote-address (host address)
  (let ((address (chaos-parse-address address))
        (subnet (chaos-host-subnet host)))
    (unless (chaos-subnet-host-p subnet address)
      (chaos-fail "Chaos address ~O is not a host on subnet ~O" address subnet))
    address))

(defun chaos-check-own-address (address subnet bridge-address reserved-addresses)
  (unless (chaos-subnet-host-p subnet address)
    (chaos-fail "Chaos address ~O is not a host on subnet ~O" address subnet))
  (when (or (= address bridge-address) (member address reserved-addresses))
    (chaos-fail "Chaos address ~O is reserved" address)))

(defun chaos-require-arguments (&rest names-and-presence)
  (loop for (name present) on names-and-presence by #'cddr
        unless present
          do (chaos-fail "Missing required Chaos argument ~S" name)))

(defun open-chaos-host (&key address name bridge-host bridge-port bridge-address subnet
                             (reserved-addresses nil reserved-addresses-p)
                             (local-host "0.0.0.0") (local-port 0) (window 16)
                             (retransmit-interval 1/2) (probe-interval 5) (idle-probe 60) (give-up 90)
                             (keepalive-interval 30) first-packet-number random-state)
  (chaos-require-arguments :subnet subnet :reserved-addresses reserved-addresses-p
                           :bridge-address bridge-address :bridge-port bridge-port)
  (unless (typep subnet '(integer 1 255))
    (chaos-fail "Chaos subnet ~S is not a number from 1 to 377 octal" subnet))
  (unless (typep bridge-port '(integer 1 65535))
    (chaos-fail "Bridge UDP port ~S is not a number from 1 to 65535" bridge-port))
  (unless (listp reserved-addresses)
    (chaos-fail "Reserved Chaos addresses ~S are not a list" reserved-addresses))
  (let ((address (chaos-parse-address address))
        (bridge-address (chaos-parse-address bridge-address))
        (reserved-addresses (mapcar #'chaos-parse-address reserved-addresses)))
    (chaos-check-own-address address subnet bridge-address reserved-addresses)
    (unless (chaos-subnet-host-p subnet bridge-address)
      (chaos-fail "Bridge address ~O is not on subnet ~O" bridge-address subnet))
    (when name (chaos-ascii-octets name))
    (let* ((bridge-endpoint (list (chaos-ipv4 bridge-host) bridge-port))
           (local-address (chaos-ipv4 local-host))
           (socket (make-instance 'sb-bsd-sockets:inet-socket :type :datagram :protocol :udp))
           (opened nil))
      (unwind-protect
           (progn
             (sb-bsd-sockets:socket-bind socket local-address local-port)
             (setf (sb-bsd-sockets:non-blocking-mode socket) t)
             (let* ((random-state (or random-state (make-random-state t)))
                    (host (%make-chaos-host :address address
                                            :name (or name (format nil "TTEST-~O" address))
                                            :socket socket
                                            :bridge-endpoint bridge-endpoint
                                            :bridge-address bridge-address
                                            :subnet subnet
                                            :reserved-addresses reserved-addresses
                                            :local-port (nth-value 1 (sb-bsd-sockets:socket-name socket))
                                            :window window
                                            :retransmit-interval retransmit-interval
                                            :probe-interval probe-interval
                                            :idle-probe idle-probe
                                            :give-up give-up
                                            :keepalive-interval keepalive-interval
                                            :first-packet-number first-packet-number
                                            :random-state random-state
                                            :last-index (random 65536 random-state))))
               (when keepalive-interval (chaos-send-keepalive host))
               (setf opened t)
               host))
        (unless opened (sb-bsd-sockets:socket-close socket))))))

(defun close-chaos-host (host)
  (loop for connection in (loop for c being the hash-values of (chaos-host-connections host) collect c)
        when (eq :open (chaos-conn-state connection))
          do (chaos-close connection "Host closing"))
  (sb-bsd-sockets:socket-close (chaos-host-socket host)))

(defmacro with-chaos-host ((var &rest arguments) &body body)
  `(let ((,var (open-chaos-host ,@arguments)))
     (unwind-protect (progn ,@body)
       (close-chaos-host ,var))))

(defun chaos-host-description (host)
  (destructuring-bind (ip port) (chaos-host-bridge-endpoint host)
    (list :address (chaos-address-string (chaos-host-address host))
          :local-port (chaos-host-local-port host)
          :bridge (format nil "~{~D~^.~}:~D" (coerce ip 'list) port)
          :bridge-address (chaos-address-string (chaos-host-bridge-address host))
          :window (chaos-host-window host)
          :retransmit-interval (chaos-host-retransmit-interval host)
          :keepalive-interval (chaos-host-keepalive-interval host))))

(defun chaos-transmit (host packet)
  (setf (chaos-packet-hardware-destination packet) (chaos-host-bridge-address host)
        (chaos-packet-hardware-source packet) (chaos-host-address host))
  (let ((octets (chaos-encode packet)))
    (handler-case
        (progn
          (sb-bsd-sockets:socket-send (chaos-host-socket host) octets (length octets)
                                      :address (chaos-host-bridge-endpoint host))
          (chaos-count host :sent))
      (sb-bsd-sockets:socket-error ()
        (chaos-count host :send-failed)))))

(defun chaos-allocate-index (host)
  (loop
    (let ((index (setf (chaos-host-last-index host) (pkn+ (chaos-host-last-index host) 1))))
      (unless (or (zerop index)
                  (gethash index (chaos-host-connections host))
                  (gethash index (chaos-host-keepalives host)))
        (return index)))))

(defun chaos-first-number (host)
  (or (chaos-host-first-packet-number host)
      (random 65536 (chaos-host-random-state host))))

(defun chaos-send-keepalive (host)
  (let ((now (chaos-now))
        (interval (chaos-host-keepalive-interval host))
        (keepalives (chaos-host-keepalives host)))
    (loop for index being the hash-keys of keepalives using (hash-value sent)
          when (> (- now sent) (* 2 interval))
            do (remhash index keepalives))
    (let ((index (chaos-allocate-index host)))
      (setf (gethash index keepalives) now)
      (chaos-transmit host (make-chaos-packet :opcode (chaos-opcode :rfc)
                                              :destination (chaos-host-bridge-address host)
                                              :source (chaos-host-address host)
                                              :source-index index
                                              :number 1
                                              :data (chaos-ascii-octets "STATUS")))
      (chaos-count host :keepalive-sent)
      (setf (chaos-host-next-keepalive host) (+ now interval)))))

(defun chaos-send-los (host packet reason)
  (chaos-count host :los-sent)
  (chaos-transmit host (make-chaos-packet :opcode (chaos-opcode :los)
                                          :destination (chaos-packet-source packet)
                                          :destination-index (chaos-packet-source-index packet)
                                          :source (chaos-host-address host)
                                          :source-index (chaos-packet-destination-index packet)
                                          :number (chaos-packet-acknowledgement packet)
                                          :data (chaos-ascii-octets reason))))

(defun chaos-send-reply (host packet opcode data)
  (chaos-transmit host (make-chaos-packet :opcode (chaos-opcode opcode)
                                          :destination (chaos-packet-source packet)
                                          :destination-index (chaos-packet-source-index packet)
                                          :source (chaos-host-address host)
                                          :data data)))

(defun chaos-conn-packet (connection opcode &key (data (empty-octets)) number)
  (setf (chaos-conn-ack-sent connection) (chaos-conn-read-ack connection))
  (make-chaos-packet :opcode (if (integerp opcode) opcode (chaos-opcode opcode))
                     :destination (chaos-conn-remote-address connection)
                     :destination-index (chaos-conn-remote-index connection)
                     :source (chaos-host-address (chaos-conn-host connection))
                     :source-index (chaos-conn-index connection)
                     :number (or number (pkn+ (chaos-conn-send-number connection) 1))
                     :acknowledgement (chaos-conn-read-ack connection)
                     :data data))

(defun chaos-conn-send-controlled (connection opcode data)
  (let ((packet (chaos-conn-packet connection opcode :data data)))
    (setf (chaos-conn-send-number connection) (chaos-packet-number packet)
          (chaos-conn-send-queue connection)
          (nconc (chaos-conn-send-queue connection) (list (cons packet (chaos-now)))))
    (chaos-transmit (chaos-conn-host connection) packet)
    packet))

(defun chaos-conn-send-sts (connection)
  (chaos-transmit (chaos-conn-host connection)
                  (chaos-conn-packet connection :sts
                                     :data (chaos-words-octets (chaos-conn-receipt connection)
                                                               (chaos-conn-window connection)))))

(defun chaos-conn-register (connection)
  (setf (gethash (chaos-conn-index connection)
                 (chaos-host-connections (chaos-conn-host connection)))
        connection))

(defun chaos-release (connection)
  (let ((table (chaos-host-connections (chaos-conn-host connection))))
    (when (eq connection (gethash (chaos-conn-index connection) table))
      (remhash (chaos-conn-index connection) table)))
  (unless (member (chaos-conn-state connection) '(:lost :incomplete))
    (setf (chaos-conn-state connection) :closed))
  connection)

(defun chaos-conn-break (connection state reason)
  (setf (chaos-conn-state connection) state
        (chaos-conn-reason connection) reason)
  (chaos-release connection))

(defun chaos-conn-matches-p (connection packet)
  (and (= (chaos-packet-source packet) (chaos-conn-remote-address connection))
       (or (eq :rfc-sent (chaos-conn-state connection))
           (= (chaos-packet-source-index packet) (chaos-conn-remote-index connection)))))

(defun chaos-conn-note-receipt (connection receipt)
  (when (<= (pkn- receipt (chaos-conn-send-number connection)) 0)
    (setf (chaos-conn-send-queue connection)
          (remove-if (lambda (entry) (<= (pkn- (chaos-packet-number (car entry)) receipt) 0))
                     (chaos-conn-send-queue connection)))
    (let ((opn (chaos-conn-opn-number connection)))
      (when (and opn (not (chaos-conn-established connection)) (>= (pkn- receipt opn) 0))
        (setf (chaos-conn-established connection) t)))))

(defun chaos-conn-note-ack (connection ack)
  (when (and (plusp (pkn- ack (chaos-conn-remote-ack connection)))
             (<= (pkn- ack (chaos-conn-send-number connection)) 0))
    (setf (chaos-conn-remote-ack connection) ack))
  (chaos-conn-note-receipt connection ack))

(defun chaos-conn-retransmit (connection now)
  (let* ((host (chaos-conn-host connection))
         (recent (min 1/30 (/ (chaos-host-retransmit-interval host) 2))))
    (dolist (entry (chaos-conn-send-queue connection))
      (when (<= (cdr entry) (- now recent))
        (unless (eq :rfc-sent (chaos-conn-state connection))
          (setf (chaos-packet-acknowledgement (car entry)) (chaos-conn-read-ack connection)
                (chaos-conn-ack-sent connection) (chaos-conn-read-ack connection)))
        (chaos-transmit host (car entry))
        (chaos-count host :retransmitted)
        (setf (cdr entry) now)))))

(defun chaos-conn-take-output (connection)
  (let ((chunks '())
        (room +chaos-max-data+))
    (loop while (and (plusp room)
                     (chaos-conn-output connection)
                     (vectorp (first (chaos-conn-output connection))))
          do (let* ((head (first (chaos-conn-output connection)))
                    (start (chaos-conn-output-offset connection))
                    (count (min room (- (length head) start))))
               (push (subseq head start (+ start count)) chunks)
               (decf room count)
               (decf (chaos-conn-output-size connection) count)
               (if (= (+ start count) (length head))
                   (setf (chaos-conn-output connection) (rest (chaos-conn-output connection))
                         (chaos-conn-output-offset connection) 0)
                   (setf (chaos-conn-output-offset connection) (+ start count)))))
    (join-octets (nreverse chunks))))

(defun chaos-conn-flush (connection)
  (loop while (and (eq :open (chaos-conn-state connection))
                   (chaos-conn-established connection)
                   (chaos-conn-output connection)
                   (< (pkn- (chaos-conn-send-number connection) (chaos-conn-remote-ack connection))
                      (chaos-conn-remote-window connection)))
        do (if (eq :eof (first (chaos-conn-output connection)))
               (progn (pop (chaos-conn-output connection))
                      (chaos-conn-send-controlled connection :eof (empty-octets)))
               (chaos-conn-send-controlled connection :dat (chaos-conn-take-output connection)))))

(defun chaos-conn-timers (connection now)
  (let ((host (chaos-conn-host connection)))
    (when (member (chaos-conn-state connection) '(:rfc-sent :open))
      (when (>= now (chaos-conn-next-retransmit connection))
        (chaos-conn-retransmit connection now)
        (setf (chaos-conn-next-retransmit connection) (+ now (chaos-host-retransmit-interval host)))))
    (when (eq :open (chaos-conn-state connection))
      (let ((idle (- now (chaos-conn-last-received connection))))
        (cond ((> idle (chaos-host-give-up host))
               (chaos-conn-break connection :incomplete "No response to probes"))
              ((not (or (/= (chaos-conn-remote-ack connection) (chaos-conn-send-number connection))
                        (> idle (chaos-host-idle-probe host))))
               (setf (chaos-conn-next-probe connection) (+ now (chaos-host-probe-interval host))))
              ((>= now (chaos-conn-next-probe connection))
               (chaos-transmit host (chaos-conn-packet connection :sns))
               (chaos-count host :probes)
               (setf (chaos-conn-next-probe connection) (+ now (chaos-host-probe-interval host))))))
      (chaos-conn-flush connection))))

(defun chaos-run-timers (host)
  (let ((now (chaos-now)))
    (when (and (chaos-host-keepalive-interval host) (>= now (chaos-host-next-keepalive host)))
      (chaos-send-keepalive host))
    (dolist (connection (loop for c being the hash-values of (chaos-host-connections host) collect c))
      (chaos-conn-timers connection now))))

(defun chaos-split-contact (octets)
  (let* ((text (chaos-octets-ascii octets))
         (space (position #\Space text)))
    (values (subseq text 0 space) (if space (subseq text (1+ space)) ""))))

(defun chaos-valid-contact-p (contact)
  (and (plusp (length contact))
       (every (lambda (char) (and (graphic-char-p char) (char/= char #\Space) (< (char-code char) 128)
                                  (not (lower-case-p char))))
              contact)))

(defun chaos-receive-rfc (host packet)
  (multiple-value-bind (contact arguments) (chaos-split-contact (chaos-packet-data packet))
    (cond ((/= 0 (chaos-packet-destination-index packet))
           (chaos-send-los host packet "RFC addressed to a connection index"))
          ((loop for c being the hash-values of (chaos-host-connections host)
                 thereis (and (member (chaos-conn-state c) '(:rfc-received :open))
                              (= (chaos-conn-remote-address c) (chaos-packet-source packet))
                              (= (chaos-conn-remote-index c) (chaos-packet-source-index packet))))
           (chaos-count host :duplicate-rfc))
          ((gethash contact (chaos-host-listeners host))
           (let* ((listener (gethash contact (chaos-host-listeners host)))
                  (number (chaos-packet-number packet))
                  (connection (make-chaos-connection :host host
                                                     :index (chaos-allocate-index host)
                                                     :state :rfc-received
                                                     :contact contact
                                                     :arguments arguments
                                                     :remote-address (chaos-packet-source packet)
                                                     :remote-index (chaos-packet-source-index packet)
                                                     :window (chaos-host-window host)
                                                     :receipt number
                                                     :read-ack number
                                                     :ack-sent number
                                                     :last-received (chaos-now))))
             (chaos-conn-register connection)
             (chaos-count host :rfc-received)
             (setf (chaos-listener-pending listener)
                   (nconc (chaos-listener-pending listener) (list connection)))))
          ((string= contact "STATUS")
           (let ((name (make-array 32 :element-type '(unsigned-byte 8) :initial-element 0))
                 (text (chaos-ascii-octets (chaos-host-name host))))
             (replace name text :end2 (min 32 (length text)))
             (chaos-count host :status-answered)
             (chaos-send-reply host packet :ans name)))
          (t
           (chaos-count host :refused)
           (chaos-send-reply host packet :cls (chaos-reason-octets (format nil "No server for ~A" contact)))))))

(defun chaos-receive-ans (host connection packet)
  (cond ((and connection (eq :rfc-sent (chaos-conn-state connection)) (chaos-conn-matches-p connection packet))
         (setf (chaos-conn-answer connection) (chaos-packet-data packet)
               (chaos-conn-send-queue connection) '())
         (unless (chaos-conn-simple connection)
           (setf (chaos-conn-reason connection) "ANS answered a stream request"))
         (chaos-release connection)
         (setf (chaos-conn-state connection) :answered))
        ((and (gethash (chaos-packet-destination-index packet) (chaos-host-keepalives host))
              (= (chaos-packet-source packet) (chaos-host-bridge-address host)))
         (remhash (chaos-packet-destination-index packet) (chaos-host-keepalives host))
         (setf (chaos-host-last-keepalive-answer host) (chaos-now))
         (chaos-count host :keepalive-answered))
        (t (chaos-count host :stray-ans))))

(defun chaos-receive-opn (host connection packet)
  (cond ((null connection) (chaos-send-los host packet "No such connection"))
        ((not (chaos-conn-matches-p connection packet)) (chaos-send-los host packet "Wrong source"))
        ((and (eq :rfc-sent (chaos-conn-state connection)) (chaos-conn-simple connection))
         (setf (chaos-conn-remote-index connection) (chaos-packet-source-index packet))
         (chaos-transmit host (chaos-conn-packet connection :cls :data (chaos-ascii-octets "Expected ANS")))
         (chaos-conn-break connection :closed "OPN answered a simple transaction"))
        ((eq :rfc-sent (chaos-conn-state connection))
         (let ((number (chaos-packet-number packet))
               (data (chaos-packet-data packet)))
           (setf (chaos-conn-remote-index connection) (chaos-packet-source-index packet)
                 (chaos-conn-receipt connection) number
                 (chaos-conn-read-ack connection) number
                 (chaos-conn-state connection) :open
                 (chaos-conn-established connection) t
                 (chaos-conn-next-probe connection) (+ (chaos-now) (chaos-host-probe-interval host)))
           (chaos-conn-note-ack connection (chaos-packet-acknowledgement packet))
           (let ((receipt (chaos-octets-word data 0))
                 (window (chaos-octets-word data 1)))
             (when receipt (chaos-conn-note-receipt connection receipt))
             (when (and window (plusp window)) (setf (chaos-conn-remote-window connection) window)))
           (chaos-conn-send-sts connection)
           (chaos-conn-flush connection)))
        ((eq :open (chaos-conn-state connection))
         (chaos-count host :duplicate-opn)
         (chaos-conn-send-sts connection))))

(defun chaos-receive-close (host connection packet)
  (cond ((and connection (chaos-conn-matches-p connection packet)
              (member (chaos-conn-state connection) '(:rfc-sent :rfc-received :open)))
         (let ((text (chaos-octets-ascii (chaos-packet-data packet))))
           (if (= (chaos-packet-opcode packet) (chaos-opcode :fwd))
               (chaos-conn-break connection :closed
                                 (format nil "Forwarded to ~O contact ~A" (chaos-packet-acknowledgement packet) text))
               (chaos-conn-break connection :closed text))))
        (t (chaos-count host :stray-close))))

(defun chaos-receive-los (host connection packet)
  (if (and connection (chaos-conn-matches-p connection packet))
      (progn (chaos-count host :los-received)
             (chaos-conn-break connection :lost (chaos-octets-ascii (chaos-packet-data packet))))
      (chaos-count host :stray-los)))

(defun chaos-receive-controlled (host connection packet)
  (let ((number (chaos-packet-number packet)))
    (cond ((<= (pkn- number (chaos-conn-receipt connection)) 0)
           (chaos-count host :duplicate)
           (chaos-conn-send-sts connection))
          ((> (pkn- number (chaos-conn-read-ack connection)) (chaos-conn-window connection))
           (chaos-count host :out-of-window))
          (t
           (setf (gethash number (chaos-conn-out-of-order connection)) packet)
           (loop for next = (pkn+ (chaos-conn-receipt connection) 1)
                 for queued = (gethash next (chaos-conn-out-of-order connection))
                 while queued
                 do (remhash next (chaos-conn-out-of-order connection))
                    (setf (chaos-conn-inbox connection) (nconc (chaos-conn-inbox connection) (list queued))
                          (chaos-conn-receipt connection) next))))))

(defun chaos-dispatch (host packet)
  (let* ((name (chaos-opcode-name (chaos-packet-opcode packet)))
         (connection (gethash (chaos-packet-destination-index packet) (chaos-host-connections host)))
         (matches (and connection (chaos-conn-matches-p connection packet))))
    (when matches
      (setf (chaos-conn-last-received connection) (chaos-now)))
    (case name
      (:rfc (chaos-receive-rfc host packet))
      (:ans (chaos-receive-ans host connection packet))
      (:opn (chaos-receive-opn host connection packet))
      ((:cls :fwd) (chaos-receive-close host connection packet))
      (:los (chaos-receive-los host connection packet))
      ((:sns :sts :eof :dat :dat16)
       (cond ((null connection) (chaos-send-los host packet "No such connection"))
             ((not matches) (chaos-send-los host packet "Wrong source for this connection"))
             ((not (eq :open (chaos-conn-state connection)))
              (unless (eq name :sns) (chaos-send-los host packet "Connection is not open")))
             (t
              (chaos-conn-note-ack connection (chaos-packet-acknowledgement packet))
              (case name
                (:sns (chaos-conn-send-sts connection))
                (:sts
                 (let ((receipt (chaos-octets-word (chaos-packet-data packet) 0))
                       (window (chaos-octets-word (chaos-packet-data packet) 1)))
                   (when receipt (chaos-conn-note-receipt connection receipt))
                   (when (and window (plusp window)) (setf (chaos-conn-remote-window connection) window))
                   (chaos-conn-retransmit connection (chaos-now))))
                (t (chaos-receive-controlled host connection packet)))
              (chaos-conn-flush connection))))
      ((:unc :mnt :rut :lsn) (chaos-count host :ignored))
      (t (chaos-send-los host packet "Unknown opcode")))))

(defun chaos-receive-datagram (host octets length address port)
  (destructuring-bind (bridge-ip bridge-port) (chaos-host-bridge-endpoint host)
    (if (not (and (= port bridge-port) (equalp address bridge-ip)))
        (chaos-count host :foreign-peer)
        (multiple-value-bind (packet problem) (chaos-decode octets length)
          (cond (problem (chaos-count host problem))
                ((/= (chaos-packet-destination packet) (chaos-host-address host))
                 (chaos-count host :wrong-destination))
                ((not (chaos-subnet-host-p (chaos-host-subnet host) (chaos-packet-source packet)))
                 (chaos-count host :non-private-source))
                (t (chaos-count host :received)
                   (chaos-dispatch host packet)))))))

(defun chaos-pump (host &key (wait 0))
  (let ((socket (chaos-host-socket host))
        (buffer (chaos-host-buffer host)))
    (when (plusp wait)
      (sb-sys:wait-until-fd-usable (sb-bsd-sockets:socket-file-descriptor socket) :input
                                   (coerce wait 'double-float) nil))
    (loop
      (multiple-value-bind (data length address port)
          (handler-case (sb-bsd-sockets:socket-receive socket buffer nil)
            (sb-bsd-sockets:socket-error ()
              (chaos-count host :receive-error)
              nil))
        (unless data (return))
        (chaos-receive-datagram host buffer length address port)))
    (chaos-run-timers host)))

(defun chaos-wait (host predicate timeout)
  (let ((deadline (deadline-after timeout)))
    (loop
      (when (funcall predicate) (return t))
      (let ((remaining (seconds-until deadline)))
        (unless (plusp remaining) (return nil))
        (chaos-pump host :wait (min remaining 1/100))))))

(defun chaos-listen (host contact)
  (unless (chaos-valid-contact-p contact)
    (chaos-fail "Invalid Chaos contact name ~S" contact))
  (when (gethash contact (chaos-host-listeners host))
    (chaos-fail "Already listening for ~A" contact))
  (setf (gethash contact (chaos-host-listeners host))
        (make-chaos-listener :host host :contact contact)))

(defun chaos-unlisten (listener)
  (remhash (chaos-listener-contact listener) (chaos-host-listeners (chaos-listener-host listener)))
  (dolist (connection (chaos-listener-pending listener))
    (when (eq :rfc-received (chaos-conn-state connection))
      (chaos-close connection "Not listening")))
  (setf (chaos-listener-pending listener) '()))

(defun chaos-accept (listener &key (timeout 0) window)
  (let ((host (chaos-listener-host listener))
        (found nil))
    (chaos-wait host
                (lambda ()
                  (loop while (and (chaos-listener-pending listener) (not found))
                        do (let ((connection (pop (chaos-listener-pending listener))))
                             (when (eq :rfc-received (chaos-conn-state connection))
                               (setf found connection))))
                  found)
                timeout)
    (when found
      (let ((first (chaos-first-number host)))
        (when window (setf (chaos-conn-window found) window))
        (setf (chaos-conn-send-number found) (pkn+ first -1)
              (chaos-conn-remote-ack found) (pkn+ first -1)
              (chaos-conn-opn-number found) first
              (chaos-conn-state found) :open
              (chaos-conn-last-received found) (chaos-now)
              (chaos-conn-next-probe found) (+ (chaos-now) (chaos-host-probe-interval host)))
        (chaos-conn-send-controlled found :opn (chaos-words-octets (chaos-conn-receipt found)
                                                                   (chaos-conn-window found)))
        (setf (chaos-conn-next-retransmit found)
              (+ (chaos-now) (chaos-host-retransmit-interval host)))
        found))))

(defun chaos-request-connection (host address contact &key (arguments "") simple window)
  (unless (chaos-valid-contact-p contact)
    (chaos-fail "Invalid Chaos contact name ~S" contact))
  (let* ((address (chaos-remote-address host address))
         (data (chaos-ascii-octets (if (plusp (length arguments))
                                       (format nil "~A ~A" contact arguments)
                                       contact)))
         (first (chaos-first-number host))
         (connection (make-chaos-connection :host host
                                            :index (chaos-allocate-index host)
                                            :state :rfc-sent
                                            :contact contact
                                            :arguments arguments
                                            :remote-address address
                                            :simple simple
                                            :window (or window (chaos-host-window host))
                                            :send-number (pkn+ first -1)
                                            :remote-ack (pkn+ first -1)
                                            :last-received (chaos-now)
                                            :next-retransmit (+ (chaos-now) (chaos-host-retransmit-interval host)))))
    (when (> (length data) +chaos-max-data+)
      (chaos-fail "RFC ~A with its arguments exceeds ~D octets" contact +chaos-max-data+))
    (chaos-conn-register connection)
    (chaos-conn-send-controlled connection :rfc data)
    connection))

(defun chaos-await-response (connection timeout)
  (unless (chaos-wait (chaos-conn-host connection)
                      (lambda () (not (eq :rfc-sent (chaos-conn-state connection))))
                      timeout)
    (chaos-release connection)
    (chaos-fail "No response from ~O to RFC ~A within ~As"
                (chaos-conn-remote-address connection) (chaos-conn-contact connection) timeout))
  connection)

(defun chaos-connect (host address contact &key (arguments "") (timeout 10) window)
  (let ((connection (chaos-await-response
                     (chaos-request-connection host address contact :arguments arguments :window window)
                     timeout)))
    (unless (eq :open (chaos-conn-state connection))
      (chaos-fail "RFC ~A to ~O failed (~(~A~)): ~A" contact (chaos-conn-remote-address connection)
                  (chaos-conn-state connection) (chaos-conn-reason connection)))
    connection))

(defun chaos-simple (host address contact &key (arguments "") (timeout 4))
  (let ((connection (chaos-await-response
                     (chaos-request-connection host address contact :arguments arguments :simple t)
                     timeout)))
    (unless (eq :answered (chaos-conn-state connection))
      (chaos-fail "Simple transaction ~A with ~O failed (~(~A~)): ~A" contact
                  (chaos-conn-remote-address connection) (chaos-conn-state connection)
                  (chaos-conn-reason connection)))
    (chaos-conn-answer connection)))

(defun chaos-check-alive (connection)
  (when (member (chaos-conn-state connection) '(:lost :incomplete))
    (chaos-fail "Chaos connection ~(~A~): ~A" (chaos-conn-state connection) (chaos-conn-reason connection))))

(defun chaos-write (connection octets)
  (chaos-check-alive connection)
  (unless (eq :open (chaos-conn-state connection))
    (chaos-fail "Chaos connection is ~(~A~), not open" (chaos-conn-state connection)))
  (let ((octets (chaos-octets octets))
        (host (chaos-conn-host connection)))
    (when (> (+ (chaos-conn-output-size connection) (length octets)) (chaos-host-output-limit host))
      (chaos-fail "Chaos output buffer full"))
    (when (plusp (length octets))
      (setf (chaos-conn-output connection) (nconc (chaos-conn-output connection) (list (copy-seq octets))))
      (incf (chaos-conn-output-size connection) (length octets)))
    (chaos-conn-flush connection)
    (length octets)))

(defun chaos-send-eof (connection)
  (chaos-check-alive connection)
  (unless (eq :open (chaos-conn-state connection))
    (chaos-fail "Chaos connection is ~(~A~), not open" (chaos-conn-state connection)))
  (setf (chaos-conn-output connection) (nconc (chaos-conn-output connection) (list :eof)))
  (chaos-conn-flush connection))

(defun chaos-acknowledged-p (connection)
  (and (null (chaos-conn-output connection))
       (null (chaos-conn-send-queue connection))
       (= (chaos-conn-remote-ack connection) (chaos-conn-send-number connection))))

(defun chaos-drain (connection &key (timeout 10))
  (chaos-wait (chaos-conn-host connection)
              (lambda ()
                (chaos-check-alive connection)
                (chaos-acknowledged-p connection))
              timeout))

(defun chaos-take-input (connection max)
  (loop
    (let ((buffer (chaos-conn-buffer connection))
          (start (chaos-conn-buffer-start connection)))
      (when (< start (length buffer))
        (let ((end (min (length buffer) (+ start max))))
          (setf (chaos-conn-buffer-start connection) end)
          (return (subseq buffer start end))))
      (let ((packet (pop (chaos-conn-inbox connection))))
        (unless packet (return nil))
        (setf (chaos-conn-read-ack connection) (chaos-packet-number packet))
        (when (= (chaos-packet-opcode packet) (chaos-opcode :eof))
          (when (eq :open (chaos-conn-state connection)) (chaos-conn-send-sts connection))
          (return :eof))
        (setf (chaos-conn-buffer connection) (chaos-packet-data packet)
              (chaos-conn-buffer-start connection) 0)
        (when (and (eq :open (chaos-conn-state connection))
                   (>= (pkn- (chaos-conn-read-ack connection) (chaos-conn-ack-sent connection))
                       (max 1 (floor (chaos-conn-window connection) 3))))
          (chaos-conn-send-sts connection))))))

(defun chaos-read (connection &key (max 4096) (timeout 0))
  (let ((deadline (deadline-after timeout)))
    (loop
      (let ((input (chaos-take-input connection max)))
        (when input (return input)))
      (chaos-check-alive connection)
      (case (chaos-conn-state connection)
        ((:closed :answered) (return :closed))
        (:open)
        (t (chaos-fail "Chaos connection is ~(~A~), not open" (chaos-conn-state connection))))
      (let ((remaining (seconds-until deadline)))
        (unless (plusp remaining) (return nil))
        (chaos-pump (chaos-conn-host connection) :wait (min remaining 1/100))))))

(defun chaos-unread (connection octets)
  (setf (chaos-conn-buffer connection)
        (join-octets (list (chaos-octets octets)
                           (subseq (chaos-conn-buffer connection) (chaos-conn-buffer-start connection))))
        (chaos-conn-buffer-start connection) 0)
  connection)

(defun chaos-close (connection &optional (reason ""))
  (when (member (chaos-conn-state connection) '(:open :rfc-received))
    (chaos-transmit (chaos-conn-host connection)
                    (chaos-conn-packet connection :cls :data (chaos-reason-octets reason))))
  (chaos-release connection))

(defun chaos-finish (connection role &key (timeout 10) (linger 3) (sink (constantly nil)) (seen 0))
  (let ((deadline (deadline-after timeout))
        (eofs seen))
    (labels ((pull ()
               (let ((input (chaos-read connection :timeout 1/100)))
                 (cond ((vectorp input) (funcall sink input) nil)
                       ((eq input :eof) (incf eofs) nil)
                       (t input))))
             (expire (stage)
               (unless (plusp (seconds-until deadline))
                 (chaos-fail "Chaos connection did not finish (~A)" stage))))
      (chaos-send-eof connection)
      (loop until (and (>= eofs 1) (chaos-acknowledged-p connection))
            do (expire "first EOF")
               (when (eq :closed (pull)) (chaos-fail "Chaos connection closed before EOF")))
      (ecase role
        (:server
         (chaos-send-eof connection)
         (let ((linger-deadline (deadline-after linger)))
           (loop
             (when (eq :closed (handler-case (pull)
                                 (chaos-error () (return :lost))))
               (return :cls))
             (unless (plusp (seconds-until linger-deadline))
               (chaos-release connection)
               (return :timeout)))))
        (:user
         (loop until (>= eofs 2)
               do (expire "second EOF")
                  (when (eq :closed (pull)) (chaos-fail "Chaos connection closed before the second EOF")))
         (chaos-close connection)
         :closed)))))

(defun chaos-status-name (octets)
  (when (< (length octets) 32)
    (chaos-fail "STATUS answer of ~D octets is shorter than 32" (length octets)))
  (string-right-trim '(#\Nul #\Space) (chaos-octets-ascii (subseq octets 0 32))))

(defun chaos-octets-hex (octets)
  (format nil "~{~2,'0X~}" (coerce octets 'list)))

(defun chaos-bridge-acceptance (&rest arguments
                                &key address local-port bridge-host bridge-port bridge-address subnet
                                  reserved-addresses expected-name (timeout 4) (skew-limit 30))
  (declare (ignore address local-port bridge-host bridge-port bridge-address subnet reserved-addresses))
  (let ((host (apply #'open-chaos-host :keepalive-interval nil :retransmit-interval 1
                     (loop for (key value) on arguments by #'cddr
                           unless (member key '(:expected-name :timeout :skew-limit))
                             append (list key value)))))
    (unwind-protect
         (let* ((bridge (chaos-host-bridge-address host))
                (status (chaos-simple host bridge "STATUS" :timeout timeout))
                (time (chaos-simple host bridge "TIME" :timeout timeout))
                (local-time (get-universal-time))
                (uptime (chaos-simple host bridge "UPTIME" :timeout timeout))
                (name (chaos-status-name status))
                (remote-time (chaos-octets-u32 time))
                (ticks (chaos-octets-u32 uptime))
                (skew (- remote-time local-time)))
           (unless (string= name expected-name)
             (chaos-fail "STATUS name ~S, expected ~S" name expected-name))
           (unless (< (abs skew) skew-limit)
             (chaos-fail "TIME differs from the local clock by ~Ds" skew))
           (list :host (chaos-host-description host)
                 :status-name name
                 :time-universal remote-time
                 :time-skew-seconds skew
                 :uptime-sixtieths ticks
                 :uptime-seconds (/ ticks 60)
                 :answers (list :status (chaos-octets-hex status)
                                :time (chaos-octets-hex time)
                                :uptime (chaos-octets-hex uptime))
                 :counters (loop for key being the hash-keys of (chaos-host-counters host) using (hash-value count)
                                 collect (list key count))))
      (close-chaos-host host))))
