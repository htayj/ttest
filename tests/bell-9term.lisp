(in-package #:ttest/tests)

(define-test bell-9term)

(defparameter *bell-test-plan9* "/nix/store/00000000000000000000000000000000-plan9port-test/plan9/")

(defun bell-golden-policy ()
  (list :terminal :plan9port-9term :terminal-flags (t::bell-9term-flags *bell-test-plan9*)
        :render-policy (list :tabstop "4")
        :helper-pins (list (list :program "python3" :file "/nix/store/p-python3/bin/python3")
                           (list :program "bash" :file "/nix/store/b-bash/bin/bash")
                           (list :program "sbcl" :file "/nix/store/s-sbcl/bin/sbcl")
                           (list :program "stty" :file "/nix/store/c-coreutils/bin/stty"))))

(defun bell-golden-spec (&rest overrides)
  (apply #'t::bell-9term-launch-spec (bell-golden-policy)
         (append overrides
                 (list :plan9 *bell-test-plan9* :root "/repo/" :work "/work/generation/" :cache "/cache"
                       :display ":310" :xauthority "/display/runtime/Xauthority" :home "/display/home"
                       :namespace "/tmp/ttest-e2e-displays-1000/job-x" :address "/proc/7/fd/5/control-a.sock"
                       :run "run-1" :nonce "nonce-1"))))

(define-test (bell-9term golden-launch)
  (let ((spec (bell-golden-spec)))
    (is equal '("/nix/store/00000000000000000000000000000000-plan9port-test/plan9/bin/9" "9term"
                "-f" "/nix/store/00000000000000000000000000000000-plan9port-test/plan9/font/fixed/unicode.6x13.font"
                "-W" "700x460@20,20"
                "/nix/store/s-sbcl/bin/sbcl" "--script" "/repo/scripts/bell-9term.lisp" "fixture"
                "/proc/7/fd/5/control-a.sock" "run-1" "nonce-1" "/work/generation/fixture.log")
        (getf spec :argv))
    (is equal '("PLAN9=/nix/store/00000000000000000000000000000000-plan9port-test/plan9"
                "PATH=/nix/store/b-bash/bin:/nix/store/c-coreutils/bin"
                "HOME=/display/home" "NAMESPACE=/tmp/ttest-e2e-displays-1000/job-x"
                "DISPLAY=:310" "XAUTHORITY=/display/runtime/Xauthority" "LC_ALL=C.UTF-8" "TZ=UTC" "tabstop=4"
                "DEVDRAW=/repo/scripts/bell-devdraw.sh" "TTEST_BELL_WITNESS=/work/generation/9term-identity"
                "XDG_CACHE_HOME=/cache")
        (getf spec :env))
    (false (intersection (mapcar (lambda (entry) (subseq entry 0 (position #\= entry))) (getf spec :env))
                         '("wsysid" "font" "text9term" "winid" "NOLIBTHREADDAEMONIZE" "DBUS_SESSION_BUS_ADDRESS"
                           "WAYLAND_DISPLAY" "TERM" "SHELL" "XDG_RUNTIME_DIR")
                         :test #'string=)))
  (fail (bell-golden-spec :display ":0") t::protocol-error)
  (fail (bell-golden-spec :display ":3100") t::protocol-error)
  (fail (bell-golden-spec :home "display/home") t::protocol-error)
  (fail (bell-golden-spec :work "/work/generation") t::protocol-error)
  (let ((policy (bell-golden-policy)))
    (setf (getf policy :helper-pins) (remove "sbcl" (getf policy :helper-pins) :key (lambda (pin) (getf pin :program)) :test #'equal))
    (fail (t::bell-9term-launch-spec policy :plan9 *bell-test-plan9* :root "/repo/" :work "/work/" :cache "/c"
                                     :display ":311" :xauthority "/x" :home "/h" :namespace "/n"
                                     :address "a" :run "r" :nonce "n")
          t::protocol-error)))

(defun bell-facts (&rest overrides)
  (let* ((uid (sb-posix:getuid))
         (facts (list :instance "run-1" :owner (list 200 9000) :launch 100 :uid uid
                      :terminal-file "/p9/bin/9term" :devdraw-file "/p9/bin/devdraw" :pixels (list 700 460) :complete t
                      :windows (list (list :id 4194305 :viewable t :pid 201 :width 700 :height 460)
                                     (list :id 77 :viewable nil :pid nil :width 1 :height 1))
                      :processes (list (cons 200 (list :ppid 100 :start 9000 :exe "/p9/bin/9term"))
                                       (cons 100 (list :ppid 50 :start 8000 :exe "/p9/bin/9term"))
                                       (cons 50 (list :ppid 1 :start 7000 :exe "/bin/sbcl"))
                                       (cons 201 (list :ppid 200 :start 9100 :exe "/p9/bin/devdraw"))
                                       (cons 300 (list :ppid 50 :start 9200 :exe "/p9/bin/devdraw")))
                      :endpoint (list :path "/tmp/9term-text.200" :uid uid :inode 55 :device 3 :socket t)
                      :listeners (list 55) :owner-sockets (list 54 55))))
    (loop for (key value) on overrides by #'cddr do (setf (getf facts key) value))
    facts))

(defun bell-facts-window (&rest fields)
  (let ((facts (bell-facts)))
    (setf (getf facts :windows) (list (append fields (list :id 4194305 :viewable t :pid 201 :width 700 :height 460))))
    facts))

(define-test (bell-9term discovery)
  (let* ((uid (sb-posix:getuid))
         (expected (list :instance "run-1" :owner '(200 9000) :drawable 4194305 :pixels '(700 460)
                         :endpoint (list :path "/tmp/9term-text.200" :uid uid :inode 55 :device 3)))
         (targets (t::bell-9term-discover (bell-facts))))
    (is equal (list expected) targets)
    (let ((context (t::make-e2e-context :run-id "run-1" :bell-owner '(200 9000) :bell-endpoint (getf expected :endpoint))))
      (true (t::bell-target-p (first targets) :plan9port-9term context))))
  (is eq nil (t::bell-9term-discover (bell-facts :windows (list (list :id 5 :viewable nil :pid 201 :width 700 :height 460)))))
  (let ((facts (bell-facts)))
    (push (list :id 4194400 :viewable t :pid 201 :width 700 :height 460) (getf facts :windows))
    (fail (t::bell-9term-discover facts) t::protocol-error))
  (dolist (pid '(300 200 nil 999))
    (fail (t::bell-9term-discover (bell-facts-window :pid pid)) t::protocol-error))
  (let ((uid (sb-posix:getuid)))
    (dolist (endpoint (list nil
                            (list :path "/tmp/9term-text.200" :uid (1+ uid) :inode 55 :device 3 :socket t)
                            (list :path "/tmp/9term-text.200" :uid uid :inode 55 :device 3 :socket nil)
                            (list :path "/tmp/9term-text.201" :uid uid :inode 55 :device 3 :socket t)))
      (fail (t::bell-9term-discover (bell-facts :endpoint endpoint)) t::protocol-error)))
  (dolist (listeners '(() (56) (55 56)))
    (fail (t::bell-9term-discover (bell-facts :listeners listeners)) t::protocol-error))
  (fail (t::bell-9term-discover (bell-facts :owner-sockets '(54))) t::protocol-error)
  (fail (t::bell-9term-discover (bell-facts :owner '(200 9001))) t::protocol-error)
  (let ((reparented (bell-facts)))
    (setf (cdr (assoc 200 (getf reparented :processes))) (list :ppid 1 :start 9000 :exe "/p9/bin/9term"))
    (is = 1 (length (t::bell-9term-discover reparented))))
  (fail (t::bell-9term-discover (bell-facts :terminal-file "/other/bin/9term")) t::protocol-error)
  (fail (t::bell-9term-discover (bell-facts-window :width 701)) t::protocol-error)
  (fail (t::bell-9term-discover (bell-facts :complete nil)) t::protocol-error))

(define-test (bell-9term checkpoint)
  (let ((table '((200 :ppid 100 :start 9000 :exe "/p9/bin/9term") (300 :ppid 100 :start 9000 :exe "/p9/bin/sh"))))
    (flet ((check (fields &optional (launch '(100 8000)))
             (t::bell-9term-checkpoint fields launch "/p9/bin/9term" (lambda (pid) (cdr (assoc pid table))))))
      (is equal '(200 9000) (check '("200" "9000" "100" "8000")))
      (dolist (fields '(("200" "9000" "101" "8000") ("200" "9000" "100" "8001") ("200" "9001" "100" "8000")
                        ("300" "9000" "100" "8000") ("201" "9000" "100" "8000") ("200" "9000" "100")
                        ("200" "9000" "100" "8000" "1") ("200" "x" "100" "8000") ("200junk" "9000" "100" "8000")))
        (fail (check fields) t::protocol-error))
      (fail (check '("200" "9000" "100" "8000") '(100 nil)) t::protocol-error))))

(define-test (bell-9term stale-endpoint)
  (let* ((uid (sb-posix:getuid))
         (stat (list :path "/tmp/9term-text.200" :uid uid :inode 55 :device 3 :socket t))
         (recorded (list :path "/tmp/9term-text.200" :uid uid :inode 55 :device 3)))
    (true (t::bell-stale-endpoint-p stat recorded nil nil uid))
    (false (t::bell-stale-endpoint-p stat nil nil nil uid))
    (false (t::bell-stale-endpoint-p nil recorded nil nil uid))
    (false (t::bell-stale-endpoint-p stat recorded t nil uid))
    (false (t::bell-stale-endpoint-p stat recorded nil '(55) uid))
    (false (t::bell-stale-endpoint-p (list* :uid (1+ uid) stat) recorded nil nil uid))
    (false (t::bell-stale-endpoint-p (list* :socket nil stat) recorded nil nil uid))
    (false (t::bell-stale-endpoint-p (list* :inode 56 stat) recorded nil nil uid))))

(define-test (bell-9term fixture-identity)
  (let ((table '((201 :ppid 200 :start 1 :exe "/nix/store/x-plan9port/plan9/bin/devdraw")
                 (202 :ppid 200 :start 2 :exe "/nix/store/y-sbcl-2.5/bin/sbcl")
                 (203 :ppid 200 :start 3 :exe "/nix/store/x-plan9port/plan9/bin/9term")
                 (204 :ppid 200 :start 4 :exe "/usr/bin/sbcl")
                 (205 :ppid 200 :start 5 :exe "/nix/store/other/bin/sbcl")
                 (206 :ppid 999 :start 6 :exe "/nix/store/y-sbcl-2.5/bin/sbcl"))))
    (flet ((fixture (children)
             (t::bell-9term-fixture-pid children 201 200 "/nix/store/y-sbcl-2.5/bin/sbcl" (lambda (pid) (cdr (assoc pid table))))))
      (is equal '(202 2) (fixture '(201 202)))
      (dolist (children '((201 202 203) (201 203) (201 204) (201 205) (201 206) (201)))
        (false (fixture children))))))

(define-test (bell-9term partial-inventory)
  (let ((process (sb-ext:run-program "bash" '("-c" "read -r request; printf '{'; read -r next")
                                     :search t :wait nil :input :stream :output :stream)))
    (unwind-protect
         (let ((source (make-instance 't::bell-9term-source :inventory process)))
           (fail (sb-ext:with-timeout 2 (t::bell-x11-inventory source (t::deadline-after 1/4))) t::protocol-error))
      (close (sb-ext:process-input process))
      (sb-ext:process-wait process)
      (sb-ext:process-close process))))

(defun inventory-stable-outcome (script seconds)
  (let ((process (sb-ext:run-program "bash" (list "-c" script) :search t :wait nil :input :stream :output :stream)))
    (unwind-protect
         (let ((source (make-instance 't::bell-9term-source :inventory process)))
           (assert (equal "ready" (sb-ext:with-timeout 5 (read-line (sb-ext:process-output process)))))
           (handler-case
               (sb-ext:with-timeout 5
                 (t::bell-stable (lambda (end) (t::bell-x11-inventory source end)) (constantly nil) (t::deadline-after seconds))
                 :stable)
             (t::bell-unstable () :unstable)
             (t::protocol-error (condition) (princ-to-string condition))))
      (ignore-errors (close (sb-ext:process-input process)))
      (sb-ext:process-kill process 9)
      (sb-ext:process-wait process)
      (sb-ext:process-close process))))

(define-test (bell-9term inventory-expiry-is-unstable)
  (let ((once "echo ready; read -r request; printf '{\"sequence\":1,\"complete\":true,\"windows\":[]}\\n'; "))
    (dotimes (trial 5)
      (is eq :unstable (inventory-stable-outcome (concatenate 'string once "read -r next; sleep 10") 1/4)))
    (let ((exited (inventory-stable-outcome (concatenate 'string once "read -r next; exit 0") 1/2)))
      (true (stringp exited))
      (true (search "X inventory helper exited" exited)))
    (let ((silent (inventory-stable-outcome "echo ready; read -r request; sleep 10" 1/20)))
      (true (stringp silent))
      (true (search "X inventory timed out" silent)))))

(define-test (bell-9term foreign-deadline-is-not-unstable)
  (let* ((calls 0) (inner (t::deadline-after 0))
         (outcome (handler-case
                      (t::bell-stable (lambda (end)
                                        (declare (ignore end))
                                        (when (> (incf calls) 1) (t::bell-deadline-fail inner "Inner deadline expired"))
                                        #(1))
                                      (constantly nil) (t::deadline-after 1))
                    (t::bell-unstable () :unstable)
                    (t::bell-deadline-expired (condition) (t::bell-expired-deadline condition)))))
    (is eql inner outcome)
    (is = 2 calls)))

(defun call-with-text-server (behaviour function)
  (let* ((root (ensure-directories-exist
                (merge-pathnames (format nil "bell-text-~A/" (subseq (t::e2e-random-nonce) 0 12))
                                 (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory)))))
         (fd (sb-posix:open (namestring root) (logior sb-posix:o-rdonly sb-posix:o-directory)))
         (alias (format nil "/proc/~D/fd/~D/text.sock" (sb-posix:getpid) fd))
         (server (make-instance 'sb-bsd-sockets:local-socket :type :stream))
         (stop nil) (thread nil))
    (unwind-protect
         (progn
           (sb-bsd-sockets:socket-bind server alias)
           (sb-bsd-sockets:socket-listen server 4)
           (setf (sb-bsd-sockets:non-blocking-mode server) t)
           (setf thread
                 (sb-thread:make-thread
                  (lambda ()
                    (when (sb-sys:wait-until-fd-usable (sb-bsd-sockets:socket-file-descriptor server) :input 3 nil)
                      (let ((client (sb-bsd-sockets:socket-accept server)))
                        (unwind-protect
                             (ignore-errors
                              (funcall behaviour (sb-bsd-sockets:socket-file-descriptor client) (lambda () stop)))
                          (sb-bsd-sockets:socket-close client)))))))
           (funcall function alias))
      (setf stop t)
      (when thread
        (handler-case (sb-thread:join-thread thread :timeout 5)
          (error () (sb-thread:terminate-thread thread))))
      (sb-bsd-sockets:socket-close server)
      (ignore-errors (delete-file (merge-pathnames "text.sock" root)))
      (sb-posix:close fd)
      (uiop:delete-empty-directory root))))

(defun bell-send (fd bytes)
  (let ((buffer (coerce bytes '(simple-array (unsigned-byte 8) (*)))) (offset 0))
    (loop while (< offset (length buffer))
          do (multiple-value-bind (count errno) (sb-unix:unix-write fd buffer offset (- (length buffer) offset))
               (cond ((and count (plusp count)) (incf offset count))
                     ((eql errno sb-posix:eagain) (sleep 1/100))
                     (t (return)))))))

(defun bell-serving (bytes)
  (lambda (fd stopped) (declare (ignore stopped)) (bell-send fd bytes)))

(defun bell-read-alias (alias &key (owner (sb-posix:getpid)) (seconds 1) (limit t::*bell-endpoint-limit*) identity)
  (t::bell-read-text-endpoint alias (or identity (t::bell-endpoint-identity alias)) owner
                              (t::deadline-after seconds) :limit limit))

(define-test (bell-9term bounded-read)
  (let ((bytes (t::join-octets (list (make-array 200000 :element-type '(unsigned-byte 8) :initial-element 65)
                                     #(0 237 160 128 255 254 10 13 8)))))
    (call-with-text-server (bell-serving bytes)
                           (lambda (alias) (is equalp bytes (bell-read-alias alias)))))
  (call-with-text-server (bell-serving (make-array 65 :element-type '(unsigned-byte 8) :initial-element 66))
                         (lambda (alias) (fail (bell-read-alias alias :limit 64) t::protocol-error)))
  (call-with-text-server (bell-serving (make-array 64 :element-type '(unsigned-byte 8) :initial-element 66))
                         (lambda (alias) (is = 64 (length (bell-read-alias alias :limit 64)))))
  (dolist (behaviour (list (lambda (fd stopped)
                             (bell-send fd #(65 66 67))
                             (loop until (funcall stopped) do (sleep 1/100)))
                           (lambda (fd stopped)
                             (loop until (funcall stopped) do (bell-send fd #(68)) (sleep 1/20)))))
    (call-with-text-server
     behaviour
     (lambda (alias)
       (let ((start (get-internal-real-time)))
         (fail (bell-read-alias alias :seconds 1/2) t::protocol-error)
         (true (< (/ (- (get-internal-real-time) start) internal-time-units-per-second) 2))))))
  (call-with-text-server (bell-serving #(65))
                         (lambda (alias) (fail (bell-read-alias alias :owner (1+ (sb-posix:getpid))) t::protocol-error)))
  (call-with-text-server (bell-serving #(65))
                         (lambda (alias)
                           (let ((identity (t::bell-endpoint-identity alias)))
                             (incf (getf identity :inode))
                             (fail (bell-read-alias alias :identity identity) t::protocol-error)))))

(define-test (bell-9term trimmed-history)
  (let* ((opening (t::utf8-octets (format nil "begin-~A~%" (t::e2e-random-nonce))))
         (closing (t::join-octets (list #(10 46 46 46 46) (t::utf8-octets (format nil "end-~A" (t::e2e-random-nonce))))))
         (payload (t::utf8-octets "payload"))
         (full (t::join-octets (list opening payload closing)))
         (trimmed (subseq full 9)))
    (call-with-text-server (bell-serving trimmed)
                           (lambda (alias)
                             (let ((read (bell-read-alias alias)))
                               (is equalp trimmed read)
                               (false (t::bell-between read opening closing)))))
    (call-with-text-server (bell-serving full)
                           (lambda (alias) (is equalp payload (t::bell-between (bell-read-alias alias) opening closing))))))

(defun bell-write-tree (root files)
  (dolist (entry files)
    (let ((path (merge-pathnames (first entry) root)))
      (ensure-directories-exist path)
      (with-open-file (stream path :direction :output :if-exists :supersede)
        (write-string (second entry) stream)))))

(defun call-with-bell-tree (function)
  (let ((root (ensure-directories-exist
               (merge-pathnames (format nil "bell-tree-~A/" (subseq (t::e2e-random-nonce) 0 12))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))))
    (unwind-protect
         (let ((plan9 (namestring (merge-pathnames "plan9/" root))) (repo (namestring (merge-pathnames "repo/" root))))
           (bell-write-tree plan9 '(("font/fixed/unicode.6x13.font" "13 10
0x0000 0x001F 6x13.2400
0x0000 0x00FF 6x13.0000
0x0100 0x01FF 1 6x13.0100
") ("font/fixed/6x13.2400" "a") ("font/fixed/6x13.0000" "b") ("font/fixed/6x13.0100" "c")))
           (bell-write-tree repo (mapcar (lambda (relative) (list relative relative)) t::*bell-9term-sources*))
           (funcall function plan9 repo))
      (uiop:delete-directory-tree root :validate t))))

(defun bell-fake-pin (program path)
  (list :program program :file path :store "/nix/store/00000000000000000000000000000000-fake"
        :package "fake" :sha256 (make-string 64 :initial-element #\0)))

(define-test (bell-9term policy)
  (call-with-bell-tree
   (lambda (plan9 repo)
     (let ((fonts (t::bell-font-files plan9 t::*bell-9term-font*)))
       (is equal '("fixed/6x13.0000" "fixed/6x13.0100" "fixed/6x13.2400" "fixed/unicode.6x13.font") (mapcar #'first fonts))
       (true (every (lambda (entry) (t::sha256-string-p (second entry))) fonts)))
     (flet ((build () (t::bell-9term-policy :root repo :plan9 plan9 :xres "/nix/store/x-libxres/lib/libXRes.so.1"
                                            :pin #'bell-fake-pin :helpers (list (bell-fake-pin "sbcl" "/nix/store/s/bin/sbcl")))))
       (let* ((policy (build))
              (context (t::make-e2e-context :render-policy (t::%make-e2e-render-policy
                                                            policy (t::semantic-config-fingerprint policy)))))
         (true (t::sha256-string-p (t::semantic-config-fingerprint policy)))
         (is equal '(:pixels (700 460) :origin (20 20)) (getf policy :geometry))
         (is equal (t::bell-9term-flags plan9) (getf policy :terminal-flags))
         (true (t::bell-9term-validate-policy context (build)))
         (bell-write-tree repo '(("src/e2e/adapters/plan9port-9term.lisp" "changed")))
         (fail (t::bell-9term-validate-policy context (build)) t::protocol-error)
         (let ((t::*bell-9term-pixels* '(701 460)))
           (fail (t::bell-9term-validate-policy context policy) t::protocol-error)))
       (delete-file (merge-pathnames "font/fixed/6x13.0100" plan9))
       (fail (build) t::protocol-error)))))

(define-test (bell-9term registration)
  (true (t::bell-policy-p :plan9port-9term))
  (let ((entry (t::find-e2e-adapter :plan9port-9term)))
    (is eq :bell (getf entry :backend))
    (is eq :proportional (getf entry :geometry-policy)))
  (dolist (adapter '(:xterm :kitty :st :urxvt))
    (let ((sources (mapcar #'first (t::e2e-x11-policy-sources adapter))))
      (false (intersection sources '("src/e2e/adapters/plan9port-9term.lisp" "src/e2e/bell-admission.lisp"
                                     "src/e2e/bell-fixture.lisp" "scripts/bell-9term.lisp" "scripts/bell-devdraw.sh"
                                     "scripts/bell-x11-inventory.py")
                           :test #'equal)))))

(defun bell-receipt (run challenge &rest overrides)
  (let* ((challenge (t::utf8-octets (concatenate 'string "admit-" (t::sha256-octets (t::utf8-octets challenge)))))
         (pid (length run))
         (endpoint (list :path (format nil "/tmp/9term-text.~D" pid) :uid (sb-posix:getuid) :inode 55 :device 3))
         (owner (list pid 2))
         (snapshot challenge)
         (receipt (list :schema 1 :subject :plan9port-9term :run run :status :admitted :reason nil
                        :policy-sha256 (make-string 64 :initial-element #\a)
                        :admission (list :schema 1 :status :admitted :instance run
                                         :policy-sha256 (make-string 64 :initial-element #\a)
                                         :target (list :instance run :owner owner :drawable 19 :pixels '(700 460) :endpoint endpoint)
                                         :capabilities (t::e2e-capability-records nil) :challenge challenge :snapshot snapshot
                                         :snapshot-sha256 (t::sha256-octets snapshot))
                        :namespace (format nil "/ns/~A" run) :owner owner :fixture (list (+ pid 10) 1)
                        :devdraw (list (+ pid 20) 1) :endpoint endpoint
                        :launch-status 0
                        :cleanup (list :processes-gone t :endpoint-gone t :control-gone t :inventory-exit 0))))
    (loop for (key value) on overrides by #'cddr do (setf (getf receipt key) value))
    receipt))

(define-test (bell-9term receipt-comparison)
  (let ((root (ensure-directories-exist
               (merge-pathnames (format nil "bell-receipts-~A/" (subseq (t::e2e-random-nonce) 0 12))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory)))))
        (count 0))
    (flet ((files (&rest receipts)
             (mapcar (lambda (receipt)
                       (let ((path (merge-pathnames (format nil "r~D.lisp" (incf count)) root)))
                         (t::write-data-forms (list receipt) path :if-exists :error)
                         (namestring path)))
                     receipts)))
      (unwind-protect
           (let ((a (bell-receipt "run-a" "admit-aaaa")) (b (bell-receipt "run-bb" "admit-bbbb")))
             (is = 0 (let ((*standard-output* (make-broadcast-stream))) (t::bell-9term-compare (files a b))))
             (fail (t::bell-9term-compare (files a)) t::protocol-error)
             (fail (t::bell-9term-compare (files a a)) t::protocol-error)
             (fail (t::bell-9term-compare (files a (bell-receipt "run-bb" "admit-bbbb" :status :failed))) t::protocol-error)
             (fail (t::bell-9term-compare (files a (bell-receipt "run-bb" "admit-bbbb" :policy-sha256 (make-string 64 :initial-element #\b))))
                   t::protocol-error)
             (fail (t::bell-9term-compare (files a (bell-receipt "run-bb" "admit-bbbb"
                                                                 :cleanup '(:processes-gone t :endpoint-gone nil :control-gone t :inventory-exit 0))))
                   t::protocol-error)
             (dolist (change '(:capabilities :target))
               (let ((bad (bell-receipt "run-bb" "admit-bbbb")))
                 (setf (getf (getf bad :admission) change) nil)
                 (fail (t::bell-9term-compare (files a bad)) t::protocol-error)))
             (let ((pair (list (bell-receipt "run-a" "admit-aaaa") (bell-receipt "run-bb" "admit-bbbb"))))
               (dolist (receipt pair)
                 (let* ((record (getf receipt :admission)) (dirty (t::join-octets (list #(10) (getf record :challenge)))))
                   (setf (getf record :snapshot) dirty (getf record :snapshot-sha256) (t::sha256-octets dirty))))
               (fail (t::bell-9term-compare (apply #'files pair)) t::protocol-error))
             (let ((tampered (bell-receipt "run-bb" "admit-bbbb")))
               (setf (getf (getf tampered :admission) :snapshot-sha256) (make-string 64 :initial-element #\0))
               (fail (t::bell-9term-compare (files a tampered)) t::protocol-error))
             (let ((other (bell-receipt "run-bb" "admit-bbbb")))
               (setf (getf (getf other :admission) :snapshot) (t::utf8-octets "extra admit-bbbb")
                     (getf (getf other :admission) :snapshot-sha256) (t::sha256-octets (t::utf8-octets "extra admit-bbbb")))
               (fail (t::bell-9term-compare (files a other)) t::protocol-error)))
        (uiop:delete-directory-tree root :validate t)))))
