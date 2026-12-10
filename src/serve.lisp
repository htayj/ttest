(in-package #:ttest)

(defparameter *serve-python* "/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14")
(defparameter *serve-peer* "tests/serve-peer.py")
(defparameter *serve-launcher* "scripts/e2e-serve.py")

(defun serve-relative (name) (namestring (merge-pathnames name (system-root))))

(defun serve-protocol (name)
  (cond ((equal name "telnet") :telnet) ((equal name "supdup") :supdup)
        (t (usage-fail "Only the telnet and supdup fixture protocols are supported"))))

(defun serve-policy-file (protocol)
  (serve-relative (format nil "tests/fixtures/serve/~(~A~).lisp" protocol)))

(defun serve-input-names ()
  (list *serve-python* *serve-peer* *serve-launcher*
        "/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash"
        "/nix/store/qlcz9n6qivvwwcgvc7j4nqf3lg9h6r1y-sbcl-with-packages/bin/sbcl"
        "/nix/store/yq8mzwwsp6jgmi0id2dh83ik7gpg3lm0-ttest-e2e-netns-1/bin/ttest-e2e-netns"
        "/nix/store/vbayl70v8pak3h123kdf5969gv7z4xwi-ttest-e2e-supervisor-1/bin/ttest-e2e-supervisor"
        "tests/fixtures/serve/catalog/standards/index.lisp" "tests/fixtures/serve/catalog/standards/sources.lisp"
        "tests/fixtures/serve/catalog/standards/serve-fixture/behaviours/size.lisp"
        "scripts/dev-env" "flake.lock" "ttest.asd" "bin/ttest"
        "scripts/e2e-dispatch.py" "scripts/e2e-netns.c" "scripts/e2e-child.sh" "scripts/e2e-supervisor.c"
        "src/cli.lisp" "src/control.lisp" "src/transport.lisp" "src/session.lisp" "src/runner.lisp"
        "src/encoding.lisp" "src/framing.lisp" "src/telnet.lisp" "src/supdup.lisp" "src/serve.lisp"
        "src/e2e/protocol.lisp" "src/e2e/adapter.lisp" "src/e2e/display.lisp" "src/e2e/preflight.lisp"
        "src/e2e/harness.lisp" "src/e2e/serve-admission.lisp" "src/e2e/adapters/xterm.lisp" "src/e2e/keyboard.lisp"
        "src/catalog.lisp" "src/reader.lisp" "src/pixels.lisp" "src/results.lisp" "src/graph.lisp"))

(defun serve-policy (protocol pin)
  (let ((path (serve-policy-file protocol)))
    (unless (and (sha256-string-p pin)
                 (equal pin (getf (getf (rest (e2e-read-object (serve-relative
                                   (format nil "tests/fixtures/serve/catalog/subjects/serve-fixture-~(~A~).lisp" protocol)))) :config) :fixture-pin))
                 (equal pin (raw-file-sha256 path)))
      (control-fail "Absent or changed independently pinned serve fixture configuration"))
    (let* ((policy (e2e-read-object path)) (inputs (getf policy :inputs)))
      (unless (and (eq protocol (getf policy :protocol)) (eq :authored-fixture (getf policy :origin))
                   (equal (mapcar #'first inputs) (serve-input-names))
                   (every (lambda (name) (or (not (uiop:absolute-pathname-p name))
                                (equal name (namestring (e2e-program-path (if (equal name *serve-python*) "python3" (file-namestring name)))))))
                          (mapcar #'first inputs))
                   (every (lambda (item) (destructuring-bind (name digest) item
                            (equal digest (raw-file-sha256(serve-relative name))))) inputs)
                   (typep (getf policy :handshake) '(cons octet)) (<= (length (getf policy :handshake)) 128)
                   (every (lambda (b) (typep b 'octet)) (getf policy :handshake)))
        (control-fail "Serve program, configuration, handshake or route input differs from its pin"))
      policy)))

(defun serve-address (listen)
  (unless (and (stringp listen) (uiop:string-prefix-p "unix:" listen))
    (usage-fail "The scripted serve route requires a lease-local Unix display endpoint"))
  (let* ((path (subseq listen 5)) (lease (uiop:getenvp "NAMESPACE"))
         (prefix (and lease (concatenate 'string lease "/s-"))))
    (unless (and prefix (uiop:string-prefix-p prefix path) (= (length path) (+ (length prefix) 16 8))
                 (every (lambda (c) (digit-char-p c 16)) (subseq path (length prefix) (+ 16 (length prefix))))
                 (uiop:string-suffix-p path "/display"))
      (control-fail "Unexpected lease display address"))
    (check-e2e-lease-address path)
    path))

(defclass serve-transport ()
  ((listen :initarg :listen :reader serve-listen) (protocol :initarg :protocol :reader serve-mode)
   (pin :initarg :pin :reader serve-pin) (pid :initarg :pid :reader serve-pid)
   (closed-path :initform nil :accessor serve-closed-path) (admitted :initform nil :accessor serve-admitted-p)
   (peer :initform nil :accessor serve-peer) (listener :initform nil :accessor serve-listener)
   (entry :initform nil :accessor serve-entry) (directory-fd :initform nil :accessor serve-directory-fd)
   (framer :accessor serve-framer) (observed :accessor serve-observed) (geometry :initform nil :accessor serve-geometry)))

(defun serve-single-peer (transport)
  (when (sb-sys:wait-until-fd-usable (sb-bsd-sockets:socket-file-descriptor (serve-listener transport)) :input 0 nil)
    (control-fail "Second connection to serve display refused")))

(defun serve-wire (transport buffer deadline &key write)
  (let ((fd (sb-bsd-sockets:socket-file-descriptor (serve-peer transport))) (offset 0)
        (data (coerce buffer '(simple-array (unsigned-byte 8) (*)))))
    (loop while (< offset (length data)) do
      (serve-single-peer transport)
      (control-wait fd (if write :output :input) deadline)
      (multiple-value-bind (n errno)
          (if write (sb-unix:unix-write fd data offset (- (length data) offset))
              (sb-sys:with-pinned-objects (data)
                (sb-unix:unix-read fd (sb-sys:sap+ (sb-sys:vector-sap data) offset) (- (length data) offset))))
        (cond ((and n (plusp n)) (incf offset n))
              ((and (null n) (member errno (list sb-posix:eintr sb-posix:eagain))))
              (t (transport-failure "Scripted peer closed or failed during bounded exchange")))))
    data))

(defun serve-handshake (codec mode expected received)
  (unless (equalp expected received) (control-fail "Peer differs from the authored handshake"))
  (let* ((events (frame-feed codec received))
         (size (ecase mode
                 (:telnet
                  (unless (and (= 2 (length events)) (equal (first events) '(:option :remote 31 :enabled))
                               (equal (subseq (second events) 0 2) '(:subnegotiation 31)))
                    (control-fail "Expected negotiated TELNET NAWS"))
                  (destructuring-bind (ch cl rh rl) (coerce (third (second events)) 'list)
                    (list (+ (ash rh 8) rl) (+ (ash ch 8) cl))))
                 (:supdup
                  (unless (and (= 1 (length events)) (eq :parameters (caar events)))
                    (control-fail "Expected SUPDUP startup parameters"))
                  (list (getf (cdar events) :tcmxv) (1+ (getf (cdar events) :tcmxh)))))))
    (unless (equal size '(24 80)) (control-fail "Unexpected negotiated size ~S" size))
    size))

(defun serve-peer-identity (socket pid mode path)
  (multiple-value-bind (actual uid) (control-peer-credentials socket)
    (unless (and (= actual pid) (= uid (sb-posix:getuid))
                 (equal (sb-posix:readlink (format nil "/proc/~D/exe" pid)) *serve-python*)
                 (equal (uiop:read-file-string (format nil "/proc/~D/cmdline" pid) :external-format :utf-8)
                        (format nil "~{~A~C~}" (loop for arg in (list *serve-python* "-I" "-B" (serve-relative *serve-peer*)
                                                                    (string-downcase mode) path)
                                                        append (list arg (code-char 0))))))
      (control-fail "Display peer is not the pinned supervised fixture process"))))

(defmethod transport-open ((transport serve-transport))
  (let* ((mode (serve-mode transport)) (policy (serve-policy mode (serve-pin transport)))
         (expected (coerce (getf policy :handshake) 'vector)) (path (serve-address (serve-listen transport)))
         (parent (subseq path 0 (- (length path) 8))) (stat (e2e-private-directory-stat parent))
         (dir (setf (serve-directory-fd transport) (sb-posix:open parent (logior sb-posix:o-rdonly sb-posix:o-nofollow sb-posix:o-directory))))
         (listener (setf (serve-listener transport) (make-instance 'sb-bsd-sockets:local-socket :type :stream)))
         (deadline (deadline-after 10)) (codec (setf (serve-framer transport) (make-framer mode))))
    (check-e2e-entry-identity stat (sb-posix:fstat dir))
    (sb-bsd-sockets:socket-bind listener path)
    (let ((entry (e2e-owned-socket-stat path)))
      (check-e2e-entry-identity entry (e2e-owned-socket-stat (e2e-fd-entry dir "display")))
      (setf (serve-entry transport) entry))
    (sb-posix:chmod (e2e-fd-entry dir "display") #o600)
    (sb-bsd-sockets:socket-listen listener 1)
    (control-wait (sb-bsd-sockets:socket-file-descriptor listener) :input deadline)
    (let ((peer (setf (serve-peer transport) (sb-bsd-sockets:socket-accept listener))))
      (serve-peer-identity peer (serve-pid transport) mode path)
      (setf (sb-bsd-sockets:non-blocking-mode peer) t))
    (when (eq mode :telnet) (serve-wire transport (telnet-negotiate codec :remote 31) deadline :write t))
    (setf (serve-observed transport) (serve-wire transport (make-array (length expected) :element-type 'octet) deadline)
          (serve-geometry transport) (serve-handshake codec mode expected (serve-observed transport)))
    (when (eq mode :supdup) (serve-wire transport (frame-encode codec '(:greeting "")) deadline :write t))
    transport))

(defmethod transport-close ((transport serve-transport))
  (unwind-protect
       (when (serve-entry transport)
         (let ((entry (e2e-fd-entry (serve-directory-fd transport) "display")))
           (check-e2e-entry-identity (shiftf (serve-entry transport) nil) (e2e-owned-socket-stat entry))
           (sb-posix:unlink entry))
         (serve-single-peer transport))
    (unwind-protect (when (serve-peer transport) (sb-bsd-sockets:socket-close (shiftf (serve-peer transport) nil)))
      (unwind-protect (when (serve-listener transport) (sb-bsd-sockets:socket-close (shiftf (serve-listener transport) nil)))
        (when (serve-directory-fd transport) (sb-posix:close (shiftf (serve-directory-fd transport) nil)))))))

(defmethod transport-close :after ((transport serve-transport))
  (when (shiftf (serve-admitted-p transport) nil)
    (let ((path (serve-closed-path transport)))
      (e2e-calibration-wait (lambda () (and (probe-file path) (equal (princ-to-string (serve-pid transport))
                                                                      (uiop:read-file-string path)))) 4))))

(defmethod transport-dimensions ((transport serve-transport))
  (when (serve-geometry transport) (destructuring-bind (rows cols) (serve-geometry transport) (list :rows rows :cols cols))))

(defmethod transport-provenance ((transport serve-transport))
  (list :protocol (serve-mode transport) :fixture-pin (serve-pin transport)))

(defmethod transport-write ((transport serve-transport) octets)
  (unless (every (lambda (byte) (<= 32 byte 126)) octets) (protocol-fail "Serve fixtures support printable text only"))
  (serve-wire transport (frame-encode (serve-framer transport) (list (ecase (serve-mode transport) (:telnet :data) (:supdup :text)) octets))
              (deadline-after 3) :write t))

(defmethod transport-read ((transport serve-transport) timeout)
  (let ((fd (sb-bsd-sockets:socket-file-descriptor (serve-peer transport))))
    (serve-single-peer transport)
    (if (sb-sys:wait-until-fd-usable fd :input (max 0 (or timeout 0)) nil)
        (let ((events (frame-feed (serve-framer transport) (serve-wire transport #(0) (deadline-after 1)))))
          (map 'vector (lambda (event)
                         (unless (member (first event) '(:key :data)) (protocol-fail "Unexpected serve input ~S" event))
                         (second event)) events))
        (empty-octets))))

(defclass serve-session (no-report-session) ())
(defmethod session-fence ((session serve-session)) nil)

(register-observation-kind :expect-serve-size
  (lambda (step) (unless (equal step '(:expect-serve-size)) "Expected a serve size observation without arguments"))
  (lambda (session args env)
    (declare (ignore args env))
    (let ((transport (session-transport session)))
      (if (typep transport 'serve-transport)
          (progn (serve-single-peer transport)
                 (values (if (equal (serve-geometry transport) '(24 80)) :pass :fail)
                         (serve-geometry transport) '(24 80) nil 1))
          (values :unobservable nil '(24 80) "No negotiated fixture size" 1)))))

(defun serve-from-launch (mode listen pin)
  (unless (equal listen (uiop:getenvp "TTEST_SERVE_LISTEN")) (control-fail "Serve endpoint is not the launch endpoint"))
  (make-instance 'serve-transport :protocol mode :listen listen :pin pin
                 :pid (parse-integer (or (uiop:getenvp "TTEST_SERVE_PID") (control-fail "Missing supervised peer PID")))))

(defun command-serve (arguments)
  (multiple-value-bind (positionals options) (parse-arguments arguments :options '("protocol" "listen"))
    (expect-positionals positionals 0 "serve")
    (load-quietly "ttest/e2e")
    (let ((mode (serve-protocol (required-option options :protocol))) (listen (required-option options :listen)))
      (serve-address listen)
      (with-transport (peer (serve-from-launch mode listen (uiop:getenvp "TTEST_SERVE_PIN")))
        (format t "~A fixture handshake; not a selected-case admission.~%" (serve-mode peer))
        0))))

(register-command "serve" #'command-serve :usage "ttest serve --protocol telnet|supdup --listen unix:LEASE-DISPLAY")
