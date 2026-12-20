(in-package #:ttest/tests)

(define-test session)

(defun session-bytes (&rest bytes)
  (coerce bytes '(simple-array (unsigned-byte 8) (*))))

(defun session-ascii (string)
  (map '(simple-array (unsigned-byte 8) (*)) #'char-code string))

(defun contains-octets-p (haystack needle)
  (search needle haystack))

(defun sent-octets (session)
  (t::session-transcript-octets session :out))

(define-test encoding
  :parent session
  (let ((encoding (make-instance 't::ecma-48-encoding)))
    (is equalp (t::encode-form '(:csi "5;10" #\H)) (t::encode encoding '(:csi "5;10" #\H)))
    (let ((controls (t::decode encoding (t::make-decoder encoding) (session-ascii (format nil "~C[?6c" #\Esc)))))
      (is = 1 (length controls))
      (is eq :csi (t::control-kind (first controls))))
    (true (typep (t::find-encoding :ecma-48) 't::ecma-48-encoding))
    (fail (t::find-encoding :no-such-encoding) 't::ttest-error)))

(define-test scripted-transport
  :parent session
  (let ((transport (make-instance 't::scripted-transport
                                  :responder (lambda (written) (reverse written))
                                  :chunk-size 2)))
    (fail (t::transport-write transport (session-bytes 1)) 't::transport-error)
    (t::with-transport (open transport)
      (t::transport-write open (session-bytes 1 2 3))
      (is equalp (session-bytes 3 2) (t::transport-read open 0.1))
      (is equalp (session-bytes 1) (t::transport-read open 0.1))
      (is equalp (session-bytes) (t::transport-read open 0.1))
      (is equalp (list (session-bytes 1 2 3)) (t::scripted-transport-written open)))
    (false (t::scripted-transport-open-p transport))
    (fail (t::with-transport (open transport)
            (error "boom"))
        'simple-error)
    (false (t::scripted-transport-open-p transport))))

(defmacro alien-pty-call (name fd)
  `(sb-alien:alien-funcall
    (sb-alien:extern-alien ,name (function sb-alien:int sb-alien:int))
    ,fd))

(defun open-pty ()
  (let ((master (sb-alien:alien-funcall
                 (sb-alien:extern-alien "posix_openpt" (function sb-alien:int sb-alien:int))
                 (logior sb-posix:o-rdwr sb-posix:o-noctty))))
    (when (minusp master)
      (error "posix_openpt failed"))
    (when (or (minusp (alien-pty-call "grantpt" master))
              (minusp (alien-pty-call "unlockpt" master)))
      (sb-posix:close master)
      (error "grantpt/unlockpt failed"))
    (values master
            (sb-alien:alien-funcall
             (sb-alien:extern-alien "ptsname" (function sb-alien:c-string sb-alien:int))
             master))))

(defun read-available (fd timeout)
  (if (sb-sys:wait-until-fd-usable fd :input timeout nil)
      (let ((buffer (make-array 256 :element-type '(unsigned-byte 8))))
        (let ((count (sb-sys:with-pinned-objects (buffer)
                       (sb-unix:unix-read fd (sb-sys:vector-sap buffer) (length buffer)))))
          (subseq buffer 0 (or count 0))))
      (session-bytes)))

(defun canonical-p (fd)
  (logtest sb-posix:icanon (sb-posix:termios-lflag (sb-posix:tcgetattr fd))))

(defmacro with-pty ((master slave-path observer) &body body)
  `(multiple-value-bind (,master ,slave-path) (open-pty)
     (let ((,observer (sb-posix:open ,slave-path (logior sb-posix:o-rdwr sb-posix:o-noctty))))
       (unwind-protect (progn ,@body)
         (sb-posix:close ,observer)
         (sb-posix:close ,master)))))

(define-test tty-transport
  :parent session
  (fail (t::transport-open (make-instance 't::tty-transport :path "/nonexistent/tty"))
      't::transport-error)
  (with-pty (master slave-path observer)
    (let ((transport (make-instance 't::tty-transport :path slave-path)))
      (true (canonical-p observer))
      (t::with-transport (open transport)
        (false (canonical-p observer))
        (t::transport-write open (session-bytes 65 10 66))
        (is equalp (session-bytes 65 10 66) (read-available master 1))
        (sb-unix:unix-write master (session-bytes 13 67) 0 2)
        (is equalp (session-bytes 13 67) (t::transport-read open 1))
        (is equalp (session-bytes) (read-available master 0.05))
        (let ((start (get-internal-real-time)))
          (is equalp (session-bytes) (t::transport-read open 0.2))
          (true (<= 0.15
                    (/ (- (get-internal-real-time) start) internal-time-units-per-second)
                    1.0))))
      (true (canonical-p observer))
      (fail (t::with-transport (open transport)
              (false (canonical-p observer))
              (error "boom"))
          'simple-error)
      (true (canonical-p observer))
      (false (t::tty-transport-fd transport))
      (fail (t::transport-read transport 0.1) 't::transport-error))))

(define-test probe
  :parent session
  (let ((session (make-fake-session :xtversion "Fake(1)")))
    (let ((probe (t::session-probe session)))
      (is string= "?6c" (getf probe :da1))
      (is = 6 (getf probe :da1-pp))
      (is eq :csi (t::control-kind (getf probe :da1-control)))
      (is string= ">41;412;0c" (getf probe :da2))
      (is string= "Fake(1)" (getf probe :xtversion))
      (is equal '(24 80) (getf probe :geometry))
      (is eq :18t (getf probe :geometry-source))
      (is eq probe (t::session-probe-result session))))
  (multiple-value-bind (session fake) (make-fake-session :answers-window-size nil
                                                         :da1 "?1;2;4c")
    (t::session-send session '(:csi "3;7" #\H))
    (let ((probe (t::session-probe session)))
      (is string= "?1;2;4c" (getf probe :da1))
      (is = 1 (getf probe :da1-pp))
      (is equal '(24 80) (getf probe :geometry))
      (is eq :cpr (getf probe :geometry-source))
      (false (getf probe :xtversion)))
    (is = 3 (fake-row fake))
    (is = 7 (fake-col fake)))
  (multiple-value-bind (session fake) (make-fake-session :chunk-size 1)
    (declare (ignore fake))
    (is equal '(24 80) (getf (t::session-probe session) :geometry))))

(define-test query
  :parent session
  (let ((session (make-fake-session :xtversion "Fake(1)")))
    (multiple-value-bind (replies seen) (t::session-query session '((:csi ">" #\q)))
      (true seen)
      (is = 1 (length replies))
      (is eq :dcs (t::control-kind (first replies))))
    (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[c" #\Esc))))
    (false (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[6n" #\Esc))))))

(define-test da2-request-uses-cpr-sentinel
  :parent session
  (let ((session (make-fake-session)))
    (multiple-value-bind (replies seen) (t::session-query session '((:csi ">" #\c)))
      (true seen)
      (is = 1 (length replies))
      (is string= ">" (t::control-private (first replies))))
    (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[6n" #\Esc))))))

(define-test probe-survives-da2-answered-as-da1
  :parent session
  (let ((session (make-fake-session :da1 "?1;0c" :da2 "?1;0c" :answers-window-size nil
                                    :chunk-size 1)))
    (let ((probe (t::session-probe session)))
      (is string= "?1;0c" (getf probe :da1))
      (false (getf probe :da2))
      (is equal '(24 80) (getf probe :geometry))
      (is eq :cpr (getf probe :geometry-source)))))

(define-test da1-request-switches-sentinel
  :parent session
  (let ((session (make-fake-session)))
    (multiple-value-bind (replies seen) (t::session-query session '((:csi "" #\c)))
      (true seen)
      (is = 1 (length replies))
      (is string= "?" (t::control-private (first replies)))
      (is eql #\c (t::control-final (first replies))))
    (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[6n" #\Esc)))))
  (let ((session (make-fake-session)))
    (t::session-send session '(:csi "0" #\c))
    (multiple-value-bind (replies seen) (t::session-query session '())
      (true seen)
      (is = 1 (length replies))
      (is eql #\c (t::control-final (first replies)))))
  (let ((session (make-fake-session)))
    (multiple-value-bind (replies seen) (t::session-query session '((:csi "6" #\n)))
      (true seen)
      (is = 1 (length replies))
      (is eql #\R (t::control-final (first replies))))
    (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[c" #\Esc)))))
  (let ((session (make-fake-session)))
    (fail (t::session-query session '((:csi "" #\c) (:csi "6" #\n))) 't::protocol-error)))

(define-test query-drops-text
  :parent session
  (let* ((transport (make-instance
                     't::scripted-transport
                     :responder (lambda (octets)
                                  (if (search (session-ascii (format nil "~C[c" #\Esc)) octets)
                                      (session-ascii (format nil "noise~C[?6c" #\Esc))
                                      (session-ascii (format nil "~C[>1;2c" #\Esc))))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (multiple-value-bind (replies seen) (t::session-query session '((:csi ">" #\q)))
      (true seen)
      (is equal '(:csi) (mapcar #'t::control-kind replies)))))

(define-test cpr
  :parent session
  (let ((session (make-fake-session)))
    (t::session-send session '(:csi "5;10" #\H))
    (is equal '(5 10) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:csi "2" #\A) '(:csi "3" #\C))
    (is equal '(3 13) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:csi "5;20" #\r) '(:csi "?6" #\h) '(:csi "2;3" #\H))
    (is equal '(2 3) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:csi "99" #\B))
    (is equal '(16 3) (multiple-value-list (t::session-cpr session))))
  (let ((session (make-fake-session :tmux-like t)))
    (t::session-send session '(:csi "5;20" #\r) '(:csi "?6" #\h) '(:csi "2;3" #\H))
    (is equal '(6 3) (multiple-value-list (t::session-cpr session)))))

(define-test pending-wrap
  :parent session
  (let ((session (make-fake-session)))
    (t::session-send session '(:csi "1;80" #\H) '(:text "x"))
    (is equal '(1 80) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:text "y"))
    (is equal '(2 2) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:csi "?7" #\l) '(:csi "3;80" #\H) '(:text "ab"))
    (is equal '(3 80) (multiple-value-list (t::session-cpr session))))
  (let ((session (make-fake-session :tmux-like t)))
    (t::session-send session '(:csi "1;80" #\H) '(:text "x"))
    (is equal '(1 81) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:text "y"))
    (is equal '(2 2) (multiple-value-list (t::session-cpr session)))))

(define-test reset
  :parent session
  (multiple-value-bind (session fake) (make-fake-session)
    (let ((probe (t::session-probe session)))
      (t::session-send session '(:csi "5;20" #\r) '(:csi "?6" #\h) '(:csi "?7" #\l)
                       '(:csi "4;80" #\H) '(:text "x"))
      (t::session-clear-transcript session)
      (multiple-value-bind (ok detail) (t::session-reset session probe)
        (true ok)
        (false detail))
      (false (fake-origin-mode fake))
      (true (fake-autowrap fake))
      (is = 1 (fake-top fake))
      (is = 24 (fake-bottom fake))
      (is equal '(1 1) (multiple-value-list (t::session-cpr session)))
      (false (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[!p" #\Esc))))
      (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C<" #\Esc))))
      (true (contains-octets-p (sent-octets session)
                               (session-ascii (format nil "~C[1;1H~C~C[2J" #\Esc #\Return #\Esc))))
      (multiple-value-bind (ok detail) (t::session-reset session '(:geometry (25 80) :da1-pp 64))
        (false ok)
        (true (stringp detail)))
      (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[!p" #\Esc)))))))

(define-test reset-verified-by-reports
  :parent session
  (multiple-value-bind (session fake) (make-fake-session :da1 "?62;1c" :decrqm t :decrqss t)
    (declare (ignore fake))
    (let ((probe (t::session-probe session)))
      (is eq :answered (getf probe :decrqm))
      (is eq :answered (getf probe :decrqss))
      (t::session-send session '(:csi "5;20" #\r) '(:csi "?6" #\h))
      (t::session-clear-transcript session)
      (is equal '(t nil) (multiple-value-list (t::session-reset session probe)))
      (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~C[?6$p" #\Esc))))
      (true (contains-octets-p (sent-octets session) (session-ascii (format nil "~CP$qr" #\Esc))))))
  (let ((session (make-reporting-session :modes '(((:dec 6) . 1)))))
    (multiple-value-bind (ok detail)
        (t::session-reset session '(:geometry (24 80) :decrqm :answered))
      (false ok)
      (is equal "DECRQM ?6 after the reset was 1 (origin mode set), expected 2 (reset)" detail))
    (is equal '(t nil)
        (multiple-value-list (t::session-reset session '(:geometry (24 80) :decrqm :answered :max-level 2))))
    (is equal '(t nil)
        (multiple-value-list (t::session-reset session '(:geometry (24 80) :decrqm :unanswered)))))
  (let ((session (make-reporting-session :status '(("r" 1 "5;10r")))))
    (multiple-value-bind (ok detail)
        (t::session-reset session '(:geometry (24 80) :decrqss :answered))
      (false ok)
      (is equal "DECRQSS r after the reset was \"5;10r\", expected \"1;24r\"" detail)))
  (let ((session (make-reporting-session :modes '(((:dec 6) . 0)))))
    (is equal '(t nil)
        (multiple-value-list (t::session-reset session '(:geometry (24 80) :decrqm :answered :decrqss :answered)))
        "a terminal that answers DECRQM 0 and DECRQSS with an empty payload (tmux) gives no evidence either way")))

(define-test silent-terminal
  :parent session
  (multiple-value-bind (session fake) (make-fake-session :silent t)
    (multiple-value-bind (replies seen) (t::session-query session '((:csi ">" #\c)))
      (false replies)
      (false seen))
    (false (t::session-cpr session))
    (let ((probe (t::session-probe session)))
      (false (getf probe :da1))
      (false (getf probe :da2))
      (false (getf probe :geometry))
      (false (getf probe :geometry-source)))
    (multiple-value-bind (ok detail) (t::session-reset session '(:geometry (24 80)))
      (false ok)
      (true (stringp detail)))
    (true (plusp (length (fake-received fake))))))

(define-test collect-timeout
  :parent session
  (let* ((transport (make-instance 't::scripted-transport
                                   :responder (lambda (octets)
                                                (declare (ignore octets))
                                                (session-ascii "text"))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (multiple-value-bind (replies seen)
        (t::session-collect session '(:csi :final #\R) '(:csi "6" #\n))
      (false seen)
      (is equal '(:text) (mapcar #'t::control-kind replies)))
    (is = 2 (length (t::session-transcript session)))
    (t::session-clear-transcript session)
    (is = 0 (length (t::session-transcript session)))))

(define-test late-sentinel-reply-is-not-taken-for-the-next-one
  :parent session
  (multiple-value-bind (session fake) (make-unreliable-session :late '(3))
    (declare (ignore fake))
    (t::session-send session '(:csi "3;7" #\H))
    (t::session-cpr session)
    (t::session-send session '(:csi "10;20" #\H))
    (is equal '(10 20) (multiple-value-list (t::session-cpr session)))
    (t::session-send session '(:csi "1;1" #\H))
    (is equal '(1 1) (multiple-value-list (t::session-cpr session)))
    (false (t::session-outstanding session))
    (false (t::session-pending session))))

(define-test late-replies-of-a-timed-out-query-are-dropped
  :parent session
  (multiple-value-bind (session fake) (make-unreliable-session :late '(2 3))
    (declare (ignore fake))
    (t::session-send session '(:csi "3;7" #\H))
    (multiple-value-bind (replies seen) (t::session-query session '((:csi ">" #\c)))
      (false replies)
      (false seen))
    (t::session-send session '(:csi "10;20" #\H))
    (is equal '(10 20) (multiple-value-list (t::session-cpr session)))))

(define-test lost-sentinel-reply-costs-one-timeout
  :parent session
  (multiple-value-bind (session fake) (make-unreliable-session :lost '(3))
    (declare (ignore fake))
    (t::session-send session '(:csi "3;7" #\H))
    (is equal '(3 7) (multiple-value-list (t::session-cpr session)))
    (true (t::session-outstanding session))
    (t::session-send session '(:csi "10;20" #\H))
    (is equal '(10 20) (multiple-value-list (t::session-cpr session)))
    (false (t::session-outstanding session))
    (t::session-send session '(:csi "4;4" #\H))
    (is equal '(4 4) (multiple-value-list (t::session-cpr session)))))

(define-test stale-cpr-sentinel-is-not-read-as-a-position
  :parent session
  (multiple-value-bind (session fake) (make-unreliable-session :late '(3))
    (declare (ignore fake))
    (t::session-send session '(:csi "5;5" #\H))
    (multiple-value-bind (replies seen) (t::session-query session '((:csi "" #\c)))
      (is equal '("CSI ?6c") (mapcar #'t::control-string replies))
      (false seen))
    (t::session-send session '(:csi "8;9" #\H))
    (is equal '(8 9) (multiple-value-list (t::session-cpr session)))))

(define-test settle-waits-for-outstanding-sentinels
  :parent session
  (multiple-value-bind (session fake) (make-unreliable-session :late '(2))
    (declare (ignore fake))
    (t::session-cpr session)
    (true (t::session-outstanding session))
    (t::session-send session '(:csi "1;1" #\H))
    (true (t::session-settle session))
    (false (t::session-outstanding session))))

(define-test sentinel-avoids-the-expected-reply
  :parent session
  (is eq :cpr (t::sentinel-avoiding '(:csi :private "?" :params (6) :final #\c)))
  (is eq :cpr (t::sentinel-avoiding '(:csi :private :any :final #\c)))
  (is eq :da1 (t::sentinel-avoiding '(:csi :final #\R)))
  (is eq nil (t::sentinel-avoiding '(:csi :private ">" :final #\c)))
  (is eq nil (t::sentinel-avoiding '(:dcs :payload (:str))))
  (let* ((transport (make-instance
                     't::scripted-transport
                     :responder (lambda (octets)
                                  (cond ((search (session-ascii (format nil "~CZ" #\Esc)) octets)
                                         (session-ascii (format nil "~C[?6c" #\Esc)))
                                        ((search (session-ascii (format nil "~C[c" #\Esc)) octets)
                                         (session-ascii (format nil "~C[?6c" #\Esc)))
                                        ((search (session-ascii (format nil "~C[6n" #\Esc)) octets)
                                         (session-ascii (format nil "~C[1;1R" #\Esc)))
                                        (t (t::empty-octets))))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (multiple-value-bind (replies seen) (t::session-query session '((:esc #\Z)))
      (true seen)
      (is equal '("CSI ?6c") (mapcar #'t::control-string replies)))
    (false (t::session-pending session))))

(define-test cpr-defaults
  :parent session
  (flet ((cpr-of (body)
           (let ((parser (t::make-reply-parser)))
             (t::cpr-position (first (t::feed-parser parser (session-ascii (format nil "~C[~A" #\Esc body))))))))
    (is equal '(1 1) (cpr-of "R"))
    (is equal '(1 1) (cpr-of ";R"))
    (is equal '(3 1) (cpr-of "3R"))
    (is equal '(1 7) (cpr-of ";7R"))
    (is equal '(1 1) (cpr-of "0;0R"))
    (is equal '(12 40) (cpr-of "12;40R"))
    (false (cpr-of "1;2;3R"))
    (false (cpr-of "?1;2R"))
    (false (cpr-of "1;2c"))))

(define-test keyboard-controls-are-not-replies
  :parent session
  (let* ((transport (make-instance
                     't::scripted-transport
                     :responder (lambda (octets)
                                  (if (search (session-ascii (format nil "~C[c" #\Esc)) octets)
                                      (session-bytes 7 27 91 63 54 99)
                                      (t::empty-octets)))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (multiple-value-bind (replies seen) (t::session-query session '((:csi ">" #\q)))
      (true seen)
      (false replies)))
  (let* ((transport (make-instance 't::scripted-transport
                                   :responder (lambda (octets)
                                                (declare (ignore octets))
                                                (session-bytes 3))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (fail (t::session-query session '((:csi ">" #\c))) 't::run-aborted)))

(define-test close-swallows-late-input
  :parent session
  (with-pty (master slave-path observer)
    (let ((transport (make-instance 't::tty-transport :path slave-path :quiet-period 0.2)))
      (t::transport-open transport)
      (let ((writer (sb-thread:make-thread
                     (lambda ()
                       (sleep 0.1)
                       (sb-unix:unix-write master (session-ascii "late") 0 4)))))
        (t::transport-close transport)
        (sb-thread:join-thread writer))
      (true (canonical-p observer))
      (is equalp (session-bytes) (read-available master 0.2)))))

(define-test probe-routes-on-a-plain-terminal
  :parent session
  (let* ((session (make-fake-session))
         (probe (t::session-probe session)))
    (is = 1 (getf probe :level))
    (is eq :unanswered (getf probe :decrqm))
    (is eq :unanswered (getf probe :decrqss))
    (is eq :unanswered (getf probe :decrqpsr))
    (is eq :unanswered (getf probe :decrqcra))
    (false (getf probe :policy))
    (false (getf probe :error))
    (false (getf probe :max-level))
    (false (contains-octets-p (sent-octets session) (session-ascii (format nil "~CP" #\Esc)))
           "a VT100-class terminal is never sent a DCS string")
    (false (contains-octets-p (sent-octets session) (session-ascii (format nil "~C]" #\Esc))))
    (false (contains-octets-p (sent-octets session) (session-ascii "*y"))))
  (let ((probe (t::session-probe (make-fake-session :decrqm t) :max-level 2)))
    (is eq :answered (getf probe :decrqm))
    (is = 2 (getf probe :max-level))))

(define-test probe-routes-on-xterm-420
  :parent session
  (let* ((session (make-xterm-420-session))
         (probe (t::session-probe session)))
    (is = 4 (getf probe :level))
    (is eq :answered (getf probe :decrqm))
    (is eq :answered (getf probe :decrqss))
    (is eq :answered (getf probe :decrqpsr))
    (is equal *xterm-policy* (getf probe :policy))
    (is equal (cons :calibrated *xterm-calibration*) (getf probe :decrqcra))
    (false (getf probe :error))
    (is equal '(24 80) (getf probe :geometry))
    (is eq probe (t::session-probe-result session))))

(define-test probe-selects-the-xterm-byte-recipe
  :parent session
  (let ((probe (t::session-probe (make-xterm-420-session :recipe 1))))
    (is eq :calibrated (t::decrqcra-state probe))
    (false (getf probe :error))
    (true (getf (t::decrqcra-calibration probe) :negated)))
  (let ((probe (t::session-probe (make-xterm-420-session
                                  :policy '(:allowed ("allowTitleOps")
                                            :disallowed-window-ops ("GetChecksum"))))))
    (is eq :refused (getf probe :decrqcra))
    (false (getf probe :error))))

(define-test probe-sends-strings-to-level-two
  :parent session
  (let ((probe (t::session-probe (make-fake-session :da1 "?62;1c" :decrqss t))))
    (is = 2 (getf probe :level))
    (is eq :answered (getf probe :decrqss))
    (is eq :unanswered (getf probe :decrqcra))))

(define-test reprobe-after-decscl
  :parent session
  (multiple-value-bind (session fake) (make-xterm-420-session)
    (let ((probe (append (t::session-probe session) (list :subject-note "kept"))))
      (setf probe (append (t::remove-plist-key probe :max-level) (list :max-level 4)))
      (t::session-send session '(:csi "61;1\"" #\p))
      (is = 1 (fake-level fake))
      (let ((lowered (t::session-reprobe session probe)))
        (is eq lowered (t::session-probe-result session))
        (is = 4 (getf lowered :level) "xterm's DA1 keeps reporting the service level")
        (is eq :unanswered (getf lowered :decrqcra))
        (is eq :unanswered (getf lowered :decrqpsr))
        (is eq :answered (getf lowered :decrqm))
        (is equal '(24 80) (getf lowered :geometry))
        (is string= "XTerm(412)" (getf lowered :xtversion))
        (is string= "kept" (getf lowered :subject-note))
        (is = 4 (getf lowered :max-level))
        (is = 1 (count :decrqcra lowered))
        (t::session-send session '(:decscl :probed))
        (is = 4 (fake-level fake))
        (let ((restored (t::session-reprobe session lowered)))
          (is eq :calibrated (t::decrqcra-state restored))
          (is eq :answered (getf restored :decrqpsr)))))))

(define-test decscl-probed-form
  :parent session
  (true (t::decscl-form-p '(:decscl :probed)))
  (false (t::decscl-form-p '(:decscl 4)))
  (fail (t::encode-form '(:decscl :probed)) 't::protocol-error)
  (fail (t::encode-form '(:decscl 64)) 't::protocol-error)
  (is equal '() (t::sequence-names '((:decscl :probed))))
  (fail (t::sequence-names '((:decscl :level))) 't::protocol-error)
  (let ((session (make-fake-session)))
    (fail (t::session-send session '(:decscl :probed)) 't::protocol-error))
  (let ((session (make-fake-session :da1 "?63;1c")))
    (t::session-probe session)
    (t::session-clear-transcript session)
    (t::session-send session '(:text "x") '(:repeat 2 (:decscl :probed)))
    (is equalp (session-ascii (format nil "x~C[63;1\"p~C[63;1\"p" #\Esc #\Esc)) (sent-octets session))))

(define-test refusal-needs-level-four
  :parent session
  (let ((policy '(:allowed ("allowTitleOps") :disallowed-window-ops ("GetChecksum"))))
    (is eq :unanswered (getf (t::session-probe (make-fake-session :da1 "?6c" :xtversion "XTerm(412)"
                                                                  :decrqcra t :policy policy))
                             :decrqcra))
    (is eq :refused (getf (t::session-probe (make-xterm-420-session :policy policy)) :decrqcra))))

(define-test level-one-restore-sends-no-decscl
  :parent session
  (let ((session (make-fake-session)))
    (t::session-probe session)
    (t::session-clear-transcript session)
    (t::session-send session '(:decscl :probed) '(:repeat 2 (:decscl :probed)))
    (is = 0 (length (sent-octets session)))
    (t::session-send session '(:esc #\<) '(:decscl :probed))
    (is equalp (t::encode-form '(:esc #\<)) (sent-octets session))))

(define-test reset-does-not-depend-on-decstr
  :parent session
  (dolist (pp '(6 62 64))
    (multiple-value-bind (session fake) (make-fake-session :ignore-decstr t)
      (t::session-send session '(:esc "(0") '(:esc ")0") '(:c0 :so)
                       '(:csi "4" #\h) '(:csi "1;7" #\m) '(:csi "1\"" #\q))
      (t::session-clear-transcript session)
      (true (t::session-reset session (list :da1-pp pp :geometry '(24 80))))
      (is eql #\B (fake-g0 fake))
      (is eql #\B (fake-g1 fake))
      (is = 0 (fake-gl fake))
      (false (gethash 4 (fake-ansi-modes fake)))
      (false (fake-attributes fake))
      (if (>= pp 62)
          (false (fake-protected fake))
          (false (search (t::encode-form '(:csi "0\"" #\q)) (sent-octets session)))))))

(define-test reset-bytes-stay-out-of-results
  :parent session
  (let* ((session (make-fake-session :ignore-decstr t))
         (result (t::reset-then-run-case
                  session (runner-case "s/g/b#reset" '((:send (:text "ok")) (:expect-cursor 1 3)))
                  '(:geometry (24 80) :da1-pp 64) t nil)))
    (is eq :pass (t::result-outcome result))
    (dolist (form '((:esc "(B") (:esc ")B") (:c0 :si) (:csi "4" #\l)
                    (:csi "0" #\m) (:csi "0\"" #\q)))
      (false (search (t::encode-form form) (t::result-transcript result))))))

(define-test geometry-intent-decoder
  :parent session
  (is equal '((:rows nil :cols 132) (:rows nil :cols 80)
              (:rows nil :cols 132) (:rows 49 :cols nil)
              (:rows 30 :cols 100) (:rows 40 :cols nil))
      (t::decode-geometry-intents
       (t::join-octets (mapcar #'t::encode-form
                              '((:csi "?3" #\h) (:csi "?3" #\l) (:csi "132$" #\|)
                                (:csi "49*" #\|) (:csi "8;30;100" #\t) (:csi "40" #\t))))))
  (false (t::decode-geometry-intents (t::encode-form '(:text "hello"))))
  (false (t::decode-geometry-intents (t::encode-form '(:csi "18" #\t))))
  (is equal '((:rows nil :cols nil))
      (t::decode-geometry-intents (t::encode-form '(:csi "8;0;0" #\t)))))

(define-test raw-session-ownership
  :parent session
  (let* ((transport (make-instance 't::scripted-transport
                                    :responder (lambda (bytes) (declare (ignore bytes))
                                                 (session-bytes 3 27 91 49 59 50 82))))
         (session (make-instance 't::session :transport transport)))
    (t::with-transport (open transport)
      (true (eq open transport))
      (setf (t::session-input-transaction session) :armed)
      (t::session-send session '(:text "a"))
      (false (t::session-unanswered session))
      (fail (t::session-query session '((:csi "6" #\n))) 't::protocol-error)
      (fail (t::session-collect session t::*da1-reply-pattern* t::*da1-request*) 't::protocol-error)
      (fail (t::session-receive session 0) 't::protocol-error)
      (is = 1 (length (t::scripted-transport-written transport)))
      (is equalp (session-bytes 3 27 91 49 59 50 82) (t::session-raw-read session 0))
      (false (t::session-pending session))
      (is = 2 (length (t::session-io session)))
      (setf (t::session-input-transaction session) nil)
      (fail (t::session-raw-read session 0) 't::protocol-error))))

(defvar *geometry-events*)

(defmethod t::controller-geometry-begin ((controller (eql :session-fixture)) session intents)
  (declare (ignore controller session))
  (push (list :begin intents) *geometry-events*)
  :token)

(defmethod t::controller-geometry-end ((controller (eql :session-fixture)) session token dimensions)
  (declare (ignore controller session))
  (push (list :end token dimensions) *geometry-events*)
  1)

(defclass geometry-fixture-transport (t::scripted-transport) ())

(defmethod t::transport-dimensions ((transport geometry-fixture-transport))
  (declare (ignore transport))
  '(:rows 24 :cols 80 :pixel-width 800 :pixel-height 456))

(define-test geometry-session-tokens
  :parent session
  (let* ((*geometry-events* nil)
         (transport (make-instance 'geometry-fixture-transport
                                    :responder (lambda (bytes)
                                                 (push (list :write bytes) *geometry-events*)
                                                 (t::empty-octets))))
         (session (make-instance 't::session :transport transport :controller :session-fixture)))
    (t::with-transport (open transport)
      (true (eq open transport))
      (t::session-send session '(:csi "?3" #\h) '(:csi "?3" #\l))
      (is equal '(:begin ((:rows nil :cols 132) (:rows nil :cols 80)))
          (second *geometry-events*))
      (is eq :write (first (first *geometry-events*)))
      (is eq :token (t::session-geometry-token session))
      (fail (t::session-send session '(:csi "132$" #\|)) 't::protocol-error)
      (t::session-finish-geometry session)
      (is equal '(:end :token (24 80)) (first *geometry-events*))
      (false (t::session-geometry-token session))
      (is = 1 (t::session-geometry-epoch session))
      (t::session-send session '(:csi "80$" #\|))
      (t::session-finish-geometry session)
      (is = 6 (length *geometry-events*)))))

(defclass geometry-sampling-tty (t::tty-transport)
  ((samples :initarg :samples :accessor geometry-samples)))

(defmethod t::transport-dimensions ((transport geometry-sampling-tty))
  (let ((samples (geometry-samples transport)))
    (when (rest samples) (pop (geometry-samples transport)))
    (list :rows 24 :cols (first samples))))

(define-test asynchronous-tty-geometry
  :parent session
  ;; A delayed resize, an ignored resize, and a resize followed by a
  ;; restore. Only the final stable size goes to the independent observer.
  (dolist (sizes '((80 132) (80) (80 132 80)))
    (let* ((*geometry-events* nil)
           (transport (make-instance 'geometry-sampling-tty :samples sizes :quiet-period 0.02))
           (session (make-instance 't::session :transport transport :controller :session-fixture)))
      (setf (t::session-geometry-token session) :token)
      (t::session-finish-geometry session)
      (is equal (list (list :end :token (list 24 (car (last sizes))))) *geometry-events*)
      (false (t::session-geometry-token session))
      (is = 1 (t::session-geometry-epoch session))))
  (let* ((*geometry-events* nil)
         (transport (make-instance 'geometry-sampling-tty :samples '(80 132) :quiet-limit 0.02))
         (session (make-instance 't::session :transport transport :controller :session-fixture)))
    (setf (t::session-geometry-token session) :token)
    (fail (t::session-finish-geometry session) t::protocol-error)
    (false *geometry-events*)
    (is eq :token (t::session-geometry-token session))
    (is = 0 (t::session-geometry-epoch session))))

(define-test restore-geometry-processing-fence
  :parent session
  (dolist (answer '(nil t))
    (let* ((*geometry-events* nil)
           (transport (make-instance 'geometry-fixture-transport
                                      :responder (lambda (bytes)
                                                   (push (list :write bytes) *geometry-events*)
                                                   (if (and answer (equalp bytes (t::encode-form t::*da1-request*)))
                                                       (t::encode-form '(:csi "?6" #\c))
                                                       (t::empty-octets)))))
           (session (make-instance 't::session :transport transport :controller :session-fixture :timeout 0.1)))
      (t::with-transport (open transport)
        (true (eq transport open))
        (t::session-finish-restore-geometry session)
        (false *geometry-events*)
        (t::session-send session '(:csi "?3" #\l))
        (if answer
            (progn
              (t::session-finish-restore-geometry session)
              (is equal '(:end :token (24 80)) (first *geometry-events*))
              (is equalp (list :write (t::encode-form t::*da1-request*)) (second *geometry-events*))
              (false (t::session-geometry-token session)))
            (progn
              (fail (t::session-finish-restore-geometry session) 't::protocol-error)
              (is equalp (list :write (t::encode-form t::*da1-request*)) (first *geometry-events*))
              (is eq :token (t::session-geometry-token session))))))))

(define-test external-resize-session-reconciliation
  :parent session
  (let* ((transport (make-instance 'geometry-fixture-transport))
         (controller (t::%make-controller :geometry-epoch 4))
         (session (make-instance 't::session :transport transport :controller controller
                                :geometry-epoch 3 :timeout 0.01))
         (action '(:kind :resize :rows 24 :cols 80))
         (previous '(:rows 30 :cols 100)))
    (is = 4 (t::session-reconcile-external-resize
             session action '(:status :ok :observed (:geometry #(24 80) :geometry-epoch 4)) previous 3))
    (is = 4 (t::session-geometry-epoch session))
    (false (t::scripted-transport-written transport))
    (dolist (observed '((:geometry #(24 80))
                        (:geometry #(24 80) :geometry-epoch 3)
                        (:geometry #(24 80) :geometry-epoch 5)
                        (:geometry #(30 100) :geometry-epoch 4)))
      (setf (t::session-geometry-epoch session) 3)
      (fail (t::session-reconcile-external-resize session action (list :status :ok :observed observed) previous 3)
            t::protocol-error)
      (is = 3 (t::session-geometry-epoch session)))
    (setf (t::session-geometry-epoch session) 4)
    (is = 4 (t::session-reconcile-external-resize
             session action '(:status :ok :observed (:geometry #(24 80) :geometry-epoch 4))
             '(:rows 24 :cols 80) 4))
    (setf (t::controller-geometry-epoch controller) 5)
    (fail (t::session-reconcile-external-resize
           session action '(:status :ok :observed (:geometry #(24 80) :geometry-epoch 5))
           '(:rows 24 :cols 80) 4) t::protocol-error)
    (is = 4 (t::session-geometry-epoch session))
    (fail (t::session-reconcile-external-resize
           session '(:kind :resize :rows 30 :cols 100)
           '(:status :ok :observed (:geometry #(30 100) :geometry-epoch 5))
           '(:rows 24 :cols 80) 4) t::protocol-error)
    (is = 4 (t::session-geometry-epoch session))
    (false (t::scripted-transport-written transport))))

(define-test ordered-reply-epoch
  :parent session
  (let* ((flags (t::encode-form '(:csi "?0" #\u)))
         (da1 (t::encode-form '(:csi "?1;2" #\c)))
         (query (t::join-octets (mapcar #'t::encode-form '((:csi "?" #\u) (:csi "" #\c))))))
    (labels ((observe (reply outcome &key chunk next dirty identity (window 10))
               (let* ((transport (make-instance 't::scripted-transport :chunk-size chunk
                                   :responder (lambda (sent)
                                                (cond ((equalp query sent) reply)
                                                      ((equalp sent (t::encode-form t::*da1-request*)) da1)
                                                      ((equalp sent (t::encode-form t::*cpr-request*))
                                                       (t::encode-form '(:csi "3;7" #\R)))))))
                      (session (make-instance 't::session :transport transport :probe (list :da1 identity))))
                 (t::with-transport (open transport)
                   (when dirty (funcall dirty session open))
                   (if dirty
                       (progn (fail (t::session-before-fence session) t::protocol-error)
                              (false (t::scripted-transport-written open)))
                       (multiple-value-bind (actual observed expected note)
                           (t::session-before-fence session :window-ms window :deadline-ms 150)
                         (is eq outcome actual)
                         (is equalp reply (getf (rest observed) :bytes))
                         (is equalp (list query) (t::scripted-transport-written open))
                         (is = window (getf (rest expected) :window-ms))
                         (when (eq actual :unsupported) (true (search (format nil "~D ms" window) note)))
                         (let ((reads (remove-if-not (lambda (io) (eq :rx (getf io :direction)))
                                                     (t::session-ordered-io session))))
                           (is = (if chunk (ceiling (length reply) chunk) (min 1 (length reply)))
                               (length reads))
                           (true (every (lambda (read) (integerp (getf read :ms))) reads)))
                         (case next
                           (:clean (is equal '(3 7) (multiple-value-list (t::session-cpr session))))
                           (:straggler (setf (t::scripted-transport-readable open) flags)
                                       (fail (t::session-cpr session) t::protocol-error)
                                       (is equalp (list query) (t::scripted-transport-written open)))
                           (:blocked (fail (t::session-cpr session) t::protocol-error)))))))))
      (observe (t::join-octets (list flags da1)) :pass :chunk 1)
      (observe (t::join-octets (list (t::encode-form '(:csi "?31" #\u)) da1)) :pass)
      (observe (t::join-octets (list flags flags da1)) :fail)
      (let ((terminated (t::encode-form '(:csi "?62;52;" #\c))))
        (observe (t::join-octets (list flags terminated)) :pass :identity "?62;52;c")
        (observe terminated :fail :identity "?62;52c")
        (observe da1 :fail :identity "?62;52;c")
        (observe terminated :fail))
      (observe da1 :unsupported :next :straggler)
      (observe (t::join-octets (list da1 flags)) :fail :next :clean)
      (observe (t::join-octets (list da1 flags)) :fail :chunk (length da1) :next :clean)
      (observe flags :unobservable :next :blocked)
      (observe #() :unobservable :next :blocked)
      (dolist (bytes (list (t::encode-form '(:csi "?" #\u))
                           (t::encode-form '(:csi "?2;3" #\u)) (session-bytes 27 91)
                           (session-ascii "x") (session-bytes 27 91 63 48 127 117) da1
                           (t::join-octets (list flags flags))))
        (observe (t::join-octets (list da1 bytes)) :fail))
      (observe (t::encode-form '(:csi "?;" #\c)) :fail)
      (observe (t::join-octets (list flags (session-bytes 27 91 63 54))) :unobservable :next :blocked)
      (observe (session-bytes 27 91 63) :unobservable :next :blocked)
      (observe (t::join-octets (list (session-ascii "x") (session-bytes 27 91))) :fail :next :blocked)
      (observe (t::join-octets (list da1 flags)) :fail :window 200 :next :blocked)
      (observe (t::join-octets (list flags da1 da1)) :fail :window 200 :next :blocked)
      (observe (t::join-octets (list flags da1)) :unobservable :window 200 :next :blocked)
      (dolist (setup (list (lambda (s tr) (declare (ignore tr)) (push t::*da1-reply-pattern* (t::session-outstanding s)))
                           (lambda (s tr) (declare (ignore tr)) (push t::*da1-reply-pattern* (t::session-stale-replies s)))
                           (lambda (s tr) (declare (ignore tr)) (setf (t::session-pending s) (list (t::make-control))))
                           (lambda (s tr) (declare (ignore tr)) (push query (t::session-unanswered s)))
                           (lambda (s tr) (declare (ignore tr)) (t::feed-parser (t::session-decoder s) #(27)))
                           (lambda (s tr) (declare (ignore s)) (setf (t::scripted-transport-readable tr) da1))))
        (observe #() nil :dirty setup))))
  (false (t::step-problem '(:expect-before-fence)))
  (true (t::step-problem '(:expect-before-fence 50)))
  (is equal '(:reply) (t::step-route-kinds '(:expect-before-fence))))
