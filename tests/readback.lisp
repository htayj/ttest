(in-package #:ttest/tests)

(define-test readback)

(defun written-count (session)
  (length (t::scripted-transport-written (t::session-transport session))))

(defun count-occurrences (needle haystack)
  (loop for start = 0 then (1+ found)
        for found = (search needle haystack :start2 start)
        while found
        count t))

(define-test query-mode
  :parent readback
  (let ((session (make-fake-session :decrqm t)))
    (is equal '(1) (list (t::query-mode session '(:dec 7))))
    (t::session-send session '(:csi "?7" #\l) '(:csi "?6" #\h))
    (is = 2 (t::query-mode session '(:dec 7)))
    (is = 1 (t::query-mode session '(:dec 6)))
    (is = 0 (t::query-mode session '(:dec 9999)))
    (is = 2 (t::query-mode session '(:dec 25)))
    (is = 2 (t::query-mode session '(:ansi 4)))
    (t::session-send session '(:csi "4" #\h))
    (multiple-value-bind (ps control) (t::query-mode session '(:ansi 4))
      (is = 1 ps)
      (is string= "CSI 4;1$y" (t::control-string control))))
  (let ((session (make-fake-session)))
    (is equal '(nil nil) (multiple-value-list (t::query-mode session '(:dec 7)))))
  (let ((session (make-fake-session :decrqm t)))
    (fail (t::query-mode session '(:private 7)) 't::protocol-error)
    (fail (t::query-mode session '(:dec -1)) 't::protocol-error)))

(define-test query-mode-ignores-other-modes
  :parent readback
  (let* ((transport (make-instance
                     't::scripted-transport
                     :responder (lambda (octets)
                                  (cond ((search (session-ascii "?6$p") octets)
                                         (session-ascii (format nil "~C[?7;1$y" #\Esc)))
                                        ((search (session-ascii (format nil "~C[c" #\Esc)) octets)
                                         (session-ascii (format nil "~C[?6c" #\Esc)))
                                        (t (t::empty-octets))))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (false (t::query-mode session '(:dec 6)))))

(define-test query-status
  :parent readback
  (let ((session (make-fake-session :decrqss t)))
    (t::session-send session '(:csi "3;10" #\r) '(:csi "1;7" #\m))
    (multiple-value-bind (payload validity control) (t::query-status session "r")
      (is string= "3;10r" payload)
      (is = 1 validity)
      (is eq :dcs (t::control-kind control)))
    (is string= "0;1;7m" (t::query-status session "m"))
    (t::session-send session '(:csi "1\"" #\q))
    (is string= "1\"q" (t::query-status session "\"q"))
    (multiple-value-bind (payload validity) (t::query-status session "z")
      (is string= "" payload)
      (is = 0 validity)))
  (let ((session (make-fake-session)))
    (is equal '(nil nil nil) (multiple-value-list (t::query-status session "r"))))
  (fail (t::query-status (make-fake-session) :r) 't::protocol-error))

(define-test query-presentation-cursor
  :parent readback
  (let ((session (make-fake-session :decrqpsr t :da1 "?63c")))
    (t::session-send session '(:csi "5;10" #\H) '(:csi "1;4" #\m) '(:csi "1\"" #\q))
    (multiple-value-bind (fields control) (t::query-presentation session 1)
      (true control)
      (is equal '(:row 5 :col 10 :page 1 :rendition 3 :attributes 1 :flags 0 :gl 0 :gr 2 :sizes 0
                  :designators "BBBB")
          fields))
    (t::session-send session '(:csi "0" #\m) '(:csi "3;20" #\r) '(:csi "?6" #\h) '(:csi "1;80" #\H)
                     '(:text "x"))
    (let ((fields (t::query-presentation session 1)))
      (is = 3 (getf fields :row))
      (is = 80 (getf fields :col))
      (is = 0 (getf fields :rendition))
      (is = 9 (getf fields :flags))))
  (let ((session (make-fake-session :decrqpsr t)))
    (is equal '(nil nil) (multiple-value-list (t::query-presentation session 1))))
  (fail (t::query-presentation (make-fake-session) 3) 't::protocol-error))

(define-test query-presentation-tabs
  :parent readback
  (let ((session (make-fake-session :decrqpsr t :da1 "?64c")))
    (is equal '(9 17 25 33 41 49 57 65 73) (t::query-presentation session 2))
    (t::session-send session '(:csi "3" #\g) '(:csi "1;5" #\H) '(:esc "H") '(:csi "1;12" #\H) '(:esc "H"))
    (is equal '(5 12) (t::query-presentation session 2))
    (t::session-send session '(:csi "3" #\g))
    (multiple-value-bind (stops control) (t::query-presentation session 2)
      (is equal '() stops)
      (true control))))

(define-test presentation-payload-parsing
  :parent readback
  (is equal '(:row 1 :col 2 :page nil :rendition 8 :attributes 0 :flags 2 :gl 1 :gr 3 :sizes 15
              :designators "B0%5<")
      (t::parse-deccir "1;2;;H;@;B;1;3;O;B0%5<"))
  (fail (t::parse-deccir "1;2;3") 't::protocol-error)
  (fail (t::parse-deccir "1;2;1;HH;@;@;0;2;@;BBBB") 't::protocol-error)
  (fail (t::parse-deccir "x;2;1;@;@;@;0;2;@;BBBB") 't::protocol-error)
  (is equal '(9 17) (t::parse-dectabsr "9/17"))
  (fail (t::parse-dectabsr "9//17") 't::protocol-error)
  (let* ((transport (make-instance
                     't::scripted-transport
                     :responder (lambda (octets)
                                  (cond ((search (session-ascii "1$w") octets)
                                         (session-ascii (format nil "~CP1$ugarbage~C\\" #\Esc #\Esc)))
                                        ((search (session-ascii (format nil "~C[c" #\Esc)) octets)
                                         (session-ascii (format nil "~C[?6c" #\Esc)))
                                        (t (t::empty-octets))))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (multiple-value-bind (fields control) (t::query-presentation session 1)
      (false fields)
      (is string= "garbage" (t::control-payload control)))))

(define-test query-checksum
  :parent readback
  (let ((session (make-fake-session :decrqcra t :da1 "?64c")))
    (t::session-send session '(:csi "2" #\J) '(:csi "1;1" #\H) '(:text "A"))
    (is equal (list #xffbf 1) (subseq (multiple-value-list (t::query-checksum session '(1 1 1 1))) 0 2))
    (is equal (list #xffbf 42)
        (subseq (multiple-value-list (t::query-checksum session '(1 1 1 1) :pid 42)) 0 2))
    (is = (logand #xffff (- (+ #x41 #x42)))
        (progn (t::session-send session '(:text "B"))
               (t::query-checksum session '(1 1 1 80))))
    (is = 0 (t::query-checksum session '(5 1 5 80))))
  (let ((session (make-fake-session :decrqcra t :da1 "?64c" :pid-echo nil)))
    (is equal (list 0 0) (subseq (multiple-value-list (t::query-checksum session '(1 1 1 1) :pid 9)) 0 2)))
  (let ((session (make-fake-session :decrqcra t :da1 "?63c")))
    (is equal '(nil nil nil) (multiple-value-list (t::query-checksum session '(1 1 1 1)))))
  (fail (t::query-checksum (make-fake-session) '(1 1 1)) 't::protocol-error))

(define-test calibration
  :parent readback
  (flet ((calibrate (&rest initargs &key policy &allow-other-keys)
           (t::calibrate-decrqcra (apply #'make-fake-session (append initargs '(:decrqcra t :da1 "?64c")))
                                  :policy policy)))
    (is equal '(:calibrated :negated t :erased 0 :space 32
                :attributes (:reverse #x20 :underline #x10 :bold #x80 :blink #x40 :invisible #x08)
                :protected #x04 :pid-echo t)
        (calibrate))
    (is eq nil (getf (rest (calibrate :recipe 1)) :negated))
    (let ((plain (rest (calibrate :recipe 2))))
      (is eq nil (getf plain :attributes))
      (is eq nil (getf plain :protected)))
    (is = 32 (getf (rest (calibrate :recipe 8)) :erased))
    (is eq nil (getf (rest (calibrate :pid-echo nil)) :pid-echo))
    (is equal '(:uncalibrated :observed 1234 :reason "the plain A checksum has an unexplained recipe")
        (calibrate :recipe (lambda (cells) (declare (ignore cells)) 1234)))
    (is eq :unanswered (calibrate :decrqcra nil))
    (is eq :refused (calibrate :policy '(:allowed ("allowTitleOps")
                                         :disallowed-window-ops ("GetChecksum"))))
    (is eq :calibrated (first (calibrate :policy '(:allowed ("allowWindowOps")
                                                   :disallowed-window-ops ("GetChecksum")))))))

(define-test calibration-leaves-a-clean-screen
  :parent readback
  (multiple-value-bind (session fake) (make-fake-session :decrqcra t :da1 "?64c")
    (t::session-send session '(:csi "5;5" #\H) '(:text "junk"))
    (t::calibrate-decrqcra session)
    (true (loop for row from 1 to 24
                always (loop for col from 1 to 80 never (fake-cell fake row col))))
    (is equal '(1 1) (list (fake-row fake) (fake-col fake)))
    (false (fake-attributes fake))
    (false (fake-protected fake))))

(define-test policy-refusal
  :parent readback
  (false (t::policy-refuses-checksum-p nil))
  (true (t::policy-refuses-checksum-p '(:allowed () :disallowed-window-ops ("GetChecksum"))))
  (false (t::policy-refuses-checksum-p '(:allowed ("allowWindowOps")
                                         :disallowed-window-ops ("GetChecksum"))))
  (false (t::policy-refuses-checksum-p '(:allowed ())))
  (let ((session (make-fake-session :da1 "?64c" :policy *xterm-policy*)))
    (is equal *xterm-policy* (t::probe-policy session)))
  (let ((session (make-fake-session :policy '(:allowed ()))))
    (is equal '(:allowed () :disallowed-window-ops ()) (t::probe-policy session)))
  (false (t::probe-policy (make-fake-session))))

(define-test cell-decoding
  :parent readback
  (flet ((decode (value text &optional attributes)
           (multiple-value-list (t::decode-cell value *xterm-calibration* text attributes))))
    (is equal '(" " ()) (decode 0 " "))
    (is equal '(" " ()) (decode 0 "A"))
    (is equal '(" " ()) (decode 32 " "))
    (is equal '("A" ()) (decode #x41 "A"))
    (is equal '("A" (:reverse)) (decode #x61 "A" '(:reverse)))
    (is equal '("a" ()) (decode #x61 "A") "an expected letter plus an attribute bit is not a match without :attrs")
    (is equal '("a" ()) (decode #x61 "a"))
    (is equal '("a" ()) (decode #x61 "A" '(:bold)))
    (is equal '(" " (:reverse)) (decode #x40 " " '(:reverse)))
    (is equal '("@" ()) (decode #x40 " "))
    (is equal '("w" ()) (decode #x77 "W"))
    (is equal '("E" ()) (decode #x45 "A"))
    (is equal '("X" ()) (decode #x58 "T"))
    (is equal '("$" ()) (decode #x24 " ") "a blank expectation is not met by $ (space + protected)")
    (is equal '("x" ()) (decode #x78 "X"))
    (is equal '("@" ()) (decode #x40 "Z"))
    (is equal '("B" ()) (decode #x42 "A" '(:bold)))
    (is equal '("A" (:bold :underline)) (decode (+ #x41 #x80 #x10) "A" '(:bold :underline)))
    (is equal '("A" (:underline :bold :blink :invisible)) (decode #x119 "A" '(:underline :bold :blink :invisible)))
    (is equal '("#x0119" ()) (decode #x119 "A"))
    (is equal '("#x0119" ()) (decode #x119 "Z"))
    (is equal '("A" ()) (decode #x41 "A" '(:no-such-attribute)))))

(define-test cell-alternative-readings
  :parent readback
  (flet ((alternative (value text &optional attributes)
           (t::cell-alternative-reading value *xterm-calibration* text attributes)))
    (is equal '(:reverse) (alternative #x78 "X"))
    (is equal '(:protected) (alternative #x45 "A"))
    (is equal '(:protected) (alternative #x24 " "))
    (false (alternative #x41 "A"))
    (false (alternative #x61 "A" '(:reverse)))
    (false (alternative #x42 "A"))
    (true (search "also \"X\" with reverse" (t::checksum-alternative-text (list 1 1 #x78 "X" '(:reverse)))))))

(define-test checksum-readability
  :parent readback
  (true (t::checksum-readable-text-p "Hello, wörld"))
  (false (t::checksum-readable-text-p (format nil "a~Cb" (code-char #x250c))))
  (is eql (code-char #x250c) (t::checksum-unreadable-character (format nil "a~Cb" (code-char #x250c))))
  (false (t::checksum-unreadable-character "plain")))

(define-test checksum-grid
  :parent readback
  (let ((session (make-xterm-420-session)))
    (let* ((probe (t::session-probe session))
           (calibration (t::decrqcra-calibration probe)))
      (t::session-send session '(:csi "2" #\J) '(:csi "3;1" #\H) '(:text "Hello")
                       '(:csi "5;5" #\H) '(:csi "7" #\m) '(:text "X") '(:csi "0" #\m))
      (let ((before (written-count session)))
        (multiple-value-bind (grid attributes)
            (t::checksum-grid session '((:row 3 "Hello") (:cell 5 5 "X" :attrs (:reverse)) (:cursor 5 6))
                              calibration)
          (is string= "Hello" (t::grid-row-text grid 3))
          (is string= " " (t::grid-cell grid 3 6))
          (is string= "X" (t::grid-cell grid 5 5))
          (false (t::grid-cell grid 5 4))
          (false (t::grid-cell grid 1 1))
          (is equal '(5 6) (t::grid-cursor grid))
          (is equal '((:reverse)) (list (cdr (assoc '(5 5) attributes :test #'equal))))
          (is equal '() (cdr (assoc '(3 1) attributes :test #'equal))))
        (is equal '(0 0 7 0 0 0)
            (mapcar (lambda (written) (count-occurrences (session-ascii "*y") written))
                    (nthcdr before (t::scripted-transport-written (t::session-transport session))))
            "DECRQM ?6 and its sentinel, the seven cell queries in one write and theirs, the CPR and its sentinel"))
      (multiple-value-bind (grid attributes)
          (t::checksum-grid session '((:cell 3 1 "J") (:cell 5 5 "X")) calibration)
        (is string= "H" (t::grid-cell grid 3 1))
        (is string= "x" (t::grid-cell grid 5 5) "a reversed X without :attrs is not read as X")
        (is equal '(((3 1)) ((5 5))) attributes))
      (t::session-send session '(:csi "2" #\J) '(:csi "3;1" #\H) '(:text "EFG") '(:csi "4;1" #\H) '(:text "AB$"))
      (let ((grid (t::checksum-grid session '((:row 3 "ABC") (:row 4 "AB")) calibration)))
        (is string= "EFG" (t::grid-row-text grid 3))
        (is string= "AB$" (t::grid-row-text grid 4) "the cell one past the row must be blank")))))

(define-test checksum-grid-stays-on-the-screen
  :parent readback
  (let ((session (make-xterm-420-session :cols 10)))
    (t::session-probe session)
    (t::session-send session '(:csi "1;1" #\H) '(:text "0123456789"))
    (let ((grid (t::checksum-grid session '((:row 1 "0123456789"))
                                  (t::decrqcra-calibration (t::session-probe-result session)))))
      (is string= "0123456789" (t::grid-row-text grid 1))
      (is = 10 (length (svref (t::grid-rows grid) 0))))))

(define-test checksum-grid-without-pid-echo
  :parent readback
  (let ((session (make-xterm-420-session :pid-echo nil)))
    (let ((calibration (t::decrqcra-calibration (t::session-probe session))))
      (false (getf calibration :pid-echo))
      (t::session-send session '(:csi "2" #\J) '(:csi "2;1" #\H) '(:text "ab"))
      (let ((before (written-count session)))
        (is string= "ab" (t::grid-row-text (t::checksum-grid session '((:row 2 "ab")) calibration) 2))
        (is = 8 (- (written-count session) before) "DECRQM ?6, then one query and one sentinel per cell")))))

(define-test checksum-grid-unanswered
  :parent readback
  (let ((session (make-fake-session :da1 "?64c")))
    (is equal '(nil nil (:unanswered :request "DECRQCRA"))
        (multiple-value-list
         (t::checksum-grid session '((:cell 1 1 "A")) '(:negated t :erased 0 :pid-echo t))))
    (is equal "DECRQCRA not answered" (t::checksum-grid-problem-text '(:unanswered :request "DECRQCRA")))))

(define-test checksum-grid-batches
  :parent readback
  (let ((session (make-xterm-420-session :cols 132))
        (t::*checksum-batch-size* 50))
    (let ((calibration (t::decrqcra-calibration (t::session-probe session))))
      (t::session-send session '(:csi "1;1" #\H) (list :text (make-string 120 :initial-element #\z)))
      (let ((before (written-count session)))
        (is string= (make-string 120 :initial-element #\z)
            (t::grid-row-text (t::checksum-grid session
                                                (list (list :row 1 (make-string 120 :initial-element #\z)))
                                                calibration)
                              1))
        (is = 8 (- (written-count session) before) "DECRQM ?6, then 121 cells in three batches, each with its sentinel")))))

(define-test decrqcra-state
  :parent readback
  (is eq :unanswered (t::decrqcra-state '()))
  (is eq :unanswered (t::decrqcra-state '(:decrqcra :unanswered)))
  (is eq :refused (t::decrqcra-state '(:decrqcra :refused)))
  (is eq :calibrated (t::decrqcra-state '(:decrqcra (:calibrated :negated t))))
  (is eq :uncalibrated (t::decrqcra-state '(:decrqcra (:uncalibrated :observed 5))))
  (is equal '(:negated t) (t::decrqcra-calibration '(:decrqcra (:calibrated :negated t))))
  (false (t::decrqcra-calibration '(:decrqcra (:uncalibrated :observed 5)))))

(define-test checksum-grid-under-origin-mode
  :parent readback
  (let ((session (make-xterm-420-session)))
    (let ((calibration (t::decrqcra-calibration (t::session-probe session))))
      (t::session-send session '(:csi "2" #\J) '(:csi "2;1" #\H) '(:text "top")
                       '(:csi "5;10" #\r) '(:csi "?6" #\h) '(:csi "3;4" #\H) '(:text "A")
                       '(:csi "99;1" #\H) '(:text "B"))
      (let ((grid (t::checksum-grid session '((:cell 7 4 "A") (:cell 10 1 "B")) calibration)))
        (is string= "A" (t::grid-cell grid 7 4))
        (is string= "B" (t::grid-cell grid 10 1)))
      (multiple-value-bind (grid attributes problem)
          (t::checksum-grid session '((:row 2 "top")) calibration)
        (false grid "a row outside the region cannot be addressed while origin mode is set")
        (false attributes)
        (is eq :outside-origin-region (first problem))
        (is equal '(2 1) (getf (rest problem) :cell))
        (is equal "cell (2,1) is outside the origin-mode region (rows 5-10), so DECRQCRA cannot address it"
            (t::checksum-grid-problem-text problem)))
      (t::session-send session '(:csi "?6" #\l))
      (is string= "top" (t::grid-row-text (t::checksum-grid session '((:row 2 "top")) calibration) 2)))))

(define-test origin-region-parsing
  :parent readback
  (is equal '(5 10) (t::status-integers "5;10r" #\r))
  (false (t::status-integers "5;10m" #\r))
  (false (t::status-integers "" #\r))
  (false (t::status-integers "5;xr" #\r))
  (is equal '(2 4) (t::origin-relative-cell '(6 4) '(:top 5 :bottom 10 :left 1 :right 80)))
  (false (t::origin-relative-cell '(4 4) '(:top 5 :bottom 10 :left 1 :right 80)))
  (is equal '((1 1)) (t::addressed-cells '((1 1 "a" ())) nil))
  (false (t::addressed-cells '((1 1 "a" ())) :unknown)))

(define-test calibration-rejects-stale-shifts
  :parent readback
  (let* ((session (make-fake-session :decrqcra t :da1 "?64c" :stale-shifts t))
         (probe (t::session-probe session)))
    (is eq :uncalibrated (t::decrqcra-state probe))
    (is = #xffbe (getf (rest (getf probe :decrqcra)) :observed))
    (true (search "ICH" (getf (rest (getf probe :decrqcra)) :reason)))
    (false (search (t::encode-form '(:csi "16#" #\y)) (sent-octets session)))))

(define-test xterm-checksum-reselects-byte-recipe
  :parent readback
  (multiple-value-bind (session fake) (make-xterm-420-session :stale-shifts t)
    (let ((probe (t::session-probe session)))
      (is eq :calibrated (t::decrqcra-state probe))
      (is = 16 (fake-recipe fake))
      (dolist (reset '((:csi "!" #\p) (:esc #\c)))
        (t::session-send session reset)
        (is = 0 (fake-recipe fake))
        (t::session-send session '(:csi "2" #\J) '(:csi "3;1" #\H) '(:text "AB")
                         '(:csi "3;1" #\H) '(:csi "1" #\@))
        (is = #xffbf (t::query-checksum session '(3 2 3 2)))
        (is = 16 (fake-recipe fake)))
      (let ((t::*checksum-batch-size* 1))
        (t::session-clear-transcript session)
        (is equal '(#xffbf #xffbe) (t::query-cell-checksums session '((3 2) (3 3)) t))
        (is = 2 (count-occurrences (t::encode-form '(:csi "16#" #\y)) (sent-octets session)))))))

(define-test unexplained-calibration-does-not-abort
  :parent readback
  (let ((session (make-xterm-420-session :da1 "?65c" :checksum-offset 112)))
    (let ((probe (t::session-probe session)))
      (is eq :uncalibrated (t::decrqcra-state probe))
      (false (getf probe :error))
      (true (getf (rest (getf probe :decrqcra)) :reason)))))

(define-test checksum-ignores-stale-legacy-glyph-codes
  :parent readback
  (multiple-value-bind (session fake) (make-xterm-420-session :stale-shifts t)
    (let ((probe (t::session-probe session)))
      (t::session-send session '(:csi "4;1" #\H) '(:text "keep"))
      (loop for col from 1 for code in '(23 11 11 28)
            do (setf (gethash (list 4 col) (fake-shifted-cells fake)) (cons (code-char code) 0)))
      (t::session-send session '(:csi "0#" #\y))
      (is = (logand #xffff (- 23))
          (second (first (t::checksum-replies
                          (t::session-query session (list (t::decrqcra-form 1 1 '(4 1 4 1))))))))
      (is string= "keep"
          (t::grid-row-text (t::checksum-grid session '((:row 4 "keep")) (t::decrqcra-calibration probe)) 4)))))
