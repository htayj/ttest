(in-package #:ttest/tests)

(define-test runner)

(defun runner-catalog ()
  (fixture-catalog))

(defun runner-run (catalog &rest fake-initargs)
  (multiple-value-bind (session fake) (apply #'make-fake-session fake-initargs)
    (values (t::run-standard catalog "xterm-102" "dec-vt102" session
                             :include-draft t :run-id "test-run"
                             :nixpkgs "test-nixpkgs" :catalog-rev "test-rev")
            fake)))

(defun runner-outcome-table (run)
  (sort (copy-list (t::behaviour-outcomes run)) #'string< :key #'car))

(defun runner-result (run test-id)
  (find test-id (t::run-results run) :key #'t::result-test-id :test #'string=))

(defun runner-case (id steps &rest options)
  (apply #'t::make-ttest-case :id id :slug :case :steps steps options))

(defun runner-behaviour (id &key assumes (status :draft) min-version)
  (t::make-behaviour :id id :home (subseq id 0 (position #\/ id))
                     :assumes assumes :status status :min-version min-version))

(defun runner-resolved (behaviour &rest tests)
  (t::make-resolved :behaviour behaviour :tests tests))

(defparameter *runner-probe* '(:geometry (24 80)))

(define-test subject-applicability-is-configured-not-probed
  :parent runner
  (let* ((behaviour (runner-behaviour "s/g/identity"))
         (entry (runner-resolved behaviour
                                 (runner-case "s/g/identity#case" '((:expect-cursor 1 1)))))
         (subject (t::make-subject :config '(:identity-standard :new :input-encoding :utf-8))))
    (setf (t::behaviour-requires-config behaviour) '(:identity-standard :resolved))
    (true (search "identity assertion" (t::subject-applicability-note entry subject)))
    (setf (t::resolved-overridden-in entry) "new")
    (is eq nil (t::subject-applicability-note entry subject))
    (setf (t::behaviour-encoding-axis behaviour) :8-bit)
    (true (search "eight-bit" (t::subject-applicability-note entry subject)))
    (let ((result (first (t::run-behaviour (make-fake-session) entry *runner-probe*
                                          (make-hash-table :test 'equal) nil subject))))
      (is eq :not-applicable (t::result-outcome result))
      (is = 0 (length (t::result-transcript result))))
    (setf (t::subject-config subject) '(:identity-standard :new :input-encoding :8-bit))
    (is eq nil (t::subject-applicability-note entry subject))
    (is eq nil (t::subject-applicability-note entry nil))
    (setf (t::resolved-tests entry)
          (list (runner-case "s/g/identity#case"
                             '((:send (:csi "" #\c))
                               (:expect-reply (:csi :private "?" :params (64 :*) :final #\c))))))
    (let ((result (first (t::run-behaviour (make-fake-session :da1 "?63;1c") entry *runner-probe*
                                          (make-hash-table :test 'equal) nil subject))))
      (is eq :fail (t::result-outcome result)))))

(define-test via-falls-back-only-after-unavailable-read-only-observation
  :parent runner
  (let ((session (make-reporting-session :status '(("m" 0 "")))))
    (let ((result (run-steps session
                            '((:via (:decrqss (:expect-status "m" :params (:sgr-set 1)))
                                    (:cpr (:expect-cursor 1 1)))))))
      (is eq :pass (t::result-outcome result))
      (true (search "unavailable" (t::result-note result))))
    (is eq :unobservable
        (t::result-outcome
         (run-steps session '((:via (:decrqss (:expect-status "m" :params (:sgr-set 1))))))))
    (is eq :unsupported
        (t::result-outcome
         (run-steps session '((:via (:decrqss (:send (:csi "1" #\m))
                                            (:expect-status "m" :params (:sgr-set 1)))
                                   (:cpr (:expect-cursor 1 1))))))))
  (let ((session (make-reporting-session :status '(("m" 1 "0m")))))
    (is eq :fail
        (t::result-outcome
         (run-steps session '((:via (:decrqss (:expect-status "m" :params (:sgr-set 1)))
                                   (:cpr (:expect-cursor 1 1)))))))))

(define-test combined-outcome
  :parent runner
  (is eq :fail (t::combined-outcome '(:pass :unobservable :fail)))
  (is eq :error (t::combined-outcome '(:fail :error :pass)))
  (is eq :unsupported (t::combined-outcome '(:unobservable :unsupported)))
  (is eq :pass (t::combined-outcome '(:pass :not-applicable)))
  (is eq :not-applicable (t::combined-outcome '(:not-applicable :not-applicable)))
  (is eq nil (t::combined-outcome '())))

(define-test resolve-position
  :parent runner
  (is = 7 (t::resolve-position 7 '(24 80)))
  (is = 24 (t::resolve-position '(:rows) '(24 80)))
  (is = 80 (t::resolve-position '(:cols) '(24 80)))
  (is = 22 (t::resolve-position '(:rows -2) '(24 80)))
  (is = 81 (t::resolve-position '(:cols 1) '(24 80)))
  (is eq nil (t::resolve-position '(:rows) nil))
  (fail (t::resolve-position '(:lines) '(24 80)) 't::protocol-error)
  (fail (t::resolve-position "3" '(24 80)) 't::protocol-error))

(define-test assumptions-run-first
  :parent runner
  (let* ((a (runner-resolved (runner-behaviour "s/g/a" :assumes '("s/g/c"))))
         (b (runner-resolved (runner-behaviour "s/g/b")))
         (c (runner-resolved (runner-behaviour "s/g/c" :assumes '("s/g/d" "elsewhere/g/x"))))
         (d (runner-resolved (runner-behaviour "s/g/d")))
         (cycle-1 (runner-resolved (runner-behaviour "s/g/e" :assumes '("s/g/f"))))
         (cycle-2 (runner-resolved (runner-behaviour "s/g/f" :assumes '("s/g/e")))))
    (is equal '("s/g/d" "s/g/c" "s/g/a" "s/g/b")
        (mapcar (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
                (t::order-by-assumptions (list a b c d))))
    (is = 2 (length (t::order-by-assumptions (list cycle-1 cycle-2))))))

(define-test expect-cursor-steps
  :parent runner
  (let ((session (make-fake-session)))
    (let ((result (t::run-case session
                               (runner-case "s/g/b#case" '((:send (:csi "3;7" #\H))
                                                           (:expect-cursor 3 7)
                                                           (:send (:csi "999;999" #\H))
                                                           (:expect-cursor (:rows) (:cols))))
                               *runner-probe*)))
      (is eq :pass (t::result-outcome result))
      (is equal "s/g/b" (t::result-behaviour-id result))
      (is equal '(:cursor 24 80) (t::result-observed result))
      (is equal '(:cursor 24 80) (t::result-expected result))
      (true (search (t::encode-form '(:csi "3;7" #\H)) (t::result-transcript result)))
      (true (search (t::encode-form '(:csi "3;7" #\R)) (t::result-transcript result))))
    (let ((result (t::run-case session
                               (runner-case "s/g/b#case" '((:send (:csi "3;7" #\H))
                                                           (:expect-cursor 3 8)
                                                           (:expect-cursor 1 1)))
                               *runner-probe*)))
      (is eq :fail (t::result-outcome result))
      (is equal '(:cursor 3 7) (t::result-observed result))
      (is equal '(:cursor 3 8) (t::result-expected result)))
    (let ((result (t::run-case session
                               (runner-case "s/g/b#case" '((:expect-cursor (:rows) 1)))
                               '())))
      (is eq :unobservable (t::result-outcome result))
      (true (search "geometry" (t::result-note result)))))
  (let ((result (t::run-case (make-fake-session :silent t)
                             (runner-case "s/g/b#case" '((:expect-cursor 1 1)))
                             *runner-probe*)))
    (is eq :unobservable (t::result-outcome result))
    (is equal "no CPR reply" (t::result-note result))))

(define-test expect-reply-steps
  :parent runner
  (let ((session (make-fake-session :da1 "?1;2;4c")))
    (flet ((outcome (steps &rest options)
             (let ((result (apply #'t::run-case session (runner-case "s/g/r#case" steps)
                                  *runner-probe* options)))
               (values (t::result-outcome result) (t::result-observed result)
                       (t::result-expected result)))))
      (is eq :pass (outcome '((:send (:csi "" #\c))
                              (:expect-reply (:csi :private "?" :params (:int :*) :final #\c)))))
      (multiple-value-bind (outcome observed expected)
          (outcome '((:send (:csi "" #\c))
                     (:expect-reply (:csi :private "?" :params (6) :final #\c))))
        (is eq :fail outcome)
        (is equal '(:reply "CSI ?1;2;4c") observed)
        (is equal '(:reply (:csi :private "?" :params (6) :final #\c)) expected))
      (is eq :pass (outcome '((:send (:csi "3;5" #\H) (:csi "6" #\n))
                              (:expect-reply (:csi :params (3 5) :final #\R)))))
      (is eq :unsupported (outcome '((:send (:csi "?15" #\n))
                                     (:expect-reply (:csi :private "?" :final #\n)))))
      (is eq :not-applicable (outcome '((:send (:csi "?15" #\n))
                                        (:expect-reply (:csi :private "?" :final #\n)))
                                      :required nil))
      (is eq :pass (outcome '((:send (:csi "?15" #\n)) (:expect-no-reply))))
      (multiple-value-bind (outcome observed) (outcome '((:send (:csi "5" #\n)) (:expect-no-reply)))
        (is eq :fail outcome)
        (is equal '(:reply "CSI 0n") observed))))
  (let ((result (t::run-case (make-fake-session :silent t)
                             (runner-case "s/g/r#case" '((:send (:csi "" #\c))
                                                         (:expect-reply (:csi :final #\c))))
                             *runner-probe*)))
    (is eq :unobservable (t::result-outcome result))
    (is equal "the sentinel was not answered" (t::result-note result))))

(define-test case-errors
  :parent runner
  (let ((session (make-fake-session)))
    (flet ((outcome-and-note (steps &rest options)
             (let ((result (t::run-case session (apply #'runner-case "s/g/e#case" steps options)
                                        *runner-probe*)))
               (values (t::result-outcome result) (t::result-note result)))))
      (is eq :error (outcome-and-note '((:wiggle))))
      (is eq :error (outcome-and-note '((:send (:nonsense 1)))))
      (is eq :error (outcome-and-note '((:expect-cursor 1))))
      (multiple-value-bind (outcome note) (outcome-and-note '((:expect-cursor 1 1))
                                                            :geometry '(30 100))
        (is eq :error outcome)
        (true (search "geometry" note)))
      (is eq :pass (outcome-and-note '((:send (:csi "1;1" #\H)) (:expect-cursor 1 1))
                                     :geometry '(24 80))))))

(define-test setup-and-context
  :parent runner
  (let* ((session (make-fake-session))
         (context (t::make-edge :target "dec-vt52" :under '(:mode :decanm :reset)
                                :enter '(:csi "?2" #\l) :exit '(:esc #\<)))
         (result (t::run-case session
                              (runner-case "s/g/c#case" '((:expect-cursor 4 4))
                                           :setup '((:send (:csi "4;4" #\H))))
                              *runner-probe* :context context))
         (sent (t::session-transcript-octets session :out)))
    (is eq :pass (t::result-outcome result))
    (is = 0 (search (t::encode-form '(:csi "?2" #\l)) sent))
    (true (< (search (t::encode-form '(:csi "4;4" #\H)) sent)
             (search (t::encode-form '(:esc #\<)) sent)))))

(define-test reset-failure-is-leaked-error
  :parent runner
  (let* ((session (make-fake-session))
         (result (t::reset-then-run-case session
                                         (runner-case "s/g/l#case" '((:expect-cursor 1 1)))
                                         '(:geometry (30 100)) t nil)))
    (is eq :error (t::result-outcome result))
    (true (t::result-leaked result))
    (true (search "reset failed" (t::result-note result)))))

(define-test unmet-assumption-and-version
  :parent runner
  (let* ((session (make-fake-session))
         (case (runner-case "s/g/u#case" '((:expect-cursor 1 1))))
         (outcomes (make-hash-table :test 'equal)))
    (setf (gethash "s/g/ok" outcomes) :pass
          (gethash "s/g/bad" outcomes) :fail)
    (flet ((first-result (behaviour &optional version)
             (first (t::run-behaviour session (runner-resolved behaviour case) *runner-probe*
                                      outcomes version))))
      (let ((result (first-result (runner-behaviour "s/g/u" :assumes '("s/g/ok" "s/g/bad")))))
        (is eq :unobservable (t::result-outcome result))
        (is equal "assumes s/g/bad, which came out fail" (t::result-note result)))
      (is equal "assumption not checked in this run"
          (t::result-note (first-result (runner-behaviour "s/g/u" :assumes '("s/g/missing")))))
      (is eq :pass (t::result-outcome
                    (first-result (runner-behaviour "s/g/u" :assumes '("s/g/ok")))))
      (is eq :not-applicable (t::result-outcome
                              (first-result (runner-behaviour "s/g/u" :min-version "3.9") "3.8")))
      (is eq :pass (t::result-outcome
                    (first-result (runner-behaviour "s/g/u" :min-version "3.9") "3.10"))))))

(define-test xterm-like-run
  :parent runner
  (let* ((catalog (runner-catalog))
         (run (runner-run catalog :xtversion "XTerm(412)")))
    (is equal "test-run" (t::run-id run))
    (is equal "xterm-102" (t::run-subject run))
    (is equal "dec-vt102" (t::run-standard-id run))
    (is equal "test-nixpkgs" (t::run-nixpkgs run))
    (is equal "test-rev" (t::run-catalog-rev run))
    (is equal "?6c" (getf (t::run-probe run) :da1))
    (is equal "XTerm(412)" (getf (t::run-probe run) :xtversion))
    (is equal '(24 80) (getf (t::run-probe run) :geometry))
    (false (getf (t::run-probe run) :da1-control))
    (is = 10 (length (t::behaviour-outcomes run)))
    (true (every (lambda (entry) (eq :pass (cdr entry))) (t::behaviour-outcomes run)))
    (true (every (lambda (result)
                   (and (eq :pass (t::result-outcome result))
                        (equal "xterm-102" (t::result-subject result))
                        (equal "test-run" (t::result-run-id result))
                        (plusp (length (t::result-transcript result)))))
                 (t::run-results run)))
    (is equal '(:reply "CSI ?6c")
        (t::result-observed (runner-result run "dec-vt100/reports/da1-vt100-parameters#da1")))))

(define-test tmux-like-run
  :parent runner
  (let* ((catalog (runner-catalog))
         (run (runner-run catalog :tmux-like t :da1 "?1;2;4c")))
    (is equal '(("dec-vt100/cursor/cup-clamps-to-screen" . :pass)
                ("dec-vt100/cursor/cup-honours-origin-mode" . :unobservable)
                ("dec-vt100/cursor/cup-zero-parameter-means-one" . :pass)
                ("dec-vt100/reports/cpr-honours-origin-mode" . :fail)
                ("dec-vt100/reports/da1-vt100-parameters" . :fail)
                ("dec-vt100/wrap/decawm-pending-wrap" . :fail)
                ("ecma-48/cursor/cup" . :pass)
                ("ecma-48/cursor/cup-default-parameters" . :pass)
                ("ecma-48/reports/cpr-reply" . :pass)
                ("ecma-48/reports/da-request-answered" . :pass))
        (runner-outcome-table run))
    (let ((advance (runner-result run "dec-vt100/wrap/decawm-pending-wrap#advance")))
      (is equal '(:cursor 1 81) (t::result-observed advance))
      (is equal '(:cursor 1 80) (t::result-expected advance)))
    (let ((da1 (runner-result run "dec-vt100/reports/da1-vt100-parameters#da1")))
      (is equal '(:reply "CSI ?1;2;4c") (t::result-observed da1))
      (is equal '(:reply (:csi :private "?" :params (6) :final #\c)) (t::result-expected da1)))
    (let ((unobservable (runner-result run "dec-vt100/cursor/cup-honours-origin-mode#relative-line")))
      (is equal "assumes dec-vt100/reports/cpr-honours-origin-mode, which came out fail"
          (t::result-note unobservable))
      (is = 0 (length (t::result-transcript unobservable))))
    (let ((ids (mapcar #'t::result-behaviour-id (t::run-results run))))
      (true (< (position "dec-vt100/reports/cpr-honours-origin-mode" ids :test #'string=)
               (position "dec-vt100/cursor/cup-honours-origin-mode" ids :test #'string=)))
      (true (< (position "ecma-48/reports/cpr-reply" ids :test #'string=)
               (position "ecma-48/cursor/cup" ids :test #'string=))))))

(define-test draft-behaviours-need-include-draft
  :parent runner
  (let ((run (t::run-standard (runner-catalog) "xterm-102" "dec-vt102" (make-fake-session)
                              :run-id "r" :nixpkgs nil :catalog-rev "uncommitted")))
    (is equal '("dec-vt100/cursor/cup-clamps-to-screen"
                "dec-vt100/cursor/cup-honours-origin-mode"
                "dec-vt100/reports/cpr-honours-origin-mode"
                "dec-vt100/reports/da1-vt100-parameters"
                "dec-vt100/wrap/decawm-pending-wrap"
                "ecma-48/cursor/cup"
                "ecma-48/cursor/cup-default-parameters"
                "ecma-48/reports/cpr-reply"
                "ecma-48/reports/da-request-answered")
        (sort (remove-duplicates (mapcar #'t::result-behaviour-id (t::run-results run))
                                 :test #'string=)
              #'string<))
    (is equal '(24 80) (getf (t::run-probe run) :geometry))))

(define-test late-sentinel-does-not-shift-outcomes
  :parent runner
  (let* ((session (make-unreliable-session :late '(3)))
         (result (t::run-case session
                              (runner-case "ecma-48/cursor/cup#positions"
                                           '((:send (:csi "3;7" #\H)) (:expect-cursor 3 7)
                                             (:send (:csi "10;20" #\H)) (:expect-cursor 10 20)
                                             (:send (:csi "1;1" #\H)) (:expect-cursor 1 1)))
                              *runner-probe*)))
    (is eq :pass (t::result-outcome result))
    (is equal '(:cursor 1 1) (t::result-observed result))
    (false (t::session-outstanding session))))

(define-test failed-reset-records-only-its-own-traffic
  :parent runner
  (let* ((session (make-fake-session))
         (first-case (runner-case "s/g/a#one" '((:send (:csi "3;7" #\H)) (:expect-cursor 3 7))))
         (second-case (runner-case "s/g/a#two" '((:expect-cursor 1 1))))
         (first-result (t::reset-then-run-case session first-case *runner-probe* t nil))
         (second-result (t::reset-then-run-case session second-case '(:geometry (30 80)) t nil)))
    (is eq :pass (t::result-outcome first-result))
    (is eq :error (t::result-outcome second-result))
    (true (t::result-leaked second-result))
    (false (search (t::encode-form '(:csi "3;7" #\H)) (t::result-transcript second-result)))
    (true (search (t::encode-form '(:csi "999;999" #\H)) (t::result-transcript second-result)))))

(define-test expect-reply-picks-a-sentinel-the-reply-cannot-be
  :parent runner
  (let* ((transport (make-instance
                     't::scripted-transport
                     :responder (lambda (octets)
                                  (let ((text (map 'string #'code-char octets)))
                                    (cond ((search (format nil "~CZ" #\Esc) text)
                                           (t::encode-form '(:csi "?6" #\c)))
                                          ((search (format nil "~C[c" #\Esc) text)
                                           (t::encode-form '(:csi "?6" #\c)))
                                          ((search (format nil "~C[6n" #\Esc) text)
                                           (t::encode-form '(:csi "1;1" #\R)))
                                          (t (t::empty-octets)))))))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::transport-open transport)
    (let ((result (t::run-case session
                               (runner-case "s/g/decid#reply"
                                            '((:send (:esc #\Z))
                                              (:expect-reply (:csi :private "?" :params (6)
                                                              :final #\c))))
                               *runner-probe*)))
      (is eq :pass (t::result-outcome result))
      (is equal '(:reply "CSI ?6c") (t::result-observed result)))))

(defclass gridded-transport (t::scripted-transport)
  ((grid :initarg :grid :reader gridded-transport-grid)))

(defmethod t::transport-grid ((transport gridded-transport))
  (gridded-transport-grid transport))

(defun grid-from-lines (lines cursor)
  (t::make-grid :rows (map 'simple-vector (lambda (line) (map 'simple-vector #'string line)) lines)
                :cursor cursor))

(defun make-gridded-session (grid)
  (let ((transport (make-instance 'gridded-transport
                                  :responder (fake-responder (make-fake-terminal))
                                  :grid grid)))
    (t::transport-open transport)
    (make-instance 't::session :transport transport :timeout 0.05)))

(define-test expect-grid-steps
  :parent runner
  (let ((session (make-gridded-session (grid-from-lines '("ab  " "   x" "    ") '(2 4))))
        (probe '(:geometry (3 4))))
    (flet ((run (steps &optional (probe probe))
             (t::run-case session (runner-case "s/g/g#case" steps) probe)))
      (let ((result (run '((:expect-grid (:row 1 "ab") (:cell 2 (:cols) "x") (:cursor 2 (:cols)))))))
        (is eq :pass (t::result-outcome result))
        (is = 2 (t::result-tier result))
        (is equal '(:grid (:row 1 "ab") (:cell 2 4 "x") (:cursor 2 4)) (t::result-observed result))
        (is equal '(:grid (:row 1 "ab") (:cell 2 4 "x") (:cursor 2 4)) (t::result-expected result)))
      (is eq :pass (t::result-outcome (run '((:expect-grid (:row 3 "") (:cell 3 1 " "))))))
      (let ((result (run '((:expect-grid (:cell 1 1 "z") (:cursor 1 1))))))
        (is eq :fail (t::result-outcome result))
        (is equal '(:grid (:cell 1 1 "a") (:cursor 2 4)) (t::result-observed result))
        (is equal '(:grid (:cell 1 1 "z") (:cursor 1 1)) (t::result-expected result)))
      (is equal '(:grid (:cell 9 9 nil) (:row 9 nil))
          (t::result-observed (run '((:expect-grid (:cell 9 9 "x") (:row 9 ""))))))
      (let ((result (run '((:expect-grid (:cell 1 (:cols) "x"))) '())))
        (is eq :unobservable (t::result-outcome result))
        (is = 1 (t::result-tier result)))
      (is = 2 (t::result-tier (run '((:expect-grid (:cell 1 1 "z"))))))
      (is eq :error (t::result-outcome (run '((:expect-grid (:cell 1 "x"))))))
      (is eq :error (t::result-outcome (run '((:expect-grid))))))))

(define-test expect-grid-without-readback
  :parent runner
  (let ((session (make-fake-session)))
    (let ((result (t::run-case session
                               (runner-case "s/g/g#case" '((:send (:text "x"))
                                                           (:expect-grid (:cell 1 1 "x"))))
                               *runner-probe*)))
      (is eq :unobservable (t::result-outcome result))
      (true (search "grid readback" (t::result-note result))))
    (let ((result (t::run-case session
                               (runner-case "s/g/g#case" '((:send (:csi "3;7" #\H))
                                                           (:expect-grid (:cursor 3 7))
                                                           (:expect-cursor 3 7)))
                               *runner-probe*)))
      (is eq :pass (t::result-outcome result))
      (is = 1 (t::result-tier result))
      (is equal '(:cursor 3 7) (t::result-observed result))
      (true (search "grid readback" (t::result-note result))))
    (let ((result (t::run-case session
                               (runner-case "s/g/g#case" '((:send (:csi "3;7" #\H))
                                                           (:expect-grid (:cursor 3 7))
                                                           (:expect-cursor 4 7)))
                               *runner-probe*)))
      (is eq :fail (t::result-outcome result))
      (is equal '(:cursor 3 7) (t::result-observed result))
      (is eq nil (t::result-note result)))))

(define-test expect-grid-validation
  :parent runner
  (false (t::step-problem '(:expect-grid (:row 1 "x") (:cell (:rows) (:cols -1) "y") (:cursor 2 3))))
  (true (t::step-problem '(:expect-grid)))
  (true (t::step-problem '(:expect-grid (:cell 1 "x"))))
  (true (t::step-problem '(:expect-grid (:row 1 x))))
  (true (t::step-problem '(:expect-grid (:pixel 1 1)))))

(defun grid-behaviour-form (observability clause)
  `(behaviour :id "a/cursor/x" :origin :a :status :draft :observability ,observability
              :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
              :tests ((test :slug :e :kind :cursor
                        :steps ((:send (:csi "1;1" #\H)) (:expect-grid ,clause))))))

(defun grid-catalog-of (&rest forms)
  (t::catalog-from-forms forms :require-presentation nil))

(define-test spacer-cell-clauses-warn
  :parent runner
  (is equal '((:cell 1 2 "")) (t::spacer-cell-clauses '(:expect-grid (:cell 1 1 "x") (:cell 1 2 ""))))
  (is equal '() (t::spacer-cell-clauses '(:expect-grid (:cell 1 1 " ") (:row 1 ""))))
  (let* ((catalog (grid-catalog-of (standard-form :a) (grid-behaviour-form '(:grid) '(:cell 1 1 ""))))
         (problems (t::validate-catalog catalog)))
    (is equal '() (error-messages catalog))
    (true (find-if (lambda (problem)
                     (and (eq :warning (t::problem-severity problem))
                          (search "an empty cell is \" \"" (t::problem-message problem))))
                   problems))))

(define-test grid-steps-need-grid-observability
  :parent runner
  (is equal '() (error-messages (grid-catalog-of (standard-form :a)
                                                 (grid-behaviour-form '(:cursor :grid)
                                                                      '(:cell 1 1 " ")))))
  (true (has-error-p (grid-catalog-of (standard-form :a)
                                      (grid-behaviour-form '(:cursor) '(:cell 1 1 " ")))
                     "tests use :expect-grid but :observability (:CURSOR) does not list :grid")))

(defun capture-scratch-directory ()
  (uiop:ensure-directory-pathname
   (merge-pathnames (format nil "ttest-capture-~36R" (random (expt 36 8) (make-random-state t)))
                    (uiop:temporary-directory))))

(defmacro with-capture-directory ((directory) &body body)
  `(let ((,directory (capture-scratch-directory)))
     (unwind-protect (progn (ensure-directories-exist ,directory) ,@body)
       (uiop:delete-directory-tree ,directory :validate t :if-does-not-exist :ignore))))

(defparameter *fake-capture-script*
  "if [ \"$1\" = --video ]; then printf 'video %s\\n' \"$2\" > \"$3.mp4\"; else printf 'still\\n' > \"$1.png\"; fi
")

(defun fake-capture-command (directory)
  (let ((script (merge-pathnames "capture.sh" directory)))
    (with-open-file (stream script :direction :output :if-exists :supersede)
      (write-string *fake-capture-script* stream))
    (format nil "sh '~A'" (uiop:native-namestring script))))

(defun capture-run-file (directory)
  (merge-pathnames "run-x.lisp" directory))

(defun capturing-session (directory &key (command (fake-capture-command directory)))
  (let ((session (make-fake-session)))
    (setf (t::session-capture session)
          (t::make-capture :run-file (capture-run-file directory) :command command :settle-ms 0))
    session))

(defun capture-file-text (directory relative-path)
  (uiop:read-file-string (merge-pathnames relative-path directory)))

(defun occurrences (needle haystack)
  (loop for start = (search needle haystack) then (search needle haystack :start2 (1+ start))
        while start
        count t))

(defun transcript-text (result)
  (map 'string #'code-char (t::result-transcript result)))

(define-test human-observation
  :parent runner
  (is string= "ESC [ ? 1 ; 2 c" (t::human-observation '(:reply "CSI ?1;2c")))
  (is string= "ESC [ 3 ; 7 R, ESC [ ? 6 c" (t::human-observation '(:reply "CSI 3;7R" "CSI ?6c")))
  (is string= "ESC P > | X T e r m ESC \\" (t::human-observation '(:reply "DCS >|XTerm")))
  (is string= "ESC P 1 $ r 0 ; 1 0x9B m BEL CR DEL ESC \\"
      (t::human-observation (list :reply (format nil "DCS 1$r0;1~Cm~C~C~C" (code-char #x9b)
                                                 (code-char 7) (code-char 13) (code-char 127)))))
  (is string= "row 3, column 7" (t::human-observation '(:cursor 3 7)))
  (is string= "(no answer)" (t::human-observation '(:no-reply)))
  (is string= "(no answer)" (t::human-observation '(:reply)))
  (is string= "(no answer)" (t::human-observation nil))
  (is string= "row 1 reads \"ab\"; cursor at row 2, column 4"
      (t::human-observation '(:grid (:row 1 "ab") (:cursor 2 4)))))

(define-test evidence-stem
  :parent runner
  (is string= "ecma-48/cursor/cup--demo" (t::evidence-stem "ecma-48/cursor/cup#demo" nil))
  (is string= "ecma-48/cursor/cup--demo-after-wrap"
      (t::evidence-stem "ecma-48/cursor/cup#demo" "after wrap"))
  (is string= "a/b/c--d-x-y-" (t::evidence-stem "a/b/c#d" "x#y/"))
  (is string= "run-x.lisp.evidence/a/b/c--d.png"
      (t::evidence-relative-path #p"/r/run-x.lisp" "a/b/c--d" :png)))

(define-test human-input-observation
  :parent runner
  (dolist (entry '(((:input :actual #(27 91 57 55 117)) "ESC [ 9 7 u")
                   ((:input :actual #(13)) "0x0D")
                   ((:input :actual #(0 9 10 32 92 127 128 255)) "0x00 0x09 0x0A 0x20 \\\\ 0x7F 0x80 0xFF")
                   ((:input :actual #()) "(empty capture)")
                   ((:input) "(input capture missing :actual)")
                   ((:input :actual nil) "(malformed input :actual; expected octet vector)")
                   ((:input :actual #(256)) "(malformed input :actual; expected octet vector)")
                   ((:input :actual "abc") "(malformed input :actual; expected octet vector)")
                   ((:input :actual) "(malformed input observation)")
                   ((:input :actual #(13) :outcome :fail :reason "mismatch") "0x0D (fail: mismatch)")
                   ((:input :actual #() :outcome :error :reason "cleanup failed") "(empty capture) (error: cleanup failed)")
                   ((:input :outcome :error :reason "dispatch failed") "(input capture missing :actual) (error: dispatch failed)")
                   ((:input :actual nil :outcome :fail) "(malformed input :actual; expected octet vector) (fail)")
                   ((:input :actual #(97) :outcome :unobservable :reason "unsupported") "(input unavailable: unsupported)")
                   ((:input :unavailable :key-repeat :reason "unsupported") "(input unavailable: unsupported)")
                   ((:input :actual #(27 91 49 117 27 91 50 117)) "ESC [ 1 u + ESC [ 2 u")
                   ((:input :expected (:resize-report 24 80 :pixels :measured)
                            :actual #(27 91 52 56 59 50 52 59 56 48 59 52 56 48 59 54 52 48 116))
                    "\\x1b[48;24;80;480;640t")))
    (is string= (second entry) (t::human-observation (first entry)))
    (is string= (second entry) (t::observation-text (first entry))))
  (let ((text (t::human-observation
               (list :input :outcome :unobservable
                     :reason (concatenate 'string (string #\Esc) (make-string 200 :initial-element #\a))))))
    (false (position #\Esc text))
    (true (< (length text) 200))))

(define-test snapshot-runs-the-capture-command
  :parent runner
  (with-capture-directory (directory)
    (let* ((session (capturing-session directory))
           (result (t::run-case session
                                (runner-case "s/g/b#demo"
                                             '((:send (:csi "2" #\J) (:csi "" #\H) (:text "hi"))
                                               (:expect-cursor 1 3)
                                               (:show-observation :at (5 1) :label "Cursor: ")
                                               (:snapshot)))
                                *runner-probe*)))
      (is eq :pass (t::result-outcome result))
      (is equal '((:kind :png :path "run-x.lisp.evidence/s/g/b--demo.png")) (t::result-evidence result))
      (is string= (format nil "still~%") (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo.png"))
      (true (search (format nil "~C[5;1HCursor: row 1, column 3" #\Esc) (transcript-text result)))
      (is eq nil (t::result-note result)))))

(define-test snapshot-after-a-failed-assertion
  :parent runner
  (with-capture-directory (directory)
    (let* ((session (capturing-session directory))
           (result (t::run-case session
                                (runner-case "s/g/b#demo"
                                             '((:send (:csi "3;7" #\H))
                                               (:expect-cursor 9 9)
                                               (:expect-cursor 3 7)
                                               (:send (:text "after"))
                                               (:show-observation :at (1 1) :label "At ")
                                               (:snapshot :name "end" :video 300)))
                                *runner-probe*)))
      (is eq :fail (t::result-outcome result))
      (is equal '(:cursor 3 7) (t::result-observed result))
      (is equal '(:cursor 9 9) (t::result-expected result))
      (is equal '((:kind :mp4 :path "run-x.lisp.evidence/s/g/b--demo-end.mp4")) (t::result-evidence result))
      (is string= (format nil "video 300~%")
          (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo-end.mp4"))
      (true (search "after" (transcript-text result)))
      (true (search "At (not checked: an earlier step failed)" (transcript-text result)))
      (false (search "At row 3, column 7" (transcript-text result)))
      (is = 1 (occurrences (format nil "~C[6n" #\Esc) (transcript-text result)))))
  (with-capture-directory (directory)
    (let ((result (t::run-case (capturing-session directory)
                               (runner-case "s/g/b#demo"
                                            '((:send (:csi "3;7" #\H))
                                              (:expect-cursor 3 7)
                                              (:show-observation :at (1 1) :label "First ")
                                              (:expect-cursor 9 9)
                                              (:show-observation :at (2 1) :label "Second ")
                                              (:snapshot)))
                               *runner-probe*)))
      (is eq :fail (t::result-outcome result))
      (true (search "First row 3, column 7" (transcript-text result)))
      (true (search "Second row 1, column 22" (transcript-text result)))))
  (let ((result (t::run-case (make-fake-session)
                             (runner-case "s/g/b#plain" '((:expect-cursor 9 9) (:send (:text "after"))))
                             *runner-probe*)))
    (is eq :fail (t::result-outcome result))
    (false (search "after" (transcript-text result)))))

(define-test capture-never-fails-a-test
  :parent runner
  (with-capture-directory (directory)
    (flet ((run (command steps)
             (t::run-case (capturing-session directory :command command)
                          (runner-case "s/g/b#demo" steps)
                          *runner-probe*)))
      (let ((result (run "echo boom >&2; exit 3; true" '((:expect-cursor 1 1) (:snapshot)))))
        (is eq :pass (t::result-outcome result))
        (is equal '() (t::result-evidence result))
        (true (search "capture failed: the capture command exited 3: boom" (t::result-note result))))
      (let ((result (run "true" '((:expect-cursor 1 1) (:snapshot)))))
        (is eq :pass (t::result-outcome result))
        (true (search "wrote no run-x.lisp.evidence/s/g/b--demo.png" (t::result-note result))))
      (let ((result (run "true" '((:expect-cursor 9 9) (:snapshot)))))
        (is eq :fail (t::result-outcome result))
        (true (search "capture failed" (t::result-note result))))
      (is eq :error (t::result-outcome (run "true" '((:snapshot :name 7)))))
      (is eq :error (t::result-outcome (run "true" '((:snapshot :colour "red")))))
      (is eq :error (t::result-outcome (run "true" '((:show-observation :at 3)))))))
  (let ((result (t::run-case (make-fake-session)
                             (runner-case "s/g/b#demo" '((:expect-cursor 1 1) (:snapshot)))
                             *runner-probe*)))
    (is eq :pass (t::result-outcome result))
    (is equal '() (t::result-evidence result))
    (is string= "snapshot skipped: no capture configured" (t::result-note result))))

(define-test snapshot-flushes-before-capturing
  :parent runner
  (with-capture-directory (directory)
    (multiple-value-bind (session fake) (make-fake-session)
      (setf (t::session-capture session)
            (t::make-capture :run-file (capture-run-file directory)
                             :command "printf '%s' \"$1\" > \"$1.png\"; true"
                             :settle-ms 0))
      (t::run-case session (runner-case "s/g/b#demo" '((:send (:text "x")) (:snapshot)))
                   *runner-probe*)
      (true (find-if (lambda (octets) (search (t::encode-form '(:csi "" #\c)) octets))
                     (fake-received fake))))))

(define-test snapshot-on-a-grid-backend
  :parent runner
  (with-capture-directory (directory)
    (let ((session (make-gridded-session (grid-from-lines '("a<b " "  & ") '(2 3)))))
      (setf (t::session-capture session)
            (t::make-capture :run-file (capture-run-file directory) :command "exit 9"))
      (let ((result (t::run-case session (runner-case "s/g/b#demo" '((:snapshot)))
                                 '(:geometry (2 4)))))
        (is eq :visual-unconfirmed (t::result-outcome result))
        (false (t::result-conformance result))
        (is equal '((:kind :txt :path "run-x.lisp.evidence/s/g/b--demo.txt")
                    (:kind :svg :path "run-x.lisp.evidence/s/g/b--demo.svg"))
            (t::result-evidence result))
        (is string= (format nil "2 rows x 4 columns; cursor at row 2, column 3~%+----+~%|a<b |~%|  & |~%+----+~%")
            (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo.txt"))
        (let ((svg (capture-file-text directory "run-x.lisp.evidence/s/g/b--demo.svg")))
          (true (search ">a</text>" svg))
          (true (search ">&lt;</text>" svg))
          (true (search ">&amp;</text>" svg))
          (true (search "<rect x=\"28\" y=\"28\" width=\"10\" height=\"20\"" svg)))))))

(define-test provenance-capture-command
  :parent runner
  (is string= "scripts/capture-x11.sh"
      (t::provenance-capture-command "/home/u/my repo/scripts/capture-x11.sh" #p"/home/u/my repo/"))
  (is string= "scripts/capture-x11.sh" (t::provenance-capture-command "scripts/capture-x11.sh" #p"/r/"))
  (is string= "/elsewhere/capture.sh" (t::provenance-capture-command "/elsewhere/capture.sh" #p"/r/"))
  (is eq nil (t::provenance-capture-command nil #p"/r/")))

(define-test environment-capture
  :parent runner
  (let ((saved-command (uiop:getenv "TTEST_CAPTURE_CMD"))
        (saved-settle (uiop:getenv "TTEST_CAPTURE_SETTLE_MS")))
    (unwind-protect
         (progn
           (sb-posix:setenv "TTEST_CAPTURE_CMD" "scripts/capture-x11.sh" 1)
           (sb-posix:setenv "TTEST_CAPTURE_SETTLE_MS" "50" 1)
           (let ((capture (t::environment-capture #p"/r/run.lisp")))
             (is string= "scripts/capture-x11.sh" (t::capture-command capture))
             (is = 50 (t::capture-settle-ms capture)))
           (sb-posix:unsetenv "TTEST_CAPTURE_CMD")
           (sb-posix:setenv "TTEST_CAPTURE_SETTLE_MS" "soon" 1)
           (let ((capture (t::environment-capture #p"/r/run.lisp")))
             (is eq nil (t::capture-command capture))
             (is = 200 (t::capture-settle-ms capture))))
      (if saved-command
          (sb-posix:setenv "TTEST_CAPTURE_CMD" saved-command 1)
          (sb-posix:unsetenv "TTEST_CAPTURE_CMD"))
      (if saved-settle
          (sb-posix:setenv "TTEST_CAPTURE_SETTLE_MS" saved-settle 1)
          (sb-posix:unsetenv "TTEST_CAPTURE_SETTLE_MS")))))

(define-test unmet-assumption-still-captures-the-demo
  :parent runner
  (with-capture-directory (directory)
    (let* ((session (capturing-session directory))
           (outcomes (make-hash-table :test 'equal))
           (demo (runner-case "s/g/u#demo" '((:send (:csi "2" #\J) (:text "picture"))
                                             (:expect-cursor 9 9)
                                             (:snapshot))))
           (plain (runner-case "s/g/u#plain" '((:send (:text "never")) (:expect-cursor 1 1))))
           (results (progn
                      (setf (gethash "s/g/bad" outcomes) :fail)
                      (t::run-behaviour session
                                      (runner-resolved (runner-behaviour "s/g/u" :assumes '("s/g/bad"))
                                                       demo plain)
                                      *runner-probe* outcomes nil))))
      (destructuring-bind (demo-result plain-result) results
        (is eq :unobservable (t::result-outcome demo-result))
        (is eq nil (t::result-observed demo-result))
        (is eq nil (t::result-expected demo-result))
        (is string= "assumes s/g/bad, which came out fail; the demo ran only to capture the screen"
            (t::result-note demo-result))
        (true (t::assumption-note-p (t::result-note demo-result)))
        (false (t::assumption-note-p "the demo ran only to capture the screen"))
        (is equal '((:kind :png :path "run-x.lisp.evidence/s/g/u--demo.png")) (t::result-evidence demo-result))
        (true (search "picture" (transcript-text demo-result)))
        (is eq :unobservable (t::result-outcome plain-result))
        (is = 0 (length (t::result-transcript plain-result)))
        (is equal '() (t::result-evidence plain-result))))))

(defun reporting-responder (fake &key modes status presentation checksum)
  (let ((parser (t::make-reply-parser))
        (respond (fake-responder fake)))
    (lambda (octets)
      (let ((replies
              (loop for control in (t::feed-parser parser octets)
                    for kind = (t::control-kind control)
                    for final = (t::control-final control)
                    for intermediate = (t::control-intermediate control)
                    for params = (t::control-params control)
                    append (cond ((and (eq kind :csi) (equal intermediate "$") (eql final #\p))
                                  (let* ((private (t::control-private control))
                                         (mode (list (if (string= private "?") :dec :ansi) (first params)))
                                         (ps (cdr (assoc mode modes :test #'equal))))
                                    (list (t::encode-form
                                           (list :csi (format nil "~A~D;~D$" private (first params) (or ps 0))
                                                 #\y)))))
                                 ((and (eq kind :dcs) (equal intermediate "$") (eql final #\q))
                                  (let ((answer (assoc (t::control-payload control) status :test #'string=)))
                                    (list (t::encode-form
                                           (list :dcs (if answer
                                                          (format nil "~D$r~A" (second answer) (third answer))
                                                          "0$r"))))))
                                 ((and (eq kind :csi) (equal intermediate "$") (eql final #\w))
                                  (let ((payload (cdr (assoc (first params) presentation))))
                                    (and payload
                                         (list (t::encode-form
                                                (list :dcs (format nil "~D$u~A" (first params) payload)))))))
                                 ((and (eq kind :csi) (equal intermediate "*") (eql final #\y) checksum)
                                  (multiple-value-bind (pid value) (funcall checksum params)
                                    (list (t::encode-form (list :dcs (format nil "~D!~~~4,'0X" pid value))))))))))
        (t::join-octets (cons (funcall respond octets) replies))))))

(defun make-reporting-session (&rest options &key modes status presentation checksum &allow-other-keys)
  (declare (ignore modes status presentation checksum))
  (let* ((fake (make-fake-terminal))
         (transport (make-instance 't::scripted-transport
                                   :responder (apply #'reporting-responder fake options))))
    (t::transport-open transport)
    (values (make-instance 't::session :transport transport :timeout 0.05) fake)))

(defparameter *reporting-probe*
  '(:geometry (24 80) :decrqm :answered :decrqss :answered :decrqpsr :answered))

(defun run-steps (session steps &optional (probe *reporting-probe*) &rest options)
  (apply #'t::run-case session (runner-case "s/g/r#case" steps) probe options))

(define-test session-routes
  :parent runner
  (let ((session (make-fake-session))
        (calibrated '(:calibrated :negated t :erased 0 :space 32)))
    (is equal '(:cpr :reply) (t::session-routes session '()))
    (is equal '(:cpr :checksum :decrqm :decrqss :decrqpsr :reply)
        (t::session-routes session (list :decrqm :answered :decrqss :answered :decrqpsr :answered
                                         :decrqcra calibrated)))
    (is equal '(:cpr :decrqm :reply)
        (t::session-routes session (list :decrqm :answered :decrqss :unanswered :decrqcra :uncalibrated)))
    (is equal '(:cpr :decrqm :decrqss :decrqpsr :reply)
        (t::session-routes session (list :decrqm :answered :decrqss :answered :decrqpsr :answered
                                         :decrqcra calibrated :max-level 3)))
    (is equal '(:cpr :reply)
        (t::session-routes session (list :decrqm :answered :decrqcra calibrated :max-level 2)))
    (is equal '(:cpr :decrqm :reply)
        (t::session-routes session (list :decrqm :answered :max-level nil))))
  (is equal '(:cpr :grid :reply)
      (t::session-routes (make-gridded-session (grid-from-lines '("a") '(1 1))) '())))

(define-test via-picks-the-first-available-group
  :parent runner
  (let ((session (make-reporting-session :modes '(((:dec 6) . 1)))))
    (let ((result (run-steps session '((:send (:csi "?6" #\h))
                                       (:via (:decrqm (:expect-mode (:dec 6) :set))
                                             (:cpr (:expect-cursor 1 1)))))))
      (is eq :pass (t::result-outcome result))
      (is equal '(:mode (:dec 6) :set 1) (t::result-observed result))
      (is equal "(:route :decrqm)" (t::result-note result)))
    (let ((result (run-steps session '((:send (:csi "?6" #\h))
                                       (:via (:decrqm (:expect-mode (:dec 6) :set))
                                             (:cpr (:expect-cursor 1 1))))
                             '(:geometry (24 80)))))
      (is eq :pass (t::result-outcome result))
      (is equal '(:cursor 1 1) (t::result-observed result))
      (is equal "(:route :cpr)" (t::result-note result)))
    (let ((result (run-steps session '((:via ((:decrqm :decrqss) (:expect-mode (:dec 6) :set))
                                             (:checksum (:expect-checksum (1 1 1 1) :reply-shape t))))
                             '(:geometry (24 80) :decrqm :answered))))
      (is eq :unobservable (t::result-outcome result))
      (is equal "no route: needs one of (:decrqm :decrqss), :checksum" (t::result-note result)))
    (is eq :refused-by-policy
        (t::result-outcome (run-steps session '((:via (:checksum (:expect-checksum (1 1 1 1) :reply-shape t))))
                                      '(:geometry (24 80) :decrqcra :refused))))
    (is eq :unobservable
        (t::result-outcome (run-steps session '((:via (:checksum (:expect-checksum (1 1 1 1) :reply-shape t))))
                                      '(:geometry (24 80) :decrqcra :refused :max-level 3))))
    (let ((result (run-steps session '((:send (:csi "3;7" #\H))
                                       (:via (:cpr (:expect-cursor 3 7) (:expect-cursor 9 9)))
                                       (:expect-cursor 1 1)))))
      (is eq :fail (t::result-outcome result))
      (is equal '(:cursor 9 9) (t::result-expected result)))
    (dolist (bad '((:via)
                   (:via (:pixels (:expect-cursor 1 1)))
                   (:via (:cpr (:via (:cpr (:expect-cursor 1 1)))))
                   (:via (:cpr (:snapshot)))))
      (is eq :error (t::result-outcome (run-steps session (list bad)))))))

(define-test max-level-hides-report-routes
  :parent runner
  (let* ((session (make-reporting-session :modes '(((:dec 6) . 1))))
         (probe (append *reporting-probe* '(:max-level 2)))
         (steps '((:via (:decrqm (:expect-mode (:dec 6) :reset)) (:cpr (:expect-cursor 1 1))))))
    (is eq :fail (t::result-outcome (run-steps session steps)))
    (let ((result (run-steps session steps probe)))
      (is eq :pass (t::result-outcome result))
      (is equal "(:route :cpr)" (t::result-note result)))
    (let ((result (run-steps session '((:expect-mode (:dec 6) :set)) probe)))
      (is eq :unobservable (t::result-outcome result))
      (is equal "no route: needs one of :decrqm" (t::result-note result))
      (false (search (t::encode-form '(:csi "?6$" #\p)) (t::result-transcript result))))))

(define-test expect-mode-steps
  :parent runner
  (let ((session (make-reporting-session :modes '(((:dec 6) . 1) ((:ansi 4) . 2) ((:dec 2) . 3)))))
    (flet ((outcome (&rest steps)
             (let ((result (run-steps session steps)))
               (values (t::result-outcome result) (t::result-observed result) (t::result-note result)))))
      (is eq :pass (outcome '(:expect-mode (:dec 6) :set)))
      (is eq :pass (outcome '(:expect-mode (:ansi 4) :reset)))
      (is eq :pass (outcome '(:expect-mode (:dec 2) (:one-of :set :permanently-set))))
      (is eq :pass (outcome '(:expect-mode (:dec 99) :not-recognised)))
      (multiple-value-bind (outcome observed) (outcome '(:expect-mode (:dec 2) :set))
        (is eq :fail outcome)
        (is equal '(:mode (:dec 2) :permanently-set 3) observed)
        (is string= "DECRQM says ?2 is permanently set (3)" (t::observation-text observed)))
      (is eq :error (outcome '(:expect-mode 6 :set)))
      (is eq :error (outcome '(:expect-mode (:dec 6) :on)))
      (is eq :error (outcome '(:expect-mode (:dec 6) (:one-of))))))
  (let ((result (run-steps (make-fake-session) '((:expect-mode (:dec 6) :set)))))
    (is eq :unobservable (t::result-outcome result))
    (is equal "DECRQM not answered" (t::result-note result))))

(define-test expect-status-steps
  :parent runner
  (let ((session (make-reporting-session :status '(("r" 1 "3;10r") ("m" 1 "0;7;1;4m") (" q" 1 "2 q")
                                                   ("z" 0 "")))))
    (flet ((outcome (&rest steps)
             (let ((result (run-steps session steps)))
               (values (t::result-outcome result) (t::result-observed result)))))
      (multiple-value-bind (outcome observed) (outcome '(:expect-status "r" :params (3 10)))
        (is eq :pass outcome)
        (is equal '(:status "r" "3;10r" (:validity 1)) observed)
        (is string= "DECRQSS \"r\" answered \"3;10r\" (flag 1)" (t::observation-text observed)))
      (is eq :fail (outcome '(:expect-status "r" :params (1 24))))
      (is eq :pass (outcome '(:expect-status "r" :params (:int :int))))
      (is eq :pass (outcome '(:expect-status "m" :params (:sgr-set 1 4 7))))
      (is eq :fail (outcome '(:expect-status "m" :params (:sgr-set 1 7))))
      (is eq :pass (outcome '(:expect-status " q" :params (2))))
      (is eq :fail (outcome '(:expect-status " q" :params (2) :intermediate "")))
      (is eq :unsupported (outcome '(:expect-status "z")))
      (is eq :pass (outcome '(:expect-invalid-status "z")))
      (is eq :fail (outcome '(:expect-invalid-status "r")))
      (is eq :error (outcome '(:expect-status "")))
      (is eq :error (outcome '(:expect-status "r" :colour 1)))
      (is eq :error (outcome '(:expect-status "r" :params (:bogus))))
      (is eq :error (outcome '(:expect-invalid-status)))))
  (let ((result (run-steps (make-fake-session) '((:expect-status "r" :params (1 24))))))
    (is eq :unobservable (t::result-outcome result))
    (is equal "DECRQSS not answered" (t::result-note result))))

(define-test selector-parts
  :parent runner
  (is equal '("" "" #\m) (multiple-value-list (t::selector-parts "m")))
  (is equal '("" " " #\q) (multiple-value-list (t::selector-parts " q")))
  (is equal '("" "\"" #\p) (multiple-value-list (t::selector-parts "\"p")))
  (is equal '(">" "" #\m) (multiple-value-list (t::selector-parts ">m")))
  (is equal '(1 4 7) (t::control-params (t::payload-control "1;4;7m")))
  (false (t::payload-control ""))
  (is equal '("1" "4") (t::sgr-set '(0 4 1)))
  (is equal '() (t::sgr-set '(nil))))

(define-test expect-cursor-report-steps
  :parent runner
  (let ((session (make-reporting-session
                  :presentation '((1 . "5;10;1;I;@;I;0;2;@;B0%5<") (2 . "9/17/25")))))
    (flet ((outcome (&rest steps)
             (let ((result (run-steps session steps)))
               (values (t::result-outcome result) (t::result-observed result)))))
      (is eq :pass (outcome '(:expect-cursor-report :row 5 :col 10 :page 1)))
      (is eq :pass (outcome '(:expect-cursor-report :origin t :pending-wrap t)))
      (is eq :pass (outcome '(:expect-cursor-report :attrs (:reverse :bold) :gl 0 :gr 2)))
      (is eq :pass (outcome '(:expect-cursor-report :g0 "B" :g1 "0" :g2 "%5" :g3 "<")))
      (is eq :pass (outcome '(:expect-cursor-report :charset-sizes (94 94 94 94))))
      (multiple-value-bind (outcome observed) (outcome '(:expect-cursor-report :row 5 :origin nil))
        (is eq :fail outcome)
        (is equal '(:cursor-report :row 5 :origin t) observed))
      (is eq :pass (outcome '(:expect-tab-stops (9 17 25))))
      (is eq :fail (outcome '(:expect-tab-stops (:every 8))))
      (multiple-value-bind (outcome observed) (outcome '(:expect-tab-stops (9 17)))
        (is eq :fail outcome)
        (is equal '(:tab-stops (9 17 25)) observed))
      (is eq :error (outcome '(:expect-cursor-report :colour 1)))
      (is eq :error (outcome '(:expect-tab-stops 9)))))
  (is equal '(9 17 25) (t::resolve-tab-stops '(:every 8) '(24 30)))
  (is equal '(:row 1 :col 2 :page 1 :protected nil :ss2 nil :ss3 nil :origin nil :pending-wrap t :attrs (:underline) :gl 1 :gr 3
              :g0 "B" :g1 "B" :g2 nil :g3 nil :charset-sizes (96 94 94 94))
      (t::decode-cursor-report '(:row 1 :col 2 :page 1 :rendition 2 :attributes 0 :flags 8
                                 :gl 1 :gr 3 :sizes 1 :designators "BB")))
  (let ((result (run-steps (make-fake-session) '((:expect-tab-stops (9))))))
    (is eq :unobservable (t::result-outcome result))
    (is equal "DECRQPSR not answered" (t::result-note result))))

(define-test expect-checksum-steps
  :parent runner
  (let* ((sums '(((1 1 1 3) . #x1234) ((2 1 2 3) . #x1234) ((3 1 3 3) . #x4321)))
         (session (make-reporting-session
                   :checksum (lambda (params)
                               (values (first params)
                                       (or (cdr (assoc (subseq params 2) sums :test #'equal)) 0)))))
         (probe '(:geometry (24 80) :decrqcra (:uncalibrated :observed 0))))
    (flet ((outcome (&rest steps)
             (let ((result (run-steps session steps probe)))
               (values (t::result-outcome result) (t::result-observed result) (t::result-note result)))))
      (is eq :pass (outcome '(:expect-checksum (1 1 1 3) :equals (:rect 2 1 2 3))))
      (is eq :fail (outcome '(:expect-checksum (1 1 1 3) :equals (3 1 3 3))))
      (is eq :pass (outcome '(:expect-checksum (1 1 1 3) :differs-from (:rect 3 1 3 3))))
      (multiple-value-bind (outcome observed) (outcome '(:expect-checksum (1 1 1 3) :reply-shape t))
        (is eq :pass outcome)
        (is equal (list :checksum '(1 1 1 3) :pid t::*checksum-pid* :value #x1234) observed))
      (is eq :error (outcome '(:expect-checksum (1 1 1 3))))
      (is eq :error (outcome '(:expect-checksum (1 1 1) :reply-shape t))))
    (let ((liar (make-reporting-session :checksum (lambda (params) (declare (ignore params)) (values 1 0)))))
      (is eq :fail (t::result-outcome (run-steps liar '((:expect-checksum (1 1 1 1) :reply-shape t)) probe))))
    (is equal "DECRQCRA not answered"
        (t::result-note (run-steps session '((:expect-checksum (1 1 1 1) :reply-shape t))
                                   '(:geometry (24 80) :decrqcra :unanswered))))))

(define-test detection-is-live
  :parent runner
  (let* ((session (make-fake-session :da1 "?62;1;2;6c"))
         (outcomes (make-hash-table :test 'equal))
         (probe '(:geometry (24 80) :da1 "?62;1;2;6c")))
    (flet ((run (detection &key (required t) (steps '((:expect-cursor 1 1))))
             (let ((behaviour (runner-behaviour "s/g/d")))
               (setf (t::behaviour-detection behaviour) detection
                     (t::behaviour-required behaviour) required)
               (t::run-behaviour session (runner-resolved behaviour (runner-case "s/g/d#case" steps))
                                 probe outcomes nil))))
      (let ((result (first (run '(:da1-feature 4)))))
        (is eq :unsupported (t::result-outcome result))
        (is equal "detection: DA1 does not list feature 4" (t::result-note result)))
      (is eq :not-applicable (t::result-outcome (first (run '(:da1-feature 4) :required nil))))
      (is eq :pass (t::result-outcome (first (run '(:da1-feature 6)))))
      (is eq :pass (t::result-outcome (first (run '(:decrqm 6)))))
      (is eq :pass (t::result-outcome (first (run '(:query (:csi "5" #\n) (:csi :params (0) :final #\n))))))
      (let ((result (first (run '(:da1-feature 4) :steps '((:send (:csi "2;2" #\H)) (:detect) (:expect-cursor 1 1))))))
        (is eq :unsupported (t::result-outcome result))
        (true (search (t::encode-form '(:csi "2;2" #\H)) (t::result-transcript result))))))
  (let ((session (make-reporting-session :modes '(((:dec 1049) . 0)))))
    (let ((result (first (t::run-behaviour session
                                           (runner-resolved
                                            (let ((behaviour (runner-behaviour "s/g/d")))
                                              (setf (t::behaviour-detection behaviour) '(:decrqm 1049))
                                              behaviour)
                                            (runner-case "s/g/d#case" '((:expect-cursor 1 1))))
                                           *reporting-probe* (make-hash-table :test 'equal) nil))))
      (is eq :unsupported (t::result-outcome result))
      (is equal "detection: DECRQM says ?1049 is not recognised (0)" (t::result-note result)))))

(define-test restore-runs-after-the-steps-and-reprobes
  :parent runner
  (multiple-value-bind (session fake) (make-fake-session)
    (declare (ignore fake))
    (let ((probe '(:geometry (24 80) :da1 "?6c" :da1-pp 6 :level 1 :max-level 1)))
      (setf (t::session-probe-result session) probe)
      (multiple-value-bind (result probe-after)
          (t::run-case session
                       (runner-case "s/g/s#case" '((:send (:csi "61;1\"" #\p)) (:expect-cursor 9 9))
                                    :restore '((:send (:decscl :probed))))
                       probe)
        (is eq :fail (t::result-outcome result))
        (true (search "reprobed after DECSCL" (t::result-note result)))
        (false (search (t::encode-form '(:csi "61;1\"" #\p))
                       (subseq (t::result-transcript result)
                               (1+ (search (t::encode-form '(:csi "61;1\"" #\p)) (t::result-transcript result))))))
        (is = 1 (getf probe-after :max-level))
        (is = 1 (getf probe-after :level))
        (is eq probe-after (t::session-probe-result session)))
      (multiple-value-bind (result probe-after)
          (t::run-case session (runner-case "s/g/s#plain" '((:expect-cursor 1 1))
                                            :restore '((:send (:csi "1;1" #\H))))
                       probe)
        (is eq :pass (t::result-outcome result))
        (is eq nil (t::result-note result))
        (is eq probe probe-after))
      (let ((result (t::run-case session (runner-case "s/g/s#bad" '((:expect-cursor 1 1))
                                                      :restore '((:expect-cursor 1 1)))
                                 probe)))
        (is eq :error (t::result-outcome result))
        (true (t::result-leaked result))
        (true (search "restore failed" (t::result-note result)))))))

(define-test grid-clause-attributes
  :parent runner
  (true (t::runner-grid-clause-p '(:cell 1 1 "A" :attrs (:bold :reverse))))
  (false (t::runner-grid-clause-p '(:cell 1 1 "A" :attrs (:sparkly))))
  (false (t::runner-grid-clause-p '(:row 1 "A" :attrs (:bold))))
  (is equal '(:cell 1 2 "A" :attrs (:bold :reverse))
      (t::resolve-grid-clause '(:cell 1 (:cols -78) "A" :attrs (:reverse :bold)) '(24 80)))
  (is equal "U+250C" (t::clauses-unreadable-character '((:row 1 "a┌"))))
  (is equal "a wide character's spacer" (t::clauses-unreadable-character '((:cell 1 2 ""))))
  (false (t::clauses-unreadable-character '((:row 1 "abc") (:cell 1 1 "é"))))
  (let ((session (make-gridded-session (grid-from-lines '("ab") '(1 3)))))
    (let ((result (t::run-case session (runner-case "s/g/g#case" '((:expect-grid (:cell 1 1 "a" :attrs (:bold)))))
                               '(:geometry (1 2)))))
      (is eq :pass (t::result-outcome result))
      (is = 2 (t::result-tier result))
      (is equal "attribute expectations skipped: the grid backend reports no attributes"
          (t::result-note result)))))

(define-test expect-grid-route-choice
  :parent runner
  (let ((session (make-fake-session))
        (calibrated '(:geometry (24 80) :decrqcra (:calibrated :negated t :erased 0 :space 32
                                                    :attributes (:bold #x80) :pid-echo t))))
    (let ((result (run-steps session '((:send (:text "x")) (:expect-grid (:row 1 "x┌")) (:expect-cursor 1 2))
                             calibrated)))
      (is eq :pass (t::result-outcome result))
      (true (search "checksum route cannot read U+250C" (t::result-note result))))
    (let ((result (run-steps session '((:expect-grid (:cell 1 1 "x" :attrs (:reverse)))) calibrated)))
      (is eq :unobservable (t::result-outcome result))
      (is equal "checksum route cannot read the reverse attribute on this terminal" (t::result-note result)))
    (let ((result (run-steps session '((:expect-grid (:cell 1 1 "x"))) (append calibrated '(:max-level 3)))))
      (is eq :unobservable (t::result-outcome result))
      (is equal "grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 3 hides DECRQCRA)"
          (t::result-note result)))
    (let ((result (run-steps session '((:expect-grid (:cell 1 1 "x"))) '(:geometry (24 80) :decrqcra :refused))))
      (is eq :refused-by-policy (t::result-outcome result))
      (true (search "refuses DECRQCRA" (t::result-note result))))
    (let ((result (run-steps session '((:send (:csi "1;1" #\H))
                                       (:via (:checksum (:expect-grid (:row 1 "┌"))) (:cpr (:expect-cursor 1 1))))
                             calibrated)))
      (is eq :pass (t::result-outcome result))
      (is equal "(:route :cpr)" (t::result-note result)))))

(define-test run-header-records-max-level-and-routes
  :parent runner
  (let* ((catalog (runner-catalog))
         (run (t::run-standard catalog "xterm-102" "dec-vt102" (make-fake-session)
                               :include-draft t :run-id "r" :nixpkgs nil :catalog-rev "x"
                               :max-level 1)))
    (is = 1 (t::run-max-level run))
    (is = 1 (getf (t::run-probe run) :max-level))
    (is equal '(:cpr :reply) (t::run-routes run))
    (let ((header (t::run-form run)))
      (is = 1 (getf (rest header) :max-level))
      (is equal '(:cpr :reply) (getf (rest header) :routes))))
  (let ((run (t::run-standard (runner-catalog) "xterm-102" "dec-vt102" (make-fake-session)
                              :include-draft t :run-id "r" :nixpkgs nil :catalog-rev "x")))
    (is eq nil (t::run-max-level run))
    (false (member :max-level (rest (t::run-form run))))))

(defun xterm-420-session (&rest initargs)
  (apply #'make-fake-session :da1 "?64;1;2;6;9;15;16;17;18;21;22;28;29c" :xtversion "XTerm(412)"
         :decrqm t :decrqss t :decrqpsr t :decrqcra t initargs))

(define-test checksum-route-on-an-xterm-like-run
  :parent runner
  (let* ((catalog (runner-catalog))
         (run (t::run-standard catalog "xterm-102" "dec-vt102" (xterm-420-session)
                               :include-draft t :run-id "r" :nixpkgs nil :catalog-rev "x"))
         (grid-results (remove-if-not (lambda (result) (= 2 (t::result-tier result))) (t::run-results run))))
    (is eq :answered (getf (t::run-probe run) :decrqm))
    (is eq :calibrated (first (getf (t::run-probe run) :decrqcra)))
    (is equal '(:cpr :checksum :decrqm :decrqss :decrqpsr :reply) (t::run-routes run))
    (true grid-results)
    (true (every (lambda (result)
                   (and (eq :pass (t::result-outcome result))
                        (search "(:route :checksum)" (t::result-note result))))
                 grid-results))
    (let ((origin (runner-result run "dec-vt100/reports/cpr-honours-origin-mode#home-of-region")))
      (is eq :pass (t::result-outcome origin))
      (true (search "cursor clauses skipped on the checksum route" (t::result-note origin)))))
  (let* ((run (t::run-standard (runner-catalog) "xterm-102" "dec-vt102" (xterm-420-session)
                               :include-draft t :run-id "r" :nixpkgs nil :catalog-rev "x" :max-level 1)))
    (is equal '(:cpr :reply) (t::run-routes run))
    (true (every (lambda (result) (= 1 (t::result-tier result))) (t::run-results run)))
    (true (some (lambda (result)
                  (search "no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)"
                          (or (t::result-note result) "")))
                (t::run-results run)))
    (is equal '("dec-vt100/reports/da1-vt100-parameters")
        (mapcar #'car (remove :pass (t::behaviour-outcomes run) :key #'cdr)))))

(define-test report-steps-against-the-fake-terminal
  :parent runner
  (multiple-value-bind (session fake) (xterm-420-session)
    (declare (ignore fake))
    (let ((probe (t::session-probe session)))
      (flet ((outcome (&rest steps)
               (let ((result (t::run-case session (runner-case "s/g/f#case" steps) probe)))
                 (values (t::result-outcome result) (t::result-observed result) (t::result-note result)))))
        (is eq :pass (outcome '(:send (:csi "?6" #\h))
                              '(:expect-mode (:dec 6) :set)
                              '(:send (:csi "?6" #\l))))
        (is eq :pass (outcome '(:send (:csi "5;10" #\r)) '(:expect-status "r" :params (5 10))
                              '(:send (:csi "" #\r))))
        (is eq :pass (outcome '(:send (:csi "1;7" #\m)) '(:expect-status "m" :params (:sgr-set 7 1))
                              '(:send (:csi "0" #\m))))
        (is eq :pass (outcome '(:send (:csi "3;7" #\H)) '(:expect-cursor-report :row 3 :col 7 :origin nil)))
        (is eq :pass (outcome '(:expect-tab-stops (:every 8))))
        (is eq :pass (outcome '(:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "ab") (:csi "2;1" #\H) (:text "ab"))
                              '(:expect-checksum (1 1 1 2) :equals (:rect 2 1 2 2))
                              '(:expect-checksum (1 1 1 2) :differs-from (:rect 3 1 3 2))
                              '(:expect-checksum (1 1 1 2) :reply-shape t)))
        (is eq :pass (outcome '(:send (:csi "2" #\J) (:csi "1;1" #\H) (:csi "1" #\m) (:text "B") (:csi "0" #\m)
                                (:text "c"))
                              '(:expect-grid (:cell 1 1 "B" :attrs (:bold)) (:cell 1 2 "c" :attrs ()) (:row 1 "Bc"))))
        (multiple-value-bind (outcome observed) (outcome '(:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "x"))
                                                         '(:expect-grid (:cell 1 1 "x" :attrs (:reverse))))
          (is eq :fail outcome)
          (is equal '(:grid (:cell 1 1 "x" :attrs ())) observed))))))

(define-test checksum-route-reads-only-exact-cells
  :parent runner
  (multiple-value-bind (session fake) (xterm-420-session)
    (declare (ignore fake))
    (let ((probe (t::session-probe session)))
      (flet ((run (&rest steps)
               (let ((result (t::run-case session (runner-case "s/g/x#case" steps) probe)))
                 (list (t::result-outcome result) (t::result-observed result) (t::result-note result)))))
        (destructuring-bind (outcome observed note)
            (run '(:send (:csi "2" #\J) (:csi "3;1" #\H) (:text "EFG")) '(:expect-grid (:row 3 "ABC")))
          (is eq :fail outcome)
          (is equal '(:grid (:row 3 "EFG")) observed)
          (true (search "also \"A\" with protected" note)))
        (is eq :fail (first (run '(:send (:csi "2" #\J) (:csi "3;1" #\H) (:text "Hillo"))
                                 '(:expect-grid (:row 3 "Hello")))))
        (is eq :fail (first (run '(:send (:csi "2" #\J) (:csi "3;1" #\H) (:text "AB$"))
                                 '(:expect-grid (:row 3 "AB")))))
        (is eq :fail (first (run '(:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "X"))
                                 '(:expect-grid (:cell 1 1 "T")))))
        (is eq :fail (first (run '(:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "x"))
                                 '(:expect-grid (:cell 1 1 "X")))))
        (is eq :pass (first (run '(:send (:csi "2" #\J) (:csi "3;1" #\H) (:text "ABC"))
                                 '(:expect-grid (:row 3 "ABC")))))
        (destructuring-bind (outcome observed note)
            (run '(:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "T") (:csi "5;10" #\r) (:csi "?6" #\h)
                   (:csi "1;1" #\H) (:text "Q"))
                 '(:expect-grid (:cell 5 1 "Q") (:cell 1 1 "T"))
                 '(:send (:csi "?6" #\l) (:csi "" #\r)))
          (is eq :unobservable outcome)
          (false observed)
          (true (search "cell (1,1) is outside the origin-mode region (rows 5-10)" note))
          (false (search "DECRQCRA not answered" note)))))))

(define-test presentation-replies-that-carry-no-data
  :parent runner
  (multiple-value-bind (session fake) (xterm-420-session)
    (declare (ignore fake))
    (let ((probe (t::session-probe session)))
      (flet ((run (&rest steps)
               (let ((result (t::run-case session (runner-case "s/g/t#case" steps) probe)))
                 (list (t::result-outcome result) (t::result-observed result) (t::result-note result)))))
        (is equal '(:pass (:tab-stops ()) nil)
            (run '(:send (:csi "3" #\g)) '(:expect-tab-stops ())))
        (is equal '(:fail (:tab-stops ()) nil)
            (run '(:send (:csi "3" #\g)) '(:expect-tab-stops (9))))
        (is equal "tab stops at none" (t::report-observation-text '(:tab-stops ())))
        (is equal "DECTABSR answered \"9/x\", which does not parse"
            (t::report-observation-text '(:tab-stops :unparsed "9/x")))
        (is equal "DECCIR answered \"1;1\", which does not parse"
            (t::report-observation-text '(:cursor-report :unparsed "1;1")))))))

(define-test reprobe-error-aborts-the-run
  :parent runner
  (multiple-value-bind (session fake) (xterm-420-session :policy *xterm-policy*)
    (declare (ignore fake))
    (let ((probe (t::session-probe session))
          (original (symbol-function 't::session-reprobe)))
      (unwind-protect
           (progn
             (setf (symbol-function 't::session-reprobe)
                   (lambda (session probe)
                     (declare (ignore session))
                     (append (list :error "synthetic calibration failure") probe)))
             (fail (t::run-case session
                                (runner-case "s/g/s#case"
                                             '((:send (:csi "61;1\"" #\p)) (:expect-cursor 1 1))
                                             :restore '((:send (:csi "1;1" #\H))))
                                probe)
                   't::run-aborted))
        (setf (symbol-function 't::session-reprobe) original))
      (let ((result (t::run-case session (runner-case "s/g/s#case" '((:send (:csi "61;1\"" #\p)) (:expect-cursor 1 1))
                                                      :restore '((:send (:decscl :probed))))
                                 probe)))
        (is eq :pass (t::result-outcome result))))))

(define-test detection-errors-stay-in-the-behaviour
  :parent runner
  (let* ((session (make-fake-session :da1 "?62;1;2;6c"))
         (outcomes (make-hash-table :test 'equal))
         (probe '(:geometry (24 80) :da1 "?62;1;2;6c" :decrqm :answered)))
    (flet ((run (detection &optional (probe probe))
             (let ((behaviour (runner-behaviour "s/g/d")))
               (setf (t::behaviour-detection behaviour) detection)
               (first (t::run-behaviour session (runner-resolved behaviour (runner-case "s/g/d#case"
                                                                                       '((:expect-cursor 1 1))))
                                        probe outcomes nil)))))
      (let ((result (run '(:decrqm))))
        (is eq :error (t::result-outcome result))
        (true (search "detection failed" (t::result-note result))))
      (is eq :error (t::result-outcome (run '(:xtgettcap 7))))
      (let ((vt100 (make-fake-session :da1 "?1;2c")))
        (setf session vt100)
        (is eq :pass (t::result-outcome (run '(:xtgettcap "Su") '(:geometry (24 80) :da1 "?1;2c" :level 1))))
        (is = 0 (count-occurrences (session-ascii "+q") (apply #'concatenate '(vector (unsigned-byte 8))
                                                                 (t::scripted-transport-written
                                                                  (t::session-transport vt100)))))))))

(define-test disputed-is-opt-in
  :parent runner
  (let ((behaviour (runner-behaviour "s/g/dispute" :status :disputed)))
    (false (t::runnable-p behaviour nil))
    (true (t::runnable-p behaviour t))))

(define-test unchecked-assumption-does-not-blank
  :parent runner
  (let* ((session (make-fake-session))
         (behaviour (runner-behaviour "s/g/dependant" :assumes '("outside/g/absent")))
         (entry (runner-resolved behaviour (runner-case "s/g/dependant#one" '((:expect-cursor 1 1)))))
         (outcomes (make-hash-table :test 'equal)))
    (let ((result (first (t::run-behaviour session entry *runner-probe* outcomes nil))))
      (is eq :pass (t::result-outcome result))
      (is equal "assumption not checked in this run" (t::result-note result)))
    (dolist (outcome '(:fail :unsupported :unobservable :error :not-applicable))
      (setf (gethash "outside/g/absent" outcomes) outcome)
      (is eq :unobservable (t::result-outcome
                            (first (t::run-behaviour session entry *runner-probe* outcomes nil)))))
    (setf (gethash "outside/g/absent" outcomes) :pass)
    (is eq :pass (t::result-outcome
                  (first (t::run-behaviour session entry *runner-probe* outcomes nil))))))

(define-test sgr-colour-spellings
  :parent runner
  (dolist (payload '("38;5;012m" "038:05:12m" "0;38:5:12m"))
    (true (t::status-matches-p (t::payload-control payload) "m" '(:params (:sgr-set (38 5 12)))))
    (false (t::status-matches-p (t::payload-control payload) "m" '(:params (:sgr-set (38 5 13))))))
  (dolist (payload '("38;2;01;02;03m" "038:02::1:2:3m" "0;38:2:0:1:2:3m"))
    (true (t::status-matches-p (t::payload-control payload) "m" '(:params (:sgr-set (38 2 1 2 3)))))
    (true (t::status-matches-p (t::payload-control payload) "m" '(:params (:sgr-set 38 2 1 2 3))))
    (false (t::status-matches-p (t::payload-control payload) "m" '(:params (:sgr-set (38 2 1 2 4))))))
  (false (t::status-matches-p (t::payload-control "38:2:1:1:2:3m") "m"
                             '(:params (:sgr-set (38 2 1 2 3)))))
  (let ((result (run-steps (make-reporting-session :status '(("m" 0 "")))
                           '((:expect-status "m" :params (:sgr-set 1))))))
    (is eq :unsupported (t::result-outcome result)))
  (let ((result (run-steps (make-reporting-session :status '(("m" 0 "")))
                           '((:expect-status "m" :params (:sgr-set 1)))
                           *reporting-probe* :required nil)))
    (is eq :not-applicable (t::result-outcome result))))

(define-test cursor-report-extra-flags
  :parent runner
  (let ((session (make-reporting-session :presentation '((1 . "1;1;1;@;A;F;0;2;@;BBBB")))))
    (is eq :pass (t::result-outcome
                  (run-steps session '((:expect-cursor-report :protected t :ss2 t :ss3 t)))))
    (is eq :fail (t::result-outcome
                  (run-steps session '((:expect-cursor-report :protected nil)))))
    (is eq :fail (t::result-outcome
                  (run-steps session '((:expect-cursor-report :ss2 nil :ss3 nil)))))))

(define-test alternative-reply-sentinel
  :parent runner
  (let ((session (make-fake-session)))
    (is eq :pass (t::result-outcome
                  (run-steps session '((:send (:csi "" #\c))
                                       (:expect-reply (:or (:csi :private "?" :params (99) :final #\c)
                                                           (:csi :private "?" :params (:*) :final #\c))))))))
  (fail (t::reply-sentinel '(:or (:csi :private "?" :final #\c) (:csi :final #\R)))
        't::protocol-error))

(defun resetting-session (dropped)
  (let* ((fake (make-fake-terminal))
         (respond (fake-responder fake))
         (parser (t::make-reply-parser))
         (remaining 0)
         (attempts 0)
         (transport (make-instance 't::scripted-transport
                      :responder (lambda (octets)
                                   (let ((controls (t::feed-parser parser octets)))
                                     (when (some (lambda (control)
                                                   (or (eq (t::control-kind control) :esc)
                                                       (eql (t::control-final control) #\p))) controls)
                                       (setf remaining dropped))
                                     (if (and (plusp remaining)
                                              (some #'t::da1-answerable-request-p controls))
                                         (progn (incf attempts) (decf remaining) (t::empty-octets))
                                         (funcall respond octets)))))))
    (t::transport-open transport)
    (values (make-instance 't::session :transport transport :timeout 0.01)
            (lambda () attempts))))

(define-test reset-resynchronization
  :parent runner
  (dolist (form '((:esc "c") (:csi "!" #\p) (:csi "61;1\"" #\p)
                   (:bytes 27 99) (:repeat 2 (:esc "c"))))
    (multiple-value-bind (session attempts) (resetting-session 2)
      (let ((result (run-steps session (list (list :send form) '(:expect-cursor 1 1)))))
        (is eq :pass (t::result-outcome result))
        (true (>= (funcall attempts) 2)))))
  (let* ((t::*reset-resync-timeout* 0.02)
         (t::*reset-resync-interval* 0.005)
         (result (run-steps (resetting-session 100000) '((:send (:esc "c"))))))
    (is eq :error (t::result-outcome result))
    (true (search "did not resynchronize" (t::result-note result)))))

(define-test filtered-assumptions-and-disputes
  :parent runner
  (let* ((catalog (runner-catalog))
         (id "dec-vt100/cursor/cup-zero-parameter-means-one")
         (behaviour (gethash id (t::catalog-behaviours catalog))))
    (setf (t::behaviour-status behaviour) :disputed)
    (let ((run (runner-run catalog)))
      (true (find id (t::run-results run) :key #'t::result-behaviour-id :test #'string=)))
    (let ((run (t::run-standard catalog "xterm-102" "dec-vt102" (make-fake-session)
                               :run-id "filtered" :nixpkgs nil :catalog-rev "test")))
      (false (find id (t::run-results run) :key #'t::result-behaviour-id :test #'string=)))
    (let* ((dependant-id "ecma-48/cursor/cup")
           (dependant (gethash dependant-id (t::catalog-behaviours catalog))))
      (setf (t::behaviour-assumes dependant) (list id))
      (let* ((run (t::run-standard catalog "xterm-102" "dec-vt102" (make-fake-session)
                                  :run-id "filtered" :nixpkgs nil :catalog-rev "test"))
             (result (find dependant-id (t::run-results run) :key #'t::result-behaviour-id :test #'string=)))
        (is eq :pass (t::result-outcome result))
        (true (search "assumption not checked in this run" (t::result-note result)))))))

(define-test animation-snapshot-options
  :parent runner
  (let ((options '(:frames 41 :interval-ms 100 :period-ms 2000 :region (20 30 80 16))))
    (false (t::snapshot-problem :snapshot (list :animation options)))
    (false (t::snapshot-problem :snapshot nil))
    (false (t::snapshot-problem :snapshot '(:video 100)))
    (true (t::snapshot-problem :snapshot (list :animation options :video 100)))
    (true (t::snapshot-problem :snapshot (list :animation options :animation options)))
    (dolist (change '((:frames 1) (:frames 40) (:interval-ms 0) (:period-ms -1)
                      (:region (0 0 0 2)) (:region (-1 0 4 2)) (:unknown 1)))
      (let ((bad (copy-list options)))
        (setf (getf bad (first change)) (second change))
        (true (t::snapshot-problem :snapshot (list :animation bad)))))
    (is equal '("--animation" "--frames" "41" "--interval-ms" "100" "--period-ms" "2000"
                "--region" "20,30,80,16" "/r/blink")
        (t::capture-command-arguments nil "/r/blink" options))))

(define-test animation-grid-fallback
  :parent runner
  (with-capture-directory (directory)
    (let ((session (make-gridded-session (grid-from-lines '("A") '(1 1)))))
      (setf (t::session-capture session) (t::make-capture :run-file (capture-run-file directory)))
      (multiple-value-bind (items note)
          (t::capture-screen session (t::session-capture session) "blink" nil
                             '(:frames 41 :interval-ms 100 :period-ms 2000 :region (0 0 10 20)))
        (is equal '(:txt :svg) (mapcar (lambda (item) (getf item :kind)) items))
        (true (search "No pixel animation available" note))
        (true (search "attributes are unavailable" note))))))

(define-test e2e-case-isolation
  :parent runner
  (let* ((catalog (runner-catalog))
         (case-id "ecma-48/cursor/cup#positions")
         (session (make-fake-session))
         (shard (t::run-selected-case catalog "xterm-102" "dec-vt102" session case-id
                                      :include-draft t :run-id "r/1/1"
                                      :nixpkgs "pin" :catalog-rev "rev")))
    (is = 1 (length (t::run-results shard)))
    (is equal case-id (t::result-test-id (first (t::run-results shard))))
    (let ((aggregate (t::aggregate-case-shards (list shard) (list case-id) :run-id "aggregate")))
      (is equal "aggregate" (t::result-run-id (first (t::run-results aggregate))))
      (is equal "r/1/1" (getf (first (getf (t::run-e2e aggregate) :instances)) :id)))
    (fail (t::aggregate-case-shards (list shard shard) (list case-id)) 't::protocol-error)
    (fail (t::aggregate-case-shards (list shard) (list case-id "missing")) 't::protocol-error)
    (fail (t::selected-case-entry catalog "dec-vt102" "not-present" :include-draft t)
        't::protocol-error)))

(define-test two-axis-behaviour-reduction
  :parent runner
  (let ((run (t::make-run :results
                          (list (t::make-result :behaviour-id "s/g/b" :outcome :pass
                                               :conformance '(:outcome :pass :tier 1))
                                (t::project-result
                                 (t::make-result :behaviour-id "s/g/b" :conformance nil
                                                 :visual '((:snapshot "demo" :outcome :visual-mismatch))))))))
    (is equal '(("s/g/b" . :pass)) (t::behaviour-outcomes run))))

(defclass runner-input-transport (t::scripted-transport)
  ((input-bytes :initarg :input-bytes :reader runner-input-bytes)))

(defmethod t::transport-input-capabilities ((transport runner-input-transport))
  (declare (ignore transport))
  '(:key))

(defmethod t::transport-inject ((transport runner-input-transport) action)
  (when (eq :press (getf action :kind))
    (setf (t::scripted-transport-readable transport)
          (t::join-octets (list (t::scripted-transport-readable transport)
                               (runner-input-bytes transport)))))
  '(:status :ok :observed (:source :fixture)))

(define-test runner-input-transactions
  :parent runner
  (dolist (bytes (list (session-bytes 3 27 91 49 59 50 82)
                      (session-bytes 3 27 91 49 59 50 82 120)))
    (let* ((fake (make-fake-terminal))
           (transport (make-instance 'runner-input-transport :responder (fake-responder fake)
                                      :input-bytes bytes :chunk-size 1))
           (session (make-instance 't::session :transport transport :timeout 0.05)))
      (t::with-transport (open transport)
        (true (eq open transport))
        (let ((result (t::run-case session
                                   (runner-case "s/g/b#raw"
                                                '((:input (:press :a)
                                                          (:expect-input (:bytes 3 27 91 49 59 50 82)
                                                                         :quiet-ms 10 :timeout-ms 100))))
                                   *runner-probe*)))
          (is eq (if (= 7 (length bytes)) :pass :fail) (t::result-conformance-outcome result)))
        (false (t::session-input-transaction session))
        (false (t::session-unanswered session))
        (is = 2 (length (t::scripted-transport-written transport)))))))

(defclass runner-unavailable-input-transport (runner-input-transport) ())

(defmethod t::transport-inject ((transport runner-unavailable-input-transport) action)
  (if (eq :b (getf action :key))
      '(:status :unavailable :reason "key route became unavailable")
      (call-next-method)))

(define-test input-unavailable-never-shows-an-earlier-segment
  :parent runner
  (let* ((fake (make-fake-terminal))
         (transport (make-instance 'runner-unavailable-input-transport :responder (fake-responder fake)
                                    :input-bytes (session-bytes 97)))
         (session (make-instance 't::session :transport transport :timeout 0.05)))
    (t::with-transport (open transport)
      (multiple-value-bind (outcome observed)
          (t::perform-input-block session
            '((:press :a) (:expect-input (:bytes 97) :quiet-ms 10 :timeout-ms 100)
              (:press :b) (:expect-input (:bytes 98) :quiet-ms 10 :timeout-ms 100)) nil)
        (is eq :unobservable outcome)
        (false (getf (rest observed) :actual))
        (is string= "(input unavailable: key route became unavailable)"
            (t::observation-text observed))))))

(define-test input-observation-snapshot-preserves-outcomes
  :parent runner
  (dolist (entry '((#(13) (:bytes 13) :pass "0x0D" nil)
                   (#() (:bytes) :pass "(empty capture)" nil)
                   (#(13) (:bytes 97) :fail "0x0D (fail" nil)
                   (#(13) (:bytes 13) :fail "(not checked: an earlier step failed)" t)))
    (destructuring-bind (bytes expectation outcome text earlier-failure) entry
      (with-capture-directory (directory)
        (let* ((fake (make-fake-terminal))
               (transport (make-instance 'runner-input-transport :responder (fake-responder fake)
                                          :input-bytes bytes :chunk-size 1))
               (session (make-instance 't::session :transport transport :timeout 0.05
                            :capture (t::make-capture :run-file (capture-run-file directory)
                                       :command (fake-capture-command directory) :settle-ms 0)))
               (steps (append (and earlier-failure '((:expect-cursor 9 9)))
                              (list `(:input (:press :a)
                                             (:expect-input ,expectation :quiet-ms 10 :timeout-ms 100)))
                              '((:show-observation :at (7 1) :label "Observed escaped bytes: ")
                                (:snapshot)))))
          (t::with-transport (open transport)
            (let ((result (t::run-case session (runner-case "s/g/b#demo" steps) *runner-probe*)))
              (is eq outcome (t::result-conformance-outcome result))
              (true (t::result-evidence result))
              (true (search (concatenate 'string "Observed escaped bytes: " text)
                            (transcript-text result)))
              (false (search "Observed escaped bytes: PASS" (transcript-text result)))))))))
  (with-capture-directory (directory)
    (let ((result (t::run-case (capturing-session directory)
                   (runner-case "s/g/b#demo"
                     '((:input (:press :a) (:expect-input (:bytes 97)))
                       (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                       (:snapshot))) *runner-probe*)))
      (is eq :unobservable (t::result-conformance-outcome result))
      (true (t::result-evidence result))
      (true (search "Observed escaped bytes: (input unavailable: run through ttest e2e)"
                    (transcript-text result))))))

(defclass runner-visual-session (t::session)
  ((visual-outcome :initarg :visual-outcome :reader runner-visual-outcome)))

(defmethod t::observe-golden ((session runner-visual-session) case arguments)
  (declare (ignore case))
  (values (list :snapshot (getf arguments :name) :outcome (runner-visual-outcome session)
                :tier 4 :method :rgba-exact) nil))

(define-test two-axis-runner-execution
  :parent runner
  (dolist (visual '(:visual-match :visual-mismatch :visual-unconfirmed))
    (dolist (byte '(:pass :fail nil))
      (let* ((source (make-fake-session))
             (session (make-instance 'runner-visual-session
                                     :transport (t::session-transport source)
                                     :timeout 0.05 :visual-outcome visual))
             (steps (append (and byte (list (list :expect-cursor (if (eq byte :pass) 1 9) 1)))
                            '((:expect-golden :name "image" :region (:cells 1 1 2 2) :method :rgba-exact))))
             (result (t::run-case session (runner-case "s/g/b#axes" steps) *runner-probe*)))
        (is eq byte (t::result-conformance-outcome result))
        (is eq (or byte visual) (t::result-outcome result))
        (is = (if byte 1 4) (t::result-tier result))
        (is eq visual (t::combined-visual-outcome (t::result-visual result)))))))

(define-test selected-case-failed-prerequisites-never-inject
  :parent runner
  (let* ((catalog (runner-catalog))
         (id "ecma-48/cursor/cup#positions")
         (entry (t::selected-case-entry catalog "dec-vt102" id :include-draft t)))
    (setf (t::behaviour-assumes (t::resolved-behaviour entry)) '("ecma-48/reports/cpr-reply"))
    (dolist (outcome '(nil :fail :error :unobservable :not-applicable :needs-interaction))
      (multiple-value-bind (session fake) (make-fake-session)
        (let* ((run (t::run-selected-case catalog "xterm-102" "dec-vt102" session id
                                          :include-draft t :no-probe t
                                          :prerequisite-outcomes (when outcome (list (cons "ecma-48/reports/cpr-reply" outcome)))))
               (result (first (t::run-results run))))
          (is eq :unobservable (t::result-conformance-outcome result))
          (is = 0 (length (fake-received fake))))))))
