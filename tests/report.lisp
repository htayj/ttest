(in-package #:ttest/tests)

(define-test "report")

(define-test blocked-input-explanations
  :parent "report"
  (loop for (subject note part) in '(("foot" "No physical Foot key mapping for :MEDIA-REVERSE with NIL" "reverse playback")
                                     ("foot" "Controller action capability :ESCAPE-HOLD is unavailable" "count the repeats")
                                     ("terminal-simulator-vt100" "Controller action capability :RESIZE is unavailable" "resize")
                                     ("terminal-simulator-vt100" "Controller action capability :PASTE-PRIMARY is unavailable" "primary selection")
                                     ("common-term" "The owned window does not select core KeyRelease events" "key release")
                                     ("kitty" "Kitty binds this shortcut to resetting the active terminal" "resetting"))
        for text = (t::unconfirmed-input-text subject note)
        do (true (search part text)) (false (search "NIL" text)))
  (is equal "Input not confirmed." (t::unconfirmed-input-text nil nil)))

(define-test matrix-open-case-links
  :parent "report"
  (let* ((row '(:subject "xterm-102" :standard "ecma-48"
                :missing 1 :prerequisite 2 :unobserved 1 :error 0
                :open-cases ((:prerequisite "test#a" "assumes cursor motion")
                             (:missing "test#b" nil)
                             (:unobserved "test#c" "key <unknown>")
                             (:prerequisite "test#d" "assumes cursor motion"))))
         (items (t::matrix-open-items row)))
    (is = 3 (length items))
    (is equal (t::verbatim "0") (t::matrix-open-link row :error))
    (dolist (state '(:prerequisite :unobserved :missing))
      (let* ((link (first (t::matrix-open-link row state)))
             (target (t::matrix-open-id row state)))
        (is equal (list :coverage target) (second link))
        (is equal (princ-to-string (getf row state)) (third link))
        (is = 1 (count (list :anchor target) items :key #'first :test #'equal))))
    (let ((all (apply #'append items)))
      (is = 1 (count "assumes cursor motion" all :test #'equal))
      (is = 1 (count "key <unknown>" all :test #'equal))
      (dolist (id '("test#a" "test#b" "test#c" "test#d"))
        (is = 1 (count (list :code id) all :test #'equal))))
    (fail (t::matrix-open-items (list* :missing 2 row)))))

(defun report-catalog ()
  (let ((catalog (scorecard-fixture-text (fixture-catalog))))
    (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
          '(:system :xterm-102 :caveat "Fixture caveat."))
    catalog))

(defun report-run (catalog subject run-id &rest fake-initargs)
  (let ((run (apply #'runner-run catalog fake-initargs)))
    (setf (t::run-id run) run-id
          (t::run-subject run) subject)
    (dolist (result (t::run-results run) run)
      (setf (t::result-subject result) subject
            (t::result-run-id result) run-id))))

(defun report-run-path (root subject name)
  (merge-pathnames (format nil "results/~A/~A.lisp" subject name) root))

(defun report-save-run (root run name &key card)
  (let ((path (report-run-path root (t::run-subject run) name)))
    (t::write-run run path)
    (when card
      (t::write-text-file (t::sibling-pathname path ".card.md") "card"))
    path))

(defun report-find-result (run test-id)
  (find test-id (t::run-results run) :key #'t::result-test-id :test #'string=))

(defun report-fixture-root (root catalog)
  (let ((older (report-run catalog "xterm-102" "2026-11-15T100000Z-aaaa"))
        (newer (report-run catalog "xterm-102" "2026-11-15T120000Z-bbbb"))
        (tmux (report-run catalog "tmux-in-xterm" "2026-11-15T110000Z-cccc"
                          :tmux-like t :da1 "?1;2;4c")))
    (setf (t::result-evidence (report-find-result newer "ecma-48/cursor/cup#positions"))
          (list (list :kind :png :path "run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")))
    (setf (t::result-conformance (report-find-result older "ecma-48/cursor/cup#positions")) :legacy
          (t::result-outcome (report-find-result older "ecma-48/cursor/cup#positions")) :fail)
    (report-save-run root older "run-z" :card t)
    (report-save-run root newer "run-b" :card t)
    (report-save-run root tmux "run-c")
    (t::write-known (t::make-known :subject "xterm-102") (report-run-path root "xterm-102" "known"))
    root))

(defun report-page (pages path)
  (cdr (assoc path pages :test #'string=)))

(define-test narrower-followup
  :parent "report"
  (with-results-directory (root)
    (let* ((id "a/group/thing")
           (catalog (catalog-of (standard-form :a)
                                (behaviour-form id :tests
                                  '((test :slug :one :kind :cursor :steps ((:expect-cursor 1 1)))
                                    (test :slug :two :kind :cursor :steps ((:expect-cursor 2 2))))))))
      (flet ((candidate (name cases &optional (outcome :pass) (version "1"))
               (let ((run (t::make-run
                           :id name :subject "term" :version version :standard-id "a"
                           :results (loop for slug in cases
                                          collect (t::make-result :test-id (format nil "~A#~A" id slug)
                                                                  :behaviour-id id :outcome outcome
                                                                  :subject "term" :run-id name)))))
                 (t::result-candidate root run (report-save-run root run name) :catalog catalog)))
             (selected (&rest pairs)
               (let ((groups (t::make-id-table)))
                 (setf (gethash id groups) pairs)
                 (second (first (t::load-selected-runs (t::current-selections groups)))))))
        (let* ((full (candidate "1" '("one" "two")))
               (part (candidate "2" '("two")))
               (failure (candidate "3" '("one") :fail))
               (changed (candidate "4" '("two") :pass "2"))
               (fixed (candidate "5" '("one")))
               (demo (candidate "6" '("demo")))
               (sources (selected (list part) (list full)))
               (split (selected (list part) (list failure) (list demo))))
          (is equal '("2" "1") (mapcar #'t::result-run-id (t::behaviour-source-results id sources)))
          (is equal '("2") (mapcar #'t::result-run-id
                                   (t::behaviour-source-results id (selected (list part) (cons full t)))))
          (is equal '("4") (mapcar #'t::result-run-id
                                   (t::behaviour-source-results id (selected (list full) (list changed)))))
          (is eq :fail (t::combined-scored-outcome (t::behaviour-source-results id split)))
          (is eq :fail (getf (first (getf (t::current-score catalog (list (cons id split))) :behaviours)) :outcome))
          (is eq :pass (t::combined-scored-outcome
                         (t::behaviour-source-results id (selected (list part) (list failure) (list fixed))))))))))

(define-test overview-uncapped-cases
  :parent "report"
  (let* ((catalog (t::load-catalog))
         (index (t::make-matrix-index :catalog catalog :root (t::system-root)))
         (target (t::matrix-target-for index "xterm-102" "ecma-48"))
         (id "ecma-48/controls/bs-moves-back-one-position")
         (case (format nil "~A#interior" id))
         (demo (format nil "~A#demo" id))
         (result (t::make-result :behaviour-id id :test-id case :outcome :pass))
         (run (t::make-run :subject "xterm-102" :standard-id "ecma-48" :results (list result))))
    (flet ((coverage (&optional repeat)
             (gethash id (t::candidate-case-coverage run catalog target repeat))))
      (is equal (list case demo) (getf (coverage) :expected))
      (is equal (list (cons case 2)) (getf (coverage) :cases))
      (setf (t::run-max-level run) 2)
      (false (coverage))
      (true (gethash id (t::candidate-case-coverage run catalog)))
      (setf (t::run-max-level run) nil (t::run-probe run) '(:max-level 2))
      (false (coverage))
      (setf (t::run-probe run) nil (t::run-e2e run) '(:pins (:max-level 2)))
      (false (coverage))
      (setf (t::run-e2e run) nil)
      (false (coverage (t::make-run :max-level 2)))
      (false (coverage (t::make-run :e2e '(:pins (:max-level 2)))))
      (true (coverage)))))

(define-test limited-scorecard-history
  :parent "report"
  (let* ((groups (t::make-id-table))
         (id "a/group/thing")
         (actual (list :run (t::make-run :id "1")))
         (limited (list :run (t::make-run :id "2" :probe '(:max-level 2)))))
    (setf (gethash id groups) (list (list limited) (list actual)))
    (let ((row (first (t::current-selections groups))))
      (is eq actual (second row))
      (is equal (list limited) (third row)))
    (setf (gethash id groups) (list (list limited)))
    (is eq limited (second (first (t::current-selections groups))))
    (setf (gethash id groups) (list (cons limited t)))
    (false (t::current-selections groups))))

(defun report-event (direction &rest forms)
  (list :direction direction :octets (t::encode-forms forms) :ms 1 :cleanup nil))

(defun unanswered-test (id expected note io)
  (t::make-result :behaviour-id id :test-id (concatenate 'string id "#test")
                  :outcome :unobservable :note note :expected expected :tier 1 :io io
                  :conformance '(:outcome :unobservable :tier 1)))

(define-test recorded-navigation-input
  :parent "report"
  (let* ((id "kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down")
         (setup '(:send (:csi "?1" #\l) (:csi "=0" #\u)))
         (send '(:send (:csi "=0" #\u)))
         (tap '(:kitty-tap :down 0 nil))
         (step (list :input '(:press :down) (list :expect-input tap)))
         (case (runner-case id (list send step send step) :setup (list setup)))
         (keys (old-navigation-receipt "foot"))
         (instance (list :case id :id "a/1" :probe '(:da1 "?65;1c") :e2e (list :terminfo keys)))
         (run (t::make-run :subject "foot" :e2e (list :instances (list instance)) :environment '(:terminal :foot)))
         (ack (list :status :ok :run "a/1" :observed '(:focus t)))
         (action (list :action (t::input-step-action (second step)) :ack ack))
         (check (list :row-check tap :actual #(27 91 66) :outcome :fail :max-bytes 65536 :timeout-ms 1000 :quiet-ms 100))
         (io (list (apply #'report-event :tx (rest setup)) (apply #'report-event :tx (rest send))
                   (report-event :tx t::*da1-request*) (report-event :rx '(:csi "?65;1" #\c))
                   (report-event :rx '(:bytes 27)) (list :direction :control :data action :cleanup nil)
                   (report-event :rx '(:bytes 91 66)) (list :direction :control :data check :cleanup nil)))
         (result (t::make-result :test-id id :subject "foot" :io io :outcome :fail
                                 :conformance '(:outcome :fail :tier 1) :expected '(:input (:bytes 10))
                                 :observed (list :input :actual #(27 91 66) :outcome :fail :expected '(:bytes 10)
                                                 :actions (list action)))))
    (flet ((read-key () (t::recorded-navigation-verdict run result case)))
      (let ((view (t::apply-report-verdict result (read-key))))
        (is eq :unobservable (t::result-outcome view))
        (is equal '(:input (:bytes 27 91 66)) (t::result-expected view))
        (is eq :executed (t::matrix-result-state view))
        (is eq :navigation-reference (first (t::effective-unobservable-reason view)))
        (is eq :incomplete-keys (t::matrix-result-limit view))
        (is eq :no-terminfo
            (t::matrix-result-limit
             (t::apply-report-verdict result (t::navigation-verdict '(:bytes 10) nil #(27 91 66) nil))))
        (true (search "remaining keys" (t::unobservable-reason-text view)))
        (is eq :fail (t::result-outcome result))
        (is equal '(:input (:bytes 10)) (t::result-expected result)))
      (dolist (event io)
        (setf (t::result-io result) (remove event io :test #'eq))
        (false (read-key)))
      ;; The same bytes after a new query or a cleanup boundary no
      ;; longer belong to the recorded press.
      (dolist (boundary (list (report-event :tx t::*da1-request*) '(:direction :tx :cleanup t :octets #())))
        (setf (t::result-io result) (append (subseq io 0 5) (list boundary) (nthcdr 5 io)))
        (false (read-key)))
      (setf (t::result-io result) (append (subseq io 0 6) (reverse (nthcdr 6 io))))
      (false (read-key))
      (setf (t::result-io result) io)
      (loop for (place key bad) in
              (list (list instance :probe nil) (list instance :case "elsewhere")
                    (list keys :sha256 "unknown") (list keys :adapter :tmux)
                    (list ack :run "sibling") (list ack :status :unavailable) (list ack :observed '(:focus nil))
                    (list check :actual #(10)) (list check :outcome :pass) (list check :quiet-ms 1)
                    (list check :row-check '(:kitty-tap :up 0 nil)) (list check :max-bytes 10))
            for old = (getf place key)
            do (setf (getf place key) bad)
               (false (read-key))
               (setf (getf place key) old))
      (true (read-key))))
  (let ((old '(:bytes 10)) (new '(:bytes 27 91 66)))
    (is eq :fail (first (t::navigation-verdict nil new #(50) nil)))
    (is eq :unobservable (first (t::navigation-verdict old nil #(50) nil)))
    (is eq :unobservable (first (t::navigation-verdict nil new #(27 91 66) nil)))
    (is eq :pass (first (t::navigation-verdict old new #(27 91 66) t)))))

(define-test report-delivery-details
  :parent "report"
  (let* ((run (t::make-run :id "a" :probe '(:da1 "?65;1c" :level 5)
                           :e2e '(:admitted t :cleanup :verified :replays 1)))
         (fence (report-event :tx t::*da1-request*))
         (da (report-event :rx '(:csi "?65;1" #\c))))
    (loop for (expected note question label) in
          '(((:mode (:ansi 4) :set) "DECRQM not answered" (:csi "4$" #\p) "DECRQM")
            ((:status "m" :params (1)) "DECRQSS not answered" (:dcs "$qm") "DECRQSS")
            ((:tab-stops (5 12)) "DECRQPSR not answered" (:csi "2$" #\w) "DECTABSR")
            ((:cursor-report :row 5 :col 10) "DECRQPSR not answered" (:csi "1$" #\w) "DECCIR"))
          for query = (report-event :tx question)
          for result = (unanswered-test "target/reports/question" expected note (list query fence da))
          do (setf (t::run-results run) (list result))
             (let* ((reasons (t::reviewed-report-reasons run nil))
                    (candidate (list :reviewed-report-reasons reasons))
                    (view (t::reviewed-scorecard-result result candidate))
                    (card (first (t::run-results (t::scorecard-run-view run candidate)))))
               (true reasons)
               (is eq :fenced-silence (first (t::result-unobservable-reason view)))
               (is equal (t::result-unobservable-reason view) (t::result-unobservable-reason card))
               (is eq result (first (t::run-results run)))
               (true (search label (t::unobservable-reason-text view)))
               (is eq :unobservable (t::result-outcome view))
               (is equal (t::result-io result) (t::result-io view))
               (false (t::result-unobservable-reason result)))
             (dolist (events (list (list fence da) (list query fence) (list query da)
                                   (list query fence (report-event :rx '(:csi "2;2" #\R)) da)
                                   (list query fence da query fence da)))
               (setf (t::result-io result) events)
               (false (t::reviewed-report-reasons run nil))))
    (let ((test (unanswered-test "target/checksum/region" '(:checksum (1 1 4 8) :pid 11)
                                 "DECRQCRA not answered" (list fence da))))
      (setf (t::run-results run) (list test))
      (is eq :skipped-report (first (t::recorded-report-reason run test)))
      (true (search "did not send" (second (t::recorded-report-reason run test))))
      (setf (t::result-io test) (list (report-event :tx '(:csi "11;1;1;1;4;8*" #\y)) fence da))
      (is eq :fenced-silence (first (t::recorded-report-reason run test)))
      (false (t::report-verdict test (t::run-probe run)))
      (setf (t::result-io test) (list (report-event :tx '(:csi "12;1;1;1;4;8*" #\y)) fence da))
      (false (t::recorded-report-reason run test))
      (setf (t::result-io test) nil)
      (false (t::recorded-report-reason run test))
      (setf (t::result-io test) (list fence da) (t::run-e2e run) nil)
      (false (t::reviewed-report-reasons run nil)))
    (let* ((resync (copy-list da))
           (query (report-event :tx '(:csi "?2048$" #\p)))
           (test (unanswered-test "in-band-resize-2048/reports/resize-completion-notifies"
                                  '(:mode (:dec 2048) :set) "DECRQM not answered"
                                  (list resync query fence da))))
      (setf (getf resync :cleanup) t)
      (is eq :fenced-silence (first (t::recorded-report-reason run test)))
      (setf (t::result-io test) (list resync query fence (report-event :rx '(:bytes 27 91))
                                      (report-event :rx '(:text "?65;1c"))))
      (is eq :fenced-silence (first (t::recorded-report-reason run test)))
      (setf (t::result-io test) (list resync query fence da (report-event :rx '(:text "x"))))
      (false (t::recorded-report-reason run test))
      (setf (t::result-io test) (list resync query fence))
      (false (t::recorded-report-reason run test))
      (setf (t::result-io test) (list resync query fence resync))
      (false (t::recorded-report-reason run test))
      (setf (t::result-io test) (list resync query fence (report-event :rx '(:csi "?6" #\c))))
      (false (t::recorded-report-reason run test)))))

(define-test recorded-rectangle-needs-its-own-print
  :parent "report"
  (let* ((nonce "0123456789abcdef")
         (expected '(:grid (:cell 8 33 " " :attrs ()) (:cell 8 34 "T" :attrs (:reverse))
                            (:cell 8 51 "D" :attrs (:reverse)) (:cell 8 52 "," :attrs ())))
         (probe (list :da1 "?6c" :geometry '(24 80) :print
                      (list :calibrated :format :attributed :attributes '(:reverse) :rows 24
                            :dumps (list (make-string 64 :initial-element #\a)
                                         (make-string 64 :initial-element #\b)))))
         (run (t::make-run :probe probe :version "412" :environment '(:terminal :xterm)))
         (result (unanswered-test "dec-vt420/rectangles/deccara-changes-attributes" expected
                                  "screen print cannot show the attributes of the blank cell at row 8, column 33" nil)))
    (setf (t::result-test-id result) "dec-vt420/rectangles/deccara-changes-attributes#demo")
    (multiple-value-bind (forms begin end) (t::xterm-print-frame nonce)
      (labels ((receipt (style)
                 (let* ((row (format nil "^#5^[0m~33A~AT~16A~AD,^[0m" "" style "" style))
                        (dump (print-dump 24 (append (make-list 7) (list row)))))
                   (list (report-event :tx '(:csi "20;1" #\H) '(:csi "8;34;8;51;7$" #\r))
                         (apply #'report-event :tx forms)
                         (report-event :tx t::*da1-request*) (report-event :rx '(:csi "?6" #\c))
                         (list :direction :control :ms 2 :cleanup nil
                               :data (list :screen-print nonce :offset 0 :bytes (t::join-octets (list begin dump end)))))))
               (verdict (io)
                 (setf (t::result-io result) io)
                 (t::reviewed-rectangle-verdict run result)))
        (let* ((events (receipt ""))
               (view (t::apply-report-verdict result (verdict events))))
          (is eq :fail (t::result-outcome view))
          (is = 2 (t::result-tier view))
          (is equal '(:grid (:cell 8 34 "T" :attrs ()) (:cell 8 51 "D" :attrs ()) (:cell 8 52 "," :attrs ()))
              (t::result-observed view))
          (is equal (cons :grid (cddr expected)) (t::result-expected view))
          (is eq :unobservable (t::result-outcome result))
          (is equal expected (t::result-expected result))
          (false (verdict (receipt "^[0;7m")))
          (loop for event in events do (false (verdict (remove event events))))
          (false (verdict (append events (last events))))
          (let ((copy (receipt "")))
            (setf (getf (fourth copy) :cleanup) t)
            (false (verdict copy)))
          (let ((copy (receipt "")))
            (setf (second (getf (fifth copy) :data)) "0000000000000000")
            (false (verdict copy)))
          (let ((copy (receipt "")))
            (setf (aref (getf (cddr (getf (fifth copy) :data)) :bytes) 0) 42)
            (false (verdict copy)))
          (setf (getf (t::run-probe run) :print) nil)
          (false (verdict events)))))))

(define-test negative-row-is-a-malformed-report
  :parent "report"
  (let* ((probe '(:da1 "?65;1c" :level 5))
         (question (report-event :tx t::*cpr-request*))
         (fence (report-event :tx t::*da1-request*))
         (reply (report-event :rx '(:bytes 27 91 45 51 59 49 82)))
         (da (report-event :rx '(:csi "?65;1" #\c)))
         (id "dec-vt100/reports/cpr-honours-origin-mode")
         (result (unanswered-test id '(:cursor 1 1) "no CPR reply" (list question fence reply da)))
         (verdict (t::report-verdict result probe))
         (view (t::apply-report-verdict result verdict)))
    (is eq :fail (t::result-outcome view))
    (is equal '(:reply "CSI -3;1R") (t::result-observed view))
    (is eq :unobservable (t::result-outcome result))
    (false (t::result-observed result))
    (is equal (t::result-io result) (t::result-io view))
    (let ((control '(:direction :control :ms 413 :cleanup nil
                     :data (:cursor-grid :calibration :challenge "0202e464794c489c" :status :calibrated :reason nil))))
      (flet ((read-wire (&rest io)
               (t::report-verdict (unanswered-test id '(:cursor 1 1) "no CPR reply" io) probe)))
        (is equal verdict (read-wire fence da control question fence reply da))
        (false (read-wire fence control question fence reply da))
        (false (read-wire fence da control question fence da))
        (false (read-wire fence da (list* :octets #() control) question fence reply da))
        (false (read-wire fence da (list* :data '(:other) control) question fence reply da))
        (false (read-wire fence da control control question fence reply da))
        (false (read-wire question fence reply da control fence da))))
    (dolist (io (list (list question fence) (list question fence da)
                      (list question fence da reply) (list question fence reply)
                      (list question fence reply reply da) (list question question fence reply da)
                      (list question fence reply (report-event :rx '(:csi "?62" #\c)))
                      (list question fence reply (list* :cleanup t da))
                      (list question fence (report-event :rx '(:csi "3;1" #\R)) da)))
      (false (t::report-verdict (unanswered-test id '(:cursor 1 1) "no CPR reply" io) probe)))
    (setf (t::result-behaviour-id result) "dec-vt100/cursor/cup-honours-origin-mode")
    (false (t::report-verdict result probe))
    (setf (t::result-behaviour-id result) id)
    (let* ((primary (t::make-run :id "pair" :probe probe :results (list result)
                                 :e2e '(:replays 2 :admitted t :cleanup :verified)))
           (again (copy-tree (t::result-io result)))
           (other (unanswered-test id '(:cursor 1 1) "no CPR reply" again))
           (repeat (t::make-run :probe probe :results (list other)
                                :e2e '(:paired-run "pair" :cleanup :verified))))
      (false (t::reviewed-report-verdicts primary nil))
      (let* ((agreed (t::reviewed-report-verdicts primary repeat))
             (candidate (list :reviewed-reports agreed)))
        (is equal (list (cons (t::result-test-id result) verdict)) agreed)
        (is eq :fail (t::result-outcome (t::reviewed-scorecard-result result candidate))))
      (setf (third again) (report-event :rx '(:bytes 27 91 45 49 59 49 82)))
      (false (t::reviewed-report-verdicts primary repeat))
      (setf (t::result-io other) (list question fence da))
      (false (t::reviewed-report-verdicts primary repeat)))))

(define-test delivery-check-is-not-general-proof-of-absence
  :parent "report"
  (let* ((id "dec-vt320/reports/decrqss-unknown-request-has-no-data")
         (question (report-event :tx '(:dcs "$qz")))
         (fence (report-event :tx t::*da1-request*))
         (da (report-event :rx '(:csi "?63;1" #\c)))
         (probe '(:da1 "?63;1c" :level 3 :decrqss :answered))
         (test (unanswered-test id '(:status "z" :empty) "DECRQSS not answered" (list question fence da))))
    (is eq :fail (first (t::report-verdict test probe)))
    (false (t::report-verdict test (list* :level 2 probe)))
    (false (t::report-verdict test (list* :max-level 2 probe)))
    (false (t::report-verdict test (list* :decrqss :unanswered probe)))
    (setf (t::result-expected test) '(:status "m" :empty))
    (false (t::report-verdict test probe))
    (setf (t::result-expected test) '(:status "z" :empty))
    (setf (t::result-io test) (list question fence da (list* :cleanup t (report-event :rx '(:dcs "0$r")))))
    (false (t::report-verdict test probe))
    (setf (t::result-io test) (list question fence (report-event :rx '(:dcs "0$r")) da))
    (false (t::report-verdict test probe))
    (let* ((mode (report-event :tx (t::mode-request-form '(:dec 2026))))
           (answer (report-event :rx '(:csi "?2026;2$" #\y)))
           (id "synchronized-output-2026/modes/sync-mode-is-stored")
           (probe (list* :decrqm :unanswered probe))
           (io (list mode fence (report-event :rx '(:bytes 27 91 63))
                     (report-event :rx '(:bytes 54 51 59 49 99))))
           (test (unanswered-test id '(:mode (:dec 2026) :set) "DECRQM not answered" io)))
      (is eq :unsupported (first (t::report-verdict test probe)))
      (false (t::report-verdict test (list* :decrqm :answered probe)))
      (setf (t::result-behaviour-id test) "another/mode/check")
      (false (t::report-verdict test probe))
      (setf (t::result-behaviour-id test) id)
      (dolist (events (list (list mode fence) (list mode da) (list fence da)
                            (list mode fence answer da) (list mode fence da answer)
                            (append io (list (list* :cleanup t answer)))
                            (append io (list mode fence da))))
        (setf (t::result-io test) events)
        (false (t::report-verdict test probe))))))

(define-test vt320-report-absence-needs-an-independent-reset
  :parent "report"
  (let* ((probe '(:da1 "?62;22c" :da1-pp 62 :level 2 :geometry (24 80)
                  :decrqm :unanswered :decrqss :unanswered :decrqpsr :unanswered))
         (fence (report-event :tx t::*da1-request*))
         (da (report-event :rx '(:csi "?62;22" #\c)))
         (question (report-event :tx '(:csi "1$" #\w)))
         (query (list question fence da))
         (reset (mapcar (lambda (event) (list* :cleanup t event))
                        (list (report-event :tx t::*cpr-request*) fence
                              (report-event :rx '(:csi "24;80" #\R)) da)))
         (id "dec-vt320/reports/deccir-reports-cursor-position")
         (test (unanswered-test id '(:cursor-report :row 5 :col 10 :page 1)
                                "DECRQPSR not answered" (append query reset))))
    (let ((verdict (t::report-verdict test probe)))
      (is eq :unsupported (first verdict))
      (true (search "DECCIR" (third verdict)))
      (is equal '(:no-reply :da1) (second verdict))
      (is eq :unobservable (t::result-outcome test)))
    (dolist (change '((:max-level 2) (:level 1) (:level 3) (:da1-pp 1) (:geometry (23 80))
                      (:geometry nil) (:decrqpsr :answered) (:decrqm :answered) (:decrqss :answered)))
      (false (t::report-verdict test (append change probe))))
    (dolist (events (list query (append (rest query) reset) (append query query reset)
                          (list* (report-event :tx '(:csi "1$" #\w) '(:bytes 13)) (append query reset))
                          (append query (rest reset)) (append query (butlast reset))
                          (append query reset reset)
                          (append query reset (list (list* :cleanup t (report-event :rx '(:dcs "1$u")))))
                          (append query (list (list* :cleanup t (report-event :rx '(:bytes 65)))) reset)))
      (setf (t::result-io test) events)
      (false (t::report-verdict test probe)))
    (setf (t::result-io test) (append query reset))
    (let* ((run (t::make-run :subject "ghostty-vt" :backend :ghostty-vt :probe probe :results (list test))))
      (true (t::reviewed-report-verdicts run nil))
      (setf (t::run-max-level run) 2)
      (false (t::reviewed-report-verdicts run nil)))
    (flet ((verdict (name expected note form &optional (observed probe) (extra nil))
             (t::report-verdict
              (unanswered-test name expected note (append (list (report-event :tx form) fence da) reset extra))
              observed)))
      (let ((args '(:tab-stops (5 12 30))) (form '(:csi "2$" #\w)) (note "DECRQPSR not answered"))
        (is eq :unsupported (first (verdict "dec-vt320/reports/dectabsr-lists-tab-stops" args note form)))
        (false (verdict "dec-vt320/reports/decrsps-restores-tab-stops" args note form))
        (false (verdict id args note form)))
      (let ((args '(:status "m" :params (:sgr-set))) (form '(:dcs "$qm")) (note "DECRQSS not answered"))
        (is eq :unsupported (first (verdict "dec-vt320/reports/decrqss-reports-graphic-rendition" args note form)))
        (false (verdict "ecma-48/sgr/sgr-zero" args note form))
        (false (verdict "dec-vt320/reports/decrqss-reports-character-protection" args note form)))
      (let* ((mode '(:mode (:ansi 4) :set)) (form '(:csi "4$" #\p)) (note "DECRQM not answered")
             (id "dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset")
             (private (list* :decrqm :answered probe))
             (check (mapcar (lambda (event) (list* :cleanup t event))
                            (list (report-event :tx '(:csi "?6$" #\p)) fence
                                  (report-event :rx '(:csi "?6;2$" #\y)) da))))
        (is eq :unsupported (first (verdict id mode note form private check)))
        (false (verdict "dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset" '(:mode (:dec 6) :set)
                        note '(:csi "?6$" #\p) private check))
        (false (verdict id mode note '(:csi "20$" #\p)))
        (false (verdict "ecma-48/modes/irm" mode note form))))))

(define-test direct-checksums-respect-policy-and-level
  :parent "report"
  (let* ((probe '(:da1 "?62c" :level 2 :da1-pp 62 :geometry (24 80) :decrqcra :unanswered))
         (id "dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape")
         (test (runner-case id '((:expect-checksum (3 1 3 12) :reply-shape t))))
         (question (t::encode-form (t::decrqcra-form 11 1 '(3 1 3 12)))))
    (flet ((measure (properties &optional (session (make-fake-session :da1 "?62c" :chunk-size 2)))
             (with-test-function (t::session-finish-case (lambda (instance) (eq instance session)))
               (t::run-case session test (append properties probe)))))
      (let ((result (measure nil)))
        (is eq :unsupported (t::result-outcome result))
        (true (search question (t::result-transcript result)))
        (true (search "VT420 screen checksum" (t::result-note result)))
        (is equal '(:no-reply :da1) (t::result-observed result)))
      (dolist (limit '((:max-level 3) (:max-level 4) (:decrqcra :refused)
                       (:policy (:allowed nil :disallowed-window-ops ("GetChecksum")))))
        (let ((result (measure limit)))
          (is eq (if (getf limit :max-level) :unobservable :refused-by-policy) (t::result-outcome result))
          (false (search question (t::result-transcript result)))))
      (let* ((t::*selected-wezterm-reports* t) (result (measure nil)))
        (is eq :refused-by-policy (t::result-outcome result))
        (false (search question (t::result-transcript result))))
      (let* ((session (make-reporting-session :checksum (lambda (params) (values (first params) 42))))
             (result (t::run-case session test probe)))
        (is eq :pass (t::result-outcome result))
        (false (member :checksum (t::session-routes session probe))))
      (let ((result (measure '(:level 4 :da1-pp 64 :da1 "?64c") (make-fake-session :da1 "?64c"))))
        (is eq :unobservable (t::result-outcome result))
        (true (search question (t::result-transcript result))))
      ;; Only a screenshot delivery check was present in some older runs.
      (let ((result (unanswered-test "dec-vt420/checksum/decrqcra-echoes-request-id"
                                     '(:checksum (3 1 3 12) :pid 11) "DECRQCRA not answered"
                                     (list (report-event :tx t::*da1-request*)
                                           (report-event :rx '(:csi "?62" #\c))))))
        (false (t::report-verdict result probe))
        (true (t::skipped-report-name result))))))

(define-test wezterm-report-evidence-requires-the-reviewed-build
  :parent "report"
  (let* ((environment (list :terminal :wezterm :package-store t::*wezterm-store*
                            :version "wezterm-0-unstable-2026-11-08"))
         (probe '(:da1 "?65;4;6;18;22;52c" :da1-pp 65 :level 5 :geometry (24 80)
                  :xtversion "WezTerm 0-unstable-2026-11-08" :decrqpsr :unanswered))
         (session (make-fake-session :da1 (getf probe :da1)))
         (test (runner-case "dec-vt320/reports/dectabsr-lists-tab-stops#three"
                            '((:expect-tab-stops (5 12 30))))))
    (dolist (subject '("wezterm" "wezterm-kitty-keyboard"))
      (true (t::wezterm-report-build-p subject nil probe environment))
      (false (t::wezterm-report-build-p subject 5 probe environment))
      (false (t::wezterm-report-build-p subject nil (list* :xtversion "WezTerm" probe) environment))
      (false (t::wezterm-report-build-p subject nil probe (list* :package-store "/other" environment))))
    (false (t::wezterm-report-build-p "xterm" nil probe environment))
    (with-test-function (t::session-finish-case (lambda (instance) (eq instance session)))
      (let* ((result (t::run-case session test probe))
             (run (t::make-run :subject "wezterm" :id "one" :probe probe :environment environment
                               :e2e '(:admitted t :cleanup :verified :replays 1) :results (list result))))
        (is eq :unobservable (t::result-outcome result))
        (false (t::reviewed-report-verdicts run nil))
        (setf (t::result-subject result) "wezterm" (t::result-run-id result) "one")
        (let* ((t::*selected-wezterm-reports* t) (direct (t::run-case session test probe)))
          (is eq :unsupported (t::result-outcome direct))
          (true (search "DECRQPSR" (t::result-note direct)))
          (is equal (t::result-note direct) (third (cdar (t::reviewed-report-verdicts run nil)))))
        (setf (t::run-environment run) (list* :package-store "/other" environment))
        (false (t::reviewed-report-verdicts run nil))))))

(define-test vt320-report-absence-in-the-live-session
  :parent "report"
  (let* ((probe '(:da1 "?62c" :level 2 :da1-pp 62 :geometry (24 80) :decrqpsr :unanswered))
         (test (runner-case "dec-vt320/reports/deccir-reports-cursor-position#middle"
                            '((:expect-cursor-report :row 5 :col 10 :page 1))))
         (session (make-fake-session :da1 "?62c" :chunk-size 1)))
    ;; An ordinary scripted transport has no controller to verify
    ;; cleanup. Only request a reset for the second measurement.
    (is eq :unobservable (t::result-outcome (t::run-case session test probe)))
    (with-test-function (t::session-finish-case (lambda (instance) (eq instance session)))
      (let ((result (t::run-case session test probe)))
        (is eq :unsupported (t::result-outcome result))
        (is equal '(:no-reply :da1) (t::result-observed result))
        (true (search "DECCIR" (t::result-note result)))))))

(define-test report-verdicts-use-the-live-session
  :parent "report"
  (let* ((probe '(:da1 "?6c" :level 1 :geometry (24 80) :decrqm :unanswered))
         (test (runner-case "synchronized-output-2026/modes/sync-mode-is-stored#stored"
                            '((:send (:csi "?2026" #\h)) (:expect-mode (:dec 2026) :set))))
         (observed (t::run-case (make-fake-session) test probe)))
    (is eq :unsupported (t::result-outcome observed))
    ;; An explicit mode report is measured by the ordinary assertion.
    (is equal '(:mode (:dec 2026) :not-recognised 0)
        (t::result-observed (t::run-case (make-reporting-session) test probe)))
    (is equal '(:no-reply :da1) (t::result-observed observed))
    (true (search "synchronized output" (t::result-note observed)))
    (is eq :unobservable (t::result-outcome
                          (t::run-case (make-fake-session) test (list* :da1 "?1c" probe)))))
  (let ((test (runner-case "dec-vt100/reports/cpr-honours-origin-mode#home-of-region"
                           '((:send (:csi "5;10" #\r) (:csi "?6" #\h)) (:expect-cursor 1 1))))
        (probe '(:da1 "?65c" :level 5 :geometry (24 80))))
    (let ((normal #'fake-cpr-reply))
      (with-test-function (fake-cpr-reply
                           (lambda (fake)
                             (if (fake-origin-mode fake)
                                 (t::encode-form '(:bytes 27 91 45 51 59 49 82))
                                 (funcall normal fake))))
        (let ((observed (t::run-case (make-fake-session :da1 "?65c" :chunk-size 1) test probe)))
          (is eq :fail (t::result-outcome observed))
          (is equal '(:reply "CSI -3;1R") (t::result-observed observed))))))
  (let* ((probe '(:da1 "?63c" :level 3 :geometry (24 80) :decrqss :answered))
         (test (runner-case "dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final"
                            '((:expect-invalid-status "z"))))
         (observed (t::run-case (make-fake-session :da1 "?63c" :chunk-size 2) test probe)))
    (is eq :fail (t::result-outcome observed))
    (is equal '(:no-reply :da1) (t::result-observed observed))))

(defun esc-y-event (direction octets &optional cleanup)
  (list :direction direction :ms 1 :octets octets :cleanup cleanup))

(define-test esc-y-delivery
  :parent "report"
  (let* ((address '(27 89 36 51))
         (select (esc-y-event :tx #(27 91 63 50 108)))
         (write (esc-y-event :tx #(27 89 36 51 27 60)))
         (fence (esc-y-event :tx #(27 91 54 110 27 91 99)))
         (reply (esc-y-event :rx #(27 91 49 59 51 82 27 91 63 54 50 59 50 50 99))))
    (flet ((delivered (&rest events) (t::esc-y-delivery-p events address "1;3")))
      (true (delivered select write fence reply))
      (false (delivered select write fence))
      (false (delivered select write fence (esc-y-event :rx (getf reply :octets) t)))
      (false (delivered '(:direction :tx :octets #(27 91 63 50 108)) write fence reply))
      (false (delivered fence reply select write))
      (false (delivered select (esc-y-event :tx #(27 60)) write fence reply))
      (false (delivered select write fence (esc-y-event :rx #(27 91 63 54 50 59 50 50 99))))
      (false (delivered select write (esc-y-event :rx #(27 91 63 54 50 59 50 50 99)) fence reply))
      (false (t::esc-y-delivery-p (list select write fence reply) '(27 89 32 32) "1;3")))))

(defun esc-y-role (id standard &key paired drop)
  (t::make-run
   :id id :subject "ghostty-vt" :backend :ghostty-vt :standard-id standard
   :version "0.1.0-unstable-2026-08-06" :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9"
   :probe '(:da1 "?62;22c" :da1-pp 62 :level 2) :e2e (and paired (list :paired-run paired))
   :results (loop for (slug address position) in t::*esc-y-address-cases*
                  collect (t::make-result
                           :test-id (format nil "~A#~A" t::*esc-y-address-behaviour* slug)
                           :behaviour-id t::*esc-y-address-behaviour* :subject "ghostty-vt" :run-id id
                           :outcome :fail :tier 1 :conformance '(:outcome :fail :tier 1)
                           :observed '(:cursor 1 3) :expected '(:cursor 5 20)
                           :io (append (list (esc-y-event :tx #(27 91 63 50 108)) (esc-y-event :tx (coerce address 'vector))
                                             (esc-y-event :tx #(27 60 27 91 54 110 27 91 99)))
                                       (unless (equal slug drop)
                                         (list (esc-y-event :rx (concatenate 'vector #(27 91) (map 'vector #'char-code position)
                                                                             #(82 27 91 63 54 50 59 50 50 99))))))))))

(define-test esc-y-reviewed-cases
  :parent "report"
  (with-results-directory (root)
    (let* ((path (merge-pathnames "results/ghostty-vt/pairs/primary/run.lisp" root))
           (other (merge-pathnames "results/ghostty-vt/pairs/other/run.lisp" root))
           (ids (loop for (slug) in t::*esc-y-address-cases* collect (format nil "~A#~A" t::*esc-y-address-behaviour* slug))))
      (t::write-text-file (t::e2e-completion-path path) "(e2e-complete :run \"primary\")")
      (t::write-text-file (t::e2e-completion-path other) "(e2e-complete :run \"other\")")
      (let ((t::*esc-y-pair-completions*
              (list (list "primary" "dec-vt52" (t::media-sha256 (t::e2e-completion-path path)))
                    (list "other" "dec-vt100" (t::media-sha256 (t::e2e-completion-path other))))))
        (flet ((cases (&key (run (esc-y-role "primary" "dec-vt52")) (repeat (esc-y-role "repeat" "dec-vt52" :paired "primary"))
                            (path path) change)
                 (when change (funcall change run repeat))
                 (t::reviewed-esc-y-cases run repeat path)))
          (is equal ids (cases))
          (false (cases :repeat nil))
          (false (cases :repeat (esc-y-role "primary" "dec-vt52")))
          (false (cases :repeat (esc-y-role "repeat" "dec-vt52" :paired "other")))
          (false (cases :path other))
          (false (cases :run (esc-y-role "primary" "dec-vt100") :repeat (esc-y-role "repeat" "dec-vt100" :paired "primary")))
          (false (cases :run (esc-y-role "other" "dec-vt52") :repeat (esc-y-role "repeat" "dec-vt52" :paired "other") :path other))
          (false (cases :run (esc-y-role "unreviewed" "dec-vt52") :repeat (esc-y-role "repeat" "dec-vt52" :paired "unreviewed")))
          (dolist (role (list #'first #'second))
            (flet ((refused (change) (cases :change (lambda (&rest roles) (funcall change (funcall role roles))))))
              (false (refused (lambda (r) (setf (t::run-version r) "0.1.0-unstable-2026-09-01"))))
              (false (refused (lambda (r) (setf (t::run-nixpkgs r) "0000000000000000000000000000000000000000"))))
              (false (refused (lambda (r) (setf (t::run-subject r) "ghostty"))))
              (false (refused (lambda (r) (setf (t::run-backend r) :tty))))
              (false (refused (lambda (r) (setf (t::run-standard-id r) "dec-vt100"))))
              (false (refused (lambda (r) (setf (t::run-max-level r) 2))))
              (false (refused (lambda (r) (setf (t::run-probe r) '(:level 2 :max-level 2)))))
              (false (refused (lambda (r) (setf (t::run-probe r) '(:da1 "?1;2c" :da1-pp 1 :level 1)))))
              (is equal (rest ids)
                  (refused (lambda (r) (let ((result (first (t::run-results r))))
                                         (setf (t::result-io result) (butlast (t::result-io result)))))))
              (is equal (rest ids)
                  (refused (lambda (r) (let ((result (first (t::run-results r))))
                                         (setf (getf (first (last (t::result-io result))) :cleanup) t)))))
              (is equal (rest ids)
                  (refused (lambda (r) (setf (t::result-conformance (first (t::run-results r))) '(:outcome :pass :tier 1)))))
              (is equal (rest ids)
                  (refused (lambda (r) (setf (t::result-behaviour-id (first (t::run-results r)))
                                             "dec-vt52/cursor/esc-y-ignores-out-of-range-values"))))
              (is equal (butlast ids) (refused (lambda (r) (setf (t::run-results r) (butlast (t::run-results r))))))))
          (is equal (remove (second ids) ids :test #'equal)
              (cases :repeat (esc-y-role "repeat" "dec-vt52" :paired "primary" :drop "home-with-spaces"))))))))

(define-test esc-y-roster-receipts
  :parent "report"
  (let ((rows (rest (uiop:read-file-lines (merge-pathnames "scripts/rosters/wave13/escy.tsv" (t::system-root)))))
        (library 0))
    (dolist (line rows)
      (destructuring-bind (subject standard level cap case case-hash source primary repeat tx rx seal disposition)
          (uiop:split-string line :separator '(#\Tab))
        (declare (ignore case-hash source))
        (let ((authored (assoc (subseq case (1+ (position #\# case))) t::*esc-y-address-cases* :test #'equal))
              (reviewed (find standard t::*esc-y-pair-completions* :key #'second :test #'equal)))
          (true authored)
          (is equal t::*esc-y-address-behaviour* (subseq case 0 (position #\# case)))
          (cond ((equal subject "ghostty-vt")
                 (incf library)
                 (is equal '("2" "nil" "unsupported") (list level cap disposition))
                 (is equal seal (third reviewed))
                 (true (and (t::sha256-string-p primary) (t::sha256-string-p repeat)))
                 (is equal (format nil "~(~{~2,'0x~}~)" (append '(27 91 63 50 108) (second authored) '(27 60 27 91 54 110 27 91 99))) tx)
                 (is equal (format nil "~(~{~2,'0x~}~)"
                                   (append '(27 91) (map 'list #'char-code (third authored)) '(82 27 91 63 54 50 59 50 50 99)))
                     rx))
                (t (is equal '("tmux-in-xterm" "dec-vt102" "retain fail: no pair" "-" "-" "-" "-" "-")
                       (list subject standard disposition primary repeat tx rx seal)))))))
    (is = (* (length t::*esc-y-pair-completions*) (length t::*esc-y-address-cases*)) library)
    (is = (+ library (length t::*esc-y-address-cases*)) (length rows))))

(define-test esc-y-projection
  :parent "report"
  (with-results-directory (root)
    (let* ((run (esc-y-role "2026-12-01T000000Z-aaaa" "dec-vt52"))
           (path (report-save-run root run "run-y"))
           (stored (uiop:read-file-string path))
           (ids (mapcar #'t::result-test-id (t::run-results run)))
           (candidate (list :run (t::run-stub run) :path path :reviewed-esc-y (list (first ids))))
           (selected (t::load-selected-runs (list (list t::*esc-y-address-behaviour* candidate nil))))
           (results (t::run-results (getf (second (first selected)) :run))))
      (is equal ids (mapcar #'t::result-test-id results))
      (is equal '(:unsupported :fail :fail :fail) (mapcar #'t::result-outcome results))
      (is equal '(:outcome :unsupported :tier 1) (t::result-conformance (first results)))
      (is equal (list :esc-y-delivered :source t::*esc-y-source* :measured '(:cursor 1 3)) (t::result-observed (first results)))
      (is equal '(:cursor 1 3) (t::result-observed (second results)))
      (let ((text (format nil "~S" (t::result-problem-inlines (first results)))))
        (true (search "has no code for the VT52 jump, so it does not support this" text))
        (true (search t::*esc-y-source* text))
        (true (search "It reported the cursor at row 1, column 3, not row 5, column 20" text))
        (false (search "did not answer at all" text)))
      (is equal stored (uiop:read-file-string path))
      (is equal '(:fail :fail :fail :fail) (mapcar #'t::result-outcome (t::run-results (t::read-run path)))))))

(defun print-length-result (&key (nonce "55722b588454699c") (row3 "") (row4 "next row") (tail 21)
                             (col 5) (count 99) (origin "?6;2$") (cpr "3;5") (marker nonce))
  (let ((id "dec-vt102/edit/dch-clamps-at-line-end#past-line-end"))
    (multiple-value-bind (frame begin end) (t::print-string-frame nonce #())
      (declare (ignore begin))
      (t::make-result
       :test-id id :behaviour-id (subseq id 0 (position #\# id)) :subject "urxvt" :outcome :fail :tier 2
       :conformance '(:outcome :fail :tier 2) :observed '(:grid (:row 3 "") (:row 4 "next row") (:cursor 3 5))
       :expected '(:grid (:row 3 "ABCD") (:row 4 "next row") (:cursor 3 5))
       :io (list (esc-y-event :tx (t::encode-forms `((:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "next row")
                                                     (:csi ,(format nil "3;~D" col) #\H) (:csi ,(princ-to-string count) #\P)
                                                     (:csi "?6$" #\p) (:csi "" #\c))))
                 (esc-y-event :rx (t::encode-forms `((:csi ,origin #\y) (:csi "?1;2" #\c))))
                 (esc-y-event :tx (t::encode-forms (append frame '((:csi "" #\c)))))
                 (esc-y-event :rx (t::encode-forms '((:csi "?1;2" #\c))))
                 (list :direction :control :ms 1 :cleanup nil :data
                       (list :screen-print nonce :offset 404 :bytes
                             (concatenate 't::octet-vector (t::print-string-octets :begin marker) #(10 10)
                                          (t::utf8-octets row3) #(10) (t::utf8-octets row4) (make-list tail :initial-element 10) end)))
                 (esc-y-event :tx (t::encode-forms '((:csi "6" #\n) (:csi "" #\c))))
                 (esc-y-event :rx (t::encode-forms `((:csi ,cpr #\R) (:csi "?1;2" #\c)))))))))

(define-test print-length-loss
  :parent "report"
  (flet ((loss (r) (t::print-length-lossy-p r (first t::*print-length-cases*))))
    (true (loss (print-length-result)))
    (dolist (args '((:count 2) (:col 4) (:row3 "A") (:row4 "other") (:origin "?6;1$") (:tail 20) (:tail 22)
                    (:cpr "3;4") (:marker "other")))
      (false (loss (apply #'print-length-result args))))
    (loop for i below 7 do
      (let* ((r (print-length-result)) (io (t::result-io r)) (e (nth i io)))
        (setf (t::result-io r) (remove e io)) (false (loss r))
        (setf (t::result-io r) io (getf e :cleanup) t) (false (loss r))
        (remf (nth i io) :cleanup) (false (loss r))))
    (let* ((r (print-length-result)) (io (t::result-io r)))
      (dolist (extra (list (fifth io) (esc-y-event :tx #(88))))
        (setf (t::result-io r) (append (subseq io 0 4) (list extra) (nthcdr 4 io))) (false (loss r)))
      (setf (t::result-io r) io (getf (seventh io) :octets) (t::encode-form '(:csi "3;5" #\R))) (false (loss r)))
    (let ((r (print-length-result)))
      (setf (t::result-conformance r) '(:outcome :pass :tier 2)) (false (loss r))
      (setf (t::result-conformance r) '(:outcome :fail :tier 2) (t::result-observed r) '(:grid (:row 3 "") (:row 4 "next row") (:cursor 3 6)))
      (false (loss r)))
    (let ((r (print-length-result))) (setf (t::result-behaviour-id r) "other") (false (loss r)))))

(defun print-length-role (id &optional paired)
  (let ((result (print-length-result)))
    (setf (t::result-run-id result) id)
    (t::make-run :id id :subject "urxvt" :backend :tty :standard-id "rxvt-unicode" :version "9.31"
                 :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9" :probe '(:da1 "?1;2c" :da1-pp 1 :level 1)
                 :e2e (and paired (list :paired-run paired)) :results (list result))))

(define-test print-length-reviewed-cases
  :parent "report"
  (with-results-directory (root)
    (let* ((path (merge-pathnames "results/urxvt/pairs/primary/run.lisp" root))
           (other (merge-pathnames "results/urxvt/pairs/other/run.lisp" root)))
      (t::write-text-file (t::e2e-completion-path path) "primary")
      (t::write-text-file (t::e2e-completion-path other) "other")
      (let ((t::*print-length-pair-completions* (list (list "primary" "rxvt-unicode" (t::media-sha256 (t::e2e-completion-path path)))))
            (primary (print-length-role "primary")) (repeat (print-length-role "primary-repeat" "primary")))
        (flet ((cases (p r &optional (file path)) (t::reviewed-print-length-cases p r file)))
          (is equal (list (t::result-test-id (first (t::run-results primary)))) (cases primary repeat))
          (false (cases primary nil)) (false (cases repeat primary)) (false (cases primary repeat other))
          (false (cases primary (print-length-role "primary-repeat")))
          (false (cases primary (print-length-role "foreign-repeat" "primary")))
          (false (cases (print-length-role "other") (print-length-role "other-repeat" "other")))
          (dolist (change (list (lambda (r) (setf (t::run-version r) "9.30")) (lambda (r) (setf (t::run-nixpkgs r) "other"))
                                (lambda (r) (setf (t::run-subject r) "st")) (lambda (r) (setf (t::run-backend r) :ghostty-vt))
                                (lambda (r) (setf (t::run-standard-id r) "osc8-hyperlinks")) (lambda (r) (setf (t::run-max-level r) 1))
                                (lambda (r) (setf (t::run-probe r) '(:level 1 :max-level 1))) (lambda (r) (setf (t::run-probe r) '(:level 2)))
                                (lambda (r) (setf (t::run-results r) nil)) (lambda (r) (setf (t::result-io (first (t::run-results r))) nil))))
            (let ((p (print-length-role "primary")) (r (print-length-role "primary-repeat" "primary")))
              (funcall change p) (false (cases p repeat)) (funcall change r) (false (cases primary r)) (false (cases p r)))))))))

(define-test print-length-roster-receipts
  :parent "report"
  (let ((cases nil) (lossy 0) (case (first t::*print-length-cases*)) (receipt (first t::*print-length-pair-completions*)))
    (dolist (line (rest (uiop:read-file-lines (merge-pathnames "scripts/rosters/wave13/st-print-length.tsv" (t::system-root)))))
      (destructuring-bind (subject standard level cap id authored implementation primary repeat stimulus dump row before cursor count after left printed seal disposition pair)
          (uiop:split-string line :separator '(#\Tab))
        (declare (ignore cursor))
        (pushnew id cases :test #'equal)
        (is equal (list "urxvt" (second receipt) "1" "nil" (first receipt)) (list subject standard level cap pair))
        (true (every #'t::sha256-string-p (list authored implementation primary repeat dump)))
        (is = (max 0 (- (parse-integer before) (parse-integer count))) (parse-integer after))
        (is equal printed after)
        (if (equal disposition "unobservable")
            (progn (incf lossy) (true (< (parse-integer after) (parse-integer left)))
                   (is equal (list (getf case :id) (t::octets-hex (getf case :stimulus)) (t::sha256-octets (getf case :dump)) "3" (third receipt))
                       (list id stimulus dump row seal)))
            (is equal (list "-" after "retain pass: length exact") (list seal left disposition)))))
    (is = 4 (length cases)) (is = 1 lossy)))

(define-test print-length-projection
  :parent "report"
  (with-results-directory (root)
    (let* ((run (print-length-role "2026-12-01T000000Z-aaaa")) (r (first (t::run-results run))) (other (copy-structure r))
           (beh (t::result-behaviour-id r)) (id (t::result-test-id r)))
      (setf (t::result-test-id other) (concatenate 'string beh "#near-right-edge") (t::run-results run) (list r other))
      (let* ((path (report-save-run root run "run-print")) (stored (uiop:read-file-string path)))
        (flet ((load-results (&rest keys)
                 (let* ((candidate (list* :run (t::run-stub run) :path path keys))
                        (selected (t::load-selected-runs (list (list beh candidate nil)))))
                   (t::run-results (getf (second (first selected)) :run)))))
          (is equal '(:fail :fail) (mapcar #'t::result-outcome (load-results)))
          (let* ((results (load-results :reviewed-print-length (list id))) (result (first results))
                 (text (format nil "~S" (t::result-problem-inlines result))))
            (is equal '(:unobservable :fail) (mapcar #'t::result-outcome results))
            (is equal '(:outcome :unobservable :tier 2) (t::result-conformance result))
            (is eq :grid (t::unobservable-class (t::effective-unobservable-reason result)))
            (dolist (part (list "row 3" "ABCD" "printed copy fails" t::*print-length-source*)) (true (search part text)))
            (dolist (part '("pass" "did not answer" "could not read the screen to check this")) (false (search part text))))
          (is equal stored (uiop:read-file-string path))
          (is equal '(:fail :fail) (mapcar #'t::result-outcome (t::run-results (t::read-run path)))))))))

(define-test latest-runs
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (latest (t::latest-runs catalog (report-fixture-root root catalog))))
      (is equal '(("tmux-in-xterm" "2026-11-15T110000Z-cccc" "run-c")
                  ("xterm-102" "2026-11-15T120000Z-bbbb" "run-b"))
          (mapcar (lambda (entry)
                    (list (t::run-subject (getf entry :run)) (t::run-id (getf entry :run))
                          (pathname-name (getf entry :path))))
                  latest))
      (let ((scored (t::scored-runs catalog root)))
        (is equal '(nil "results/xterm-102/run-b.lisp.card.md")
            (mapcar (lambda (entry) (getf entry :card)) scored))
        (is equal "results/xterm-102/" (getf (second scored) :directory))))))

(define-test matrix-report-selection
  :parent "report"
  (let ((skip (t::make-matrix-observation :run "3" :kind :session :state :executed
                                         :outcome :unobservable :skipped-report t))
        (direct (t::make-matrix-observation :run "2" :kind :pair :state :executed :outcome :unobservable))
        (prior (t::make-matrix-observation :run "1" :kind :pair :state :executed :outcome :unsupported)))
    ;; Delivery outranks a skipped request. Among actual queries keep
    ;; the normal recording order regardless of the answer.
    (true (t::matrix-prefer-observation-p direct skip))
    (true (t::matrix-prefer-observation-p prior skip))
    (false (t::matrix-prefer-observation-p skip direct))
    (true (t::matrix-prefer-observation-p direct prior))
    (false (t::matrix-prefer-observation-p prior direct))
    (dolist (state '(:prerequisite :unobserved :not-applicable))
      (true (t::matrix-prefer-observation-p skip (t::make-matrix-observation :state state))))))

(define-test verified-mode-exclusions-and-prerequisite-skips
  :parent "report"
  (let ((skip (t::make-matrix-observation :state :prerequisite))
        (plain (t::make-matrix-observation :state :not-applicable))
        (detected (t::make-matrix-observation :state :not-applicable :mode-exclusion t))
        (measured (t::make-matrix-observation :state :executed)))
    (true (t::matrix-prefer-observation-p detected skip))
    (false (t::matrix-prefer-observation-p plain skip))
    (true (t::matrix-prefer-observation-p measured detected))))

(define-test matrix-summary-counts
  :parent "report"
  (let* ((rows '((:standard "dec-vt102" :selected 5 :inapplicable 1 :not-applicable 1
                  :executed 3 :shared 2 :passed 1 :failed 1 :unsupported 1 :unobservable 0
                  :refused 0 :visual 0 :prerequisite 0 :unobserved 0 :missing 0 :error 0)
                 (:standard "ecma-48" :selected 4 :inapplicable 0 :not-applicable 0
                  :executed 2 :shared 0 :passed 2 :failed 0 :unsupported 0 :unobservable 0
                  :refused 0 :visual 0 :prerequisite 1 :unobserved 1 :missing 0 :error 0)
                 (:standard "ecma-48" :selected 3 :inapplicable 0 :not-applicable 0
                  :executed 1 :shared 1 :passed 0 :failed 0 :unsupported 0 :unobservable 1
                  :refused 0 :visual 0 :prerequisite 0 :unobserved 0 :missing 1 :error 1)
                 (:standard "ecma-48" :selected 4 :inapplicable 3 :not-applicable 1
                  :executed 0 :shared 0 :passed 0 :failed 0 :unsupported 0 :unobservable 0
                  :refused 0 :visual 0 :prerequisite 0 :unobserved 0 :missing 0 :error 0)))
         (table (t::matrix-summary-table (report-catalog) rows))
         (page (t::render-markdown (t::make-document :title "Coverage" :blocks (list table))
                                   '("library"))))
    (is equal '(3 1 2 1) (multiple-value-list (t::matrix-comparison-counts rows)))
    (is equal '(0 0 0 1) (multiple-value-list (t::matrix-comparison-counts (last rows))))
    (is equal (t::inlines "n/a") (t::matrix-count-fraction 0 0))
    (true (search "| Compatibility targets | 3/3 | 1/1 | 1/1 | 0 | 2 | 0 | 0 | 0 | 0 |" page))
    (true (search "| Standards | 3/7 | 0/2 | 1/2 | 1 | 1 | 1 | 1 | 1 | 1 |" page))
    (true (search "| Both matrices | 6/10 | 1/3 | 2/3 | 1 | 3 | 1 | 1 | 1 | 1 |" page))
    (let ((text (t::render-markdown
                 (t::make-document :title "Coverage" :blocks (list (t::matrix-verdict-summary rows)))
                 '("library"))))
      (true (search "5 of 10 applicable cases." text))
      (true (search "inconclusive (1) or blocked (4)" text)))
    (let ((row (list* :subject "xterm" :tests '(case) (first rows))))
      (flet ((coverage (comparisons)
               (t::render-markdown
                (t::make-document :title "Coverage" :blocks
                                  (t::matrix-coverage-blocks (report-catalog) (list row) comparisons))
                '("library"))))
        (true (search "(compare/dec-vt102/xterm.md)" (coverage t)))
        (false (search "(compare/dec-vt102/xterm.md)" (coverage nil)))))))

(define-test matrix-readback-limits
  :parent "report"
  (flet ((reason (limit &optional note)
           (t::matrix-gap-reason
            (t::matrix-test "example/area/read#demo" "group" nil :executed nil
                            (t::make-matrix-observation :state :executed :outcome :unobservable
                                                        :reason note :limit limit)))))
    (is eq :incomplete-keys (reason :incomplete-keys))
    (is eq :terminfo (reason :no-terminfo))
    (is eq :timing (reason :incomplete-timing))
    (is eq :screen (reason :no-screen-readback))
    (is eq :attributes (reason :no-attribute-readback))
    (is eq :no-report (reason :no-report-route))
    (is eq :no-report (reason :skipped-report "no route: needs one of :decrqss"))
    (is eq :printer (reason :no-report-route "printer byte observation is unavailable"))
    (is eq :sentinel (reason :reply-silent "the sentinel was not answered"))
    (is eq :no-display (reason :by-design (second t::*library-display-reason*)))
    (is eq :graphics (reason :no-approved-comparison "Graphics query did not return the expected identified reply"))
    (is eq :other (reason :by-design))))

(define-test matrix-gap-table
  :parent "report"
  (flet ((check (id state outcome &optional note)
           (t::matrix-test id "group" nil state nil
                           (when outcome (t::make-matrix-observation :state state :outcome outcome :reason note)))))
    (let* ((catalog (report-catalog))
           (printer (check "example/printer/print#demo" :executed :unobservable "printer byte observation is unavailable"))
           (blocked (check "example/area/blocked#demo" :prerequisite :unobservable "DECRQM not answered"))
           (tests (list printer blocked
                        (check "example/area/keys#demo" :executed :unobservable "No pinned terminfo bytes for this key chord")
                        (check "example/area/status#demo" :executed :unobservable "DECRQSS not answered; reprobed")
                        (check "example/area/scale#demo" :executed :unobservable "no route: :glyph-scaled needs a picture")
                        (check "example/area/unknown#demo" :executed :unobservable)
                        (check "example/area/visual#demo" :executed :visual-unconfirmed)
                        (check "example/area/no#demo" :executed :refused-by-policy)
                        (check "example/area/input#demo" :unobserved :unobservable)
                        (check "example/area/error#demo" :error nil)
                        (check "example/area/missing#demo" :missing nil)))
           (a (list :subject "xterm" :standard "dec-vt102" :tests tests
                    :selected 11 :executed 7 :shared 0 :inapplicable 0 :not-applicable 0
                    :passed 0 :failed 0 :unsupported 0 :unobservable 5 :visual 1 :refused 1
                    :prerequisite 1 :unobserved 1 :missing 1 :error 1))
           (b (list :subject "xterm" :standard "ecma-48" :tests (list printer)
                    :selected 1 :executed 1 :shared 1 :inapplicable 0 :not-applicable 0
                    :passed 0 :failed 0 :unsupported 0 :unobservable 1 :visual 0 :refused 0
                    :prerequisite 0 :unobserved 0 :missing 0 :error 0))
           (table (t::matrix-gap-table catalog (list a b)))
           (doc (t::make-document :title "Open" :blocks (list table)))
           (text (t::render-markdown doc '("library")))
           (id (t::compared-test-result-anchor (first (t::align-comparison-tests (list a))))))
      (is = 11 (length (third table)))
      (true (search "| Inconclusive | Printer bytes unavailable | 1 | 1 | 2 |" text))
      (true (search "| Blocked | Prerequisite did not pass | 1 | 0 | 1 |" text))
      (true (search "| Inconclusive | Mode or status query unanswered | 1 | 0 | 1 |" text))
      (true (search (format nil "(compare/dec-vt102/xterm.md#~A)" id) text))
      (true (search (format nil "compare/dec-vt102/xterm.html#~A" id) (t::render-html-body doc '("library"))))
      (false (t::matrix-gap-reason (check "pass" :executed :pass "DECRQM not answered")))
      (false (t::matrix-gap-reason (check "fail" :executed :fail)))
      (false (t::matrix-gap-reason (check "unsupported" :executed :unsupported)))
      (false (t::matrix-gap-reason (check "excluded" :not-applicable :not-applicable)))
      (fail (t::matrix-gap-table catalog (list (list* :tests (rest tests) a)))))))

(define-test markdown-comparison-labels
  :parent "report"
  (let ((mark (list :span (list :title (format nil "A & \"B\"~%Passed")) "✓")))
    (flet ((link (&rest nodes)
             (t::render-markdown-inlines (list* :link "test.md" nodes) #'identity)))
      (is string= "[✓](test.md \"A &amp; &quot;B&quot; Passed\")" (link mark))
      (is string= "[✓ and more](test.md)" (link mark " and more"))
      (is string= "[test](test.md)" (link '(:span (:class "label") "test")))
      (is string= "[\"test\"](test.md)" (link "\"test\"")))))

(define-test compare-individual-tests
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (cards (t::current-scorecards catalog (report-fixture-root root catalog)))
           (standard "dec-vt102") (subject "xterm-102")
           (fixture (t::matrix-survey-for (getf (first cards) :matrix-survey) subject standard))
           (sample (find "ecma-48/cursor/cup#positions" (getf fixture :tests) :test #'equal :key #'t::matrix-test-id))
           (entry (t::matrix-test-entry sample)) (group (t::matrix-test-group sample))
           (t::*tests-per-comparison* 4))
      (flet ((record (slug state &optional outcome reason)
               (let ((shared (eq outcome :fail)))
                 (t::matrix-test
                  (format nil "ecma-48/cursor/cup#~A" slug) group entry state nil
                  (unless (eq state :inapplicable)
                    (t::make-matrix-observation
                     :standard (if shared "ecma-48" standard)
                     :run (if shared "other-run" "2026-11-15T120000Z-bbbb")
                     :state state :outcome outcome :reason reason
                     :detail (when shared (t::inlines "expected row 3, received row 1"))))))))
        (let* ((hit (record "positions" :executed :pass))
               (other (record "other" :executed :fail))
               (tests (list hit other (record "unsupported" :executed :unsupported)
                            (record "photo" :executed :visual-unconfirmed)
                            (record "missing-observer" :executed :unobservable)
                            (record "dependent" :prerequisite :unobservable "assumes ecma-48/cursor/cup, which came out fail")
                            (record "excluded" :not-applicable :not-applicable)
                            (record "inapplicable" :inapplicable)))
               (row (list :subject subject :standard standard :tests tests
                          :selected 8 :executed 5 :shared 1 :inapplicable 1 :not-applicable 1
                          :passed 1 :failed 1 :unsupported 1 :unobservable 1 :visual 1 :refused 0
                          :prerequisite 1 :unobserved 0 :missing 0 :error 0))
               (na (list :subject "tmux-in-xterm" :standard standard :tests (list (record "positions" :inapplicable))
                         :selected 1 :executed 0 :shared 0 :inapplicable 1 :not-applicable 0
                         :passed 0 :failed 0 :unsupported 0 :unobservable 0 :visual 0 :refused 0
                         :prerequisite 0 :unobserved 0 :missing 0 :error 0)))
          (setf (getf (first cards) :matrix-survey) (list row na))
          (let* ((home (t::overview-document catalog cards))
                 (readme (t::render-markdown home nil))
                 (compare (t::render-markdown (t::compare-document catalog cards standard) '("library" "compare")))
                 (pages (t::map-test-results
                         cards (lambda (target location document)
                                 (list (t::target-path target :markdown)
                                       (t::render-markdown document location)
                                       (t::render-html-body document location)))))
                 (page (assoc "library/compare/dec-vt102/xterm-102.md" pages :test #'equal))
                 (chart (assoc "library/compare/dec-vt102/_tests-1.md" pages :test #'equal))
                 (line (second (t::align-comparison-tests (list row na))))
                 (result-id (t::compared-test-result-anchor line))
                 (chart-id (t::compared-test-chart-anchor line)))
            (true (search "[1/6](library/compare/dec-vt102/xterm-102.md) |" readme))
            (true (search "[n/a](library/compare/dec-vt102/tmux-in-xterm.md)" readme))
            (true (search "Unsupported, blocked and inconclusive tests stay in the total" readme))
            (true (search "library/coverage.md#case-gaps" readme))
            (true (search (concatenate 'string
                                       "<p id=\"coverage-links\"><a href=\"library/coverage.html#case-coverage\">Check test coverage</a> "
                                       "<a href=\"library/coverage.html#case-gaps\">Why cases have no verdict</a></p>")
                          (t::render-html-body home nil)))
            (true (search "Unsupported applies to the requested feature or report" compare))
            (let* ((excluded (record "no-page-memory" :not-applicable :not-applicable (t::absent-mode-note 64 4)))
                   (message (t::test-detail-inlines row excluded nil)))
              (true (search "?64 is permanently off" (t::render-markdown-inlines message (constantly nil)))))
            (false (search " run](" readme))
            (false (search "library/coverage.md#cases-" readme))
            (true (search "href=\"library/compare/dec-vt102/xterm-102.html\">1/6</a>" (t::render-html-body home nil)))
            (true (search "[Compare individual tests](dec-vt102/_tests-1.md)" compare))
            (true (search "[2](dec-vt102/xterm-102.md#tests-inconclusive)" compare))
            (true (search "[1](dec-vt102/xterm-102.md#tests-blocked)" compare))
            (true (search "<details><summary>Behaviour scorecards for direct runs" compare))
            (is = 4 (length pages))
            (true (search "1 of 6 applicable tests passed" (second page)))
            (true (search "Failed · expected row 3, received row 1" (second page)))
            (true (search "[2 not applicable](#tests-excluded)" (second page)))
            (let ((label "Required check failed. The linked result is from a different run. "))
              (true (search (format nil "~A[Fixture cursor jump](#~A)" label result-id) (second page)))
              (true (search (format nil "~A<a href=\"#~A\">Fixture cursor jump</a>" label result-id) (third page))))
            (let* ((same (record "local" :executed :fail))
                   (blocked (t::matrix-test-observation (sixth tests)))
                   (id "ecma-48/cursor/cup")
                   (index (t::make-id-table)))
              ;; Skip the successful case and prefer the same run over
              ;; another failure from a different recording.
              (setf (t::matrix-observation-run (t::matrix-test-observation same))
                    (t::matrix-observation-run blocked)
                    (t::matrix-observation-standard (t::matrix-test-observation same)) standard)
              (is eq same (t::prerequisite-test (list :tests (list hit other same)) id :fail blocked))
              ;; The only available result now contradicts the recorded reason.
              (setf (gethash (t::comparison-test-key other) index) line)
              (let* ((pending (fifth tests))
                     (saved (t::matrix-test-observation pending))
                     (skip (t::copy-matrix-observation blocked))
                     (here (list :tests (list hit other))))
                (setf (t::matrix-observation-kind skip) :pair
                      (t::matrix-observation-run skip) "2026-11-16T121203Z-abcd")
                (true (t::matrix-prefer-observation-p saved skip))
                (false (t::matrix-prefer-observation-p skip saved))
                (let ((intermediate (t::copy-matrix-observation blocked))
                      (execution (t::copy-matrix-observation saved)))
                  (setf (t::matrix-observation-state intermediate) :unobserved)
                  (true (t::matrix-prefer-observation-p intermediate skip))
                  (true (t::matrix-prefer-observation-p execution intermediate))
                  (t::matrix-note-skip intermediate skip)
                  (t::matrix-note-skip execution intermediate)
                  (is eq skip (t::matrix-observation-prerequisite-skip execution)))
                (t::matrix-note-skip saved skip)
                (is eq :unobservable (t::matrix-observation-outcome saved))
                (true (search (format nil "The run of 2026-11-16 12:12 UTC stopped at the prerequisite [Fixture cursor jump](#~A)"
                                      result-id)
                              (t::render-markdown-inlines (t::test-detail-inlines here pending index) #'identity)))
                (setf (gethash (t::comparison-test-key hit) index) line)
                (true (search "That check passed in a different run."
                              (t::render-markdown-inlines
                               (t::test-detail-inlines (list :tests (list hit)) pending index) #'identity)))
                ;; The random suffix does not establish order within the same second.
                (dolist (name '("2026-11-16T121203Z-0000" "2026-11-17T121203Z-abcd" "undated"))
                  (let ((newer (t::make-matrix-observation :standard standard :run name :state :executed)))
                    (t::matrix-note-skip newer saved)
                    (false (t::later-attempt-inlines here newer index))))
                (setf (t::matrix-observation-prerequisite-skip saved) nil
                      (t::matrix-observation-standard skip) "elsewhere")
                (t::matrix-note-skip saved skip)
                (false (t::later-attempt-inlines here saved index)))
              (let ((changed (t::prerequisite-link (list :tests (list hit other)) id :unsupported blocked index)))
                (true (search (format nil "Required check was unsupported at the time. The linked test now shows “Failed”. [Fixture cursor jump](#~A)"
                                      result-id)
                              (t::render-markdown-inlines changed #'identity)))))
            (true (search "[VT102](../../../results/xterm-102/dec-vt102.card.md#ecma-48-cursor-cup)" (second page)))
            (true (search "ECMA-48 `other-run`" (second page)))
            (false (search "results/xterm-102/ecma-48.card" (second page)))
            (false (equal result-id chart-id))
            (true (search (format nil "(_tests-1.md#~A)" chart-id) (second page)))
            (true (search (format nil "href=\"_tests-1.html#~A\"" chart-id) (third page)))
            (true (search (format nil "[×](xterm-102.md#~A \"xterm VT102 · Failed\")" result-id) (second chart)))
            (true (search (format nil "href=\"xterm-102.html#~A\"" result-id) (third chart)))
            (dolist (text (rest page))
              (true (search (format nil "<a id=\"~A\"></a>" result-id) text)))
            (dolist (text (rest chart))
              (true (search (format nil "<a id=\"~A\"></a>" chart-id) text))
              (true (search (format nil "<a id=\"~A\"></a>" result-id) text)))
            (true (search "[5–8](_tests-2.md)" (second chart)))
            (true (search "(_tests-2.md#" (second page))))
          ;; The same name with a different context must not align.
          (setf (t::matrix-test-group (first (getf na :tests))) "different")
          (is = 9 (length (t::align-comparison-tests (list row na))))
          (fail (t::align-comparison-tests (list row row))))))))

(define-test comparison-table-headers
  :parent "report"
  ;; Repeat headings between short Markdown tables. HTML keeps a single
  ;; table so the column and row headings can stay pinned while scrolling.
  (let* ((rows (loop for i from 1 to 5
                     collect (list (t::inlines (format nil "case ~D" i)) (t::inlines "✓"))))
         (table (list :table (mapcar #'t::inlines '("Test" "Terminal")) rows
                      :class "test-chart" :row-headers t :repeat-header 2))
         (doc (t::make-document :title "Tests" :blocks (list table)))
         (md (t::render-markdown doc nil)) (html (t::render-html-body doc nil)))
    (is = 3 (site-count-substrings "| Test | Terminal |" md))
    (is = 1 (site-count-substrings "<thead>" html))
    (is = 5 (site-count-substrings "<th scope=\"row\">case " html))
    (is = 5 (site-count-substrings "| case " md))
    (true (search (format nil "| case 2 | ✓ |~%~%| Test | Terminal |") md))))

(define-test readme-matrix
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (readme (t::readme-text catalog (report-fixture-root root catalog))))
      (true (search "# ttest" readme))
      (true (search "ttest is a terminal conformance suite" readme))
      (true (search "| terminal | VT52 | VT100 | [VT102](library/compare/dec-vt102.md) |" readme))
      ;; A fixture score without pinned execution evidence cannot populate
      ;; the case survey, even when every behaviour on the card passed.
      (true (search "[10/10](results/xterm-102/dec-vt102.card.md) |" readme))
      (false (search " run](" readme))
      (true (search "[6/9·](results/tmux-in-xterm/dec-vt102.card.md)" readme))
      (true (scorecard-before-p readme "| [tmux in xterm]" "| [xterm VT102]"))
      (true (search "Scores are **passed/total** for behaviours with a definite result, including drafts and rules awaiting re-verification. A dot (·) after a score means part of that target has no definite result yet. Where less than a tenth of the target has a definite result, the dot is followed by how many behaviours that apply gave one, out of how many apply. The first table asks" readme))
      (false (search "line under the score" readme))
      (true (search "### Can it stand in for these terminals?" readme))
      (true (search "A dash (—) means no result counts toward a score yet." readme))
      (true (search "### Which standards does it follow?" readme))
      (false (search "library/coverage.md#cases-" readme))
      (false (search "Hover a score" readme))
      (true (search "[Test coverage](library/coverage.md)" readme))
      (true (search "## The terminals" readme))
      (true (search (format nil "<a id=\"terminal-xterm-102\"></a>~%~%**xterm acting as a VT102** <sub>`~A`</sub> — xterm, the long-standing"
                            (t::subject-display-name catalog "xterm-102"))
                    readme))
      (dolist (jargon '("det " "det-score" "cov " "(coverage)" "headline" "n<10" "✅" "❌" "Catalogue behaviours"))
        (false (search jargon readme) "the overview should not say ~S" jargon))
      (true (search "[Behaviour library](library/README.md)" readme))
      (true (search "[Standards](library/standards.md)" readme))
      (true (search "bin/ttest report" readme))
      (is string= readme (t::readme-text catalog root))
      (setf (t::standard-reference-impl (t::find-standard catalog "ecma-48")) '(:subjects (:xterm-102))
            (t::catalog-current-support catalog) nil
            (t::behaviour-status (t::find-behaviour catalog "ecma-48/cursor/cup")) :verified)
      (false (search "headline" (t::readme-text catalog root)))
      (true (search "| measured 1 of 1 (100%); 1 of 1 passed (too few for a percentage) |"
                    (t::render-markdown (t::coverage-document catalog (t::current-scorecards catalog root)) '("library"))))))
  (with-results-directory (root)
    (true (search "No runs have been recorded yet." (t::readme-text (report-catalog) root)))))

(defun deliberate-import-commands ()
  (let ((lines (uiop:read-file-lines (merge-pathnames "tests/evidence.py" (t::system-root)))))
    (loop for line in (rest (member "DELIBERATE_IMPORT_COMMANDS = (" lines :test #'string=))
          until (string= line ")")
          collect (format nil "~{~A~^ ~}"
                          (loop for open = (position #\" line) then (position #\" line :start (1+ close))
                                for close = (and open (position #\" line :start (1+ open)))
                                while close
                                collect (subseq line (1+ open) close))))))

(defun fill-command (template unit media)
  (loop for (placeholder . value) in (list (cons "{unit}" unit) (cons "{media}" media))
        do (loop for start = (search placeholder template)
                 while start
                 do (setf template (concatenate 'string (subseq template 0 start) value
                                                (subseq template (+ start (length placeholder))))))
        finally (return template)))

(defun ordered-positions (text needles start)
  (loop for needle in needles
        for position = (search needle text :start2 start)
        collect position
        while position
        do (setf start (+ position (length needle)))))

(define-test readme-guide-exit-status-and-storage-procedures
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (readme (t::readme-text catalog root))
           (overview (t::render-html-body (t::overview-document catalog (t::current-scorecards catalog root)) '()))
           (commands (deliberate-import-commands))
           (loose (search "#### Storing a loose run on purpose" readme))
           (indexed (search "#### Pairs and references" readme))
           (exemplars (search "#### Exemplar pictures from a run" readme))
           (license (search "## License" readme)))
      (is equal '("python3 -IB scripts/evidence.py pack {unit}"
                  "python3 -IB scripts/evidence.py materialize"
                  "git add {unit}.tar.zst {media}"
                  "python3 -IB scripts/evidence.py check --materialized --git")
          commands)
      (true (search "- [Getting started](docs/getting-started.md) — for people working on ttest: preparing the development shell, the `dev` and `check` loops, exit codes, where runs are written, and what ttest cannot do yet." readme))
      (false (search "getting-started" overview))
      (true (search "`bin/ttest run` exits 0 once it has written the run and its scorecards, whatever `--known` finds." readme))
      (true (search "The gate is `bin/ttest score RUN --known FILE`: it exits 1 on any mismatch, improvements included (update the known file with `bin/ttest known RUN --out FILE`), and 2 on a usage or known-file error." readme))
      (true (search "`bin/ttest e2e` exits the same way as `score`." readme))
      (true (search "write each run to scratch, in `$TTEST_RUN_DIR/SUBJECT/` or by default `${XDG_STATE_HOME:-~/.local/state}/ttest-runs/SUBJECT/`, never under `results/`." readme))
      (true (search "Without `--out`, `bin/ttest run` prints its destination to standard error and writes to `$TTEST_RUN_DIR/SUBJECT/RUN-ID.lisp` or by default `${XDG_STATE_HOME:-~/.local/state}/ttest/runs/SUBJECT/RUN-ID.lisp`, outside the checkout's `results/`." readme))
      (true (search "Run with `--out results/SUBJECT/RUN.lisp`" readme :start2 loose :end2 indexed))
      (true (and exemplars loose indexed license (< exemplars loose indexed license)))
      (let ((import (search "`bin/ttest library --import-exemplars RUN --site DIR` reads RUN where the run script left it, in scratch" readme :start2 exemplars)))
        (true (and import (< import loose)))
        (true (search "Nothing is copied into `results/`" readme :start2 exemplars :end2 loose))
        (false (search "evidence.py" readme :start2 exemplars :end2 loose)))
      (let ((positions (ordered-positions
                        (subseq readme loose indexed)
                        (mapcar (lambda (command) (fill-command command "results/SUBJECT/RUN.lisp" "results/media"))
                                commands)
                        0)))
        (is = 4 (length positions))
        (true (every #'identity positions))
        (false (search "acquisitions.lisp" readme :start2 loose :end2 indexed)))
      (let* ((section (subseq readme indexed license))
             (filled (mapcar (lambda (command) (fill-command command "results/SUBJECT/pairs/ID" "results/media"))
                             commands))
             (positions (ordered-positions section filled 0))
             (entry (search "Then add its line to `results/acquisitions.lisp`" section)))
        (is = 4 (length positions))
        (true (every #'identity positions))
        (true (and entry (< (first positions) entry (second positions))))
        (true (search (concatenate 'string (third filled) " results/acquisitions.lisp") section))
        (true (search "`materialize` refuses a unit that has no line there." section))
        (true (search "for example `(\"SUBJECT/pairs/ID/run.lisp\" :pair :cross-check)`" section))
        (true (search "A reference is the same with `references` in place of `pairs`, except that its line in `results/acquisitions.lisp` has only the kind, for example `(\"SUBJECT/references/ID/run.lisp\" :single)`." section))
        (false (search "references/ID/run.lisp\" :pair" section))))))

(define-test overview-cell-scores
  :parent "report"
  (flet ((row (&rest outcomes)
           (t::score-row "x" (mapcar (lambda (outcome) (list outcome t)) outcomes)))
         (cell (row)
           (t::render-html-inlines (t::matrix-cell (list :generation "card.html" :score (list :provisional (list row))))
                                   (t::make-resolver :html '()))))
    (let ((reliable (apply #'row (append (make-list 28 :initial-element :pass) '(:deviant :unsupported :unobservable))))
          (small (row :pass :pass :fail :unobservable))
          (unmeasured (row :unobservable :error)))
      (is string= "<span class=\"score score-most\" title=\"93.3% passed\"><a href=\"card.html\">28/30</a></span>"
          (cell reliable))
      (is string= "<span class=\"score score-small\" title=\"Only 3 behaviours gave a definite answer, too few for a meaningful percentage\"><a href=\"card.html\">2/3</a></span>"
          (cell small))
      (is string= "<span class=\"score score-none\" title=\"Not measured yet: no definite result counts toward this score\"><a href=\"card.html\">—</a></span>"
          (cell unmeasured))
      (is string= "[28/30](card.html)"
          (t::render-markdown-inlines (t::matrix-cell (list :generation "card.html" :score (list :provisional (list reliable))))
                                      (t::make-resolver :markdown '())))
      (is string= "all" (t::score-band (apply #'row (make-list 10 :initial-element :pass))))
      (is string= "small" (t::score-band (row :pass)))
      (is string= "none" (t::score-band unmeasured))
      (is string= "some" (t::score-band (apply #'row (append (make-list 6 :initial-element :pass)
                                                             (make-list 4 :initial-element :fail)))))
      (is string= "low" (t::score-band (apply #'row (append (make-list 4 :initial-element :pass)
                                                            (make-list 6 :initial-element :fail))))))))

(define-test overview-partial-coverage
  :parent "report"
  (flet ((cell (outcomes accounting &optional hidden)
           (let ((row (append (t::score-row "s" (mapcar (lambda (outcome) (list outcome t)) outcomes))
                              (and hidden (list :hide-ratios t)))))
             (t::matrix-cell (list :generation "card.html" :score (list :provisional (list row))) :direct accounting)))
         (html (cell) (t::render-html-inlines cell (t::make-resolver :html '())))
         (markdown (cell) (t::render-markdown-inlines cell (t::make-resolver :markdown '()))))
    (is string= "<span class=\"score score-small part part-1\" title=\"Only 1 behaviour gave a definite answer, too few for a meaningful percentage; 1 of 9 behaviours that apply gave a definite answer (11.1%)\" role=\"group\" aria-label=\"1/1 passed; 1 of 9 behaviours that apply gave a definite answer (11.1%)\"><a href=\"card.html\">1/1·</a></span>"
        (html (cell '(:pass) '(:selected 9 :not-applicable 0 :definite 1))))
    (is string= "[1/1·](card.html)" (markdown (cell '(:pass) '(:selected 9 :not-applicable 0 :definite 1))))
    (loop for (definite step) in '((0 0) (1 0) (19 0) (20 1) (100 5) (199 9))
          do (true (search (format nil "class=\"score score-small part part-~D\"" step)
                           (html (cell '(:pass) (list :selected 201 :not-applicable 1 :definite definite))))
                   "~D of 200 measured belongs in step ~D" definite step))
    (is string= "<span class=\"score score-small\" title=\"Only 1 behaviour gave a definite answer, too few for a meaningful percentage\"><a href=\"card.html\">1/1</a></span>"
        (html (cell '(:pass) '(:selected 2 :not-applicable 1 :definite 1))))
    (is string= "<span class=\"score score-none\" title=\"Not measured yet: no definite result counts toward this score; 0 of 7 behaviours that apply gave a definite answer (0%)\" role=\"group\" aria-label=\"No score yet; 0 of 7 behaviours that apply gave a definite answer (0%)\"><a href=\"card.html\">—</a></span>"
        (html (cell '(:unobservable) '(:selected 7 :not-applicable 0 :definite 0))))
    (is string= "<span class=\"score score-none\" title=\"Cross-check only; no score is shown\"><a href=\"card.html\">1 pass, 0 fail</a></span>"
        (html (cell '(:pass) '(:selected 9 :not-applicable 0 :definite 1) t)))))

(define-test overview-thin-coverage-shows-denominator
  :parent "report"
  (flet ((cell (outcomes accounting &optional hidden)
           (let ((row (append (t::score-row "s" (mapcar (lambda (outcome) (list outcome t)) outcomes))
                              (and hidden (list :hide-ratios t)))))
             (t::matrix-cell (list :generation "card.html" :score (list :provisional (list row))) :direct accounting)))
         (derived (outcomes accounting)
           (let ((row (t::score-row "s" (mapcar (lambda (outcome) (list outcome t)) outcomes))))
             (t::derived-matrix-cell (list :accounting (list :provisional (list* :row row accounting))
                                           :persona "p" :subject "s"))))
         (html (cell) (t::render-html-inlines cell (t::make-resolver :html '())))
         (markdown (cell) (t::render-markdown-inlines cell (t::make-resolver :markdown '())))
         (link-text (cell) (let ((text (t::render-markdown-inlines cell (t::make-resolver :markdown '()))))
                             (subseq text 1 (search "](" text)))))
    (let ((thin '(:selected 129 :not-applicable 0 :definite 1)))
      (is string= "[1/1 · 1 of 129](card.html)" (markdown (cell '(:pass) thin)))
      (is string= "<span class=\"score score-small part part-0\" title=\"Only 1 behaviour gave a definite answer, too few for a meaningful percentage; 1 of 129 behaviours that apply gave a definite answer (0.8%)\" role=\"group\" aria-label=\"1/1 passed; 1 of 129 behaviours that apply gave a definite answer (0.8%)\"><a href=\"card.html\">1/1 · 1 of 129</a></span>"
          (html (cell '(:pass) thin)))
      (is string= "1 pass, 0 fail" (link-text (cell '(:pass) thin t)))
      (true (search ">1 pass, 0 fail</a>" (html (cell '(:pass) thin t))))
      (true (search ">—</a>" (html (cell '(:unobservable) '(:selected 129 :not-applicable 0 :definite 0)))))
      (is string= "—" (link-text (cell '(:unobservable) '(:selected 129 :not-applicable 0 :definite 0))))
      (is string= "—" (link-text (cell '(:unobservable) '(:selected 129 :not-applicable 0 :definite 1)))))
    (is string= "[1/1·](card.html)" (markdown (cell '(:pass) '(:selected 10 :not-applicable 0 :definite 1))))
    (is string= "[1/1·](card.html)" (markdown (cell '(:pass) '(:selected 12 :not-applicable 2 :definite 1))))
    (true (search ">1/1·</a>" (html (cell '(:pass) '(:selected 12 :not-applicable 2 :definite 1)))))
    (is string= "1/1 · 1 of 11" (link-text (cell '(:pass) '(:selected 12 :not-applicable 1 :definite 1))))
    (is string= "[1/1](card.html)" (markdown (cell '(:pass) '(:selected 2 :not-applicable 1 :definite 1))))
    (is string= "[1/1](card.html)" (markdown (cell '(:pass) nil)))
    (let ((thin (derived '(:pass) '(:selected 129 :not-applicable 0 :definite 1)))
          (wide (derived '(:pass) '(:selected 10 :not-applicable 0 :definite 1))))
      (is string= "1/1† · 1 of 129" (link-text thin))
      (true (search ">1/1† · 1 of 129</a>" (html thin)))
      (true (search "aria-label=\"1/1†, put together from several runs; 1 of 129 behaviours that apply gave a definite answer (0.8%)\"" (html thin)))
      (is string= "1/1†·" (link-text wide)))
    (let* ((outcomes '(:pass :pass :pass :fail :unsupported))
           (with (link-text (cell outcomes '(:selected 200 :not-applicable 3 :definite 2))))
           (without (link-text (cell outcomes nil))))
      (is string= "3/5 · 2 of 197" with)
      (is string= without (subseq with 0 (position #\Space with))))))

(define-test card-coverage-names-unscored-rules
  :parent "report"
  (flet ((sentence (&rest statuses)
           (let* ((catalog (titled-catalog
                            (apply #'catalog-of (standard-form :vt :name "Fixture VT")
                                   (behaviour-form "vt/test/kept") (behaviour-form "vt/test/other")
                                   (loop for status in statuses for i from 1
                                         collect (behaviour-form (format nil "vt/test/argued-~D" i) :status status)))))
                  (scored (list :run (t::make-run :subject "term" :standard-id "vt")
                                :score (list :behaviours
                                             (list* (view-result "vt/test/kept" :pass) (view-result "vt/test/other" :fail)
                                                    (loop for status in statuses for i from 1
                                                          collect (view-result (format nil "vt/test/argued-~D" i) :pass
                                                                               :status status)))))))
             (t::render-markdown (t::make-document :title "card" :blocks (t::card-coverage-blocks catalog scored nil nil))
                                 '("results" "term")))))
    (true (search "This card covers all 2 behaviours in [Fixture VT](../../library/README.md#vt)." (sentence)))
    (true (search "This card covers all 2 behaviours in [Fixture VT](../../library/README.md#vt) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored."
                  (sentence :disputed)))
    (true (search "This card covers all 2 behaviours in [Fixture VT](../../library/README.md#vt) that can be scored. 2 more behaviours there have a disputed or unsettled rule and are never scored."
                  (sentence :disputed :misattributed)))
    (false (search "outside this standard" (sentence :disputed)))))

(define-test overview-own-row-cell
  :parent "report"
  (let* ((bundle (t::score-row "xterm" (mapcar (lambda (o) (list o t)) '(:pass :pass :pass :fail))))
         (own (t::score-row "xterm (own)" (mapcar (lambda (o) (list o t)) '(:pass :fail))))
         (scored (list :run (t::make-run :subject "s" :standard-id "xterm") :card "results/s/xterm.card.md"
                       :score (list :standard "xterm" :provisional (list bundle own)))))
    (is string= "[3/4](results/s/xterm.card.md)"
        (t::render-markdown-inlines (t::matrix-cell scored) (t::make-resolver :markdown '())))
    (is string= "[1/2](results/s/xterm.card.md#measured-set)"
        (t::render-markdown-inlines (t::matrix-cell scored :own) (t::make-resolver :markdown '())))
    (is string= "<span class=\"score score-small\" title=\"Only 2 behaviours gave a definite answer, too few for a meaningful percentage\"><a href=\"cards/s/xterm.html#measured-own\">1/2</a></span>"
        (t::render-html-inlines (t::matrix-cell scored :own) (t::make-resolver :html '())))
    (is string= "xterm own" (t::standard-short-name "xterm"))
    (is string= "kitty own" (t::standard-short-name "kitty"))))

(define-test suppressed-own-cell
  :parent "report"
  (let* ((row (append (t::score-row "xterm (own)" (append (make-list 2 :initial-element '(:pass t))
                                                           (make-list 11 :initial-element '(:fail t))))
                      '(:hide-ratios t)))
         (score (list :standard "xterm" :provisional (list nil row)))
         (cell (t::matrix-cell (list :score score :generation "card.html") :own))
         (html (t::render-html-inlines cell (t::make-resolver :html nil))))
    (is string= "[2 pass, 11 fail](card.html)" (t::render-markdown-inlines cell (t::make-resolver :markdown nil)))
    (true (search "2 pass, 11 fail</a>" html))
    (false (search "%" html))
    (false (search "score-low" html))))

(defun report-standard-run (root catalog subject standard run-id name)
  (let ((run (report-run catalog subject run-id)))
    (setf (t::run-standard-id run) standard)
    (report-save-run root run name :card t)))

(define-test overview-two-tables
  :parent "report"
  (with-results-directory (root)
    (let ((catalog (report-catalog)))
      (report-fixture-root root catalog)
      (report-standard-run root catalog "xterm-102" "ecma-48" "2026-11-15T130000Z-dddd" "run-e")
      (report-standard-run root catalog "ghostty-vt" "ecma-48" "2026-11-15T130000Z-eeee" "run-g")
      (let* ((cards (t::current-scorecards catalog root))
             (readme (t::readme-text catalog root cards))
             (compatibility (search "### Can it stand in for these terminals?" readme))
             (standards (search "### Which standards does it follow?" readme))
             (vt102 (search "| [VT102](library/compare/dec-vt102.md) |" readme))
             (ecma (search "| terminal | [ECMA-48](library/compare/ecma-48.md) |" readme)))
        (true (and compatibility standards vt102 ecma))
        (true (< compatibility vt102 standards ecma))
        (false (search "| terminal | ECMA-48 | VT102 |" readme))
        (true (search "Each column is a whole terminal: its own behaviour and what it takes from older terminals and standards." readme))
        (true (search "xterm and kitty have no column here yet. For xterm, see VT420 in this table and “xterm own” below." readme))
        (true (search "Each column is one document or protocol, and counts only what that document defines." readme))
        (let ((terminal-legend (search "A dash (—)" readme))
              (standard-legend (search "A dash (—)" readme :from-end t)))
          (true (and terminal-legend standard-legend))
          (true (< vt102 terminal-legend standards ecma standard-legend)))
        (true (search "| libghostty-vt |" (subseq readme vt102 standards)))
        (false (search "(#terminal-ghostty-vt)" (subseq readme vt102 standards)))
        (true (search "(#terminal-ghostty-vt)" (subseq readme ecma)))
        (true (search "[xterm VT102](#terminal-xterm-102) | [" (subseq readme ecma)))
        (true (search "(results/xterm-102/ecma-48.card.md)" readme))
        (dolist (absent '("verified only" "no scorecard result" "could not be decided" "do not apply"))
          (false (search absent readme) "the overview should not carry the coverage column ~S" absent))
        (let ((cells (loop for scored in cards
                           for run = (getf scored :run)
                           collect (list (t::run-subject run) (t::run-standard-id run)))))
          (is = 4 (length cells))
          (dolist (cell cells)
            (true (search (format nil "(results/~A/~A.card.md)" (first cell) (second cell)) readme)))
          (let ((coverage (t::render-markdown (t::coverage-document catalog cards) '("library"))))
            (true (scorecard-before-p coverage "## Compatibility targets" "## Standards"))
            (true (scorecard-before-p coverage "## Standards" "[ECMA-48](../results/xterm-102/ecma-48.card.md)"))
            (true (scorecard-before-p coverage "[VT102](../results/xterm-102/dec-vt102.card.md)" "## Standards"))))))))

(define-test coverage-page-keeps-every-number
  :parent "report"
  (with-results-directory (root)
    (let ((catalog (report-catalog)))
      (report-fixture-root root catalog)
      (setf (t::standard-reference-impl (t::find-standard catalog "ecma-48")) '(:subjects (:xterm-102))
            (t::catalog-current-support catalog) nil
            (t::behaviour-status (t::find-behaviour catalog "ecma-48/cursor/cup")) :verified)
      (let* ((cards (t::current-scorecards catalog root))
             (coverage (t::render-markdown (t::coverage-document catalog cards) '("library"))))
        (true (search "[overview](../README.md) compares behaviours that gave a definite result." coverage))
        (true (search "deviates in a documented way, or shows that a required feature is missing" coverage))
        (true (search "Catalogue behaviours (each counted once): " coverage))
        (true (search "Its measured outcome still counts" coverage))
        (true (search "A partial rerun replaces only the cases it covers" coverage))
        (true (search "## Compatibility targets" coverage))
        (false (search "## Standards" coverage))
        (true (search "| terminal | scorecard | selected | do not apply | no scorecard result | could not be decided | measured | passed | verified only |" coverage))
        (true (search "Cases may already have run under another target" coverage))
        (dolist (scored cards)
          (loop for (set nil statuses) in t::*score-sets*
                for row = (t::projected-score-row (getf scored :score) set :closure)
                for counts = (t::target-accounting catalog (t::find-subject catalog (t::run-subject (getf scored :run)))
                                                   (t::run-standard-id (getf scored :run)) :closure statuses
                                                   (getf (getf scored :score) :behaviours))
                do (when (eq set :provisional)
                     (true (search (format nil "| ~D | ~D | ~D | ~D" (getf counts :selected) (getf counts :not-applicable)
                                           (getf counts :never-run) (getf counts :indeterminate))
                                   coverage)
                           "coverage page lacks the accounting of ~A" (t::run-subject (getf scored :run))))
                   (true (search (t::coverage-passed-text row) coverage))
                   (true (search (t::coverage-measured-text counts row) coverage))))))))

(define-test coverage-own-rows
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (scorecard-view-fixture root))
           (coverage (t::render-markdown (t::coverage-document catalog (t::current-scorecards catalog root))
                                         '("library"))))
      (loop for (subject standard counts measured passed)
              in '(("xterm" "xterm" "7 | 0 | 0 | 0" "7 of 7 (100%)" "7 of 7")
                   ("xterm-420" "xterm" "7 | 0 | 0 | 0" "7 of 7 (100%)" "7 of 7")
                   ("xterm-520" "xterm" "7 | 0 | 0 | 0" "7 of 7 (100%)" "7 of 7")
                   ("xterm-525" "xterm" "7 | 0 | 5 | 0" "2 of 7 (28.6%)" "2 of 2")
                   ("ghostty-vt" "xterm" "7 | 0 | 0 | 0" "7 of 7 (100%)" "4 of 7")
                   ("kitty" "kitty" "2 | 0 | 0 | 0" "2 of 2 (100%)" "2 of 2")
                   ("ghostty-vt" "kitty" "2 | 0 | 0 | 0" "2 of 2 (100%)" "0 of 2"))
            do (true (search (format nil "| [~A own](../results/~A/~A.card.md#measured-set) | ~A | ~A | ~A passed (too few for a percentage) |"
                                     standard subject standard counts measured passed)
                             coverage)
                         "coverage lacks the own row of ~A on ~A" subject standard))
      (true (scorecard-before-p coverage "## Compatibility targets" "## Standards")))))

(define-test coverage-accounting-text
  :parent "report"
  (let ((sparse '(:selected 200 :not-applicable 1 :never-run 198 :indeterminate 0 :definite 1 :pass 1
                  :outside-target 0))
        (row (t::score-row "a" '((:pass t) (:not-applicable t)))))
    (is string= "1 of 199 (0.5%)" (t::coverage-measured-text sparse row))
    (false (search "100%" (t::coverage-measured-text sparse row)))
    (is string= "1 of 199" (t::coverage-measured-text sparse (list* :hide-ratios t row)))
    (is string= "nothing selected" (t::coverage-measured-text '(:selected 0 :not-applicable 0 :definite 0) row))
    (is string= "none apply" (t::coverage-measured-text '(:selected 2 :not-applicable 2 :definite 0) row))
    (is string= "1 of 1 passed (too few for a percentage)" (t::coverage-passed-text row))
    (is string= "1 of 1 passed" (t::coverage-passed-text (list* :hide-ratios t row)))
    (is string= "none passed or failed yet" (t::coverage-passed-text (t::score-row "a" '((:error t)))))
    (false (t::coverage-outside-text sparse))
    (is string= "The score also counts 1 result for behaviour this target no longer selects; it is not in the other columns."
        (t::coverage-outside-text '(:outside-target 1)))
    (is string= "The score also counts 2 results for behaviours this target no longer selects; they are not in the other columns."
        (t::coverage-outside-text '(:outside-target 2)))))

(define-test coverage-outside-disclosure-text
  :parent "report"
  (flet ((render (accounting verified)
           (t::render-markdown-inlines (t::coverage-outside-disclosure accounting verified)
                                       (t::make-resolver :markdown '("library")))))
    (false (t::coverage-outside-disclosure '(:outside-target 0 :outside-ids nil) '(:outside-target 0 :outside-ids nil)))
    (is string= "" (render '(:outside-target 0 :outside-ids nil) '(:outside-target 0 :outside-ids nil)))
    (is string= "<br>Behaviours this target no longer selects: [`a/x/one`](a/x/one/README.md), [`b/y/two`](b/y/two/README.md)."
        (render '(:outside-target 2 :outside-ids ("a/x/one" "b/y/two")) '(:outside-target 0 :outside-ids nil)))
    (is string= "<br>The score also counts 2 results for behaviours this target no longer selects; they are not in the other columns.<br>Behaviours this target no longer selects: [`a/x/one`](a/x/one/README.md), [`b/y/two`](b/y/two/README.md)."
        (render '(:outside-target 2 :outside-ids ("a/x/one" "b/y/two"))
                '(:outside-target 2 :outside-ids ("a/x/one" "b/y/two"))))))

(defun verified-outside-view-fixture (root)
  (let ((catalog (scorecard-view-fixture root))
        (support (make-hash-table :test #'equal)))
    (dolist (id '("base/test/excluded" "base/test/inherited"))
      (setf (gethash (list id "base") support) :verified
            (t::behaviour-status (t::find-behaviour catalog id)) :verified))
    (setf (t::catalog-current-support catalog) support)
    catalog))

(defun text-lines-with (text needle)
  (remove-if-not (lambda (line) (search needle line)) (uiop:split-string text :separator '(#\Newline))))

(define-test coverage-outside-disclosure-columns
  :parent "report"
  (let ((counted "The score also counts 1 result for behaviour this target no longer selects; it is not in the other columns.")
        (named-markdown "Behaviours this target no longer selects: [`base/test/excluded`](base/test/excluded/README.md).")
        (named-html "Behaviours this target no longer selects: <a href=\"base/test/excluded/index.html\"><code>base/test/excluded</code></a>."))
    (with-results-directory (root)
      (let* ((catalog (verified-outside-view-fixture root))
             (document (t::coverage-document catalog (t::current-scorecards catalog root)))
             (markdown (t::render-markdown document '("library")))
             (html (t::render-html-body document '("library"))))
        (is equal (list (format nil "| xterm-102 | [VT100](../results/xterm-102/dec-vt100.card.md) | 1 | 0 | 0 | 0 | 1 of 1 (100%) | 2 of 2 passed (too few for a percentage)<br>~A | measured 1 of 1 (100%); 2 of 2 passed (too few for a percentage)<br>~A<br>~A |"
                                counted counted named-markdown))
            (text-lines-with markdown "[VT100](../results/xterm-102/dec-vt100.card.md)"))
        (let ((rows (text-lines-with html "<a href=\"../cards/xterm-102/dec-vt100.html\">")))
          (is = 1 (length rows))
          (true (uiop:string-suffix-p (first rows)
                                      (format nil "<td>2 of 2 passed (too few for a percentage)<br>~A</td><td>measured 1 of 1 (100%); 2 of 2 passed (too few for a percentage)<br>~A<br>~A</td></tr>"
                                              counted counted named-html))))
        (is = 7 (length (text-lines-with markdown named-markdown)))
        (is = 7 (length (text-lines-with html named-html)))
        (is equal '("| xterm-102 | [ECMA-48](../results/xterm-102/ecma-48.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 1 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 1 of 2 passed (too few for a percentage) |")
            (text-lines-with markdown "[ECMA-48](../results/xterm-102/ecma-48.card.md)"))
        (true (search "<td>1 of 2 passed (too few for a percentage)</td><td>measured 2 of 2 (100%); 1 of 2 passed (too few for a percentage)</td></tr>" html))
        (dolist (line (text-lines-with markdown "own](../results/"))
          (false (search "no longer selects" line))
          (true (search " | no verified behaviours yet |" line)))))
    (with-results-directory (root)
      (let* ((catalog (scorecard-view-fixture root))
             (markdown (t::render-markdown (t::coverage-document catalog (t::current-scorecards catalog root))
                                           '("library"))))
        (is equal (list (format nil "| xterm-102 | [VT100](../results/xterm-102/dec-vt100.card.md) | 1 | 0 | 0 | 0 | 1 of 1 (100%) | 2 of 2 passed (too few for a percentage)<br>~A | no verified behaviours yet<br>~A |"
                                counted named-markdown))
            (text-lines-with markdown "[VT100](../results/xterm-102/dec-vt100.card.md)"))))))

(define-test coverage-outside-disclosure-keeps-fractions
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (verified-outside-view-fixture root))
           (cards (t::current-scorecards catalog root))
           (disclosure (symbol-function 't::coverage-outside-disclosure)))
      (flet ((pages ()
               (let ((coverage (t::coverage-document catalog cards))
                     (overview (t::overview-document catalog cards)))
                 (list (t::render-markdown coverage '("library"))
                       (t::render-html-body coverage '("library"))
                       (t::readme-text catalog root cards)
                       (t::render-html-body overview '())))))
        (destructuring-bind (markdown html readme overview) (pages)
          (destructuring-bind (plain-markdown plain-html plain-readme plain-overview)
              (unwind-protect
                   (progn (setf (symbol-function 't::coverage-outside-disclosure) (constantly nil))
                          (pages))
                (setf (symbol-function 't::coverage-outside-disclosure) disclosure))
            (is string= plain-readme readme)
            (is string= plain-overview overview)
            (loop for (with without end) in (list (list markdown plain-markdown " |")
                                                  (list html plain-html "</td></tr>"))
                  for lines = (uiop:split-string with :separator '(#\Newline))
                  for plain-lines = (uiop:split-string without :separator '(#\Newline))
                  do (is = (length plain-lines) (length lines))
                     (is = 7 (count nil (mapcar #'string= lines plain-lines)))
                     (loop for line in lines
                           for plain in plain-lines
                           unless (string= line plain)
                             do (let ((cut (- (length plain) (length end))))
                                  (true (uiop:string-suffix-p plain end))
                                  (true (uiop:string-suffix-p line end))
                                  (is string= (subseq plain 0 cut) (subseq line 0 cut))
                                  (is string= "<br>The score also counts 1 result"
                                      (subseq line cut (+ cut (length "<br>The score also counts 1 result"))))
                                  (true (search "no longer selects: " line :start2 cut)))))))))))

(defun titled-catalog (catalog)
  (dolist (behaviour (t::all-behaviours catalog) catalog)
    (setf (t::behaviour-plain-title behaviour) (t::behaviour-id behaviour))))

(defun closure-fixture-catalog ()
  (titled-catalog
   (catalog-of (standard-form :a :name "Fixture A")
               (behaviour-form "a/test/one") (behaviour-form "a/test/two") (behaviour-form "a/test/changed")
               (standard-form :b :name "Fixture B")
               (behaviour-form "b/test/kept") (behaviour-form "b/test/excluded")
               '(standard :id :x :kind :hardware :status :draft :name "Fixture X"
                 :parameters ((:release :type :version))
                 :includes (:a (:b :except (b/test/excluded))))
               (behaviour-form "x/test/own")
               (behaviour-form "x/test/later" :when '(>= :release "2"))
               (override-form "a/test/changed" :x :changed))))

(defun markdown-fragments (markdown file)
  (loop with needle = (format nil "(~A#" file)
        for start = (search needle markdown) then (search needle markdown :start2 (1+ start))
        while start
        collect (let ((from (+ start (length needle))))
                  (subseq markdown from (position #\) markdown :start from)))))

(define-test library-closure-sources
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (closure-fixture-catalog))
           (index (t::render-markdown (t::library-index-document catalog (merge-pathnames "library/" root) root)
                                      '("library"))))
      (is equal '(("x" . 2) ("a" . 2) ("b" . 1)) (t::closure-sources catalog "x"))
      (is = 5 (length (t::effective-behaviours catalog "x")))
      (is = 6 (length (t::effective-behaviours catalog "x" :bindings '(:release "2"))))
      (true (search (format nil "<a id=\"x\"></a>~%~%## Fixture X <sub>`x`</sub>~%~%Fixture X has 5 behaviours in all: 2 of its own, listed below, and 3 it takes from [Fixture A](README.md#a) (2) and [Fixture B](README.md#b) (1). A scorecard for this standard can show results for any of the 5. 1 more listed below applies only to some versions or settings and is not in that count.~%~%| behaviour |")
                    index))
      (true (search "Fixture A has 3 behaviours, all of its own, listed below." index))
      (true (search "Fixture B has 2 behaviours, all of its own, listed below." index))
      (false (search "excluded" (subseq index (search "Fixture X has" index) (search "| behaviour |" index :start2 (search "Fixture X has" index)))))
      (let ((fragments (markdown-fragments index "README.md")))
        (is equal '("a" "b") fragments)
        (dolist (fragment fragments)
          (true (search (format nil "<a id=\"~A\"></a>" fragment) index) "#~A has no section" fragment))))))

(define-test library-closure-sources-live
  :parent "report"
  (let* ((catalog (t::load-catalog))
         (index (t::render-markdown (t::library-index-document catalog (merge-pathnames "library/" (t::system-root)))
                                    '("library"))))
    (dolist (id (t::catalog-standard-order catalog))
      (let ((rows (+ (length (t::own-behaviours catalog id)) (length (gethash id (t::catalog-overrides catalog)))))
            (sources (t::closure-sources catalog id)))
        (is = (or (t::effective-count catalog id) 0) (reduce #'+ sources :key #'cdr) "~A" id)
        (when (plusp rows)
          (true (<= (or (cdr (assoc id sources :test #'string=)) 0) rows) "~A" id)
          (dolist (source sources)
            (true (search (format nil "<a id=\"~A\"></a>" (car source)) index) "~A takes from ~A, which has no section" id (car source))))))
    (true (search "DEC VT102 (DEC Level 1) has 129 behaviours in all: 16 of its own, listed below, and 113 it takes from [VT100](README.md#dec-vt100) (59), [ECMA-48](README.md#ecma-48) (36), [ECMA-35](README.md#ecma-35) (8) and [VT52](README.md#dec-vt52) (10)."
                  index))
    (dolist (fragment (markdown-fragments index "README.md"))
      (true (search (format nil "<a id=\"~A\"></a>" fragment) index) "#~A has no section" fragment))))

(defun coverage-card (cards subject standard)
  (find-if (lambda (card) (and (string= subject (t::run-subject (getf card :run)))
                               (string= standard (t::run-standard-id (getf card :run)))))
           cards))

(defun coverage-card-markdown (card)
  (t::render-markdown (t::scorecard-document (getf card :score)) (list "results" (t::run-subject (getf card :run)))))

(define-test card-coverage-sentences
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (titled-catalog (scorecard-view-fixture root)))
           (cards (t::current-scorecards catalog root))
           (targets (list (cons "README.md" (t::render-markdown (t::library-index-document catalog (merge-pathnames "library/" root) root) '("library")))
                          (cons "made-of.md" (t::render-markdown (t::made-of-document catalog cards) '("library")))
                          (cons "standards.md" (t::render-markdown (t::standards-document catalog root) '("library"))))))
      (loop for (subject standard sentence) in
            '(("xterm" "xterm" "This card covers 8 of the 9 behaviours in [xterm](../../library/README.md#xterm). The other one has not been run on xterm for this card. The overview compares only this standard's own rules; this card covers all 7 of them.")
              ("xterm-525" "xterm" "This card covers 3 of the 9 behaviours in [xterm](../../library/README.md#xterm). The other 6 have not been run on xterm-525 for this card. The overview compares only this standard's own rules; this card covers 2 of those 7.")
              ("ghostty-vt" "dec-vt100" "This card covers the only behaviour in [dec-vt100](../../library/made-of.md#dec-vt100). The card has 2 recorded outcomes in all, including 1 for behaviours outside this standard.")
              ("xterm-102" "ecma-48" "This card covers all 2 behaviours in [ecma-48](../../library/standards.md#standard-ecma-48)."))
            for markdown = (coverage-card-markdown (coverage-card cards subject standard))
            do (true (search (format nil "~%~%~A~%~%## Summary" sentence) markdown) "~A on ~A: ~A" subject standard sentence))
      (let ((full (coverage-card-markdown (coverage-card cards "xterm-102" "ecma-48"))))
        (false (search "have not been run" full))
        (false (search "outside this standard" full))
        (false (search "This card covers 2 of" full)))
      (dolist (card cards)
        (let* ((run (getf card :run))
               (entries (getf (getf card :score) :behaviours))
               (counted (t::counted-scorecard-entries entries))
               (closure (mapcar (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
                                (t::effective-behaviours catalog (t::run-standard-id run))))
               (inside (count-if (lambda (entry) (member (getf entry :id) closure :test #'string=)) counted))
               (coverage (t::target-coverage catalog (t::find-subject catalog (t::run-subject run))
                                             (t::run-standard-id run) entries :closure))
               (markdown (coverage-card-markdown card)))
          (true (search (format nil "recorded outcomes for ~D behaviour" (length counted)) markdown))
          (is = (length counted) (+ (getf coverage :covered) (getf coverage :outside)))
          (when (< inside (length counted))
            (true (search (format nil "The card has ~D recorded outcome~:P in all, including ~D for behaviours outside this standard."
                                  (length counted) (- (length counted) inside)) markdown)))
          (is = inside (getf coverage :covered))
          (is = (length closure) (getf coverage :selected))
          (is = (getf coverage :selected) (+ (getf coverage :covered) (getf coverage :uncounted) (getf coverage :never-run)))
          (true (search (if (= (getf coverage :covered) (getf coverage :selected))
                            (format nil "This card covers ~[~;the only behaviour~:;all ~:*~D behaviours~] in " (getf coverage :selected))
                            (format nil "This card covers ~D of the ~D behaviours in " (getf coverage :covered) (getf coverage :selected)))
                        markdown))
          (true (scorecard-before-p markdown "<sub>ttest scorecard" "This card covers "))
          (true (scorecard-before-p markdown "This card covers " "## Summary"))
          (loop for (file . page) in targets
                do (dolist (fragment (markdown-fragments markdown (format nil "../../library/~A" file)))
                     (true (search (format nil "id=\"~A\"" fragment) page) "~A#~A has no target" file fragment))))))))

(define-test library-pages
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root))
           (pages (t::library-pages catalog (report-fixture-root root catalog) library))
           (index (report-page pages "README.md"))
           (cup (report-page pages "ecma-48/cursor/cup/README.md"))
           (da1 (report-page pages "dec-vt100/reports/da1-vt100-parameters/README.md"))
           (standards (report-page pages "standards.md")))
      (is equal (sort (mapcar #'car pages) #'string<) (mapcar #'car pages))
      (is = (+ 5 1 (length (t::all-behaviours catalog))) (length pages))
      (true (report-page pages "compare/dec-vt102.md"))
      (true (search "<sub>`dec-vt102`</sub> · [compare terminals](compare/dec-vt102.md)" index))
      (true (report-page pages "coverage.md"))
      (true (report-page pages "gaps.md"))
      (true (search "## ECMA-48 Control Functions" index))
      (true (search "<a id=\"ecma-48\"></a>" index))
      (true (search "| [Fixture cursor jump](ecma-48/cursor/cup/README.md) <sub>`ecma-48/cursor/cup` · verified-provisional</sub> | Moves the cursor. | xterm acting as a VT102 (not captured yet) |"
                    index))
      (true (search "| [Fixture VT102 identity](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102) <sub>replaces “Identifying as a VT100” from "
                    index))
      (true (search "for this standard · `dec-vt100/reports/da1-vt100-parameters` · verified-provisional</sub> | Answers as a VT102. | xterm acting as a VT102 (not captured yet) |"
                    index))
      (true (search "[all standards](standards.md)" index))
      (true (search (format nil "# Fixture cursor jump~%~%Moves the cursor. Second sentence.") cup))
      (true (search (format nil "## What you should see~%~%A box with \\[brackets\\].") cup))
      (true (search "## The original" cup))
      (true (search "available test runs do not back up the recorded rating for the rule as written today" cup))
      (true (search "Its measured outcome still counts" cup))
      (true (search "`bin/ttest verify --stale`" (t::readme-text catalog root)))
      (true (search "No exemplar has been captured yet; it will come from **xterm acting as a VT102**." cup))
      (true (search "*Caveat:* Fixture caveat." cup))
      (true (search "## How scored terminals did" cup))
      (true (search "| [xterm acting as a VT102](../../../../results/xterm-102/dec-vt102.card.md#ecma-48-cursor-cup)<br><sub>Earlier runs: [2026-11-15T100000Z-aaaa](../../../../results/xterm-102/run-z.lisp.card.md#ecma-48-cursor-cup)</sub> | DEC VT102 (DEC Level 1) | ✅ pass | <a href=\"../../../../results/xterm-102/dec-vt102.card.md#ecma-48-cursor-cup\"><img src=\"../../../../results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png\" alt=\"screenshot positions\" width=\"240\"></a> |"
                    cup))
      (true (search "| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt102.card.md#ecma-48-cursor-cup) | DEC VT102 (DEC Level 1) | ✅ pass |  |" cup))
      (true (search "| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt102.card.md#" da1))
      (true (search ") | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ❌ fail |"
                    da1))
      (true (search (format nil "### Sources~%~%- [VT102 Video Terminal User Guide") da1))
      (true (search "## Sources" cup))
      (true (search "[ECMA-48 Control Functions for Coded Character Sets](https://" cup))
      (true (search "[All behaviours](../../../README.md) · [all standards](../../../standards.md)" cup))
      (true (search "<sub>`ecma-48/cursor/cup` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `CUP: CSI Pl;Pc H`</sub>"
                    cup))
      (true (search (format nil "<a id=\"in-dec-vt102\"></a>~%~%## In DEC VT102 (DEC Level 1) <sub>`dec-vt102`</sub>") da1))
      (true (search "**Fixture VT102 identity**" da1))
      (true (search "*Caveat:* Fixture stand-in." da1))
      (true (search "| standard | id | kind | tier | status | own | effective | how we know | summary |" standards))
      (true (search (format nil "| `ecma-48` | written standard | 0 | draft | [~D](README.md#ecma-48) |"
                            (length (t::own-behaviours catalog "ecma-48")))
                    standards))
      (true (search "| `dec-vt102` |" standards))
      (true (search (format nil "| [~D](README.md#dec-vt102) |"
                            (+ (length (t::own-behaviours catalog "dec-vt102"))
                               (length (gethash "dec-vt102" (t::catalog-overrides catalog)))))
                    standards))
      (true (search "| `dec-vt102` | hardware terminal |" standards))
      (true (search "<sub>`xterm`</sub> — a terminal's own extension set" standards))
      (true (search "<sub>`hpterm`</sub> — emulator lineage, not yet classified" standards))
      (true (scorecard-before-p standards "## Whole terminals" "| `dec-vt102` |"))
      (true (scorecard-before-p standards "| `dec-vt102` |" "## Standards, protocols and extension sets"))
      (true (scorecard-before-p standards "## Standards, protocols and extension sets" "| `ecma-48` |"))
      (true (scorecard-before-p standards "| `ecma-48` |" "## Lineage and not yet classified"))
      (true (scorecard-before-p standards "## Lineage and not yet classified" "<sub>`hpterm`</sub>"))
      (dolist (group '(:compatibility :standards :unclassified))
        (let* ((ids (remove-if-not (lambda (id) (eq group (t::standard-role catalog id))) (t::tier-order catalog)))
               (rows (remove nil (mapcar (lambda (id) (search (format nil "| `~A` |" id) standards)) ids)))
               (folded (remove nil (mapcar (lambda (id) (search (format nil "<sub>`~A`</sub> — " id) standards)) ids))))
          (true ids)
          (is = (length ids) (+ (length rows) (length folded)))
          (is equal (sort (copy-list rows) #'<) rows)
          (is equal (sort (copy-list folded) #'<) folded)))
      (let ((tiers (loop for id in (t::tier-order catalog)
                         collect (or (t::standard-tier (t::find-standard catalog id)) most-positive-fixnum))))
        (is equal (sort (copy-list tiers) #'<) tiers))
      (is equal pages (t::library-pages catalog root library))
      (multiple-value-bind (written stale) (t::write-library catalog root library)
        (is equal (mapcar #'car pages) written)
        (false stale)
        (loop for (relative . text) in pages
              do (is equalp (t::utf8-octets text) (report-read-octets (merge-pathnames relative library))))))))

(defparameter *basis-page-behaviours*
  '(("position" "Cursor position") ("seen" "Seen on the original") ("suite" "Suite convention")
    ("nothing" "Unsupported rule") ("contested" "Contested rule") ("stale" "Stale witness")
    ("unchecked" "Unchecked rule")))

(defparameter *basis-page-doc*
  '((:doc :vttest-src :where "§4" :states "Moves to the requested position.")))

(defun basis-page-id (slug)
  (format nil "original/cursor/~A" slug))

(defun basis-page-record (slug &rest fields)
  `(t::basis :of ,(basis-page-id slug) :audit ,*basis-audit* ,@fields))

(defun basis-page-sidecars (root)
  (t::write-data-forms
   (list (basis-page-record "position" :basis :documented
                            :evidence (append *basis-page-doc* (basis-original-evidence :original-sim "gone"))
                            :notes "Stated in a later manual of the same family.")
         (basis-page-record "seen" :basis :observed :evidence (basis-original-evidence))
         (basis-page-record "suite" :basis :convention
                            :evidence '((:suite :vttest :source :vttest-src :where "Test 1" :asserts "Rule")
                                        (:capability "xenl" :source :ncurses-terminfo :entry "vt100")))
         (basis-page-record "nothing" :finding :unsupported :owner "M5 C9" :ref "No passage found")
         (basis-page-record "contested" :basis :documented :evidence *basis-page-doc*)
         (basis-page-record "stale" :basis :observed :evidence (basis-original-evidence :original-sim "gone")))
   (basis-fixture-file root))
  (t::write-data-forms
   (list (basis-page-record "position" :in :description :finding :disputed :owner "M5 C9" :ref "Two manuals differ"))
   (basis-fixture-file root "description")))

(defun basis-page-fixture (root)
  (basis-fixture-data root)
  (t::write-data-forms
   (loop for (slug title) in *basis-page-behaviours*
         collect `(t::behaviour :id ,(basis-page-id slug) :origin :original :status :draft :title ,title
                                :tests ((t::test :slug :one :kind :cursor
                                                 :steps ((:send (:csi "1;1" #\H)) (:expect-cursor 1 1))))))
   (merge-pathnames "standards/original/behaviours/cursor.lisp" root))
  (t::write-data-forms
   `((t::verification :behaviour ,(basis-page-id "seen") :status :draft
                      :reference ((:subject :original-sim :run "witness" :outcome :pass :tier 1)))
     (t::verification :behaviour ,(basis-page-id "contested") :status :draft
                      :source-audit (:date "2026-11-25" :result :contradicted)))
   (merge-pathnames "standards/original/verification.lisp" root))
  (let ((*basis-fixture-id* (basis-page-id "seen")))
    (write-basis-fixture-run root))
  (basis-page-sidecars root)
  (t::load-catalog root))

(defun basis-page (slug pages)
  (report-page pages (format nil "~A/README.md" (basis-page-id slug))))

(defun basis-occurrences (needle text)
  (loop for start = (search needle text) then (search needle text :start2 (1+ start))
        while start count t))

(defun basis-block (heading sentence)
  (format nil "~A How we know~%~%~A~%" heading sentence))

(defparameter *basis-page-labels*
  '("Documented:" "Observed:" "Convention:" "Reviewed;" "Evidence not current" "Audited"
    "observed on the original" "test-suite convention" "no support found" "sources disagree"
    "evidence not current"))

(define-test basis-behaviour-pages
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (basis-page-fixture root))
           (pages (t::library-pages catalog root (merge-pathnames "library/" root)))
           (position (basis-page "position" pages)))
      (loop for (slug sentence) in
            '(("position" "Documented: a cited passage states the rule.")
              ("seen" "Observed: seen on the original; not written down.")
              ("suite" "Convention: relied on by programs and checked by a long-standing test suite; not written down.")
              ("nothing" "Reviewed; no qualifying evidence was found for the whole rule.")
              ("contested" "Reviewed; the sources disagree.")
              ("stale" "Evidence not current: a basis was recorded, but the evidence it rests on no longer holds, so it is not counted as support.")
              ("unchecked" "Not yet audited: nobody has checked whether a document, the original or a test suite supports this."))
            for page = (basis-page slug pages)
            do (true (search (basis-block "##" sentence) page) "~A lacks its basis block" slug)
               (true (scorecard-before-p page "## How scored terminals did" (format nil "~%## How we know")))
               (dolist (private '("M5 C9" "No passage found" "Two manuals differ"))
                 (false (search private page) "~A shows the maintainer field ~S" slug private)))
      (true (search (format nil "## How we know~%~%Documented: a cited passage states the rule.~%~%- [Suite](https://example.invalid/suite), 1 — §4: “Moves to the requested position.”~%~%Stated in a later manual of the same family.~%~%<sub>Audited 2026-11-25</sub>")
                    position))
      (let ((child (search "<a id=\"in-child\"></a>" position))
            (description (search "<a id=\"in-description\"></a>" position))
            (notes (search "<a id=\"in-notes-only\"></a>" position)))
        (true (and child description notes))
        (true (search (basis-block "###" "Not yet audited: nobody has checked whether a document, the original or a test suite supports this.")
                      (subseq position child description)))
        (true (search (basis-block "###" "Reviewed; the sources disagree.") (subseq position description notes)))
        (false (search "Documented:" (subseq position child description))))
      (true (search (format nil "- Reference run on the original: [original-sim, run witness](../../../../results/original-sim/original.card.md#original-cursor-seen)")
                    (basis-page "seen" pages)))
      (true (search (format nil "- vttest test suite: [Suite](https://example.invalid/suite), 1 — Test 1: “Rule”~%- Terminal capability `xenl` in entry `vt100`: [Terminfo](https://example.invalid/terminfo), 1")
                    (basis-page "suite" pages)))
      (dolist (slug '("nothing" "contested" "stale" "unchecked"))
        (false (search "Audited" (basis-page slug pages)))
        (false (search "Reference run" (basis-page slug pages))))
      (is equal "run of 2026-11-15 23:55 UTC" (t::run-name-time "run-2026-11-15T235538Z"))
      (is equal "run of 2026-11-23 17:38 UTC" (t::run-name-time "references/2026-11-23T173838Z-a173/run"))
      (is equal "run witness" (t::run-name-time "witness")))))

(define-test basis-witness-link-only-to-its-row
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (basis-page-fixture root))
           (seen (t::find-behaviour catalog (basis-page-id "seen")))
           (library (merge-pathnames "library/" root))
           (card (first (t::current-scorecards catalog root)))
           (row (cdr (assoc (basis-page-id "seen") (getf card :rows) :test #'equal)))
           (other (list* :path (merge-pathnames "results/original-sim/other.lisp" root) (t::remove-plist-key row :path))))
      (flet ((page (rows) (t::render-markdown (t::behaviour-document catalog seen rows library nil root)
                                              (t::behaviour-location (basis-page-id "seen")))))
        (true (search "Reference run on the original: [original-sim, run witness](" (page (list row))))
        (true (search "Reference run on the original: original-sim, run witness" (page (list other))))
        (true (search "Reference run on the original: original-sim, run witness" (page nil))))
      (let* ((cards (t::current-scorecards catalog root))
             (t::*site-root* root)
             (t::*site-behaviour-ids* (mapcar #'t::behaviour-id (t::all-behaviours catalog)))
             (t::*site-files* (make-hash-table :test 'equal))
             (t::*site-media-names* (make-hash-table :test 'equal))
             (site (t::site-library-pages catalog root library "fixture" cards))
             (html (cdr (assoc "library/original/cursor/seen/index.html" site :test #'string=)))
             (standards (cdr (assoc "library/standards.html" site :test #'string=))))
        (true (search "<li>Reference run on the original: <a href=\"../../../../cards/original-sim/original.html#original-cursor-seen\">original-sim, run witness</a></li>" html))
        (true (search "<a href=\"index.html#child\">1 observed on the original · 1 test-suite convention · 1 no support found · 1 sources disagree · 1 evidence not current · 2 not yet audited</a>" standards))))))

(define-test basis-library-standards-and-coverage
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (basis-page-fixture root))
           (pages (t::library-pages catalog root (merge-pathnames "library/" root)))
           (index (report-page pages "README.md"))
           (standards (report-page pages "standards.md"))
           (coverage (report-page pages "coverage.md")))
      (loop for (slug label) in '(("position" " · documented") ("seen" " · observed on the original")
                                  ("suite" " · test-suite convention") ("nothing" " · no support found")
                                  ("contested" " · sources disagree") ("stale" "") ("unchecked" ""))
            for title = (second (assoc slug *basis-page-behaviours* :test #'equal))
            do (true (search (format nil "| [~A](~A/README.md) <sub>`~A` · draft~A</sub> |" title (basis-page-id slug)
                                     (basis-page-id slug) label)
                             index)
                     "library list row of ~A" slug))
      (true (search "(original/cursor/position/README.md#in-child) <sub>replaces “Cursor position” from original for this standard · `original/cursor/position` · draft</sub>" index))
      (true (search "(original/cursor/position/README.md#in-description) <sub>replaces “Cursor position” from original for this standard · `original/cursor/position` · draft · sources disagree</sub>" index))
      (false (search "not yet audited" index))
      (false (search "evidence not current" index))
      (true (search "| standard | id | kind | tier | status | own | effective | how we know | summary |" standards))
      (true (search "| original | `original` | hardware terminal |  | draft | [7](README.md#original) | 7 | [1 documented · 1 observed on the original · 1 test-suite convention · 1 no support found · 1 sources disagree · 1 evidence not current · 1 not yet audited](README.md#original) |  |" standards))
      (true (search "| child | `child` | hardware terminal |  | draft | [1](README.md#child) | 7 | [1 observed on the original · 1 test-suite convention · 1 no support found · 1 sources disagree · 1 evidence not current · 2 not yet audited](README.md#child) |  |" standards))
      (true (search "“Not yet audited” means nobody has checked yet, not that the behaviour lacks support." standards))
      (true (search "How we know (each behaviour as its home states it, and each change a standard makes to a behaviour's tests or description, counted once): 1 documented · 1 observed on the original · 1 test-suite convention · 1 no support found · 2 sources disagree · 1 evidence not current · 2 not yet audited." coverage))
      (true (search "## Basis audit worklist" coverage))
      (true (search "| behaviour | in | why flagged | review state |" coverage))
      (true (search (format nil "## Basis findings~%~%Rules reviewed without support, rules whose sources disagree, and recorded bases whose evidence no longer holds.") coverage))
      (true (search (format nil "| behaviour | in | finding | owner | reference |~%|---|---|---|---|---|~%| [`original/cursor/nothing`](original/cursor/nothing/README.md) | home | no support found | M5 C9 | No passage found |~%| [`original/cursor/contested`](original/cursor/contested/README.md) | home | sources disagree | — | — |~%| [`original/cursor/stale`](original/cursor/stale/README.md) | home | evidence not current | — | — |~%| [`original/cursor/position`](original/cursor/position/README.md#in-description) | `description` | sources disagree | M5 C9 | Two manuals differ |~%")
                    coverage)))))

(define-test basis-pages-without-sidecars
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (basis-page-fixture root))
           (with (mapcar (lambda (card) (t::scorecard-markdown (getf card :score)))
                         (t::current-scorecards catalog root))))
      (delete-file (basis-fixture-file root))
      (delete-file (basis-fixture-file root "description"))
      (let* ((catalog (t::load-catalog root))
             (pages (t::library-pages catalog root (merge-pathnames "library/" root))))
        (is equal with (mapcar (lambda (card) (t::scorecard-markdown (getf card :score)))
                               (t::current-scorecards catalog root)))
        (loop for (slug) in *basis-page-behaviours*
              do (true (search (basis-block "##" "Not yet audited: nobody has checked whether a document, the original or a test suite supports this.")
                               (basis-page slug pages))))
        (is = 3 (basis-occurrences "### How we know" (basis-page "position" pages)))
        (is = 4 (basis-occurrences "Not yet audited: nobody has checked" (basis-page "position" pages)))
        (true (search "[7 not yet audited](README.md#original)" (report-page pages "standards.md")))
        (true (search "[7 not yet audited](README.md#child)" (report-page pages "standards.md")))
        (true (search "counted once): 9 not yet audited." (report-page pages "coverage.md")))
        (false (search "## Basis findings" (report-page pages "coverage.md")))
        (loop for (path . page) in pages
              do (dolist (label *basis-page-labels*)
                   (false (search label page) "~A prints ~S without a sidecar" path label))
                 (is = (basis-occurrences "in a documented way" page) (basis-occurrences "documented" page)
                     "~A prints “documented” without a sidecar" path))))))

(define-test live-basis-labels-without-sidecars
  :parent "report"
  (let* ((root (t::system-root)) (catalog (t::load-catalog root)))
    (when (zerop (hash-table-count (car (t::basis-catalog catalog))))
      (let ((counts (t::basis-counts catalog root (t::catalogue-assertions catalog))))
        (is = (length (t::catalogue-assertions catalog)) (cdr (assoc :unaudited counts)))
        (is string= (format nil "~:D not yet audited" (length (t::catalogue-assertions catalog)))
            (t::basis-counts-text counts)))
      (dolist (id (t::catalog-standard-order catalog))
        (let ((text (t::basis-counts-text (t::basis-counts catalog root (t::standard-assertions catalog id)))))
          (true (or (string= text "") (search " not yet audited" text)))
          (false (search "·" text)))))))

(define-test write-library-reports-stale-pages
  :parent "report"
  (with-results-directory (root)
    (let ((catalog (report-catalog))
          (library (merge-pathnames "library/" root)))
      (t::write-text-file (merge-pathnames "gone/old/page/README.md" library) "old")
      (multiple-value-bind (written stale) (t::write-library catalog root library)
        (true (member "ecma-48/cursor/cup/README.md" written :test #'string=))
        (is equal '("gone/old/page/README.md") stale)
        (true (probe-file (merge-pathnames "standards.md" library)))
        (true (search "# Fixture cursor jump"
                      (uiop:read-file-string (merge-pathnames "ecma-48/cursor/cup/README.md" library))))))))

(defun report-octets (&rest octets)
  (coerce octets '(vector (unsigned-byte 8))))

(defun report-write-octets (path octets)
  (ensure-directories-exist path)
  (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8)
                               :if-exists :supersede)
    (write-sequence octets stream)))

(defun report-read-octets (path)
  (with-open-file (stream path :element-type '(unsigned-byte 8))
    (let ((octets (make-array (file-length stream) :element-type '(unsigned-byte 8))))
      (read-sequence octets stream)
      octets)))

(define-test combined-report
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (out (merge-pathnames "combined/README.md" root))
           (report (merge-pathnames "standalone/README.md" root))
           (directory (uiop:pathname-directory-pathname report))
           (library (merge-pathnames "combined/library/" root)))
      (report-fixture-root root catalog)
      (flet ((build (path together)
               (let ((*standard-output* (make-broadcast-stream)))
                 (t::generate-report catalog root path :with-library together))))
        ;; The regular library check still rejects a dangling picture.
        (is = 1 (build out t))
        (false (probe-file out))
        (report-write-octets
         (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png" root)
         (report-octets 1 2 3))
        (is = 0 (build report nil))
        (false (probe-file (merge-pathnames "library/" directory)))
        (is = 0 (build out t)))
      (let ((pages (t::library-pages catalog root library)))
        (is = (length pages) (length (t::existing-markdown-pages library)))
        (loop for (name . text) in pages do
          (is equalp (t::utf8-octets text) (report-read-octets (merge-pathnames name library)))))
      (flet ((reports (base)
               (sort (loop for path in (directory (merge-pathnames "**/*.*" base))
                           unless (uiop:directory-pathname-p path)
                             collect (t::root-relative path base))
                     #'string<)))
        (let* ((combined (uiop:pathname-directory-pathname out))
               (files (reports directory)))
          (true (member "README.md" files :test #'equal))
          (true (member "results/xterm-102/dec-vt102.card.md" files :test #'equal))
          (true (some (lambda (name) (uiop:string-suffix-p name ".txt")) files))
          (is equal files (remove-if (lambda (name) (uiop:string-prefix-p "library/" name))
                                     (reports combined)))
          (dolist (name files)
            (is equalp (report-read-octets (merge-pathnames name directory))
                (report-read-octets (merge-pathnames name combined)))))))))

(define-test import-exemplars
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-bbbb"))
           (cup-directory (merge-pathnames "ecma-48/cursor/cup/" library))
           (da1-directory (merge-pathnames "dec-vt100/reports/da1-vt100-parameters/in-dec-vt102/" library)))
      (setf (t::result-evidence (report-find-result run "ecma-48/cursor/cup#positions"))
            (list (list :kind :png :path "run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")
                  (list :kind :txt :path "run-b.lisp.evidence/ecma-48/cursor/cup--positions.txt"))
            (t::result-evidence (report-find-result run "dec-vt100/reports/da1-vt100-parameters#da1"))
            (list (list :kind :png :path "run-b.lisp.evidence/da1-missing.png"))
            (t::result-evidence (report-find-result run "ecma-48/reports/cpr-reply#answered"))
            (list (list :kind :png :path "run-b.lisp.evidence/cpr.png")))
      (setf (t::run-capture-command run) "fixture-capture")
      (let ((run-path (report-save-run root run "run-b")))
        (report-write-octets (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png" root)
                             (report-octets 137 80 78 71))
        (t::write-text-file (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.txt" root)
                            "grid")
        (report-write-octets (merge-pathnames "exemplar.mp4" cup-directory) (report-octets 1))
        (let ((imports (t::import-exemplars catalog run-path library)))
          (is = 1 (t::import-exit-code imports))
          (is equal '(("dec-vt100/reports/da1-vt100-parameters" "dec-vt102" ()
                       ("run-b.lisp.evidence/da1-missing.png"))
                      ("ecma-48/cursor/cup" nil ("exemplar.png" "exemplar.txt") ()))
              (mapcar (lambda (import)
                        (list (getf import :behaviour) (getf import :override-in)
                              (mapcar (lambda (item) (getf item :path)) (getf import :files))
                              (getf import :missing)))
                      imports)))
        (is equalp (report-octets 137 80 78 71)
            (report-read-octets (merge-pathnames "exemplar.png" cup-directory)))
        (false (probe-file (merge-pathnames "exemplar.mp4" cup-directory)))
        (false (probe-file (merge-pathnames "ecma-48/reports/cpr-reply/exemplar.lisp" library)))
        (false (probe-file (merge-pathnames "exemplar.lisp" da1-directory)))
        (let ((provenance (t::read-exemplar-provenance library "ecma-48/cursor/cup")))
          (is eq :xterm-102 (getf provenance :system))
          (is equal "2026-11-15T120000Z-bbbb" (getf provenance :run))
          (is equal "2026-11-15T12:00:00Z" (getf provenance :captured-at))
          (is equal "ecma-48/cursor/cup#positions" (getf provenance :test))
          (is eq :pass (getf provenance :outcome))
          (is eq :dec-vt102 (getf provenance :standard))
          (is equal "Fixture caveat." (getf provenance :caveat))
          (is equal "fixture-capture" (getf provenance :capture-command))
          (is equal (t::run-version run) (getf provenance :subject-version))
          (is equal '((:kind :png :path "exemplar.png") (:kind :txt :path "exemplar.txt"))
              (getf provenance :evidence)))
        (let* ((pages (t::library-pages catalog root library))
               (cup (report-page pages "ecma-48/cursor/cup/README.md")))
          (true (search "![Fixture cursor jump as the original showed it](exemplar.png)" cup))
          (true (search (format nil "<details><summary>The screen as text</summary>~%~%```~%grid~%```~%~%</details>") cup))
          (false (search "(exemplar.txt)" cup))
          (true (search "Captured on **xterm acting as a VT102**." cup))
          (true (search (format nil "<details><summary>About this capture</summary>~%~%- `~A` · run `2026-11-15T120000Z-bbbb`, 2026-11-15T12:00:00Z, test `ecma-48/cursor/cup#positions`"
                                (t::subject-display-name catalog "xterm-102"))
                        cup))
          (false (search "**Warning:**" cup))
          (true (search "| xterm acting as a VT102 |" (report-page pages "README.md")))
          (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
                '(:system :ghostty-vt))
          (true (search "The catalog now names **libghostty-vt, Ghostty's terminal library (no window)** as the exemplar system"
                        (report-page (t::library-pages catalog root library)
                                     "ecma-48/cursor/cup/README.md")))
          (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
                '(:system :xterm-102 :caveat "Fixture caveat.")))
        (setf (t::result-conformance (report-find-result run "ecma-48/cursor/cup#positions")) :legacy
              (t::result-outcome (report-find-result run "ecma-48/cursor/cup#positions")) :fail)
        (let* ((failed-path (report-save-run root run "run-f"))
               (imports (t::import-exemplars catalog failed-path library))
               (cup-import (find "ecma-48/cursor/cup" imports
                                 :key (lambda (import) (getf import :behaviour)) :test #'string=)))
          (is equal '() (getf cup-import :files))
          (true (search "came out fail" (getf cup-import :problem)))
          (is = 1 (t::import-exit-code imports))
          (is eq :pass (getf (t::read-exemplar-provenance library "ecma-48/cursor/cup") :outcome)))
        (let ((page (t::render-markdown
                    (t::make-document
                     :blocks (t::exemplar-blocks catalog '(:system "xterm-102" :stand-in t)
                                                 '(:system :xterm-102 :run "r" :test "a#b" :outcome :fail
                                                   :evidence ())
                                                 "alt" "ecma-48/cursor/cup" nil))
                    '("library" "ecma-48" "cursor" "cup"))))
          (true (search "Captured on **xterm acting as a VT102 (stand-in)**" page))
          (true (search "**Warning:** this capture's test came out fail on the original" page)))))))

(define-test write-library-rejects-mismatched-text-exemplar
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root))
           (directory (merge-pathnames "ecma-48/cursor/cup/" library))
           (page (merge-pathnames "README.md" directory))
           (text (merge-pathnames "exemplar.txt" directory)))
      (t::write-text-file text "recorded grid")
      (t::write-data-forms `((t::exemplar :behaviour "ecma-48/cursor/cup" :system :xterm-102 :run "r"
                              :test "ecma-48/cursor/cup#positions" :outcome :pass
                              :evidence ((:kind :txt :path "exemplar.txt" :sha256 ,(t::media-sha256 text)))))
                           (merge-pathnames "exemplar.lisp" directory))
      (t::write-library catalog root library)
      (true (search "recorded grid" (uiop:read-file-string page)))
      (t::write-text-file text "tampered grid")
      (let ((before (uiop:read-file-string page)))
        (fail (t::write-library catalog root library))
        (is string= before (uiop:read-file-string page)))
      (delete-file text)
      (t::write-library catalog root library)
      (true (search "[The screen as text](exemplar.txt)" (uiop:read-file-string page)))
      (is equal '("library/ecma-48/cursor/cup/exemplar.txt") (t::missing-exemplar-evidence catalog library)))))

(define-test current-card-rejects-changed-text-evidence
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-bbbb"))
           (relative "run-b.lisp.evidence/ecma-48/cursor/cup--positions.txt")
           (text (merge-pathnames relative (uiop:pathname-directory-pathname (report-run-path root "xterm-102" "run-b")))))
      (t::write-text-file text "recorded grid")
      (setf (t::result-evidence (report-find-result run "ecma-48/cursor/cup#positions"))
            (list (list :kind :txt :path relative :sha256 (t::media-sha256 text))))
      (report-save-run root run "run-b")
      (let ((card (merge-pathnames "results/xterm-102/dec-vt102.card.md" root)))
        (t::write-current-cards catalog root root (t::current-scorecards catalog root))
        (true (search "recorded grid" (uiop:read-file-string card)))
        (t::write-text-file text "changed grid")
        (is equal (list (concatenate 'string "results/xterm-102/" relative)) (t::missing-run-evidence root))
        (let ((before (uiop:read-file-string card)))
          (fail (t::write-current-cards catalog root root (t::current-scorecards catalog root)))
          (is string= before (uiop:read-file-string card))
          (false (search "changed grid" (uiop:read-file-string card))))))))

(define-test missing-media
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root)))
      (report-fixture-root root catalog)
      (is equal '("results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")
          (t::missing-run-evidence root))
      (report-write-octets (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png" root)
                           (report-octets 1))
      (is equal '() (t::missing-run-evidence root))
      (t::write-data-forms '((t::exemplar :behaviour "ecma-48/cursor/cup"
                              :evidence ((:kind :png :path "exemplar.png"))))
                           (merge-pathnames "ecma-48/cursor/cup/exemplar.lisp" library))
      (is equal '("library/ecma-48/cursor/cup/exemplar.png")
          (t::missing-exemplar-evidence catalog library))
      (report-write-octets (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library) (report-octets 1))
      (is equal '() (t::missing-exemplar-evidence catalog library)))))

(defun page-fixture-main (&rest args)
  (let ((t::*core-source-root* (fixture-root))
        (*standard-output* (make-string-output-stream))
        (*error-output* (make-string-output-stream)))
    (values (t:main args) (get-output-stream-string *standard-output*) (get-output-stream-string *error-output*))))

(define-test report-cli
  :parent "report"
  (with-results-directory (directory)
    (let ((library (merge-pathnames "out/library/" directory))
          (readme (merge-pathnames "out/README.md" directory)))
      (multiple-value-bind (code output) (page-fixture-main "library" "--out" (namestring library))
        (is = 0 code)
        (true (search "pages written" output))
        (true (probe-file (merge-pathnames "README.md" library)))
        (true (probe-file (merge-pathnames "standards.md" library)))
        (true (probe-file (merge-pathnames "coverage.md" library)))
        (true (probe-file (merge-pathnames "ecma-48/cursor/cup/README.md" library))))
      (multiple-value-bind (code output) (page-fixture-main "report" "--out" (namestring readme))
        (is = 0 code)
        (true (search "written" output))
        (true (search "rewritten" output))
        (true (search "## Latest scorecards" (uiop:read-file-string readme))))
      (let ((path (merge-pathnames "together/README.md" directory)))
        (multiple-value-bind (code output)
            (page-fixture-main "report" "--with-library" "--out" (namestring path))
          (is = 0 code)
          (true (search "pages written" output))
          (true (search "rewritten" output))
          (is equalp (report-read-octets readme) (report-read-octets path))
          (is equalp (report-read-octets (merge-pathnames "coverage.md" library))
              (report-read-octets (merge-pathnames "together/library/coverage.md" directory)))))
      (let ((real (merge-pathnames "real/" directory))
            (link (merge-pathnames "link" directory)))
        (ensure-directories-exist real)
        (sb-posix:symlink (uiop:native-namestring real) (uiop:native-namestring link))
        (multiple-value-bind (code output) (page-fixture-main "library" "--out" (uiop:native-namestring link))
          (is = 0 code)
          (true (search "pages written" output))
          (true (probe-file (merge-pathnames "README.md" real)))))
      (dolist (argv '(("library" "extra") ("library" "--colour") ("report" "--out")
                      ("library" "--import-exemplars" "/nonexistent/run.lisp")))
        (multiple-value-bind (code output error-text) (apply #'page-fixture-main argv)
          (declare (ignore output))
          (is = 2 code "exit code for ~S" argv)
          (true (search "ttest: " error-text)))))))

(define-test prune-runs
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (latest (report-save-run root (report-run catalog "xterm-102" "9") "latest"))
           (reference (report-save-run root (report-run catalog "xterm-102" "1") "reference"))
           (exemplar (report-save-run root (report-run catalog "xterm-102" "2") "exemplar"))
           (obsolete (report-save-run root (report-run catalog "xterm-102" "0") "obsolete"))
           (failed (report-run-path root "xterm-102" "failed"))
           (known (report-run-path root "xterm-102" "known"))
           (known-standard (report-run-path root "xterm-102" "known-ecma-48"))
           (snapshot (merge-pathnames "results/index-snapshot.lisp" root)))
      (setf (t::catalog-verifications catalog)
            (list (t::make-verification-record
                   :reference '((:subject "xterm-102" :run "reference")))))
      (t::write-text-file (merge-pathnames "library/fixture/exemplar.lisp" root)
                          "(exemplar :system :xterm-102 :run \"2\")")
      (t::write-text-file known "protected")
      (t::write-text-file known-standard "protected")
      (t::write-text-file snapshot "protected")
      (dolist (path (list obsolete failed))
        (dolist (suffix '(".card.md" ".card.txt" ".stderr" ".evidence/nested/picture.png"))
          (t::write-text-file (t::sibling-pathname path suffix) "sidecar")))
      (let ((output (make-broadcast-stream)))
        (multiple-value-bind (kept removed) (t::prune-runs catalog root :stream output)
          (is = 3 (length kept))
          (is = 2 (length removed)))
        (true (probe-file obsolete))
        (true (probe-file (t::sibling-pathname failed ".stderr")))
        (t::prune-runs catalog root :delete t :stream output)
        (true (notany (lambda (path) (search "known" (namestring path))) (t::run-pathnames root)))
        (dolist (path (list latest reference exemplar known known-standard snapshot))
          (true (probe-file path)))
        (dolist (path (list obsolete failed))
          (false (probe-file path))
          (dolist (suffix '(".card.md" ".card.txt" ".stderr" ".evidence/"))
            (false (probe-file (t::sibling-pathname path suffix)))))
        (multiple-value-bind (kept removed) (t::prune-runs catalog root :stream output)
          (is = 3 (length kept))
          (false removed))))))

(defun prune-layout-fixture (root)
  (let ((catalog (report-catalog)))
    (report-save-run root (report-run catalog "xterm-102" "1") "older")
    (report-save-run root (report-run catalog "xterm-102" "2") "newer")
    (t::write-text-file (merge-pathnames "results/acquisitions.lisp" root) "")
    catalog))

(defun bundle-prune-fixture (root)
  (let ((results (merge-pathnames "results/" root)))
    (evidence-tool results "pack" "--all" "--no-dict")
    (evidence-tool results "materialize")
    (is eq :bundled (t::results-layout results))))

(defun report-results-snapshot (results)
  (labels ((entries (directory)
             (append (list (enough-namestring directory results))
                     (loop for path in (uiop:directory-files directory)
                           collect (list (enough-namestring path results) (t::raw-file-sha256 path)))
                     (mapcan #'entries (uiop:subdirectories directory)))))
    (sort (entries results) #'string< :key (lambda (entry) (if (consp entry) (first entry) entry)))))

(define-test failed-run-preserves-bundled-results
  :parent "report"
  (with-results-directory (root)
    (let* ((results (merge-pathnames "results/" root))
           (scratch (merge-pathnames "scratch/" root))
           (missing (merge-pathnames "not-a-catalog-subject/" scratch))
           (readme (merge-pathnames "output/README.md" root))
           (args '("run" "--standard" "ecma-48" "--subject" "not-a-catalog-subject"))
           (t::*catalog-root* (fixture-root))
           (t::*core-source-root* root)
           (*standard-output* (make-broadcast-stream))
           (*error-output* (make-string-output-stream)))
      (uiop:copy-file (asdf:system-relative-pathname "ttest" "scripts/evidence.py")
                      (ensure-directories-exist (merge-pathnames "scripts/evidence.py" root)))
      (prune-layout-fixture root)
      (bundle-prune-fixture root)
      (let ((before (report-results-snapshot results)))
        (with-run-environment ("TTEST_RUN_DIR" (namestring scratch))
          (is = 2 (t:main args))
          (let ((message (get-output-stream-string *error-output*)))
            (true (search (namestring missing) message))
            (true (search "outside results/" message)))
          (let ((failures (uiop:directory-files missing "*.error.txt")))
            (is = 1 (length failures))
            (true (and failures (search "not-a-catalog-subject" (uiop:read-file-string (first failures))))))
          (is equal before (report-results-snapshot results))
          (is = 0 (t:main (list "report" "--out" (namestring readme))))
          (true (probe-file readme))
          (get-output-stream-string *error-output*)
          (let ((explicit (merge-pathnames "results/explicit.lisp" root)))
            (is = 2 (t:main (append args (list "--out" (namestring explicit)))))
            (true (probe-file (t::sibling-pathname explicit ".error.txt")))
            (false (search "outside results/" (get-output-stream-string *error-output*)))))))))

(define-test bundled-prune-matches-plain-plan
  :parent "report"
  (with-results-directory (root)
    (let ((catalog (prune-layout-fixture root)))
      (flet ((plan ()
               (let ((stream (make-string-output-stream)))
                 (append (multiple-value-list (t::prune-runs catalog root :stream stream))
                         (list (get-output-stream-string stream))))))
        (let ((plain (plan)))
          (is equal '(("results/xterm-102/newer.lisp") ("results/xterm-102/older.lisp"))
              (subseq plain 0 2))
          (bundle-prune-fixture root)
          (is equal plain (plan)))))))

(define-test bundled-prune-checks-materialization-once-per-command
  :parent "report"
  (with-results-directory (root)
    (let ((catalog (prune-layout-fixture root))
          (verify (symbol-function 't::verify-materialized-results))
          (checks 0)
          (t::*read-memo* nil))
      (bundle-prune-fixture root)
      (unwind-protect
           (progn
             (setf (symbol-function 't::verify-materialized-results)
                   (lambda (results)
                     (incf checks)
                     (funcall verify results)))
             (loop for total from 1 to 2 do
               (t::prune-runs catalog root :stream (make-broadcast-stream))
               (is = total checks)))
        (setf (symbol-function 't::verify-materialized-results) verify)))))

(defun bundled-reference-fixture (root)
  (let* ((ids '("h/cursor/first" "h/cursor/second" "h/cursor/third"))
         (file (merge-pathnames "standards/h/behaviours/cursor.lisp" root))
         (forms (mapcar (lambda (id) (behaviour-form id :status :verified)) ids))
         (catalog (apply #'catalog-of
                         (standard-form :h :reference-impl '(:subjects (:sim)))
                         '(subject :id :sim :declared-claims (:h))
                         '(subject :id :xterm-102 :program "xterm")
                         forms)))
    (t::write-data-forms forms file)
    (t::write-text-file (merge-pathnames "results/acquisitions.lisp" root) "")
    (setf (t::catalog-root catalog) root)
    (dolist (id ids)
      (setf (gethash id (t::catalog-locations catalog)) file))
    (flet ((save-unpinned-run (name ids)
             (let ((run (t::make-run :id name :subject "sim" :standard-id "h"
                                     :results (loop for id in ids collect
                                                (t::make-result :test-id (concatenate 'string id "#one")
                                                                :behaviour-id id :subject "sim" :run-id name
                                                                :outcome :pass :tier 1 :observed '(:cursor 1 1))))))
               (report-save-run root run name)
               run)))
      (save-unpinned-run "older" (list (first ids)))
      (let ((run (save-unpinned-run "newer" ids)))
        (setf (t::catalog-verifications catalog)
              (loop for id in ids
                    collect (t::make-verification-record
                             :behaviour id :standard "h" :status :verified :source-audit '(:result :confirmed)
                             :reference (append '((:subject "sim" :run "newer" :outcome :pass :tier 1)
                                                  (:subject "xterm-102" :run "unavailable-glyph-reference"
                                                   :outcome :pass :tier 4 :glyph-anchor t))
                                                (when (equal id (first ids))
                                                  '((:subject "sim" :run "older" :outcome :pass :tier 1
                                                     :superseded-by "newer")))))))
        (bundle-prune-fixture root)
        (values catalog run)))))

(define-test bundled-reference-phases-check-materialization-once
  :parent "report"
  (with-results-directory (root)
    (multiple-value-bind (catalog run) (bundled-reference-fixture root)
      (let ((verify (symbol-function 't::verify-materialized-results))
            (stamp (merge-pathnames "results/.materialized" root))
            (replacement (merge-pathnames "results/.materialized-next" root))
            (checks 0)
            (t::*read-memo* nil))
        (unwind-protect
             (progn
               (setf (symbol-function 't::verify-materialized-results)
                     (lambda (results)
                       (incf checks)
                       (funcall verify results)))
               (let ((score (t::score-run run catalog)))
                 (is equal '(:awaiting-reverification :awaiting-reverification :awaiting-reverification)
                     (mapcar (lambda (entry) (getf entry :status)) (getf score :behaviours))))
               (is = 1 checks "score-run")
               (let ((before checks))
                 (t::check-catalog catalog)
                 (is = 1 (- checks before) "check-catalog"))
               (let ((identity (t::memo-file-identity stamp))
                     (before checks))
                 (uiop:copy-file stamp replacement)
                 (uiop:rename-file-overwriting-target replacement stamp)
                 (false (equal identity (t::memo-file-identity stamp)))
                 (t::check-catalog catalog)
                 (is = 1 (- checks before) "check-catalog after stamp replacement")))
          (setf (symbol-function 't::verify-materialized-results) verify))))))

(define-test animated-import-preserves-metadata-and-old-files
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-anim"))
           (library (merge-pathnames "library/" root))
           (directory (merge-pathnames "ecma-48/cursor/cup/" library))
           (result (first (t::behaviour-results run "ecma-48/cursor/cup")))
           (item (list :kind :gif :path "blink.gif" :poster "poster.png"
                       :animation (animation-sample-analysis))))
      (setf (t::result-evidence result) (list item))
      (report-write-octets (merge-pathnames "exemplar.png" directory) (report-octets 42))
      (report-write-octets (merge-pathnames "blink.gif" root) (report-octets 1 2))
      (true (getf (t::import-exemplar run root "ecma-48/cursor/cup" nil nil result library) :problem))
      (true (probe-file (merge-pathnames "exemplar.png" directory)))
      (report-write-octets (merge-pathnames "poster.png" root) (report-octets 3 4))
      (let* ((import (t::import-exemplar run root "ecma-48/cursor/cup" nil nil result library))
             (copied (first (getf import :files))))
        (is equal "exemplar.gif" (getf copied :path))
        (is equal "exemplar-poster.png" (getf copied :poster))
        (is equal (getf item :animation) (getf copied :animation))
        (true (probe-file (merge-pathnames "exemplar-poster.png" directory)))
        (is equal (list copied) (getf (t::read-exemplar-provenance library "ecma-48/cursor/cup" nil) :evidence))))))

(defparameter *report-crt-caveat*
  "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")

(defun report-simulator-environment (package)
  (list :schema 1 :terminal :vt100 :version package
        :package-store (format nil "/nix/store/7qvhh6w1bjzfscz24fi0h7mfvwc8y99m-~A" package)
        :render-profile :m4-glyph))

(defun report-simulator-import (root library environment &optional (caveat *report-crt-caveat*))
  (let* ((catalog (report-catalog))
         (run (report-run catalog "terminal-simulator-vt100" "2026-12-03T035538Z-b3b4"))
         (result (first (t::behaviour-results run "ecma-48/cursor/cup"))))
    (setf (t::result-evidence result) '((:kind :png :path "still.png"))
          (t::run-environment run) environment)
    (report-write-octets (merge-pathnames "still.png" root) (report-octets 137 80 78 71))
    (t::import-exemplar run root "ecma-48/cursor/cup" nil
                        (list :system :terminal-simulator-vt100 :caveat caveat) result library)
    (t::read-exemplar-provenance library "ecma-48/cursor/cup")))

(defun report-exemplar-page (spec provenance)
  (t::render-markdown
   (t::make-document :blocks (t::exemplar-blocks (report-catalog) spec provenance "alt" "ecma-48/cursor/cup" nil))
   '("library" "ecma-48" "cursor" "cup")))

(define-test flat-simulator-exemplar-takes-render-route-caveat
  :parent "report"
  (with-results-directory (root)
    (let* ((library (merge-pathnames "library/" root))
           (spec (list :system :terminal-simulator-vt100 :caveat *report-crt-caveat*))
           (provenance (report-simulator-import
                        root library (report-simulator-environment "terminal-simulator-flat-0-unstable-2024-03-03")))
           (flat (concatenate 'string
                              "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. "
                              t::*flat-simulator-caveat*))
           (page (report-exemplar-page spec provenance)))
      (is eq :flat-simulator (getf provenance :render-route))
      (is equal flat (getf provenance :render-route-caveat))
      (is equal *report-crt-caveat* (getf provenance :caveat))
      (true (search (format nil "*Caveat:* ~A" flat) page))
      (false (search "curved and glows" page))
      (let ((copy (merge-pathnames "copy/" root)))
        (t::write-data-forms (list (cons 't::exemplar provenance))
                             (ensure-directories-exist (merge-pathnames "ecma-48/cursor/cup/exemplar.lisp" copy)))
        (is equal provenance (t::read-exemplar-provenance copy "ecma-48/cursor/cup"))
        (is equal page (report-exemplar-page spec (t::read-exemplar-provenance copy "ecma-48/cursor/cup")))))))

(define-test crt-and-other-routes-keep-catalog-caveat
  :parent "report"
  (dolist (environment (list nil
                             (report-simulator-environment "terminal-simulator-0-unstable-2024-03-03")
                             (list* :render-profile :m3-static
                                    (report-simulator-environment "terminal-simulator-flat-0-unstable-2024-03-03"))
                             (list* :package-store "/nix/store/7qvhh6w1bjzfscz24fi0h7mfvwc8y99m-terminal-simulator-0-unstable-2024-03-03"
                                    (report-simulator-environment "terminal-simulator-flat-0-unstable-2024-03-03"))
                             (list* :package-store "/nix/store/7qvhh6w1bjzfscz24fi0h7mfvwc8y99m-other-terminal-simulator-flat-0-unstable-2024-03-03"
                                    (report-simulator-environment "terminal-simulator-flat-0-unstable-2024-03-03"))
                             (list* :package-store "/nix/store/7qvhh6w1bjzfscz24fi0h7mfvwc8y99m-other/lib/test-terminal-simulator-flat-0-unstable-2024-03-03"
                                    (report-simulator-environment "terminal-simulator-flat-0-unstable-2024-03-03"))
                             (list* :terminal :xterm
                                    (report-simulator-environment "terminal-simulator-flat-0-unstable-2024-03-03"))))
    (with-results-directory (root)
      (let* ((library (merge-pathnames "library/" root))
             (provenance (report-simulator-import root library environment)))
        (false (member :render-route provenance))
        (false (member :render-route-caveat provenance))
        (is equal *report-crt-caveat* (getf provenance :caveat))
        (true (search (format nil "*Caveat:* ~A" *report-crt-caveat*)
                      (report-exemplar-page (list :system :terminal-simulator-vt100 :caveat *report-crt-caveat*)
                                            provenance)))))))

(define-test exemplar-without-render-route-renders-as-before
  :parent "report"
  (let ((legacy '(:system :terminal-simulator-vt100 :run "2026-11-15T221032Z-3803" :test "a#demo" :outcome :pass
                  :captured-at "2026-11-15T22:10:32Z" :caveat "Recorded caveat." :evidence ((:kind :png :path "exemplar.png"))))
        (spec (list :system :terminal-simulator-vt100 :caveat *report-crt-caveat*)))
    (is equal (report-exemplar-page spec legacy)
        (report-exemplar-page spec (append legacy (list :render-route nil))))
    (true (search (format nil "*Caveat:* ~A~%" *report-crt-caveat*) (report-exemplar-page spec legacy)))
    (true (search "*Caveat:* Recorded caveat." (report-exemplar-page '(:system :terminal-simulator-vt100) legacy)))
    (true (search "*Caveat:* Gap caveat."
                  (report-exemplar-page '(:gap "No capture." :caveat "Gap caveat.")
                                        (append legacy (list :render-route-caveat "Flat.")))))))

(define-test render-route-caveat-replaces-only-the-crt-sentence
  :parent "report"
  (is equal (format nil "Genuine firmware. ~A Not the standard." t::*flat-simulator-caveat*)
      (t::render-route-caveat :flat-simulator
                              "Genuine firmware. Its CRT effect curves and glows slightly. Not the standard."))
  (is equal (format nil "Known discrepancy. ~A" t::*flat-simulator-caveat*)
      (t::render-route-caveat :flat-simulator "Known discrepancy."))
  (is equal t::*flat-simulator-caveat* (t::render-route-caveat :flat-simulator nil))
  (false (t::render-route-caveat nil *report-crt-caveat*)))

(define-test animated-demo-refuses-still-and-no-change
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (behaviour (t::find-behaviour catalog "ecma-48/cursor/cup"))
           (demo (find :demo (t::behaviour-tests behaviour) :key #'t::ttest-case-slug))
           (run (report-run catalog "xterm-102" "animated-demo"))
           (result (report-find-result run "ecma-48/cursor/cup#demo"))
           (library (merge-pathnames "library/" root))
           (old (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library)))
      (setf (t::ttest-case-slug demo) :blink-demo
            (t::ttest-case-id demo) "ecma-48/cursor/cup#blink-demo"
            (t::result-test-id result) "ecma-48/cursor/cup#blink-demo"
            (t::ttest-case-setup demo)
            '((:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (20 30 80 16))))
            (t::ttest-case-steps demo) nil)
      (true (t::demo-test-p demo))
      (is eq demo (t::animated-demo-test behaviour nil))
      (report-write-octets old (report-octets 42))
      (dolist (evidence (list '((:kind :png :path "still.png"))
                             (list (list :kind :gif :path "blink.gif" :poster "poster.png"
                                         :animation (animation-sample-analysis :no-change)))))
        (setf (t::result-evidence result) evidence)
        (let* ((path (report-save-run root run "run-anim"))
               (import (find "ecma-48/cursor/cup" (t::import-exemplars catalog path library)
                             :key (lambda (item) (getf item :behaviour)) :test #'equal)))
          (true (search "verified GIF" (getf import :problem)))
          (true (probe-file old))))
      (true (search "Stale exemplar"
                    (t::render-markdown
                     (t::make-document :blocks
                                       (t::exemplar-blocks catalog '(:system :xterm-102)
                                                           '(:system :xterm-102 :evidence ((:kind :png :path "old.png")))
                                                           "Blink" "ecma-48/cursor/cup" nil)) nil))))))

(define-test evidence-retention)

(define-test baseline-replay-retention
  :parent evidence-retention
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (first (report-run catalog "xterm-102" "2026-11-15T090000Z-first"))
           (second (report-run catalog "xterm-102" "2026-11-15T100000Z-second"))
           (latest (report-run catalog "xterm-102" "2026-11-15T120000Z-latest"))
           (hash (make-string 64 :initial-element #\a))
           (baseline-dir (merge-pathnames "goldens/xterm/fixture/" root))
           (media (merge-pathnames "baseline.png" baseline-dir)))
      (setf (t::result-evidence (first (t::run-results first)))
            (list (list :kind :png :path "first.png"
                        :repeat (list :run (t::run-id second) :test "fixture" :hash hash))))
      (report-save-run root first "first")
      (report-save-run root second "second")
      (report-save-run root latest "latest")
      (report-write-octets media (report-octets 1 2 3))
      (t::write-data-forms
       (list (list 't::golden :schema 1 :subject "xterm-102" :environment-id hash
                   :behaviour "ecma-48/cursor/cup" :test "fixture" :snapshot "demo"
                   :method :rgba-exact :region '(:cells 1 1 1 1) :file "baseline.png"
                   :sha256 (t::media-sha256 media) :pixels-sha256 hash :source-hash hash
                   :source-runs (list (t::run-id first) (t::run-id second))
                   :review '(:source-citation "fixture" :reviewer "fixture" :observation "stable" :date "2026-11-16")
                   :purpose :regression))
       (merge-pathnames "baseline.lisp" baseline-dir))
      (t::write-data-forms '((t::e2e-complete :schema 1))
                           (merge-pathnames "results/xterm-102/first.lisp.complete.lisp" root))
      (is = 3 (length (t::run-pathnames root)))
      (multiple-value-bind (kept removed) (t::run-prune-plan catalog root)
        (is = 3 (length kept))
        (is equal nil removed))
      (delete-file (merge-pathnames "baseline.lisp" baseline-dir))
      (setf (t::result-evidence (first (t::run-results latest)))
            (list (list :kind :png :path "latest.png"
                        :repeat (list :run (t::run-id first) :test "fixture" :hash hash))))
      (t::write-run latest (report-run-path root "xterm-102" "latest"))
      (multiple-value-bind (kept removed) (t::run-prune-plan catalog root)
        (is = 3 (length kept))
        (is equal nil removed))
      (delete-file (report-run-path root "xterm-102" "second"))
      (fail (t::run-prune-plan catalog root)))))

(define-test evidence-storage-admission
  :parent evidence-retention
  (true (t::check-storage-admission (* 100 1024 1024) t::*site-byte-limit*))
  (fail (t::check-storage-admission (1+ (* 100 1024 1024)) 0))
  (fail (t::check-storage-admission 0 (1+ t::*site-byte-limit*)))
  (fail (t::check-storage-admission nil 0))
  (with-results-directory (root)
    (let ((file (merge-pathnames "too-large.png" root)))
      (ensure-directories-exist file)
      (with-open-file (stream file :direction :output :element-type '(unsigned-byte 8))
        (file-position stream 262144)
        (write-byte 0 stream))
      (fail (t::check-media-budget file :png)))))

(define-test cross-check-cannot-import-original
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-fixture"))
           (library (merge-pathnames "library/" root))
           (old (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library)))
      (setf (t::standard-reference-impl (t::find-standard catalog "ecma-48"))
            '(:subjects () :unavailable-reference "Origin adapter unavailable" :cross-check ("xterm-102")))
      (report-write-octets old (report-octets 1 2 3))
      (let* ((path (report-save-run root run "run"))
             (imports (t::import-exemplars catalog path library))
             (refused (find "ecma-48/cursor/cup" imports :key (lambda (item) (getf item :behaviour)) :test #'equal)))
        (true (search "origin reference is unavailable" (getf refused :problem)))
        (is equalp (report-octets 1 2 3) (report-read-octets old))))))

(define-test unicode-width-summary-export
  :parent "report"
  (let* ((pass (t::make-result :test-id "wcwidth-spec/width/narrow#one"
                             :expected '(:width :sample :u000041 :advance 1)
                             :observed '(:width :sample :u000041 :advance 1 :mode-2027 3)
                             :outcome :pass))
         (missing (t::make-result :test-id "wcwidth-spec/width/narrow#two"
                                :expected '(:width :sample :u000042 :advance 1)
                                :observed '(:width :sample :u000042 :advance nil :mode-2027 :unknown)
                                :outcome :unobservable))
         (summary (t::unicode-width-summary (list pass pass missing))))
    (is = 2 (getf summary :selected))
    (is = 2 (length (getf summary :measurements)))
    (is eq :unknown (getf summary :terminal-unicode))
    (is = 286 (getf summary :eligible))
    (is = 44 (getf summary :oracle-only))
    (true (getf summary :ucd-files))
    (let ((ascii (find "ASCII" (getf summary :categories) :test #'equal
                       :key (lambda (item) (getf item :category)))))
      (is = 1 (getf ascii :agreement))
      (is = 1 (getf ascii :observed))
      (is = 2 (getf ascii :selected)))
    (uiop:with-temporary-file (:pathname path)
      (t::write-unicode-width-summary (list pass missing) path)
      (with-open-file (stream path)
        (let ((*read-eval* nil))
          (is equal summary (read stream))
          (is eq :eof (read stream nil :eof)))))))

(define-test unicode-width-summary-keeps-expectation-profiles
  :parent "report"
  (let* ((wcwidth (t::make-result :test-id "wcwidth-spec/width/marks#u000061-000301-000308"
                                 :expected '(:width :sample :u000061-000301-000308 :advance 1)
                                 :observed '(:width :advance 1 :mode-2027 2) :outcome :pass))
         (core (t::make-result :test-id "terminal-unicode-core/width/clusters#scored"
                              :expected '(:width :sample :u000061-000301-000308 :advance 1)
                              :observed '(:width :advance 2 :mode-2027 1) :outcome :fail))
         (summary (t::unicode-width-summary (list wcwidth core wcwidth))))
    (is = 2 (getf summary :selected))
    (is = 2 (length (getf summary :measurements)))
    (is equal '("terminal-unicode-core" "wcwidth-spec")
        (mapcar (lambda (item) (getf item :standard)) (getf summary :measurements)))
    (is equal '(:fail :pass)
        (mapcar (lambda (item) (getf item :outcome)) (getf summary :measurements)))
    (true (every (lambda (item) (= 1 (getf item :selected))) (getf summary :categories)))
    (is equal summary (t::unicode-width-summary (list core wcwidth)))))

(define-test unicode-width-summary-keeps-precondition-failures
  :parent "report"
  (let* ((catalog (t::load-catalog))
         (case (first (t::behaviour-tests
                        (t::find-behaviour catalog "terminal-unicode-core/width/clusters"))))
         (result (t::run-case (make-fake-session) case '(:geometry (24 80))))
         (summary (t::unicode-width-summary (list result))))
    (is eq :unobservable (t::result-outcome result))
    (false (eq :width (first (t::result-expected result))))
    (is = 1 (getf summary :selected))
    (is = 1 (length (getf summary :measurements)))
    (let ((page (t::render-markdown
                 (t::make-document :blocks (t::acquisition-width-blocks (list result) catalog)) nil)))
      (true (search "44 are oracle-only" page))
      (true (search "0 / 0 | 0 / 1" page)))
    (true (every (lambda (item) (and (= 1 (getf item :selected))
                                    (zerop (getf item :observed))
                                    (zerop (getf item :agreement))))
                 (getf summary :categories)))))

(define-test unicode-width-summary-numerical-agreement-and-duplicate-order
  :parent "report"
  (let* ((pass (t::make-result :test-id "wcwidth-spec/width/narrow#scored"
                              :expected '(:width :sample :u000041 :advance 1)
                              :observed '(:width :advance 1 :mode-2027 2) :outcome :pass))
         (failed (copy-structure pass)))
    (setf (t::result-test-id failed) "wcwidth-spec/width/narrow#demo"
          (t::result-outcome failed) :error)
    (let* ((summary (t::unicode-width-summary (list pass failed)))
           (ascii (find "ASCII" (getf summary :categories) :test #'equal
                        :key (lambda (item) (getf item :category)))))
      (is = 1 (getf summary :selected))
      (is = 1 (getf ascii :agreement))
      (is = 1 (getf ascii :observed))
      (is eq :error (getf (first (getf summary :measurements)) :outcome))
      (is equal summary (t::unicode-width-summary (list failed pass))))
    (setf (t::result-outcome failed) :pass
          (t::result-observed failed) '(:width :advance 1 :mode-2027 :unknown))
    (is equal (t::unicode-width-summary (list pass failed))
              (t::unicode-width-summary (list failed pass)))))

(define-test indexed-acquisition-reachability
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "fixture"))
           (relative "xterm-102/references/fixture/run.lisp")
           (path (merge-pathnames relative (merge-pathnames "results/" root)))
           (index (merge-pathnames "results/acquisitions.lisp" root)))
      (t::write-run run path)
      (let ((link (t::generation-target path root run)))
        (is equal (concatenate 'string "results/" relative) (t::target-path link :markdown))
        (is equal "cards/generations/xterm-102/fixture.txt" (t::target-path link :html)))
      (t::write-data-forms (list (list relative :legacy)) index)
      (is equal "references/fixture/run" (t::reference-run-name path "xterm-102" root))
      (is equal path (t::run-file-for root '(:subject "xterm-102" :run "references/fixture/run")))
      (false (t::run-file-for root '(:subject "xterm-102" :run "../fixture/run")))
      (is equal (list (concatenate 'string "results/" relative))
          (t::prune-runs catalog root :stream (make-broadcast-stream)))
      (t::write-data-forms (list (list relative :pair)) index)
      (fail (t::map-acquisitions root #'list))
      (t::write-data-forms nil index)
      (fail (t::map-acquisitions root #'list)))))

(define-test current-execution-status
  :parent "report"
  (with-results-directory (root)
    (let* ((id "h/cursor/cup") (path "standards/h/behaviours/cursor.lisp")
           (file (merge-pathnames path root))
           (catalog (verification-catalog :verified nil))
           (behaviour (t::find-behaviour catalog id))
           (scope "h"))
      (t::write-text-file file "fixture rule")
      (setf (t::catalog-root catalog) root (gethash id (t::catalog-locations catalog)) file)
      (labels ((vote (subject name pin observed &optional (outcome :pass))
                 (let* ((result (t::make-result :behaviour-id id :test-id "h/cursor/cup#one" :outcome outcome
                                                :tier 1 :observed observed :subject subject :run-id name))
                        (run (t::make-run :id name :subject subject :standard-id "h" :results (list result)
                                          :declaration-scopes (t::declaration-scopes catalog (t::find-subject catalog subject) "h")
                                          :e2e (and pin `(:pins (:catalog ((,path ,pin)))))))
                        (output (report-run-path root subject name)))
                   (t::write-run run output)
                   (when pin (t::e2e-write-completion output name (list (t::result-test-id result))
                                                      (list (file-namestring output))))
                   (list :subject subject :run name :outcome :pass :tier 1)))
               (status (recorded &rest votes)
                 (setf (t::catalog-current-support catalog) nil
                       (t::behaviour-status behaviour) recorded
                       (t::catalog-verifications catalog)
                       (list (t::make-verification-record :behaviour id :standard scope :status recorded
                                                          :source-audit '(:result :confirmed) :reference votes)))
                 (t::effective-status catalog behaviour scope)))
        (let* ((pin (t::e2e-sha256-file file)) (seen '(:cursor 1 1))
               (pass (vote "sim" "current" pin seen))
               (unpinned (vote "sim" "legacy" nil seen))
               (changed (vote "sim" "older" (make-string 64 :initial-element #\0) seen))
               (unexercised (vote "sim" "skipped" pin nil))
               (wrong (vote "sim" "disagrees" pin seen :fail))
               (xterm (vote "xterm-420" "current" pin seen))
               (ghostty (vote "ghostty-vt" "current" pin seen)))
          (is eq :verified (status :verified pass unpinned))
          (is eq :verified-provisional (status :verified-provisional pass))
          (is eq :draft (status :draft pass))
          (dolist (claim '(:verified :verified-provisional))
            (dolist (bad (list unpinned changed unexercised wrong))
              (is eq :awaiting-reverification (status claim bad))))
          (dolist (q1 '("dec-vt102" "dec-vt220"))
            (setf scope q1 (gethash q1 (t::catalog-standards catalog))
                  (t::make-standard :id q1 :reference-impl '(:subjects (:xterm-420) :stand-in t)))
            (is eq :verified (status :verified xterm ghostty))
            (is eq :awaiting-reverification (status :verified xterm))
            (is eq :awaiting-reverification (status :verified ghostty))
            (setf (t::standard-reference-impl (t::find-standard catalog q1))
                  '(:subjects () :unavailable-reference "No original" :cross-check (:ghostty-vt)))
            (is eq :awaiting-reverification (status :verified xterm ghostty)))
          (setf scope "h")
          (t::write-text-file file "changed fixture rule")
          (is eq :awaiting-reverification (status :verified pass)))))))

(defparameter *made-of-term-section*
  "<a id=\"term\"></a>

## Fixture terminal

<sub>`term` · software terminal · draft</sub>

4 behaviours in all, none of its own: all are taken in through the 5 standards below.

ttest runs it as: term-one. This profile includes left, base, alt and extra.

Can also be set to act as other terminals. ttest runs these settings: [left](standards.md#standard-left) (term-two).

Fixture limit sentence.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-term) | 0 |  |
| ↳ [left](standards.md#standard-left)<br><sub>leaves out [base/reports/da](base/reports/da/README.md), replaced by [alt/reports/da](alt/reports/da/README.md) from alt</sub> | 0 |  |
|  ↳ [base](README.md#base)<br><sub>takes only CUP, DA</sub> | 1 |  |
|  ↳ [mode52](README.md#mode52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 1 |  |
| ↳ [base](README.md#base)<br><sub>takes only CUP, ED</sub> | 1 | 1 |
| ↳ [alt](README.md#alt) | 1 |  |
| ↳ [extra](README.md#extra)<br><sub>only with release 2 or later; not counted in this table</sub> | — |  |

The table leaves out behaviours that apply only to some versions or settings. Counting those, each configuration ttest runs has:

- term-one: 4 behaviours
- term-two: 5 behaviours

Related, not counted above: its documents say it can emulate left.
")

(defparameter *made-of-dec-vt220-section*
  "<a id=\"dec-vt220\"></a>

## DEC VT220 (DEC Level 2)

<sub>`dec-vt220` · hardware terminal · draft</sub>

164 behaviours in all: 32 of its own and 132 taken in through the 5 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt220) | 32 |  |
| ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|  ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|   ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|   ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 5 functions: ICH, ECH, DCS, ST, SGR</sub> | 3 | 5 |
| ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: LS2, LS3, LS1R, LS2R, LS3R</sub> | 0 | 2 |
")

(defun made-of-page-catalog ()
  (catalog-of (standard-form :base)
              (behaviour-form "base/cursor/cup" :name "CUP")
              (behaviour-form "base/erase/ed" :name "ED")
              (behaviour-form "base/reports/da" :name "DA")
              (standard-form :alt)
              (behaviour-form "alt/reports/da" :name "DA" :alternative-to "base/reports/da")
              (standard-form :mode52)
              (behaviour-form "mode52/cursor/home" :name "HOME")
              (standard-form :extra)
              (behaviour-form "extra/g/new" :name "NEW")
              (standard-form :left :includes '((:base :functions (CUP DA))
                                               (:mode52 :under (:mode :decanm :reset)
                                                :enter (:csi "?2" #\l) :exit (:esc #\<))))
              '(standard :id :term :kind :profile :status :draft :name "Fixture terminal"
                :parameters ((:release :type :version))
                :includes ((:left :except (base/reports/da)) (:base :functions (CUP ED)) :alt
                           (:extra :when (>= :release "2")))
                :emulates (:left))
              '(standard :id :wo :kind :hardware :status :draft :name "Fixture without"
                :includes ((:left :without (:mode52))))
              '(subject :id :term-one :config (:claim-bindings ((:term :release "1"))))
              '(subject :id :term-two :config (:claim-bindings ((:term :release "2"))))))

(defun made-of-section (markdown id)
  (let* ((start (search (format nil "<a id=\"~A\"></a>" id) markdown))
         (end (search (format nil "~%<a id=\"") markdown :start2 (1+ start))))
    (subseq markdown start end)))

(define-test made-of-page
  :parent "report"
  (let* ((catalog (made-of-page-catalog))
         (t::*persona-subjects* '(("term" :default ("term-one") :configured (("term-two" . "left"))
                                   :limit "Fixture limit sentence.")))
         (document (t::made-of-document catalog '()))
         (markdown (t::render-markdown document '("library")))
         (html (t::site-page document '("library") "abc1234" :current :terminals)))
    (is string= "Terminals" (t::document-title document))
    (is string= *made-of-term-section* (made-of-section markdown "term"))
    (true (search "| [Fixture without](#wo) | 2 |" markdown))
    (true (search "<sub>leaves out whatever comes through mode52</sub> | 0 |" markdown))
    (true (search "<a href=\"made-of.html\" aria-current=\"page\">Terminals</a>" html))
    (true (search "<table class=\"matrix\">" html))
    (true (search "<span class=\"col-label\" title=\"base\">base</span>" html))
    (true (search "href=\"standards.html#standard-left\"" html))
    (let ((standards (t::standards-document catalog)))
      (true (search "id=\"standard-left\"" (t::render-html-body standards '("library"))))
      (true (search "id=\"standard-left\"" (t::render-markdown standards '("library")))))
    (let ((ids (loop for start = (search " id=\"" html) then (search " id=\"" html :start2 (1+ start))
                     while start
                     collect (subseq html (+ start 5) (position #\" html :start (+ start 5))))))
      (loop for start = (search "href=\"#" html) then (search "href=\"#" html :start2 (1+ start))
            while start
            do (let ((fragment (subseq html (+ start 7) (position #\" html :start (+ start 7)))))
                 (true (member fragment ids :test #'string=) "#~A has no target" fragment))))))

(define-test made-of-live-dec-vt220
  :parent "report"
  (let* ((catalog (t::load-catalog))
         (markdown (t::render-markdown (t::made-of-document catalog '()) '("library"))))
    (is string= *made-of-dec-vt220-section* (made-of-section markdown "dec-vt220"))
    (let ((linux (made-of-section markdown "linux-console")))
      (dolist (line '("linux-console-5.15: 126 behaviours" "linux-console-6.16: 129 behaviours"
                      "linux-console-6.18: 132 behaviours" "linux-console-7.1: 134 behaviours"))
        (true (search line linux) "~A" line)))
    (false (search "each scored on its own" (made-of-section markdown "linux-console")))
    (true (search "it adopts xterm mouse, alt screen (with kernel 6.18 or later) and bracketed paste (with kernel 6.16 or later); it deliberately differs from"
                  (made-of-section markdown "linux-console")))
    (true (search "6 behaviours, all its own; the 3 standards below add nothing."
                  (made-of-section markdown "plan9-rio-text")))
    (let ((xterm (made-of-section markdown "xterm-terminal")))
      (true (search "Can also be set to act as other terminals. ttest runs these settings: [VT102](#dec-vt102) (xterm VT102); [VT220](#dec-vt220) (xterm VT220, xterm VT220 (8-bit), xterm VT220 (German), xterm VT220 (UDK)); [VT320](#dec-vt320) (xterm VT320); [VT520](#dec-vt520) (xterm VT520, xterm VT525)."
                    xterm))
      (true (search "its documents say it can emulate VT52, VT100, VT102," xterm))
      (true (search "replaced by [Three numbers in xterm's model and version answer](xterm/queries/da2-has-three-parameters/README.md) from xterm own"
                    xterm)))
    (true (search "its VT base, is not yet audited" (made-of-section markdown "kitty-terminal")))
    (dolist (raw '("(&gt;" "(>" ":kernel" "(= "))
      (false (search raw markdown) "~A" raw))))

(define-test made-of-condition-text
  :parent "report"
  (is string= "with kernel 6.18 or later" (t::made-of-condition-text '(>= :kernel "6.18")))
  (is string= "with kernel earlier than 6.16" (t::made-of-condition-text '(< :kernel "6.16")))
  (is string= "with kernel later than 6" (t::made-of-condition-text '(> :kernel 6)))
  (is string= "with kernel 7.1 or earlier" (t::made-of-condition-text '(<= :kernel "7.1")))
  (is string= "with text fixture plan9port" (t::made-of-condition-text '(= :text-fixture "plan9port")))
  (is string= "with era other than late" (t::made-of-condition-text '(/= :era "late")))
  (is string= "with kernel 6.16 or later and with kernel earlier than 7.1"
      (t::made-of-condition-text '(and (>= :kernel "6.16") (< :kernel "7.1"))))
  (is string= "with era early or with kernel 7.1 or later"
      (t::made-of-condition-text '(or (= :era "early") (>= :kernel "7.1"))))
  (is string= "when (not (= :era \"late\"))" (t::made-of-condition-text '(not (= :era "late"))))
  (is string= "when (< :low :kernel :high)" (t::made-of-condition-text '(< :low :kernel :high))))

(define-test "unobservable census distinguishes scopes and rejects unknown reasons" :parent "report"
  (let* ((root #P"/fixture/")
         (result (t::make-result :test-id "ecma-48/edit/ich#fixture" :outcome :unobservable
                                 :note "no route: needs one of :grid"))
         (entry (list :id "ecma-48/edit/ich" :outcome :unobservable :results (list result)))
         (cards (loop for (standard level) in '(("ecma-48" 1) ("dec-vt220" 2))
                      for source = (list :run (t::make-run :subject "fixture" :standard-id standard :max-level level)
                                         :path (merge-pathnames "results/fixture/run.lisp" root))
                      collect (list :score (list :behaviours (list (list* :source source entry)))))))
    (let ((output (make-string-output-stream)) (summary (make-string-output-stream)))
      (is = 0 (t::write-unobservable-census cards root output summary))
      (let ((text (get-output-stream-string output)))
        (true (search (format nil "ecma-48~C1" #\Tab) text))
        (true (search (format nil "dec-vt220~C2" #\Tab) text))
        (true (search (format nil "GRID~Cno-screen-readback" #\Tab) text)))
      (true (search "1 current pairs; 2 card scopes; 0 unclassified rows" (get-output-stream-string summary))))
    (setf (t::result-note result) "unknown observation failure")
    (let ((output (make-string-output-stream)) (summary (make-string-output-stream)))
      (is = 1 (t::write-unobservable-census cards root output summary))
      (true (search "unknown observation failure" (get-output-stream-string output)))
      (true (search "2 unclassified rows" (get-output-stream-string summary))))))

(define-test "legacy diagnostics do not manufacture a reason from a substring" :parent "report"
  (dolist (note '("no route: needs one of :gridiron" "terminfo loaded; observation failure unknown"
                  "ASCII control start CPR missing or not at anchor"))
    (false (t::effective-unobservable-reason (t::make-result :outcome :unobservable :note note))))
  (is eq :reply-silent (first (t::effective-unobservable-reason
                               (t::make-result :outcome :unobservable :note "sample ending CPR missing")))))

(define-test "blocked demo diagnostics stay out of the public explanation" :parent "report"
  (let* ((entry '(:unmet-assumptions ((:id "upstream" :plain-title "upstream" :outcome :fail))))
         (result (t::make-result :test-id "example#demo" :outcome :unobservable
                                 :note "assumes upstream, which came out fail; no route: needs one of :grid"))
         (blocks (prin1-to-string (t::unscored-blocks entry (list result)))))
    (true (search "upstream" blocks))
    (false (search "no route" blocks))))

(define-test glyph-demo-presentation-picture
  :parent "report"
  (flet ((paths (items) (mapcar (lambda (item) (getf item :path)) items))
         (result (id captures evidence &optional (strip "c/strip.png"))
           (t::make-result :test-id id :outcome :pass :conformance '(:outcome :pass :tier 4)
                           :observed (list* :glyph :strip strip :anchored t :blocks '((:decision :pass))
                                            (list :captures captures))
                           :evidence evidence)))
    (let* ((captures '((:frame :s0 :path "c/s0.png") (:frame :s1 :path "c/s1.png") (:frame :s2 :path "c/s2.png")))
           (evidence (mapcar (lambda (path) (list :kind :png :path path)) '("c/s0.png" "c/s1.png" "c/s2.png" "c/strip.png")))
           (default (list :kind :png :path (format nil "c/~A.png" (t::file-name-safe (t::evidence-stem "fixture/a/b#demo" nil)))))
           (demo (result "fixture/a/b#demo" captures evidence))
           (scored (result "fixture/a/b#cell" captures evidence))
           (late (result "fixture/a/b#demo" (list (first captures) (third captures))
                         (list (first evidence) (third evidence) (fourth evidence))))
           (fallback (result "fixture/a/b#demo" (list (first captures)) (list (first evidence) default) nil))
           (plain (t::make-result :test-id "fixture/a/b#demo" :evidence (list default))))
      (is eq (second evidence) (t::glyph-demo-scene-item demo))
      (false (t::glyph-demo-scene-item scored))
      (is equal '("c/s1.png") (paths (t::presentation-evidence demo)))
      (is equal '("c/s1.png") (paths (t::presentation-evidence scored)))
      (is equal '() (t::presentation-evidence late))
      (is equal (list (getf default :path)) (paths (t::presentation-evidence fallback)))
      (is equal (list default) (t::presentation-evidence plain))
      (is eq demo (t::demo-result (list scored demo)))
      (false (t::demo-result (list late)))
      (let* ((blocks (t::evidence-blocks (list demo) "Fixture" nil "results/x/"))
             (images (remove :image blocks :key #'first :test-not #'eq)))
        (is equal '("c/s1.png" "c/strip.png") (mapcar (lambda (block) (third (second block))) images))
        (true (search "just before ttest added" (prin1-to-string (first images))))
        (is = 3 (let ((text (prin1-to-string blocks)))
                  (loop for start = 0 then (1+ position)
                        for position = (search "(:THUMBNAIL " text :start2 start)
                        while position count t))))
      (let ((blocks (t::evidence-blocks (list scored) "Fixture" nil "results/x/")))
        (is equal '("c/strip.png") (mapcar (lambda (block) (third (second block)))
                                           (remove :image blocks :key #'first :test-not #'eq))))
      (let ((blocks (t::evidence-blocks (list late) "Fixture" nil "results/x/")))
        (is equal '("c/strip.png") (mapcar (lambda (block) (third (second block)))
                                           (remove :image blocks :key #'first :test-not #'eq)))))))

(defun decided-fixture-run (catalog behaviour role fault &key (drop "a/keys/family#f3") config scopes stale-policy)
  (let* ((run (coverage-role behaviour role fault))
         (subject (t::find-subject catalog "s")))
    (setf (getf (t::subject-config subject) :e2e-adapter) :rio)
    (let* ((path "src/e2e/adapters/rio.lisp")
           (sources (list (list path (if stale-policy (make-string 64 :initial-element #\0)
                                         (t::media-sha256 (merge-pathnames path (t::system-root)))))))
           (revision (t::canonical-fingerprint sources))
           (policy (t::e2e-portable-policy-data (list :terminal :rio :adapter-rev revision :render-policy (list :sources sources))))
           (digest (t::semantic-config-fingerprint policy)))
      (setf (getf (t::run-e2e run) :fixture-policy) policy)
      (loop for cell on (getf (t::run-e2e run) :instances) for instance = (first cell)
            do (setf (getf (getf instance :e2e) :semantic-config)
                     (list :instance (getf instance :id) :path (format nil "~A.lisp" digest) :sha256 digest)
                     (first cell) (list* :environment (list :terminal :rio :adapter-rev revision :semantic-config-sha256 digest)
                                         instance))))
    (setf (t::run-results run) (remove drop (t::run-results run) :key #'t::result-test-id :test #'equal)
          (getf (t::run-e2e run) :instances) (remove drop (getf (t::run-e2e run) :instances)
                                                     :key (lambda (i) (getf i :case)) :test #'equal)
          (getf (t::run-e2e run) :pins) (list* :config (or config (t::subject-config-pin catalog subject))
                                               (getf (t::run-e2e run) :pins))
          (t::run-declaration-scopes run) (or scopes (t::declaration-scopes catalog subject "a")))
    (when (= role 1)
      (setf (getf (t::run-e2e run) :replay-instances)
            (loop for i in (getf (t::run-e2e run) :instances)
                  collect (format nil "new-repeat~A" (subseq (getf i :id) 3)))))
    run))

(defun decided-fixture-card (catalog root primary repeat)
  (dolist (run (list primary repeat))
    (let ((policy (getf (t::run-e2e run) :fixture-policy)))
      (t::write-data-forms (list policy) (merge-pathnames (format nil "results/s/~A.lisp" (t::semantic-config-fingerprint policy)) root))))
  (let* ((file (merge-pathnames "results/s/new.lisp" root))
         (candidate (t::result-candidate root primary file :catalog catalog :repeat repeat))
         (score (t::current-score catalog (list (cons "a/keys/family" (list* :run primary (t::remove-plist-key candidate :run)))))))
    (values candidate score (t::render-markdown (t::scorecard-document score) '("results" "s")))))

(define-test decided-partial-failure
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (coverage-fixture-catalog))
           (id "a/keys/family")
           (b (gethash id (t::catalog-behaviours catalog))))
      (with-open-file (s (ensure-directories-exist (merge-pathnames "results/s/new.lisp" root)) :direction :output)
        (write-line "new" s))
      (multiple-value-bind (candidate score markdown)
          (decided-fixture-card catalog root (decided-fixture-run catalog b 1 :measured-fail)
                                (decided-fixture-run catalog b 2 :measured-fail))
        (let ((entry (first (getf score :behaviours))))
          (is equal (list id) (getf candidate :incomplete-families))
          (is equal (list id) (getf candidate :decided-failures))
          (is equal '(t t :fail nil) (list (and (getf entry :partial-family) t) (getf entry :decided-failure)
                                          (getf entry :outcome) (t::entry-uncounted-reason entry)))
          (is equal '(1 0 1) (let ((row (first (getf score :provisional))))
                               (list (getf row :fail) (getf row :pass) (getf row :n))))
          (true (search "The newest results recorded outcomes for 1 behaviour: 1 fail." markdown))
          (true (search "both recorded the same failure at a step they did measure" markdown))
          (false (search "not counted" markdown))))
      (multiple-value-bind (candidate score markdown)
          (decided-fixture-card catalog root (decided-fixture-run catalog b 1 nil :drop nil)
                                (decided-fixture-run catalog b 2 :abort :drop nil))
        (is equal (list id) (getf candidate :incomplete-families))
        (is eq :unobservable (getf (first (getf score :behaviours)) :outcome))
        (true (search "not checked yet<sub> · not counted" markdown)))
      (flet ((uncounted (primary repeat label)
               (multiple-value-bind (candidate score markdown) (decided-fixture-card catalog root primary repeat)
                 (let ((entry (first (getf score :behaviours))))
                   (is equal (list id) (getf candidate :incomplete-families) "~A incomplete" label)
                   (is equal '() (getf candidate :decided-failures) "~A decided" label)
                   (is eq :partial-family (t::entry-uncounted-reason entry) "~A reason" label)
                   (is = 0 (getf (first (getf score :provisional)) :n) "~A scored" label)
                   (true (search "The newest results counted 0 behaviours. 1 more was measured only in part and is not counted." markdown) "~A headline" label)
                   (true (search "| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> |" markdown) "~A marker" label)
                   (true (search "this selection does not count toward either whole-rule score" markdown) "~A detail" label)))))
        (let ((stale (decided-fixture-run catalog b 1 :measured-fail))
              (stale-repeat (decided-fixture-run catalog b 2 :measured-fail)))
          (dolist (run (list stale stale-repeat))
            (dolist (instance (getf (t::run-e2e run) :instances))
              (setf (getf (getf instance :e2e) :source-hash) (make-string 64 :initial-element #\0))))
          (uncounted stale stale-repeat "stale case"))
        (dolist (drop '(nil "a/keys/family#f3"))
          (let ((historical (list :drop drop :stale-policy t :config "previous" :scopes (list (list id "old" "old")))))
            (multiple-value-bind (candidate score)
                (decided-fixture-card catalog root (apply #'decided-fixture-run catalog b 1 :measured-fail historical)
                                      (apply #'decided-fixture-run catalog b 2 :measured-fail historical))
              (is equal (and drop (list id)) (getf candidate :incomplete-families))
              (is equal (and drop (list id)) (getf candidate :decided-failures))
              (is = 1 (getf (first (getf score :provisional)) :fail)))))
        (uncounted (decided-fixture-run catalog b 1 :measured-fail)
                   (decided-fixture-run catalog b 2 :measured-fail :config "other") "different pair pins")
        (let ((repeat (decided-fixture-run catalog b 2 :measured-fail)))
          (setf (getf (getf (car (last (t::result-io (car (last (t::run-results repeat)))))) :data) :actual) #(1))
          (uncounted (decided-fixture-run catalog b 1 :measured-fail) repeat "different failed bytes"))
        (uncounted (decided-fixture-run catalog b 1 :measured-fail) (decided-fixture-run catalog b 2 nil) "repeat passed")
        (let ((undelivered (decided-fixture-run catalog b 1 :measured-fail))
              (repeat (decided-fixture-run catalog b 2 :measured-fail)))
          (dolist (run (list undelivered repeat))
            (let* ((result (find "a/keys/family#f35" (t::run-results run) :key #'t::result-test-id :test #'equal))
                   (chunk (find :action (reverse (t::result-io result)) :key (lambda (c) (first (getf c :data))))))
              (setf (getf (getf (getf chunk :data) :ack) :delivery) nil)))
          (uncounted undelivered repeat "undelivered step"))))))

(define-test decided-failure-and-complete-entry-share-pair-tests
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (coverage-fixture-catalog))
           (id "a/keys/family")
           (b (gethash id (t::catalog-behaviours catalog))))
      (with-open-file (s (ensure-directories-exist (merge-pathnames "results/s/new.lisp" root)) :direction :output)
        (write-line "new" s))
      (flet ((counted (drop mutate)
               (let ((primary (decided-fixture-run catalog b 1 :measured-fail :drop drop))
                     (repeat (decided-fixture-run catalog b 2 :measured-fail :drop drop)))
                 (funcall mutate primary repeat)
                 (multiple-value-bind (candidate score) (decided-fixture-card catalog root primary repeat)
                   (list (and (getf candidate :incomplete-families) t) (and (getf candidate :decided-failures) t)
                         (getf (first (getf score :provisional)) :fail))))))
        (is equal '((nil nil 1) (t t 1))
            (list (counted nil (constantly nil)) (counted "a/keys/family#f3" (constantly nil))))
        (loop for (label mutate)
                in (list (list "primary schema" (lambda (p r) (declare (ignore r)) (setf (getf (t::run-e2e p) :schema) 1)))
                         (list "repeat schema" (lambda (p r) (declare (ignore p)) (setf (getf (t::run-e2e r) :schema) 1)))
                         (list "one replay" (lambda (p r) (declare (ignore r)) (setf (getf (t::run-e2e p) :replays) 1)))
                         (list "not admitted" (lambda (p r) (declare (ignore r)) (setf (getf (t::run-e2e p) :admitted) nil)))
                         (list "primary cleanup" (lambda (p r) (declare (ignore r)) (setf (getf (t::run-e2e p) :cleanup) :failed)))
                         (list "repeat cleanup" (lambda (p r) (declare (ignore p)) (setf (getf (t::run-e2e r) :cleanup) :failed)))
                         (list "no pins" (lambda (p r) (setf (getf (t::run-e2e p) :pins) nil (getf (t::run-e2e r) :pins) nil)))
                         (list "another standard" (lambda (p r) (declare (ignore p)) (setf (t::run-standard-id r) "b")))
                         (list "replay list" (lambda (p r)
                                               (declare (ignore r))
                                               (setf (getf (t::run-e2e p) :replay-instances)
                                                     (butlast (getf (t::run-e2e p) :replay-instances)))))
                         (list "case order" (lambda (p r)
                                              (setf (getf (t::run-e2e r) :instances) (reverse (getf (t::run-e2e r) :instances))
                                                    (getf (t::run-e2e p) :replay-instances)
                                                    (reverse (getf (t::run-e2e p) :replay-instances))))))
              do (is equal '((t nil 0) (t nil 0))
                     (list (counted nil mutate) (counted "a/keys/family#f3" mutate)) label))))))

(define-test decided-failure-is-selected-like-a-complete-entry
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (coverage-fixture-catalog))
           (id "a/keys/family")
           (b (gethash id (t::catalog-behaviours catalog)))
           (file (merge-pathnames "results/s/new.lisp" root))
           (f3 "a/keys/family#f3"))
      (with-open-file (s (ensure-directories-exist file) :direction :output)
        (write-line "new" s))
      (flet ((candidate (name fault drop &optional (mutate #'identity))
               (let ((card (t::result-candidate root (funcall mutate (decided-fixture-run catalog b 1 fault :drop drop)) file
                                                :catalog catalog
                                                :repeat (funcall mutate (decided-fixture-run catalog b 2 fault :drop drop)))))
                 (setf (t::run-id (getf card :run)) name)
                 card))
             (selected (&rest pairs)
               (let ((groups (t::make-id-table)))
                 (setf (gethash id groups) pairs)
                 (second (first (t::current-selections groups))))))
        (let ((failed (candidate "2" :measured-fail f3))
              (complete (candidate "2" nil nil))
              (part (candidate "3" nil f3)))
          (is equal (list (list id) (list id)) (list (getf failed :incomplete-families) (getf failed :decided-failures)))
          (is equal (list (list id) nil) (list (getf part :incomplete-families) (getf part :decided-failures)))
          (is eq failed (selected (list part) (list failed)) "an older decided failure outranks a newer undecided part")
          (is eq complete (selected (list part) (list complete)) "as an older complete entry does")
          (is eq part (selected (list part) (cons failed t)) "a superseded decided failure is not selected")
          (is eq part (selected (list part) (list (candidate "2" nil "a/keys/family#home"))) "undecided parts: the newest")
          (let ((newer (candidate "3" :measured-fail f3)))
            (is eq newer (selected (list newer) (list complete)) "a newer decided failure outranks an older complete entry"))
          (let ((newer (candidate "3" nil nil)))
            (is eq newer (selected (list newer) (list failed)) "a newer complete entry outranks an older decided failure"))
          (let ((errored (candidate "3" :measured-fail "a/keys/family#home"
                                    (lambda (run)
                                      (setf (t::result-outcome (find f3 (t::run-results run) :key #'t::result-test-id :test #'equal))
                                            :error)
                                      run))))
            (is equal (list (list id) nil) (list (getf errored :incomplete-families) (getf errored :decided-failures)))
            (is eq complete (selected (list errored) (list complete)) "a part whose outcome is not a fail is not preferred")))))))

(define-test failing-case-outside-required-rows-decides-nothing
  :parent "report"
  (with-results-directory (root)
    (let* ((recorded (coverage-fixture-catalog))
           (id "a/keys/family")
           (b (gethash id (t::catalog-behaviours recorded)))
           (drop "a/keys/family#home"))
      (with-open-file (s (ensure-directories-exist (merge-pathnames "results/s/new.lisp" root)) :direction :output)
        (write-line "new" s))
      (loop for (required decided reason counted) in '(((:f3 :home :f35) t nil 1) ((:f3 :home) nil :partial-family 0))
            for catalog = (coverage-fixture-catalog required)
            do (multiple-value-bind (candidate score)
                   (decided-fixture-card catalog root (decided-fixture-run recorded b 1 :measured-fail :drop drop)
                                         (decided-fixture-run recorded b 2 :measured-fail :drop drop))
                 (let ((entry (first (getf score :behaviours))))
                   (is equal (list id) (getf candidate :incomplete-families))
                   (is equal (and decided (list id)) (getf candidate :decided-failures))
                   (is equal (list :fail reason counted)
                       (list (getf entry :outcome) (t::entry-uncounted-reason entry)
                             (getf (first (getf score :provisional)) :fail)))))))))

(define-test gaps-page
  :parent "report"
  (let* ((catalog (gap-fixture-catalog))
         (cards (list (gap-card "one" "core" '("core/g/one" :pass) '("wide/g/one" :pass) '("core/g/same" :pass))
                      (gap-card "one" "term" '("core/g/two" :fail :in "term" :partial t :decided-failure t))
                      (gap-card "two" "core" '("core/g/one" :unsupported) '("wide/g/one" :fail) '("core/g/same" :pass))
                      (gap-card "two" "term" '("core/g/two" :pass :in "term"))
                      (gap-card "three" "proto" '("proto/g/one" :pass))
                      (gap-card "two" "proto" '("proto/g/one" :pass))
                      (gap-card "set" "core" '("core/g/one" :fail))
                      (gap-card "engine" "core" '("core/g/one" :fail))))
         (without-clients (t::gaps-document catalog cards))
         (document (t::gaps-document catalog
                                     (list* (gap-card "client-a" "core" '("core/g/one" :fail))
                                            (gap-card "client-a" "client-only" '("client-only/g/one" :pass))
                                            (gap-card "client-b" "client-only" '("client-only/g/one" :pass))
                                            cards)))
         (markdown (t::render-markdown document '("library")))
         (html (t::site-page document '("library") "abc1234" :current :gaps)))
    (is string= "Where terminals disagree" (t::document-title document))
    (true (search "Compared: one, three and two. These are the terminals as they ship, in their default settings. Left out, because they do not show a terminal as it ships:" markdown))
    (true (search "- Set up to act as another terminal, or with a feature switched on: set." markdown))
    (true (search "- Terminal engines run without a window: engine." markdown))
    (true (search "- Connection clients with no screen of their own, checked only for what they send over the connection: client-a and client-b." markdown))
    (false (search "Emulators of hardware terminals" markdown))
    (is equal (remove :table (t::document-blocks without-clients) :key #'first :test-not #'eq)
        (remove :table (t::document-blocks document) :key #'first :test-not #'eq))
    (true (search "A partly measured behaviour can count as a failure if a measured step already proves it fails. It cannot count as a pass." markdown))
    (true (search "Disagreements: 3 behaviours in 2 groups." markdown))
    (true (search "## Core VT: the formal standards and the DEC terminals <sub>2 behaviours</sub>" markdown))
    (true (search "## Unicode character width <sub>1 behaviour</sub>" markdown))
    (true (search "| behaviour | passes | fails or lacks it |" markdown))
    (true (search "| [core/g/one](core/g/one/README.md)<br><sub>`core/g/one`</sub> | [one](../results/one/core.card.md#core-g-one) | [two](../results/two/core.card.md#core-g-one) (not supported) |" markdown))
    (true (search "| [core/g/two](core/g/two/README.md#in-term)<br><sub>`core/g/two` · as term changes it</sub> | [two](../results/two/term.card.md#core-g-two) | [one](../results/one/term.card.md#core-g-two) |" markdown))
    (false (search "core/g/same" markdown))
    (true (scorecard-before-p markdown "## Core VT" "## Unicode character width"))
    (true (search (format nil "## No disagreement yet~%~%In these groups at least two compared terminals have a counted result, and none of them disagree:~%~%- proto~%") markdown))
    (false (search "- client-only" markdown))
    (true (search "<a href=\"gaps.html\" aria-current=\"page\">Gaps</a>" html))
    (true (search "<span class=\"terminal\"><a href=\"../cards/two/core.html#core-g-one\">two</a> (not supported)</span>" html))
    (true (search "<span class=\"terminal\"><a href=\"../cards/one/core.html#core-g-one\">one</a></span>" html))
    (true (search "<div class=\"table-wrap gaps-wrap\" tabindex=\"0\"><table class=\"gaps\">" html)))
  (let ((markdown (t::render-markdown (t::gaps-document (gap-fixture-catalog) '()) '("library"))))
    (true (search "No two compared terminals disagree on any counted behaviour yet." markdown))
    (false (search "Compared:" markdown))))

(defparameter *compare-fixture-entries*
  '(("core/g/pass" :pass) ("core/g/fail" :fail) ("core/g/deviant" :deviant)
    ("core/g/required" :unsupported) ("core/g/optional" :unsupported) ("core/g/na" :not-applicable)
    ("core/g/partial" :fail :partial t) ("core/g/observation" :pass :observation t)
    ("core/g/status" :pass :status :disputed)
    ("core/g/design" :unobservable :state :by-design) ("core/g/blocked" :unobservable :state :blocked)
    ("core/g/waiting" :unobservable :state :not-checked-yet) ("core/g/unseen" :unobservable)
    ("core/g/refused" :refused-by-policy) ("core/g/interaction" :needs-interaction) ("core/g/error" :error)
    ("core/g/later" :pass) ("solo/g/one" :pass)))

(defparameter *compare-fixture-cells*
  '(("core/g/pass" :pass) ("core/g/fail" :fail) ("core/g/deviant" :fail)
    ("core/g/required" :unsupported) ("core/g/optional" :unsupported) ("core/g/na" :not-applicable)
    ("core/g/partial" :undecided :partial-family) ("core/g/observation" :undecided :observation)
    ("core/g/status" :undecided :status) ("core/g/design" :undecided :by-design)
    ("core/g/blocked" :undecided :blocked) ("core/g/waiting" :undecided :not-checked-yet)
    ("core/g/unseen" :undecided :unobservable) ("core/g/refused" :undecided :refused-by-policy)
    ("core/g/interaction" :undecided :needs-interaction) ("core/g/error" :undecided :error)
    ("core/g/never" nil) ("core/g/later" :pass)))

(defun compare-fixture-catalog (&rest extra)
  (let ((catalog (titled-catalog
                  (apply #'catalog-of
                         '(standard :id :core :kind :spec :status :draft :parameters ((:release :type :version)))
                         (kind-form :solo :protocol)
                         (behaviour-form "solo/g/one")
                         (behaviour-form "core/g/later" :when '(>= :release "2"))
                         '(subject :id :a :config (:claim-bindings ((:core :release "2"))))
                         '(subject :id :b)
                         '(subject :id :common-term)
                         (append (loop for (id) in *compare-fixture-cells*
                                       unless (string= id "core/g/later") collect (behaviour-form id))
                                 extra)))))
    (setf (t::behaviour-required (t::find-behaviour catalog "core/g/optional")) nil)
    catalog))

(defun compare-card (subject standard &rest entries)
  (list :run (t::make-run :id "2026-11-15T120000Z-aaaa" :subject subject :standard-id standard)
        :card (format nil "results/~A/~A.card.md" subject standard)
        :score (list :standard standard
                     :provisional (list (t::score-row standard (mapcar (lambda (entry) (list (second entry) t)) entries)))
                     :behaviours
                     (loop for (id outcome . more) in entries
                           collect (list* :id id :outcome outcome :status (getf more :status :draft) :required t
                                          :unobservable-state (getf more :state)
                                          :results (unless (getf more :observation)
                                                     (list (t::make-result :behaviour-id id :outcome outcome)))
                                          (and (getf more :partial) (list :partial-family t)))))))

(defun compare-fixture-cards ()
  (list (apply #'compare-card "a" "core" *compare-fixture-entries*)
        (compare-card "a" "solo" '("solo/g/one" :pass))
        (compare-card "b" "core" '("core/g/pass" :fail) '("core/g/fail" :pass) '("core/g/design" :unobservable :state :by-design))
        (compare-card "common-term" "core" '("core/g/pass" :pass) '("core/g/na" :not-applicable))))

(defun compare-table (markdown)
  (loop for line in (uiop:split-string markdown :separator '(#\Newline))
        when (and (uiop:string-prefix-p "|" line) (not (uiop:string-prefix-p "|---" line)))
          collect (mapcar (lambda (cell) (string-trim " " cell))
                          (butlast (rest (uiop:split-string line :separator "|"))))))

(defun compare-link-text (cell)
  (let ((open (search "](" cell)))
    (if (and (uiop:string-prefix-p "[" cell) open) (subseq cell 1 open) cell)))

(defun compare-link-target (cell)
  (let ((open (search "](" cell)))
    (and open (subseq cell (+ open 2) (1- (length cell))))))

(define-test route-gaps-are-published-without-changing-scores
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (compare-fixture-catalog))
           (cards (compare-fixture-cards))
           (card (first cards))
           (path (merge-pathnames "library/route-gaps.lisp" root))
           (original (t::coverage-accounting catalog card :direct :provisional)))
      (setf (t::catalog-root catalog) root)
      (ensure-directories-exist path)
      (t::write-data-forms
       '((:subject "a" :behaviour "core/g/never" :reason "Key delivery is not observed" :ruling "Q-private-ruling-7")
         (:subject "b" :behaviour "core/g/later" :reason "Key delivery is not observed" :ruling "Q-private-ruling-7")
         (:subject "a" :behaviour "core/g/pass" :reason "Key delivery is not observed" :ruling "Q-private-ruling-7")) path)
      (let* ((accounting (t::coverage-accounting catalog card :direct :provisional))
             (card-doc (t::make-document :title "card" :blocks (t::card-coverage-blocks catalog card nil nil)))
             (card-md (t::render-markdown card-doc '("results" "a")))
             (coverage (t::coverage-document catalog cards))
             (coverage-md (t::render-markdown coverage '("library")))
             (gaps (t::render-markdown (t::gaps-document catalog cards) '("library")))
             (compare (t::compare-document catalog cards "core"))
             (compare-md (t::render-markdown compare '("library" "compare")))
             (compare-html (t::site-page compare '("library" "compare") "abc1234" :current :library))
             (rows (compare-table compare-md)))
        (dolist (key '(:selected :not-applicable :indeterminate :definite :pass))
          (is = (getf original key) (getf accounting key)))
        (is = (1- (getf original :never-run)) (getf accounting :never-run))
        (is equal '("core/g/never") (mapcar (lambda (row) (getf row :behaviour)) (getf accounting :route-gaps)))
        (true (search "1 cannot be run on this route: [core/g/never]" card-md))
        (false (search "not been run on a for this card" card-md))
        (true (search "1 cannot be run on this route: [core/g/never]" coverage-md))
        (true (search "## Cannot be run on this route" gaps))
        (true (search "| terminal | behaviour | why |" gaps))
        (true (search "<sub>`core/g/never`</sub> | Key delivery is not observed |" gaps))
        (true (search "<sub>`core/g/later`</sub> | Key delivery is not observed |" gaps))
        (false (search "<sub>`core/g/pass`</sub> | Key delivery" gaps))
        (false (search "Q-private-ruling-7" gaps))
        (dolist (page (list card-md coverage-md compare-md compare-html
                            (t::site-page (t::gaps-document catalog cards) '("library") "abc1234" :current :gaps)))
          (false (search "Q-private-ruling-7" page)))
        (true (search "‡ cannot be run on this route" compare-md))
        (flet ((row (id) (find-if (lambda (row) (search id (first row))) rows)))
          (is equal '("[‡](../../results/a/core.card.md)" "" "") (rest (row "core/g/never")))
          (is string= "not selected" (third (row "core/g/later")))
          (true (search "#core-g-pass" (second (row "core/g/pass")))))
        (true (search "<td><a href=\"../../cards/a/core.html\">‡</a></td>" compare-html))
        (true (search "(Key delivery is not observed). Excluded from passed/total." card-md))))))

(define-test compare-page-cells
  :parent "report"
  (let* ((catalog (compare-fixture-catalog))
         (cards (compare-fixture-cards))
         (document (t::compare-document catalog cards "core"))
         (markdown (t::render-markdown document '("library" "compare")))
         (html (t::site-page document '("library" "compare") "abc1234" :current :library))
         (table (compare-table markdown))
         (header (first table))
         (rows (butlast (rest table)))
         (footer (car (last table)))
         (columns '("a" "b" "common-term")))
    (is equal '("core") (t::compare-standard-ids catalog cards))
    (is equal '("behaviour" "[a](../../results/a/core.card.md)" "[b](../../results/b/core.card.md)"
                "[common-term · cross-checks only](../../results/common-term/core.card.md)")
        header)
    (is equal (mapcar #'t::behaviour-id (t::target-selection catalog (t::find-subject catalog "a") "core" :direct
                                                              (t::score-set-statuses :provisional)))
        (mapcar (lambda (row) (compare-link-text (subseq (first row) 0 (search " <sub>" (first row))))) rows))
    (is equal (sort (mapcar #'first *compare-fixture-cells*) #'string<)
        (sort (mapcar (lambda (row) (compare-link-text (subseq (first row) 0 (search " <sub>" (first row))))) rows) #'string<))
    (loop for (id class reason) in *compare-fixture-cells*
          for row = (find (format nil "[~A](../~A/README.md) <sub>`~A`</sub>" id id id) rows :key #'first :test #'string=)
          for anchor = (t::behaviour-anchor id)
          do (true row "~A has a row" id)
             (is string= (if class
                             (format nil "[~A](../../results/a/core.card.md#~A)" (t::compare-cell-text class reason) anchor)
                             "")
                 (second row) "~A" id)
             (true (search (if class
                               (format nil "<td><a href=\"../../cards/a/core.html#~A\">~A</a></td>"
                                       anchor (t::html-escape (t::compare-cell-text class reason)))
                               (format nil "<a href=\"../core/g/never/index.html\">core/g/never</a> <small><code>core/g/never</code></small></th><td></td>"))
                           html)
                   "~A in HTML" id))
    (let ((later (find "[core/g/later](../core/g/later/README.md) <sub>`core/g/later`</sub>" rows :key #'first :test #'string=)))
      (is equal '("not selected" "not selected") (cddr later)))
    (true (search "<td><a href=\"../../cards/a/core.html#core-g-later\">✅</a></td><td>not selected</td><td>not selected</td></tr>" html))
    (true (search "<th scope=\"col\"><span class=\"col-label\" title=\"common-term\"><a href=\"../../cards/common-term/core.html\">common-term · cross-checks only</a></span></th>" html))
    (true (search "<tr><th scope=\"row\">gave a definite result</th><td>5 of 16</td>" html))
    (is = 1 (count-matches "<table" html))
    (is = 1 (count-matches "<thead>" html))
    (false (search "<script" html))
    (is = (+ 2 (length rows) 1) (count-if (lambda (line) (uiop:string-prefix-p "|" line))
                                           (uiop:split-string markdown :separator '(#\Newline))))
    (true (search "](../README.md#core)" markdown))
    (false (search "solo" markdown))
    (false (search "solo" html))
    (loop for subject in columns
          for column from 1
          for card = (find-if (lambda (card) (and (string= subject (t::run-subject (getf card :run)))
                                                  (string= "core" (t::run-standard-id (getf card :run)))))
                              cards)
          for accounting = (t::coverage-accounting catalog card :direct :provisional)
          for cells = (loop for row in rows
                            for id = (compare-link-text (subseq (first row) 0 (search " <sub>" (first row))))
                            for cell = (nth column row)
                            unless (string= cell "not selected")
                              collect (cons (t::behaviour-required (t::find-behaviour catalog id)) cell))
          do (flet ((counted (test) (count-if test cells)))
               (dolist (entry cells)
                 (let ((target (compare-link-target (cdr entry))))
                   (when target
                     (true (uiop:string-prefix-p (format nil "../../results/~A/core.card.md#" subject) target)
                           "~A links ~A" subject target))))
               (is = (getf accounting :selected) (length cells) "~A selected" subject)
               (is = (getf accounting :pass) (counted (lambda (entry) (string= (compare-link-text (cdr entry)) "✅"))))
               (is = (- (getf accounting :definite) (getf accounting :pass))
                   (counted (lambda (entry) (let ((text (compare-link-text (cdr entry))))
                                              (or (string= text "❌") (and (string= text "🚫") (eq t (car entry))))))))
               (is = (getf accounting :not-applicable)
                   (counted (lambda (entry) (let ((text (compare-link-text (cdr entry))))
                                              (or (string= text "➖") (and (string= text "🚫") (not (eq t (car entry)))))))))
               (is = (getf accounting :indeterminate)
                   (counted (lambda (entry) (uiop:string-prefix-p "❔ " (compare-link-text (cdr entry))))))
               (is = (getf accounting :never-run) (counted (lambda (entry) (string= "" (cdr entry)))))
               (is string= (format nil "~D of ~D" (getf accounting :definite)
                                   (- (getf accounting :selected) (getf accounting :not-applicable)))
                   (nth column footer))))
    (is equal '("gave a definite result" "5 of 16" "2 of 17" "1 of 16") footer)
    (let* ((overview (t::render-markdown (t::make-document :blocks (list (t::overview-matrix-block catalog cards))) '()))
           (labels (loop for row in (rest (compare-table overview))
                         for cell = (first row)
                         for close = (search "](#" cell)
                         collect (concatenate 'string (subseq cell 1 close) (subseq cell (1+ (position #\) cell :start close)))))))
      (is equal labels (mapcar #'compare-link-text (rest header)))
      (true (search "[core](library/compare/core.md)" overview))
      (false (search "compare/solo" overview))
      (true (search " solo |" overview)))))

(define-test compare-page-reasons-are-distinct-plain-texts
  :parent "report"
  (let ((texts (mapcar #'cdr t::*compare-reasons*))
        (marks (mapcar #'cdr t::*compare-marks*)))
    (is = (length texts) (length (remove-duplicates texts :test #'string=)))
    (is = 5 (length (remove-duplicates marks :test #'string=)))
    (is equal '(:pass :fail :unsupported :undecided :not-applicable) (mapcar #'car t::*compare-marks*))
    (dolist (text (append texts (list t::*compare-footer-label*)))
      (false (find-if (lambda (char) (find char "\\|[]()<>*_`")) text) "~S" text)
      (false (some (lambda (mark) (search mark text)) marks) "~S" text))
    (dolist (mark marks)
      (false (find #\Space mark)))
    (loop for (key . text) in t::*compare-reasons*
          do (is string= (format nil "❔ ~A" text) (t::compare-cell-text :undecided key)))
    (dolist (key '(:partial-family :observation :status :by-design :blocked :not-checked-yet
                   :refused-by-policy :needs-interaction :error :unobservable))
      (true (assoc key t::*compare-reasons*) "~A" key))
    (dolist (outcome t::*outcomes*)
      (dolist (state '(nil :by-design :blocked :not-checked-yet))
        (multiple-value-bind (class reason)
            (t::compare-cell-class (list :id "x" :outcome outcome :status :draft :unobservable-state state
                                         :results (list (t::make-result :behaviour-id "x" :outcome outcome))))
          (true (stringp (t::compare-cell-text class reason)) "~A ~A" outcome state))))))

(define-test compare-pages-only-for-shared-standards
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (compare-fixture-catalog))
           (cards (compare-fixture-cards))
           (library (t::render-markdown (t::library-index-document catalog (merge-pathnames "library/" root) root
                                                                   (t::compare-standard-ids catalog cards))
                                        '("library")))
           (library-html (t::render-html-body (t::library-index-document catalog (merge-pathnames "library/" root) root
                                                                         (t::compare-standard-ids catalog cards))
                                              '("library")))
           (documents (t::library-documents catalog root (merge-pathnames "library/" root) :site t :cards cards)))
      (true (search "## core <sub>`core`</sub> · [compare terminals](compare/core.md)" library))
      (true (search "<h2 id=\"core\">core <small><code>core</code></small> · <a href=\"compare/core.html\">compare terminals</a></h2>" library-html))
      (is = 1 (count-matches "compare/" library))
      (true (search (format nil "## solo <sub>`solo`</sub>~%") library))
      (is equal '(("compare/core.md" "library/compare/core.html" ("library" "compare") :library))
          (loop for (relative site location nil current) in documents
                when (uiop:string-prefix-p "compare/" relative) collect (list relative site location current)))
      (is equal '() (t::compare-standard-ids catalog (remove "b" (remove "common-term" cards :key (lambda (card) (t::run-subject (getf card :run))) :test #'string=)
                                                          :key (lambda (card) (t::run-subject (getf card :run))) :test #'string=)))
      (fail (t::library-documents (compare-fixture-catalog '(standard :id :compare :kind :spec :status :draft)
                                                           (behaviour-form "compare/g/one"))
                                  root (merge-pathnames "library/" root) :site t :cards cards)
            't::ttest-error))))

(define-test compare-link-for-inherited-only-standard
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (titled-catalog
                     (catalog-of (standard-form :base) (behaviour-form "base/g/one")
                                 (kind-form :wrapper :profile :includes '(:base))
                                 (kind-form :alone :profile :includes '(:base))
                                 '(subject :id :a) '(subject :id :b))))
           (cards (list (compare-card "a" "wrapper" '("base/g/one" :pass))
                        (compare-card "b" "wrapper" '("base/g/one" :fail))
                        (compare-card "a" "alone" '("base/g/one" :pass))))
           (compared (t::compare-standard-ids catalog cards))
           (library-directory (merge-pathnames "library/" root))
           (index (t::library-index-document catalog library-directory root compared))
           (markdown (t::render-markdown index '("library")))
           (html (t::render-html-body index '("library")))
           (documents (t::library-documents catalog root library-directory :site t :cards cards))
           (heading (search "## wrapper <sub>`wrapper`</sub> · [compare terminals](compare/wrapper.md)" markdown))
           (html-heading (search "<h2 id=\"wrapper\">wrapper <small><code>wrapper</code></small> · <a href=\"compare/wrapper.html\">compare terminals</a></h2>" html)))
      (is equal '("wrapper") compared)
      (true heading)
      (true html-heading)
      (is = 1 (count-matches "compare/" markdown))
      (is = 1 (count-matches "compare/" html))
      (true (search "wrapper has 1 behaviours in all, all taken from [base](README.md#base) (1)." markdown :start2 heading))
      (true (search "<p>wrapper has 1 behaviours in all, all taken from <a href=\"index.html#base\">base</a> (1)." html :start2 html-heading))
      (false (search "| behaviour |" markdown :start2 heading))
      (false (search "<table" html :start2 html-heading))
      (false (search "## alone" markdown))
      (false (search "id=\"alone\"" html))
      (true (search "| [base/g/one](base/g/one/README.md) <sub>`base/g/one` · draft</sub> |" markdown))
      (is = 1 (count-matches "| behaviour | what it is | exemplar |" markdown))
      (is equal '("compare/wrapper.md")
          (loop for (relative) in documents
                when (uiop:string-prefix-p "compare/" relative) collect relative)))))

(define-test compare-row-title-follows-inherited-override
  :parent "report"
  (let* ((catalog (catalog-of (standard-form :base) (behaviour-form "base/reports/da" :name "DA")
                              (standard-form :mid :includes '(:base))
                              (standard-form :top :includes '(:mid))
                              '(override :of "base/reports/da" :in :mid :plain-title "Identifying as a mid"
                                :tests ((test :slug :mid :kind :reply :steps ((:send (:csi "" #\c))))))
                              '(subject :id :a) '(subject :id :b)))
         (cards (progn
                  (setf (t::behaviour-plain-title (t::find-behaviour catalog "base/reports/da")) "Identifying as a base")
                  (list (compare-card "a" "top" '("base/reports/da" :pass))
                        (compare-card "b" "top"))))
         (document (t::compare-document catalog cards "top"))
         (markdown (t::render-markdown document '("library" "compare")))
         (html (t::site-page document '("library" "compare") "abc1234" :current :library))
         (rows (butlast (rest (compare-table markdown)))))
    (is equal "mid" (t::resolved-overridden-in (first (t::effective-behaviours catalog :top))))
    (false (t::find-override catalog "base/reports/da" "top"))
    (is equal '(("[Identifying as a mid](../base/reports/da/README.md) <sub>`base/reports/da`</sub>"
                 "[✅](../../results/a/top.card.md#base-reports-da)" ""))
        rows)
    (true (search "<a href=\"../base/reports/da/index.html\">Identifying as a mid</a> <small><code>base/reports/da</code></small></th>" html))
    (false (search "Identifying as a base" markdown))
    (false (search "Identifying as a base" html))))

(define-test standards-page-folds-empty-stubs
  :parent "report"
  (let* ((catalog (catalog-of (standard-form :base) (behaviour-form "base/g/one")
                              (kind-form :empty :protocol :summary "Named only.")
                              (kind-form :later :protocol :includes '((:base :functions (ED))))
                              (kind-form :wrapper :profile :includes '(:base))
                              (kind-form :versioned :profile :parameters '((:kernel :type :version))
                                         :includes '((:base :when (>= :kernel "7.1"))))))
         (document (t::standards-document catalog))
         (html (t::render-html-body document '("library")))
         (markdown (t::render-markdown document '("library"))))
    (true (search "<details class=\"about\"><summary>2 more are only named so far, with no behaviours yet</summary>" html))
    (true (search "<li><a id=\"standard-empty\"></a><strong>empty</strong> <small><code>empty</code></small> — published protocol or extension. Named only.</li>" html))
    (true (search "<li><a id=\"standard-later\"></a><strong>later</strong> <small><code>later</code></small> — published protocol or extension</li>" html))
    (true (search "<td><a id=\"standard-wrapper\"></a>wrapper</td>" html))
    (is = 0 (t::effective-count catalog "versioned"))
    (is = 1 (length (t::effective-behaviours catalog :versioned :bindings '(:kernel "7.1"))))
    (true (search "<td><a id=\"standard-versioned\"></a>versioned</td>" html))
    (true (search "<td>base</td>" html))
    (dolist (id '("standard-empty" "standard-later" "standard-wrapper"))
      (is = 1 (site-count-substrings (format nil "id=\"~A\"" id) html) "~A" id))
    (true (scorecard-before-p html "<td>base</td>" "<details class=\"about\">"))
    (true (search "<details><summary>2 more are only named so far, with no behaviours yet</summary>" markdown))
    (true (search "- <a id=\"standard-empty\"></a>**empty** <sub>`empty`</sub> — published protocol or extension. Named only." markdown)))
  (let ((html (t::render-html-body (t::standards-document (catalog-of (kind-form :empty :protocol))) '("library"))))
    (true (search "<summary>1 more is only named so far, with no behaviours yet</summary>" html))
    (false (search "<table" html))))

(define-test coverage-splits-undecided-behaviours-by-mark
  :parent "report"
  (multiple-value-bind (score catalog run) (marks-fixture)
    (let* ((plain (marks-fixture :reasons nil))
           (runs (list (list :run run :score score :card "results/s/a.card.md")))
           (blocks (t::coverage-group-blocks catalog runs))
           (markdown (t::render-markdown (t::make-document :blocks blocks) '("library")))
           (html (t::render-html-body (t::make-document :blocks blocks) '("library")))
           (subject (t::find-subject catalog "s")))
      (is equal (t::target-accounting catalog subject "a" :direct (t::score-set-statuses :provisional) (getf plain :behaviours))
          (t::target-accounting catalog subject "a" :direct (t::score-set-statuses :provisional) (getf score :behaviours)))
      (is equal '(:by-design 1 :blocked 3 :not-checked-yet 3)
          (nth-value 2 (t::target-accounting catalog subject "a" :direct (t::score-set-statuses :provisional)
                                             (getf score :behaviours))))
      (is equal '(:by-design 0 :blocked 0 :not-checked-yet 7)
          (nth-value 2 (t::target-accounting catalog subject "a" :direct (t::score-set-statuses :provisional)
                                             (getf plain :behaviours))))
      (true (search "| 10 | 0 | 1 | 8<br><sub>1 cannot be checked here, 3 blocked by another check, 3 not checked yet, 1 for other reasons</sub> | 1 of 10 (10%) | 0 of 1 passed (too few for a percentage) |"
                    markdown))
      (true (search "8<br><small>1 cannot be checked here, 3 blocked by another check, 3 not checked yet, 1 for other reasons</small>" html))
      (true (search "| 10 | 0 | 1 | 8<br><sub>7 not checked yet, 1 for other reasons</sub> |"
                    (t::render-markdown (t::make-document :blocks (t::coverage-group-blocks
                                                                   catalog (list (list :run run :score plain :card "results/s/a.card.md"))))
                                        '("library")))))))

(define-test derived-coverage-marks-preserve-accounting
  :parent "report"
  (multiple-value-bind (score catalog) (marks-fixture)
    (let* ((entries (loop for entry in (getf score :behaviours)
                          collect (list :origin :direct :outcome (t::counted-entry-outcome entry)
                                        :required (getf entry :required) :status (getf entry :status)
                                        :uncounted (t::entry-uncounted-reason entry)
                                        :unobservable-state (getf entry :unobservable-state))))
           (selected (cons (getf (first entries) :status) (mapcar (lambda (entry) (getf entry :status)) entries)))
           (accounting (loop for (set nil statuses) in t::*score-sets*
                             append (list set (t::derived-accounting selected entries nil statuses))))
           (cell (list :accounting accounting :entries entries :persona "a" :subject "s"))
           (row (sixth (t::derived-coverage-row catalog cell))))
      (loop for (set nil statuses) in t::*score-sets*
            do (is equal (getf accounting set)
                   (t::derived-accounting selected
                                          (mapcar (lambda (entry) (list* :unobservable-state nil entry)) entries)
                                          nil statuses)))
      (true (search "8<br><small>1 cannot be checked here, 3 blocked by another check, 3 not checked yet, 1 for other reasons</small>"
                    (t::render-html-inlines row #'identity)))
      (true (search "8<br><sub>1 cannot be checked here, 3 blocked by another check, 3 not checked yet, 1 for other reasons</sub>"
                    (t::render-markdown-inlines row #'identity))))))

(define-test coverage-page-explains-the-three-marks
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (scorecard-view-fixture root))
           (document (t::coverage-document catalog (t::current-scorecards catalog root)))
           (markdown (t::render-markdown document '("library")))
           (html (t::render-html-body document '("library"))))
      (true (search "– cannot be checked here: the terminal has no way to show or report this at all" markdown))
      (true (search "⏸️ blocked by another check: the behaviour relies on another one that failed" markdown))
      (true (search "❔ not checked yet: ttest cannot observe this on that terminal yet." markdown))
      (true (search "All three stay in *selected* and in *could not be decided*, so they lower the *measured* share; none of them changes *passed*." markdown))
      (true (search "<span class=\"outcome outcome-by-design\">– cannot be checked here</span>: the terminal has no way" html))
      (true (search "<span class=\"outcome outcome-blocked\">⏸️ blocked by another check</span>: the behaviour relies" html))
      (true (search "<span class=\"outcome outcome-not-checked-yet\">❔ not checked yet</span>: ttest cannot observe" html)))))

(define-test negative-row-in-reply-demo
  :parent "report"
  (let* ((probe '(:da1 "?65;1c" :level 5))
         (origin (report-event :tx (t::mode-request-form '(:dec 6))))
         (set (report-event :rx '(:csi "?6;1$" #\y)))
         (question (report-event :tx t::*cpr-request*))
         (fence (report-event :tx t::*da1-request*))
         (da (report-event :rx '(:csi "?65;1" #\c)))
         (both (report-event :rx '(:bytes 27 91 45 49 59 52 82) '(:csi "?65;1" #\c)))
         (pattern '(:csi :params (3 4) :final #\R))
         (result (t::make-result :behaviour-id "dec-vt100/reports/cpr-honours-origin-mode"
                                 :test-id "dec-vt100/reports/cpr-honours-origin-mode#demo"
                                 :observed '(:no-reply) :expected (list :reply pattern)
                                 :conformance '(:outcome :unsupported :tier 1)
                                 :outcome :unsupported :note "no reply before the sentinel"
                                 :io (list origin fence set da question fence both fence da)))
         (view (t::apply-report-verdict result (t::report-verdict result probe))))
    (is eq :fail (t::result-outcome view))
    (is equal '(:reply "CSI -1;4R") (t::result-observed view))
    (is equal (list :reply pattern) (t::result-expected view))
    (is eq :unsupported (t::result-outcome result))
    (dolist (io (list (list origin fence da question fence both)
                      (list origin fence set question fence both)
                      (list origin fence set da question fence da)
                      (list question fence both origin fence set da)
                      (list origin fence set da origin fence set da question fence both)
                      (list origin fence set da origin fence da question fence both)
                      (list origin fence set da question fence both set)))
      (setf (t::result-io result) io)
      (false (t::report-verdict result probe)))
    (multiple-value-bind (session fake) (make-fake-session :da1 "?65;1c")
      (setf (fake-origin-mode fake) t (fake-top fake) 5 (fake-row fake) 3 (fake-col fake) 4)
      (t::session-send session t::*cpr-request*)
      (multiple-value-bind (status seen expected note)
          (t::expect-reply session (list pattern) t probe)
        (is eq :fail status)
        (is equal '(:reply "CSI -1;4R") seen)
        (is equal (list :reply pattern) expected)
        (true (search "negative row" note))))))
