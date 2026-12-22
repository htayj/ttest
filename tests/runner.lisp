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
    (setf (t::behaviour-encoding-axis behaviour) :utf-8)
    (let ((result (first (t::run-behaviour (make-fake-session) entry *runner-probe*
                                          (make-hash-table :test 'equal) nil subject))))
      (is eq :not-applicable (t::result-outcome result))
      (true (search "requires UTF-8" (t::result-note result)))
      (is = 0 (length (t::result-transcript result))))
    (setf (t::behaviour-encoding-axis behaviour) :any)
    (is eq nil (t::subject-applicability-note entry subject))
    (is eq nil (t::subject-applicability-note entry nil))
    (setf (t::resolved-tests entry)
          (list (runner-case "s/g/identity#case"
                             '((:send (:csi "" #\c))
                               (:expect-reply (:csi :private "?" :params (64 :*) :final #\c))))))
    (let ((result (first (t::run-behaviour (make-fake-session :da1 "?63;1c") entry *runner-probe*
                                          (make-hash-table :test 'equal) nil subject))))
      (is eq :fail (t::result-outcome result)))))

(define-test keyboard-stack-capacity-requires-audited-version
  :parent runner
  (let* ((behaviour (runner-behaviour "s/k/evict"))
         (entry (runner-resolved behaviour (runner-case "s/k/evict#case" '((:send (:csi "?" #\u))))))
         (note "independently audited matching keyboard stack capacity"))
    (setf (t::behaviour-requires-config behaviour) '(:keyboard-stack-capacity 8))
    (dolist (case '(("kitty" "0.50.0") ("ghostty-vt" "0.1.0-unstable-2026-08-06")
                    ("ghostty" "1.4.0") ("foot" "1.28.0") ("rio" "0.5.28")))
      (is eq nil (t::subject-applicability-note entry (t::make-subject :id (first case)) (second case))))
    (dolist (case '(("kitty" "0.49.0") ("kitty" nil) ("alacritty" "0.17.0") ("ghostty" "0.1.0-unstable-2026-08-06")
                    ("foot" "1.25.0") ("ghostty" "1.4.1") ("foot" "1.28.1") ("rio" "0.5.29")
                    ("contour" "0.8.0.9335") ("wezterm-kitty-keyboard" "0-unstable-2026-11-08")))
      (true (search note (t::subject-applicability-note entry (t::make-subject :id (first case)) (second case)))))
    (is = 32 (t::audited-keyboard-stack-capacity (t::make-subject :id "contour") "0.8.0.9335"))
    (is = 128 (t::audited-keyboard-stack-capacity (t::make-subject :id "wezterm-kitty-keyboard") "0-unstable-2026-11-08"))
    (false (t::audited-keyboard-stack-capacity (t::make-subject :id "wezterm") "0-unstable-2026-11-08"))
    (setf (t::behaviour-requires-config behaviour) '(:keyboard-stack-capacity 4096))
    (is eq nil (t::subject-applicability-note entry (t::make-subject :id "alacritty") "0.17.0"))
    (true (search note (t::subject-applicability-note entry (t::make-subject :id "kitty") "0.50.0")))
    (setf (t::behaviour-requires-config behaviour) '(:keyboard-stack-capacity 8))
    (let ((result (first (t::run-behaviour (make-fake-session) entry *runner-probe*
                                          (make-hash-table :test 'equal) "0.17.0"
                                          (t::make-subject :id "alacritty")))))
      (is eq :not-applicable (t::result-outcome result))
      (true (search note (t::result-note result)))
      (is = 0 (length (t::result-transcript result))))))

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

(define-test selective-erase-needs-both-text-and-protection
  :parent runner
  (let* ((clauses '((:cell 1 1 "X" :attrs (:protected)) (:cell 1 2 " ") (:row 2 "Y")))
         (grid (grid-from-lines '("X " "Y ") '(1 1)))
         (session (make-gridded-session grid))
         (step (cons :expect-grid clauses)))
    (flet ((check (&optional (assertion step))
             (t::run-case session (runner-case "s/g/g#case" (list assertion)) '(:geometry (2 2)))))
      (let ((matched (check)))
        (is eq :unobservable (t::result-outcome matched))
        (is eq :no-attribute-readback (first (t::effective-unobservable-reason matched)))
        (is equal '(:grid (:cell 1 1 "X") (:cell 1 2 " ") (:row 2 "Y")) (t::result-observed matched)))
      (dolist (lines '(("  " "Y ") ("XZ" "Y ") ("X " "  ")))
        (setf (t::grid-rows grid) (t::grid-rows (grid-from-lines lines nil)))
        (let ((mismatch (check)))
          (is eq :fail (t::result-outcome mismatch))
          (is = 2 (t::result-tier mismatch))
          (is equal '(:grid (:cell 1 1 "X") (:cell 1 2 " ") (:row 2 "Y")) (t::result-expected mismatch))
          (true (search "protected attribute" (t::result-note mismatch)))))
      ;; Missing data cannot supply a mismatch. An attribute reader
      ;; can establish the full assertion and must take precedence.
      (setf (t::grid-rows grid) #())
      (is eq :unobservable (t::result-outcome (check)))
      (setf (t::grid-rows grid) (t::grid-rows (grid-from-lines '("X " "Y ") nil))
            (t::grid-attributes grid) #(#((:protected) nil) #(nil nil)))
      (is eq :pass (t::result-outcome (check)))
      (setf (t::grid-attributes grid) #(#(nil nil) #(nil nil)))
      (is eq :fail (t::result-outcome (check)))))
  (dolist (clause '((:cell 1 1 "X" :attrs (:protected :bold))
                    (:cell 1 1 "X" :attrs-include (:protected))
                    (:cell 1 1 "" :attrs (:protected))
                    (:cell 1 1 "λ" :attrs (:protected))))
    (false (t::selective-erase-text (list clause '(:row 2 ""))))))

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

(defun make-identify-session (request answer chunk-size)
  (let* ((fake (make-fake-terminal :da1 "?6c"))
         (query (t::encode-form request))
         (transport (make-instance 't::scripted-transport :chunk-size chunk-size
                                   :responder (lambda (bytes)
                                                (let ((reply (fake-respond fake bytes)))
                                                  (if (search query bytes) answer reply))))))
    (t::transport-open transport)
    (make-instance 't::session :transport transport :timeout 0.1)))

(defun check-identify-sync (session probe)
  (flet ((clean ()
           (false (t::session-outstanding session))
           (false (t::session-pending session))
           (is = 0 (length (t::scripted-transport-readable (t::session-transport session))))))
    (clean)
    (is equal '(nil t) (multiple-value-list (t::session-collect-sentinel session nil)))
    (clean)
    (true (t::session-reset session probe))
    (clean)))

(defun check-vt52-identify (entry answer outcome observed display chunk-size)
  (let* ((case (first (t::resolved-tests entry)))
         (probe '(:geometry (24 80) :level 1))
         (session (make-identify-session '(:esc "Z") answer chunk-size)))
    (with-capture-directory (directory)
      (setf (t::session-probe-result session) probe
            (t::session-capture session)
            (t::make-capture :run-file (capture-run-file directory)
                             :command (fake-capture-command directory) :settle-ms 0))
      (let ((result (t::run-case session case probe :context (t::resolved-context entry))))
        (true (search (t::encode-forms '((:esc "Z") (:esc "<") (:csi "6" #\n))) (sent-octets session)))
        (is eq outcome (t::result-outcome result))
        (is equal observed (t::result-observed result))
        (when (eq :demo (t::ttest-case-slug case))
          (true (search (concatenate 'string "Terminal answered:   " display) (transcript-text result)))
          (true (t::result-evidence result)))
        (false (t::result-leaked result))
        (check-identify-sync session probe)))))

(define-test vt52-identify-fences-the-request
  :parent runner
  (let ((catalog (t::load-catalog)))
    (dolist (slug '("answered" "demo"))
      (let* ((id (concatenate 'string "dec-vt52/reports/esc-z-identifies-as-vt52#" slug))
             (entry (t::selected-case-entry catalog "dec-vt102" id :include-draft t)))
        (dolist (chunk '(nil 5 1))
          (check-vt52-identify entry (t::encode-form '(:esc "/Z")) :pass '(:reply "ESC /Z") "ESC / Z" chunk)
          (check-vt52-identify entry (fake-csi-reply "?6c") :fail '(:reply "CSI ?6c") "ESC [ ? 6 c" chunk)
          (check-vt52-identify entry nil :unsupported '(:no-reply) "(no answer)" chunk))))))

(define-test expect-reply-keeps-safe-da1-fences
  :parent runner
  (let ((session (make-fake-session)))
    (dolist (example '(("5" (:csi :params (0) :final #\n) "CSI 0n")
                       ("6" (:csi :params (1 1) :final #\R) "CSI 1;1R")))
      (destructuring-bind (request pattern reply) example
        (t::session-send session (list :csi request #\n))
        (multiple-value-bind (outcome observed) (t::expect-reply session (list pattern) t)
          (is eq :pass outcome)
          (is equal (list :reply reply) observed)
          (is equalp (t::encode-form t::*da1-request*)
              (first (last (t::scripted-transport-written (t::session-transport session))))))))))

(defun check-da-reply-fence (request pattern answer expected observation chunk-size)
  (let ((session (make-identify-session request answer chunk-size)))
    (t::session-send session request)
    (multiple-value-bind (outcome observed) (t::expect-reply session (list pattern) t)
      (is equalp (t::encode-forms (list request t::*cpr-request*)) (sent-octets session))
      (is eq expected outcome)
      (is equal observation observed))
    (check-identify-sync session '(:geometry (24 80) :level 1))))

(define-test expect-reply-fences-da2-and-da3-with-cpr
  :parent runner
  (dolist (example '(((">" ">0") (:csi :private ">" :params (:int :int :int) :final #\c)
                      (:csi ">41;412;0" #\c) "CSI >41;412;0c")
                     (("=" "=0") (:dcs :intermediate "!" :final #\| :payload (:hex 8))
                      (:dcs "!|00000000") "DCS !|00000000")))
    (destructuring-bind (requests pattern reply observation) example
      (dolist (params requests)
        (let ((request (list :csi params #\c)))
          (dolist (chunk '(nil 5 1))
            (check-da-reply-fence request pattern (t::encode-form reply) :pass (list :reply observation) chunk)
            (check-da-reply-fence request pattern (fake-csi-reply "?6c") :fail '(:reply "CSI ?6c") chunk)
            (check-da-reply-fence request pattern nil :unsupported '(:no-reply) chunk)))))))

(define-test expect-reply-refuses-conflicting-fences
  :parent runner
  (dolist (example '(((:esc "Z") (:csi :final #\R))
                     ((:csi "6" #\n) (:csi :private "?" :final #\c))))
    (let ((session (make-fake-session)))
      (t::session-send session (first example))
      (fail (t::expect-reply session (rest example) t) t::protocol-error)
      (is = 1 (length (t::scripted-transport-written (t::session-transport session)))))))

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

(defclass held-animation-session (t::session) ())

(defmethod t::capture-screen ((session held-animation-session) capture stem video-ms &optional animation settle)
  (declare (ignore session capture stem video-ms animation settle))
  (values '((:kind :gif :path "held.gif")) nil))

(define-test synchronized-animation-reply-must-arrive
  :parent runner
  (let ((case (runner-case "s/g/b#demo" nil))
        (animation '(:frames 5 :interval-ms 20 :period-ms 40 :region (0 0 40 19))))
    (flet ((exercise (reply settle release)
             ;; The second write is the barrier. The third releases updates.
             (let ((session (change-class (make-unreliable-session :late (when (eq reply :late) '(2))
                                                                  :lost (when (eq reply :lost) '(2)))
                                          'held-animation-session)))
               (setf (t::session-controller session) :owned
                     (t::session-capture session) (t::make-capture :run-file "run.lisp"))
               (multiple-value-bind (outcome observed expected note tier evidence)
                   (t::perform-steps session
                                     (list '(:send (:csi "?2026" #\h))
                                           (list :snapshot :name "held" :settle settle :animation animation)
                                           release)
                                     '(24 80) nil case)
                 (declare (ignore outcome observed expected tier))
                 (values evidence note (t::session-outstanding session))))))
      (let ((release '(:send (:csi "?2026" #\l))))
        (multiple-value-bind (evidence note outstanding) (exercise :late :immediate release)
          (true evidence)
          (true (search "Frame timing is unconfirmed" note))
          (false outstanding))
        (fail (exercise :lost :immediate release) t::protocol-error)
        (false (exercise :late :stable release))
        (false (exercise :late :immediate '(:send (:text "more data"))))
        (multiple-value-bind (evidence note outstanding) (exercise :prompt :immediate release)
          (true evidence) (false note) (false outstanding))))))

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

(define-test direct-report-queries-after-silent-probe
  :parent runner
  (let* ((probe '(:geometry (24 80) :level 2 :decrqm :unanswered :decrqss :unanswered :decrqpsr :unanswered))
         (session (make-reporting-session :modes '(((:dec 6) . 1)) :status '(("m" 1 "7m"))
                                          :presentation '((2 . "9/17/25")))))
    (dolist (pair '(((:expect-mode (:dec 6) :set) (:csi "?6$" #\p))
                    ((:expect-status "m" :params (7)) (:dcs "$qm"))
                    ((:expect-invalid-status "z") (:dcs "$qz"))
                    ((:expect-tab-stops (9 17 25)) (:csi "2$" #\w))))
      (destructuring-bind (step request) pair
        (let ((result (run-steps session (list step) probe)))
          (is eq :pass (t::result-outcome result))
          (true (search (t::encode-form request) (t::result-transcript result))))
        (let ((result (run-steps (make-fake-session) (list step) probe)))
          (is eq :unobservable (t::result-outcome result))
          (true (search (t::encode-form request) (t::result-transcript result)))
          (true (t::case-execution-evidence-p result)))
        (dolist (limited (list (list* :max-level 2 probe) '(:geometry (24 80))))
          (let ((result (run-steps session (list step) limited)))
            (is eq :unobservable (t::result-outcome result))
            (false (search (t::encode-form request) (t::result-transcript result)))))))
    (let ((result (run-steps session '((:expect-invalid-status "z"))
                             '(:geometry (24 80) :level 1 :decrqss :unanswered))))
      (is eq :unobservable (t::result-outcome result))
      (false (search (t::encode-form '(:dcs "$qz")) (t::result-transcript result))))
    (let ((result (run-steps session '((:via (:decrqm (:expect-mode (:dec 6) :reset))
                                             (:cpr (:expect-cursor 1 1)))) probe)))
      (is eq :pass (t::result-outcome result))
      (is equal "(:route :cpr)" (t::result-note result))
      (false (search (t::encode-form '(:csi "?6$" #\p)) (t::result-transcript result))))
    (dolist (routes '(nil (:cpr) (:reply) (:transcript)))
      (false (t::direct-report-query-p :decrqm (t::make-step-env :probe probe :routes routes))))
    (false (t::direct-report-query-p :decrqm (t::make-step-env :probe probe :forced-routes '(:cpr))))
    (is equal '(:cpr :reply) (t::session-routes session probe))))

(define-test reviewed-level-one-status-requests
  :parent runner
  (let ((probe '(:geometry (24 80) :level 1 :decrqss :unanswered)))
    (loop for (subject adapter store) in t::*dcs-framing-pins*
          for environment = (list :terminal adapter :package-store store)
          for package = (list :program subject :store store)
          for config = (list :terminal adapter :render-policy (list :terminal-package package))
          do (flet ((select (&key (id subject) cap (env environment) (policy config)
                                  (e2e '(:source-hash "case")))
                       (t::selected-dcs-probe probe id cap env policy e2e)))
               (let* ((checked (select))
                      (session (make-fake-session))
                      (result (run-steps session '((:expect-invalid-status "z")) checked)))
                 (is eq adapter (getf checked :dcs-framing))
                 (is eq :unobservable (t::result-outcome result))
                 (is equal "DECRQSS not answered" (t::result-note result))
                 (true (search (t::encode-form '(:dcs "$qz")) (t::result-transcript result)))
                 (false (t::control-strings-allowed-p checked))
                 (false (member :decrqss (t::session-routes session checked)))
                 (false (getf probe :dcs-framing)))
               (is eq probe (select :id "terminal-simulator-vt100"))
               (is eq probe (select :cap 3))
               (is eq probe (select :e2e nil))
               (is eq probe (select :env (list* :terminal :vt100 environment)))
               (is eq probe (select :env (list* :package-store "other" environment)))
               (is eq probe (select :policy (list* :terminal :xterm config)))
               (is eq probe (select :policy (list* :render-policy nil config)))
               (setf (getf package :store) "different")
               (is eq probe (select))))))

(define-test isolated-simulator-status-requests
  :parent runner
  (let* ((probe '(:geometry (24 80) :level 1 :decrqss :unanswered))
         (case (t::make-ttest-case :steps '((:expect-invalid-status "z"))))
         (env (list :terminal :vt100 :render-profile :m4-glyph :package-store t::*vt100-flat-store*))
         (flags '(:simulator :terminal-simulator-flat :nvr :fresh-per-instance :avo nil))
         (package (list :program "vt100" :store t::*vt100-flat-store*))
         (policy (list :terminal :vt100 :terminal-flags flags :render-policy (list :terminal-package package)))
         (cold '(:schema 1 :plan-hash "plan" :launch-sha256 "launch" :source-hash "source"
                 :startup (:geometry (24 80)))))
    (flet ((select (&key (id "terminal-simulator-vt100") cap (environment env) (config policy)
                         (e2e cold) (test case))
             (t::selected-dcs-probe probe id cap environment config e2e test)))
      (let* ((checked (select)) (session (make-fake-session))
             (result (run-steps session (t::case-steps case) checked))
             (step (t::make-step-env :probe checked :routes '(:reply :cpr))))
        (is eq :vt100 (getf checked :isolated-status))
        (false (getf checked :dcs-framing))
        (false (t::control-strings-allowed-p checked))
        (false (member :decrqss (t::session-routes session checked)))
        (is eq :unobservable (t::result-outcome result))
        (is equal "DECRQSS not answered" (t::result-note result))
        (true (search (t::encode-form '(:dcs "$qz")) (t::result-transcript result)))
        (true (t::direct-report-query-p :decrqss step "m"))
        (dolist (selector (list nil "" "unreviewed" (format nil "m~C" #\Escape)))
          (false (t::direct-report-query-p :decrqss step selector)))
        (setf (t::env-forced-routes step) '(:decrqss))
        (false (t::direct-report-query-p :decrqss step "z")))
      (is eq probe (select :cap 1))
      (is eq probe (select :test nil))
      (is eq probe (select :id "xterm-102"))
      (is eq probe (select :environment (list* :package-store "other" env)))
      (is eq probe (select :config (list* :terminal-flags nil policy)))
      (is eq probe (select :e2e '(:source-hash "session")))
      (is eq probe (select :e2e (list* :session-cases '("case") cold)))
      (is eq probe (select :test (t::make-ttest-case :steps '((:via (:decrqss (:expect-status "r"))))))))))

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
  (dolist (selector '("\"q" "\"p"))
    (flet ((empty-outcome (flag required)
             (t::result-outcome
              (run-steps (make-reporting-session :status (list (list selector flag "")))
                         (list (list :expect-status selector)) *reporting-probe* :required required))))
      (is eq :unsupported (empty-outcome 0 t))
      (is eq :not-applicable (empty-outcome 0 nil))
      (is eq :fail (empty-outcome 1 t))
      (is eq :fail (empty-outcome 1 nil))))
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
        (is equal '(:detection (:da1-feature 4) :da1 "?62;1;2;6c") (t::result-observed result))
        (is eq :executed (t::matrix-result-state result))
        (is equal "detection: DA1 does not list feature 4" (t::result-note result)))
      (is eq :not-applicable (t::result-outcome (first (run '(:da1-feature 4) :required nil))))
      (is eq :pass (t::result-outcome (first (run '(:da1-feature 6)))))
      (is eq :pass (t::result-outcome (first (run '(:decrqm 6)))))
      (is eq :pass (t::result-outcome (first (run '(:query (:csi "5" #\n) (:csi :params (0) :final #\n))))))
      (let ((result (first (run '(:da1-feature 4) :steps '((:send (:csi "2;2" #\H)) (:detect) (:expect-cursor 1 1))))))
        (is eq :unsupported (t::result-outcome result))
        (true (search (t::encode-form '(:csi "2;2" #\H)) (t::result-transcript result))))))
  (let ((session (make-reporting-session :modes '(((:dec 1049) . 0)))))
    (t::record-transcript session :out #(65 66 67))
    (let ((result (first (t::run-behaviour session
                                           (runner-resolved
                                            (let ((behaviour (runner-behaviour "s/g/d")))
                                              (setf (t::behaviour-detection behaviour) '(:decrqm 1049))
                                              behaviour)
                                            (runner-case "s/g/d#case" '((:expect-cursor 1 1))))
                                           *reporting-probe* (make-hash-table :test 'equal) nil))))
      (is eq :unsupported (t::result-outcome result))
      (true (search (t::encode-form (t::mode-request-form '(:dec 1049))) (t::result-transcript result)))
      (true (find :rx (t::result-io result) :key (lambda (item) (getf item :direction))))
      (false (search #(65 66 67) (t::result-transcript result)))
      (is eq :executed (t::matrix-result-state result))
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

(defmethod t::controller-finish-case ((controller (eql :session-fixture)))
  (declare (ignore controller))
  (push (list :finish-case) *geometry-events*)
  '(:status :ok))

(define-test restore-closes-an-unqueried-case-geometry-transition
  :parent runner
  (dolist (answer '(t nil))
    (let* ((*geometry-events* nil)
           (da1 (t::encode-form t::*da1-request*))
           (set-132 (t::encode-form '(:csi "?3" #\h)))
           (reset-80 (t::encode-form '(:csi "?3" #\l)))
           (transport (make-instance 'geometry-fixture-transport
                                      :responder (lambda (bytes)
                                                   (push (list :write bytes) *geometry-events*)
                                                   (if (and answer (equalp bytes da1))
                                                       (t::encode-form '(:csi "?6" #\c))
                                                       (t::empty-octets)))))
           (session (make-instance 't::session :transport transport :controller :session-fixture :timeout 0.1))
           (case (runner-case "s/g/s#deccolm" '((:send (:csi "?3" #\h)))
                              :restore '((:send (:csi "?3" #\l))))))
      (t::with-transport (open transport)
        (true (eq transport open))
        (t::session-send session '(:csi "?3" #\h))
        (multiple-value-bind (probe note failed) (t::restore-case session case nil)
          (declare (ignore probe))
          (let ((events (reverse *geometry-events*)))
            (if answer
                (progn
                  (false failed)
                  (false note)
                  (false (t::session-geometry-token session))
                  (is equalp (list '(:begin ((:rows nil :cols 132))) (list :write set-132)
                                   (list :write da1) '(:end :token (24 80))
                                   '(:begin ((:rows nil :cols 80))) (list :write reset-80)
                                   (list :write da1) '(:end :token (24 80))
                                   '(:finish-case))
                      (subseq events 0 9)))
                (progn
                  (true failed)
                  (is string= "restore failed: No terminal processing fence for restore geometry" note)
                  (is eq :token (t::session-geometry-token session))
                  (is equalp (list '(:begin ((:rows nil :cols 132))) (list :write set-132) (list :write da1))
                      events)))))))))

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

(define-test grid-clause-attribute-inclusion
  :parent runner
  (true (t::runner-grid-clause-p '(:cell 1 1 "A" :attrs-include (:underline))))
  (false (t::runner-grid-clause-p '(:cell 1 1 "A" :attrs-include ())))
  (false (t::grid-clause-p '(:cell 1 1 "A" :attrs-include ())))
  (true (t::grid-clause-p '(:cell 1 1 "A" :attrs-include (:underline))))
  (is equal '(:cell 1 2 "A" :attrs-include (:bold :underline))
      (t::resolve-grid-clause '(:cell 1 (:cols -78) "A" :attrs-include (:underline :bold)) '(24 80)))
  (flet ((outcome (cell-attributes &optional (attributed t))
           (let ((grid (grid-from-lines '("a") '(1 2)))
                 (cells (make-array 1 :initial-element nil)))
             (setf (svref cells 0) cell-attributes)
             (when attributed (setf (t::grid-attributes grid) (vector cells)))
             (t::result-outcome
              (run-steps (make-gridded-session grid)
                         '((:expect-grid (:cell 1 1 "a" :attrs-include (:underline))))
                         '(:geometry (1 1)))))))
    (is eq :pass (outcome '(:underline)))
    (is eq :pass (outcome '(:underline :blink)))
    (is eq :fail (outcome '(:blink)))
    (is eq :fail (outcome '()))
    (is eq :unobservable (outcome '() nil)))
  (let ((result (run-steps (make-fake-session)
                           '((:expect-grid (:cell 1 1 "x" :attrs-include (:underline))))
                           '(:geometry (24 80) :decrqcra (:calibrated :negated t :erased 0 :space 32
                                                         :attributes (:underline #x80) :pid-echo t)))))
    (is eq :unobservable (t::result-outcome result))
    (true (search "the checksum route cannot show one attribute" (t::result-note result)))))

(define-test medley-sgr-five-checks-the-visible-underline-only
  :parent runner
  (let ((case (first (t::resolved-tests
                      (t::selected-case-entry (t::load-catalog) "medley-chat-vt100"
                                              "ecma-48/sgr/sgr-five-selects-blink#sets-blink"
                                              :include-draft t)))))
    (flet ((run (styled plain &optional (attributed t))
             (let* ((lines (loop for row from 1 to 15
                                 collect (if (member row '(7 15)) "         BLINK" "")))
                    (grid (grid-from-lines lines '(15 15)))
                    (rows (map 'vector (lambda (line) (make-array (length line) :initial-element nil)) lines)))
               (loop for col from 9 below 14
                     do (setf (svref (svref rows 6) col) styled
                              (svref (svref rows 14) col) plain))
               (when attributed (setf (t::grid-attributes grid) rows))
               (let ((result (run-steps (make-gridded-session grid)
                                        (t::ttest-case-steps case) '(:geometry (24 80)))))
                 (values (t::result-outcome result) (t::result-note result))))))
      (is eq :pass (run '(:underline) '()))
      (is eq :pass (run '(:underline :blink) '()))
      (is eq :fail (run '(:blink) '()))
      (is eq :fail (run '() '()))
      (multiple-value-bind (outcome note) (run '() '() nil)
        (is eq :unobservable outcome)
        (true (search ":attrs-include" note))))))

(define-test rectangle-toggle-requires-clearing-the-original-cell
  :parent runner
  (let* ((entry (t::selected-case-entry (t::load-catalog) "dec-vt520"
                                        "dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink"
                                        :include-draft t))
         (steps (remove-if-not (lambda (step) (eq :via (first step)))
                               (t::ttest-case-steps (first (t::resolved-tests entry)))))
         (grid (grid-from-lines '("" "" "" "" "         AB") '(5 12)))
         (cells (make-array 11 :initial-element nil))
         (session (make-gridded-session grid)))
    (setf (t::grid-attributes grid) (vector #() #() #() #() cells)
          (svref cells 10) '(:blink))
    (is = 1 (length steps))
    (is eq :pass (t::result-outcome (run-steps session steps '(:geometry (24 80)))))
    (setf (svref cells 9) '(:blink))
    (is eq :fail (t::result-outcome (run-steps session steps '(:geometry (24 80)))))))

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
  (fail (t::reply-sentinel (make-fake-session) '(:or (:csi :private "?" :final #\c) (:csi :final #\R)))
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

(define-test vt100-reset-quiet-period
  :parent runner
  (let ((catalog (t::load-catalog)))
    (true (t::vt100-firmware-p (t::find-subject catalog "terminal-simulator-vt100")))
    (false (t::vt100-firmware-p (t::find-subject catalog "xterm-102")))
    (false (t::vt100-firmware-p nil)))
  (is eq :decstr (t::reset-form-kind '(:csi "!" #\p)))
  (is eq :decscl (t::reset-form-kind '(:csi "61;1\"" #\p)))
  (is eq :decscl (t::reset-form-kind '(:decscl :probed)))
  (let ((t::*ris-quiet-seconds* 0.025)
        (session (make-fake-session)))
    (t::session-probe session)
    (t::session-clear-transcript session)
    (is eq :pass (t::send-step-forms session '((:decscl :probed))))
    (is equalp (t::encode-form t::*da1-request*) (sent-octets session)))
  (dolist (form '((:esc "c") (:bytes 27 99)))
    (let* ((t::*ris-quiet-seconds* 0.025)
           (session (resetting-session 0))
           (result (run-steps session (list (list :send form) '(:expect-cursor 1 1))))
           (tx (remove-if-not (lambda (chunk) (eq :tx (getf chunk :direction)))
                              (t::result-io result))))
      (is eq :pass (t::result-outcome result))
      (is equalp #(27 99) (getf (first tx) :octets))
      (is equalp (t::encode-form t::*da1-request*) (getf (second tx) :octets))
      (true (>= (- (getf (second tx) :ms) (getf (first tx) :ms)) 24)))))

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

(defclass printer-fixture-session (t::session)
  ((responses :initarg :responses :accessor printer-fixture-responses)
   (requests :initform nil :accessor printer-fixture-requests)))

(defmethod t::session-printer-action ((session printer-fixture-session) operation arguments)
  (push (cons operation arguments) (printer-fixture-requests session))
  (or (pop (printer-fixture-responses session))
      (t::protocol-fail "Unexpected printer request")))

(defun make-printer-fixture (responses)
  (make-instance 'printer-fixture-session :transport (t::session-transport (make-fake-session))
                 :timeout 0.05 :responses responses))

(define-test printer-dispatch-exact-suffix-and-case-marks
  :parent runner
  (let* ((session (make-printer-fixture
                   '((:status :ok :observed (:offset 7))
                     (:status :ok :observed (:bytes #(82 13 10) :offset 10))
                     (:status :ok :observed (:offset 10))
                     (:status :ok :observed (:bytes #(83 10 12) :offset 13)))))
         (result (t::run-case session
                             (runner-case "s/g/p#demo"
                                          '((:printer-mark :first)
                                            (:expect-printer (:bytes 82 13 10) :since :first)
                                            (:printer-mark :second)
                                            (:expect-printer (:bytes 83 10 12) :since :second)
                                            (:show-observation :at (3 1)))) *runner-probe*)))
    (is eq :pass (t::result-conformance-outcome result))
    (is equal '((:printer-mark) (:printer-read :offset 7 :timeout-ms 1000 :max-bytes 65536)
                (:printer-mark) (:printer-read :offset 10 :timeout-ms 1000 :max-bytes 65536))
        (reverse (printer-fixture-requests session)))
    (is equalp '((:printer-suffix :first :offset 7 :bytes #(82 13 10))
                 (:printer-suffix :second :offset 10 :bytes #(83 10 12)))
        (loop for entry in (t::result-io result)
              for data = (getf entry :data)
              when (and (consp data) (eq :printer-suffix (car data))) collect data))
    (true (search "printer bytes S 0x0A 0x0C" (transcript-text result)))
    (let ((next (t::run-case session (runner-case "s/g/p#next" '((:expect-printer (:bytes) :since :first)))
                             *runner-probe*)))
      (is eq :error (t::result-conformance-outcome next))
      (true (search "Missing printer mark" (t::result-note next))))))

(define-test printer-exact-bytes-not-expected-text
  :parent runner
  (dolist (bytes '(#(82 10) #(82 13 10 88)))
    (let* ((session (make-printer-fixture (list '(:status :ok :observed (:offset 0))
                                              (list :status :ok :observed (list :bytes bytes :offset (length bytes))))))
           (result (t::run-case session (runner-case "s/g/p#bytes"
                                                   '((:printer-mark :start)
                                                     (:expect-printer (:bytes 82 13 10) :since :start)
                                                     (:show-observation :at (3 1)) (:snapshot))) *runner-probe*)))
      (is eq :fail (t::result-conformance-outcome result))
      (is equalp bytes (getf (rest (t::result-observed result)) :bytes))
      (true (search (t::escaped-input-octets bytes) (transcript-text result))))))

(define-test printer-unavailable-and-invalid-observations
  :parent runner
  (dolist (session (list (make-fake-session)
                         (make-printer-fixture '((:status :unavailable :reason "no sink")))
                         (make-printer-fixture '((:status :ok :observed (:offset 0))
                                                 (:status :unavailable :reason "sink disappeared")))))
    (let ((result (t::run-case session (runner-case "s/g/p#missing"
                                                   '((:printer-mark :start)
                                                     (:expect-printer (:bytes 82 13 10) :since :start))) *runner-probe*)))
      (is eq :unobservable (t::result-conformance-outcome result))))
  (dolist (response '((:status :ok :observed (:offset -1))
                      (:status :error :reason "mark failed")))
    (is eq :error (t::result-conformance-outcome
                   (t::run-case (make-printer-fixture (list response))
                                (runner-case "s/g/p#invalid" '((:printer-mark :start))) *runner-probe*))))
  (dolist (response '((:status :ok :observed (:bytes #(65) :offset 9))
                      (:status :ok :observed (:bytes #(256) :offset 1))
                      (:status :error :reason "read failed")))
    (is eq :error (t::result-conformance-outcome
                   (t::run-case (make-printer-fixture (list '(:status :ok :observed (:offset 0)) response))
                                (runner-case "s/g/p#invalid" '((:printer-mark :start)
                                                               (:expect-printer (:bytes 65) :since :start)))
                                *runner-probe*))))
  (let ((session (make-printer-fixture '((:status :ok :observed (:offset 0))))))
    (t::session-mark-printer session :start)
    (fail (t::session-mark-printer session :start) t::protocol-error)))

(define-test printer-adapter-quiet-tail-and-bounds
  :parent runner
  (with-capture-directory (directory)
    (let* ((path (merge-pathnames "sink" directory))
           (context (t::make-e2e-context :xterm-printer path)))
      (flet ((append-bytes (bytes)
               (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8)
                                            :if-exists :append :if-does-not-exist :create)
                 (write-sequence bytes stream)))
             (read-bytes (offset timeout &optional (maximum 65536))
               (t::e2e-xterm-printer context (list :kind :printer-read :offset offset
                                                   :timeout-ms timeout :max-bytes maximum))))
        (append-bytes #(65 13 10))
        (is = 3 (getf (getf (t::e2e-xterm-printer context '(:kind :printer-mark)) :observed) :offset))
        (fail (read-bytes 0 20) t::protocol-error)
        (is equalp #(65 13 10) (getf (getf (read-bytes 0 300) :observed) :bytes))
        (append-bytes #(66 10 12))
        (is equalp #(66 10 12) (getf (getf (read-bytes 3 300) :observed) :bytes))
        (is equalp #() (getf (getf (read-bytes 6 120) :observed) :bytes))
        (fail (read-bytes 7 300) t::protocol-error)
        (fail (read-bytes 0 300 5) t::protocol-error)
        (is eq :unavailable (getf (t::e2e-xterm-printer (t::make-e2e-context) '(:kind :printer-mark)) :status))))))

(define-test printer-quiet-tail-must-fit-deadline-after-scheduler-stall
  :parent runner
  (with-capture-directory (directory)
    (let* ((path (merge-pathnames "sink" directory))
           (context (t::make-e2e-context :xterm-printer path))
           (remaining (symbol-function 't::seconds-until)))
      (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8))
        (write-byte 65 stream))
      (unwind-protect
           (dolist (stall-after '(0 2))
             (dolist (offset '(0 1))
               (let ((calls 0))
                 (setf (symbol-function 't::seconds-until)
                       (lambda (deadline)
                         (declare (ignore deadline))
                         (if (<= (incf calls) stall-after) 0.001 0)))
                 (fail (t::e2e-xterm-printer context
                                           (list :kind :printer-read :offset offset :timeout-ms 20 :max-bytes 64))
                       t::protocol-error))))
        (setf (symbol-function 't::seconds-until) remaining)))))

(define-test acquired-evidence-survives-protocol-error
  :parent runner
  (with-capture-directory (directory)
    (let* ((session (capturing-session directory))
           (result (t::run-case session
                               (runner-case "s/g/e#before-error"
                                            '((:snapshot :name "before")
                                              (:expect-printer (:bytes) :since :missing))) *runner-probe*)))
      (is eq :error (t::result-conformance-outcome result))
      (is = 1 (length (t::result-evidence result)))
      (is = 1 (length (t::result-visual result)))
      (is equal "before" (getf (first (t::result-visual result)) :snapshot))
      (true (probe-file (merge-pathnames (getf (first (t::result-evidence result)) :path) directory)))
      (true (search "Missing printer mark" (t::result-note result)))
      (let ((next (t::run-case session (runner-case "s/g/e#next" '((:expect-printer (:bytes) :since :missing)))
                               *runner-probe*)))
        (false (t::result-evidence next))
        (false (t::result-visual next))))))

(define-test selected-e2e-prerequisites-only
  :parent runner
  (let* ((catalog (t::load-catalog (t::system-root)))
         (id "xterm/queries/da2-has-three-parameters#demo"))
    (true (find id (t::e2e-resolve-cases catalog "xterm" :include-draft t :selected id)
                :key (lambda (item) (getf item :id)) :test #'equal))
    (let* ((entries (t::effective-behaviours catalog "xterm"))
           (entry (find-if (lambda (item) (find id (t::resolved-tests item) :key #'t::ttest-case-id :test #'equal)) entries))
           (behaviour (t::resolved-behaviour entry))
           (saved (t::behaviour-assumes behaviour)))
      (unwind-protect
           (progn
             (setf (t::behaviour-assumes behaviour) '("absent/prerequisite/rule"))
             (fail (t::e2e-resolve-cases catalog "xterm" :include-draft t :selected id) t::protocol-error))
        (setf (t::behaviour-assumes behaviour) saved)))))

(define-test unselected-e2e-prerequisites-do-not-block-selection
  :parent runner
  (let* ((catalog (t::load-catalog (t::system-root)))
         (id "xterm/queries/da2-has-three-parameters#demo")
         (entries (t::effective-behaviours catalog "xterm"))
         (other (t::resolved-behaviour
                 (find-if (lambda (entry) (not (equal "xterm/queries/da2-has-three-parameters"
                                                      (t::behaviour-id (t::resolved-behaviour entry))))) entries)))
         (saved (t::behaviour-assumes other)))
    (unwind-protect
         (progn
           (setf (t::behaviour-assumes other) '("absent/prerequisite/rule"))
           (fail (t::e2e-resolve-cases catalog "xterm" :include-draft t) t::protocol-error)
           (let ((selected (list id)))
             (true (t::e2e-selected-cases (t::e2e-resolve-cases catalog "xterm" :include-draft t :selected selected)
                                          selected))))
      (setf (t::behaviour-assumes other) saved))))

(defun phase-timeout-message (function)
  (handler-case (progn (funcall function) nil)
    (t::protocol-error (condition) (t::ttest-error-message condition))))

(defmacro with-test-function ((name replacement) &body body)
  (let ((original (gensym)))
    `(let ((,original (symbol-function ',name)))
       (unwind-protect
            (progn (setf (symbol-function ',name) ,replacement) ,@body)
         (setf (symbol-function ',name) ,original)))))

(define-test listener-and-hello-timeout-traces
  :parent runner
  (with-capture-directory (directory)
    (let* ((listener (t::make-e2e-listener directory "phases"))
           (fd (sb-bsd-sockets:socket-file-descriptor (t::e2e-listener-socket listener)))
           (peer nil))
      (unwind-protect
           (with-test-function (t::seconds-until
                                (lambda (deadline)
                                  (declare (ignore deadline))
                                  (if (sb-sys:wait-until-fd-usable fd :input 0 nil) 1 0)))
             (true (search "Control deadline expired [phase listener-accept]"
                           (phase-timeout-message (lambda () (t::e2e-accept-control listener nil)))))
             (setf peer (make-instance 'sb-bsd-sockets:local-socket :type :stream))
             (sb-bsd-sockets:socket-connect peer (t::e2e-listener-address listener))
             (true (search "Control deadline expired [phase authenticated-hello]"
                           (phase-timeout-message (lambda () (t::e2e-accept-control listener nil)))))
             (let* ((path (merge-pathnames "control-trace.lisp" directory))
                    (trace (t::read-data-file path)))
               (is equal '("listener-accept" "listener-accept" "authenticated-hello" "authenticated-hello")
                   (mapcar (lambda (entry) (getf entry :phase)) trace))
               (is equal '(:start :end :start :error) (mapcar (lambda (entry) (getf entry :event)) trace))
               (true (apply #'<= (mapcar (lambda (entry) (getf entry :ticks)) trace)))
               (true (every (lambda (entry) (typep (getf entry :boottime-ns) '(integer 1))) trace))
               (true (apply #'<= (mapcar (lambda (entry) (getf entry :boottime-ns)) trace)))
               (false (search (t::e2e-listener-nonce listener) (uiop:read-file-string path)))))
        (when peer (sb-bsd-sockets:socket-close peer))
        (t::close-e2e-listener listener)))))

(define-test trace-marks-record-boottime-stages-and-ancestry
  :parent runner
  (with-capture-directory (directory)
    (let ((path (merge-pathnames "timing.lisp" directory)))
      (t::trace-mark :outside)
      (false (probe-file path))
      (t::with-trace-marks (path)
        (t::trace-mark :entry :ancestry (t::process-ancestry (sb-posix:getpid)))
        (t::trace-mark :second :note "x"))
      (let* ((marks (t::read-data-file path))
             (ancestry (getf (first marks) :ancestry))
             (self (first ancestry)))
        (is equal '(:entry :second) (mapcar (lambda (mark) (getf mark :stage)) marks))
        (is equal "x" (getf (second marks) :note))
        (true (<= (getf (first marks) :boottime-ns) (getf (second marks) :boottime-ns)))
        (is = (sb-posix:getpid) (getf self :pid))
        (is = (sb-posix:getppid) (getf self :ppid))
        (true (<= 0 (getf self :start-ns) (getf (first marks) :boottime-ns)))
        (true (every (lambda (child parent)
                       (and (= (getf child :ppid) (getf parent :pid))
                            (<= (getf parent :start-ns) (getf child :start-ns))))
                     ancestry (rest ancestry)))
        (true (or (rest ancestry) (<= (getf self :ppid) 1)))
        (false (t::process-start-record 0))))))

(define-test trace-observation-errors-do-not-escape
  :parent runner
  (with-capture-directory (directory)
    (let ((path (merge-pathnames "timing.lisp" directory)) (observed nil))
      (t::trace-mark :outside :value (setf observed t))
      (false observed)
      (t::with-trace-marks (path)
        (t::trace-mark :transport-open :winsize (t::transport-dimensions (make-instance 't::tty-transport)))
        (false (probe-file path))
        (is equal "primary failure"
            (phase-timeout-message
             (lambda ()
               (handler-bind ((error (lambda (condition)
                                       (declare (ignore condition))
                                       (t::trace-mark :failure :reason (error "secondary failure")))))
                 (t::control-fail "primary failure")))))
        (t::trace-mark :usable)
        (is equal '(:usable) (mapcar (lambda (mark) (getf mark :stage)) (t::read-data-file path))))
      (with-test-function (t::boottime-ns (lambda () (error "clock unavailable")))
        (let ((controller (t::%make-controller)))
          (is eq :ok (t::with-control-phase (controller "test") :ok))
          (is equal '(:end :start) (mapcar (lambda (mark) (getf mark :event))
                                            (t::controller-phase-trace controller))))))))

(define-test preflight-child-failure-records-reason-and-wire-tail
  :parent runner
  (with-capture-directory (directory)
    (let ((path (merge-pathnames "child-timing.lisp" directory)))
      (with-test-function (t::e2e-preflight-child-exchange
                           (lambda (controller adapter transport session)
                             (declare (ignore controller adapter transport))
                             (t::record-transcript session :out (coerce #(27 91 54 110) '(vector (unsigned-byte 8))))
                             (t::record-transcript session :in (coerce #(27 91 63 49 99) '(vector (unsigned-byte 8))))
                             (t::control-fail "Palette entry ~D was not observed" 3)))
        (t::with-trace-marks (path)
          (true (search "Palette entry 3 was not observed"
                        (phase-timeout-message (lambda () (t::e2e-preflight-child nil :common-term nil)))))))
      (let ((mark (first (t::read-data-file path))))
        (is eq :preflight-failure (getf mark :stage))
        (true (search "Palette entry 3" (getf mark :reason)))
        (is equal '((:out (27 91 54 110)) (:in (27 91 63 49 99))) (getf mark :transcript-tail))))))

(define-test preflight-geometry-failures-carry-observed-values
  :parent runner
  (with-test-function (t::probe-window-size (lambda (session) (declare (ignore session)) '(24 80)))
    (with-test-function (t::transport-dimensions (lambda (transport) (declare (ignore transport)) '(:rows 30 :cols 100)))
      (let ((message (phase-timeout-message
                      (lambda () (t::e2e-preflight-measure :common-term
                                                            (make-instance 't::session :transport nil))))))
        (is equal "Preflight tty geometry disagrees with winsize (reply 24 80, winsize :ROWS 30 :COLS 100)" message))
      (with-test-function (t::probe-window-size (lambda (session) (declare (ignore session)) nil))
        (is equal "Preflight tty geometry disagrees with winsize (reply none, winsize :ROWS 30 :COLS 100)"
            (phase-timeout-message
             (lambda () (t::e2e-preflight-measure :common-term (make-instance 't::session :transport nil)))))))))

(define-test preflight-and-request-timeout-traces
  :parent runner
  (let ((reader (symbol-function 't::control-read-message))
        (sender (symbol-function 't::control-send-message))
        (action (symbol-function 't::e2e-action))
        (stages (copy-list t::*control-preflight-stages*)))
    (unwind-protect
         (progn
           (setf (symbol-function 't::control-read-message)
                 (lambda (controller deadline)
                   (declare (ignore controller deadline))
                   (t::control-wait nil :input (t::deadline-after 0)))
                 (symbol-function 't::control-send-message)
                 (lambda (&rest arguments) (declare (ignore arguments)) nil)
                 (symbol-function 't::e2e-action)
                 (lambda (&rest arguments) (declare (ignore arguments)) '(:status :ok)))
           (with-capture-directory (directory)
             (dolist (stage stages)
               (let* ((controller (t::%make-controller :trace-path (merge-pathnames "trace.lisp" directory)))
                      (t::*control-preflight-stages* (list stage))
                      (context (t::make-e2e-context :independent-input '(:present))))
                 (true (search (format nil "preflight/~A" stage)
                               (phase-timeout-message
                                (lambda () (t::e2e-preflight-host controller :xterm context nil)))))
                 (is eq :error (getf (first (t::controller-phase-trace controller)) :event))))
             (let* ((socket (make-instance 'sb-bsd-sockets:local-socket :type :stream))
                    (controller (t::%make-controller :socket socket :trace-path (merge-pathnames "request.lisp" directory))))
               (true (search "request/1/printer-mark"
                             (phase-timeout-message (lambda () (t::control-request controller :printer-mark nil :timeout 0.02)))))
               (true (t::controller-closed-p controller))
               (false (t::controller-busy-p controller)))))
      (setf (symbol-function 't::control-read-message) reader
            (symbol-function 't::control-send-message) sender
            (symbol-function 't::e2e-action) action))))

(define-test control-phase-trace-bounded-and-ready-timeout
  :parent runner
  (let* ((controller (t::%make-controller))
         (*error-output* (make-string-output-stream)))
    (dotimes (i 300) (t::control-record-phase controller "bounded" :end))
    (is = 256 (length (t::controller-phase-trace controller)))
    (true (search "ready"
                  (phase-timeout-message
                   (lambda () (t::with-control-phase (controller "ready")
                                (t::control-wait nil :input (t::deadline-after 0)))))))
    (is = 256 (length (t::controller-phase-trace controller)))
    (is eq :error (getf (first (t::controller-phase-trace controller)) :event))))

(define-test ready-receive-timeout-is-attributed
  :parent runner
  (with-capture-directory (directory)
    (let ((listener (t::make-e2e-listener directory "ready"))
          (wait #'t::control-wait)
          (*error-output* (make-string-output-stream)))
      (unwind-protect
           ;; Expire the first receive only. A short timeout on the entire
           ;; connection can expire while writing hello on a busy machine.
           (with-test-function (t::control-wait
                                (lambda (fd direction deadline)
                                  (funcall wait fd direction
                                           (if (eq direction :input) (t::deadline-after 0) deadline))))
             (true (search "Control deadline expired [phase ready]"
                           (phase-timeout-message
                            (lambda () (t::open-control (t::e2e-listener-address listener) "ready" '(24 80)
                                                       :nonce (t::e2e-listener-nonce listener))))))
             (true (search ":ERROR" (get-output-stream-string *error-output*))))
        (t::close-e2e-listener listener)))))

(define-test printer-controller-wire-suffix
  :parent runner
  (with-capture-directory (directory)
    (let* ((listener (t::make-e2e-listener directory "printer-wire"))
           (path (merge-pathnames "sink" directory))
           (context (t::make-e2e-context :xterm-printer path))
           (thread nil) (server-error nil))
      (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8))
        (write-sequence #(79 76 68) stream))
      (unwind-protect
           (progn
             (setf thread
                   (sb-thread:make-thread
                    (lambda ()
                      (handler-case
                          (let ((server (t::e2e-accept-control listener '(:printer t))))
                            (unwind-protect
                                 (loop for id from 1 to 2
                                       for message = (t::control-read-message server (t::deadline-after 2))
                                       do (t::control-check-envelope server message id "request")
                                          (let* ((op (gethash "op" message))
                                                 (action (if (equal op "printer-mark") '(:kind :printer-mark)
                                                             (list :kind :printer-read :offset (gethash "offset" message)
                                                                   :timeout-ms (gethash "timeout_ms" message)
                                                                   :max-bytes (gethash "max_bytes" message))))
                                                 (ack (t::e2e-xterm-printer context action)))
                                            (t::e2e-send-ack server id ack (get-internal-real-time) (t::deadline-after 2))))
                              (t::close-control server)))
                        (error (condition) (setf server-error condition))))))
             (let* ((controller (t::open-control (t::e2e-listener-address listener) "printer-wire" '(24 80)
                                                 :nonce (t::e2e-listener-nonce listener)))
                    (session (make-fake-session)))
               (setf (t::session-controller session) controller)
               (unwind-protect
                    (progn
                      (t::session-mark-printer session :start)
                      (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8) :if-exists :append)
                        (write-sequence #(82 13 10 12) stream))
                      (multiple-value-bind (bytes available reason) (t::session-read-printer session :start 1000)
                        (true available) (false reason) (is equalp #(82 13 10 12) bytes)))
                 (t::close-control controller)))
             (sb-thread:join-thread thread)
             (false server-error))
        (when (and thread (sb-thread:thread-alive-p thread)) (sb-thread:terminate-thread thread))
        (t::close-e2e-listener listener)))))

(define-test printer-quiet-tail-includes-late-extra-bytes
  :parent runner
  (with-capture-directory (directory)
    (let* ((path (merge-pathnames "sink" directory))
           (context (t::make-e2e-context :xterm-printer path))
           (remaining (symbol-function 't::seconds-until))
           (calls 0))
      (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8))
        (write-sequence #(65) stream))
      (with-test-function (t::seconds-until
                           (lambda (deadline)
                             (when (= 1 (incf calls))
                               (with-open-file (stream path :direction :output :if-exists :append
                                                            :element-type '(unsigned-byte 8))
                                 (write-sequence #(13 10 88) stream)))
                             (funcall remaining deadline)))
        (let* ((ack (t::e2e-xterm-printer context '(:kind :printer-read :offset 0 :timeout-ms 1000 :max-bytes 64)))
               (bytes (getf (getf ack :observed) :bytes)))
          (is equalp #(65 13 10 88) bytes)
          (false (t::match-input '(:bytes 65 13 10) bytes))
          (true (> calls 1)))))))

(define-test printer-admission-requires-observed-sink-bytes
  :parent runner
  (let ((action (symbol-function 't::e2e-action)) (reply nil) (calls nil))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-action)
                 (lambda (adapter context request)
                   (declare (ignore adapter context)) (push request calls) reply))
           (let ((context (t::make-e2e-context)))
             (t::e2e-preflight-printer :kitty context "printer-mark")
             (t::e2e-preflight-printer :kitty context "printer-result")
             (false calls)
             (false (t::e2e-context-value context :printer-proof))
             (setf reply '(:status :ok :observed (:offset 3)))
             (t::e2e-preflight-printer :xterm context "printer-mark")
             (setf reply (list :status :ok :observed
                               (list :offset 11 :bytes (copy-seq t::*e2e-printer-calibration-bytes*))))
             (t::e2e-preflight-printer :xterm context "printer-result")
             (true (getf (t::e2e-capabilities-from-records
                          (t::e2e-capability-records (list :printer (t::e2e-context-value context :printer-proof)))) :printer))
             (is equal '(:kind :printer-read :offset 3 :timeout-ms 1000 :max-bytes 64) (first calls)))
           (dolist (bad '((:status :unavailable :reason "absent")
                          (:status :ok :observed (:offset 11 :bytes #(116 116 101 115 116 10 12)))
                          (:status :ok :observed (:offset 11 :bytes #(116 116 101 115 116 13 10 12 88)))))
             (let ((context (t::make-e2e-context :printer-calibration-offset 3)))
               (setf reply bad)
               (fail (t::e2e-preflight-printer :xterm context "printer-result") t::protocol-error)
               (false (t::e2e-context-value context :printer-proof)))))
      (setf (symbol-function 't::e2e-action) action))))

(define-test registered-observation-kind
  :parent runner
  (let ((t::*observation-kinds* t::*observation-kinds*)
        (env (t::make-step-env :geometry '(24 80))))
    (t::register-observation-kind :fixture-observe
      (lambda (step) (unless (equal (rest step) '(:sample)) "expected :sample"))
      (lambda (session arguments context) (values :pass session arguments context)))
    (false (t::step-problem '(:fixture-observe :sample)))
    (true (t::step-problem '(:fixture-observe :other)))
    (true (t::assertion-step-p '(:via (:grid (:fixture-observe :sample)))))
    (is equal (list :pass :session '(:sample) env)
        (multiple-value-list (t::perform-step :session '(:fixture-observe :sample) env))))
  (true (t::step-problem '(:fixture-observe :sample)))
  (let ((t::*observation-kinds* t::*observation-kinds*))
    (fail (t::register-observation-kind :expect-grid (lambda (step) step) (lambda (&rest arguments) arguments)))
    (fail (t::register-observation-kind :fixture-observe nil (lambda (&rest arguments) arguments)))
    (false (assoc :fixture-observe t::*observation-kinds*))
    (false (t::step-problem '(:expect-no-reply)))
    (true (t::step-problem '(:expect-no-reply 1)))))

(define-test glyph-demo-falls-back-to-a-scene-snapshot
  :parent runner
  (let* ((steps '((:send (:csi "1;1" #\H) (:text "q"))
                  (:via (:grid (:expect-grid (:cell 1 1 "q")))
                        (:glyph (:expect-glyph (:cell 1 1 "q" :versus ("x") :about :visible :written-once t))))))
         (demo (t::make-ttest-case :id "s/g/b#demo" :slug :demo :steps steps))
         (scored (t::make-ttest-case :id "s/g/b#case" :slug :case :steps steps))
         (probe '(:geometry (3 4))))
    (true (t::glyph-demo-test-p demo))
    (true (t::demo-case-p demo))
    (false (t::glyph-demo-test-p scored))
    (false (t::demo-case-p scored))
    (true (t::glyph-scene-capture (t::glyph-observed-record '(:glyph :captures ((:frame :s0 :path "a") (:frame :s1 :path "b"))))))
    (false (t::glyph-scene-capture (t::glyph-observed-record '(:glyph :captures ((:frame :s0 :path "a") (:frame :s2 :path "c"))))))
    (false (t::glyph-observed-record '(:grid :captures ((:frame :s1 :path "b")))))
    (let ((result (t::run-case (make-gridded-session (grid-from-lines '("q   " "    " "    ") '(1 2))) demo probe)))
      (is eq :pass (t::result-outcome result))
      (is equal '("default") (mapcar (lambda (item) (getf item :snapshot)) (t::result-visual result))))
    (let ((result (t::run-case (make-gridded-session (grid-from-lines '("q   " "    " "    ") '(1 2))) scored probe)))
      (is eq :pass (t::result-outcome result))
      (is equal '() (t::result-visual result)))))

(define-test selected-glyph-demo-must-acquire-its-scene-picture
  :parent runner
  (let* ((steps '((:send (:csi "1;1" #\H) (:text "q"))
                  (:via (:grid (:expect-grid (:cell 1 1 "q")))
                        (:glyph (:expect-glyph (:cell 1 1 "q" :versus ("x") :about :visible :written-once t))))))
         (demo (t::make-ttest-case :id "s/g/b#demo" :slug :demo :steps steps))
         (scored (t::make-ttest-case :id "s/g/b#case" :slug :case :steps steps))
         (frames '((:frame :s0 :path "c/s0.png") (:frame :s1 :path "c/s1.png") (:frame :s2 :path "c/s2.png")))
         (default (list :kind :png :path (format nil "c/~A.png" (t::file-name-safe (t::evidence-stem "s/g/b#demo" nil))))))
    (flet ((glyph (id captures paths)
             (t::make-result :test-id id :outcome :pass :conformance '(:outcome :pass :tier 4)
                             :observed (list :glyph :captures captures)
                             :evidence (mapcar (lambda (path) (list :kind :png :path path)) paths))))
      (let ((scene (glyph "s/g/b#demo" frames '("c/s0.png" "c/s1.png" "c/s2.png" "c/strip.png"))))
        (is eq scene (t::check-glyph-demo-picture demo scene)))
      (fail (t::check-glyph-demo-picture
             demo (glyph "s/g/b#demo" (list (first frames) (third frames)) '("c/s0.png" "c/s2.png" "c/strip.png")))
          't::protocol-error)
      (fail (t::check-glyph-demo-picture demo (glyph "s/g/b#demo" frames '("c/s0.png" "c/s2.png" "c/strip.png")))
          't::protocol-error)
      (fail (t::check-glyph-demo-picture demo (t::make-result :test-id "s/g/b#demo" :outcome :pass
                                                              :conformance '(:outcome :pass :tier 2)))
          't::protocol-error)
      (true (t::check-glyph-demo-picture demo (t::make-result :test-id "s/g/b#demo" :outcome :pass
                                                              :conformance '(:outcome :pass :tier 2)
                                                              :evidence (list default))))
      (true (t::check-glyph-demo-picture scored (glyph "s/g/b#case" nil nil)))
      (dolist (outcome '(:not-applicable :unsupported :unobservable :refused-by-policy))
        (let ((skipped (first (t::skipped-results (list demo) outcome "Not executed"))))
          (is eq skipped (t::check-glyph-demo-picture demo skipped))
          (setf (t::result-conformance skipped) (list :outcome outcome :tier 1))
          (fail (t::check-glyph-demo-picture demo skipped) 't::protocol-error))))
    (let* ((catalog (runner-catalog))
           (id "ecma-48/cursor/cup#demo")
           (entry (t::selected-case-entry catalog "dec-vt102" id :include-draft t))
           (case (find id (t::behaviour-tests (t::resolved-behaviour entry)) :key #'t::ttest-case-id :test #'equal)))
      (setf (t::ttest-case-steps case) steps)
      (true (t::glyph-demo-test-p (first (t::resolved-tests (t::selected-case-entry catalog "dec-vt102" id :include-draft t)))))
      (flet ((run (&rest options)
               (apply #'t::run-selected-case catalog "xterm-102" "dec-vt102" (make-fake-session) id
                      :include-draft t :no-probe t :nixpkgs "pin" :catalog-rev "rev" options)))
        (let* ((met '(("ecma-48/reports/cpr-reply" . :pass)))
               (result (first (t::run-results (run :prerequisite-outcomes met)))))
          (false (t::assumption-note-p (t::result-note result)))
          (is equal '("default") (mapcar (lambda (item) (getf item :snapshot)) (t::result-visual result)))
          (is equal '() (t::presentation-evidence result))
          (fail (run :prerequisite-outcomes met :e2e '(:schema 1)) 't::protocol-error))
        (let ((blocked (first (t::run-results (run :e2e '(:schema 1))))))
          (is eq :unobservable (t::result-outcome blocked))
          (true (t::assumption-note-p (t::result-note blocked))))))))

(define-test picture-only-glyph-demo-keeps-only-its-scene
  :parent runner
  (flet ((paths (result) (mapcar (lambda (item) (getf item :path)) (t::result-evidence result)))
         (items (&rest paths) (mapcar (lambda (path) (list :kind :png :path path)) paths)))
    (let* ((reason '(:blocked-by-prerequisite ("s/a/base" . :fail)))
           (glyph (t::make-result :test-id "s/g/b#demo" :outcome :pass :conformance '(:outcome :pass :tier 4)
                                  :observed '(:glyph :captures ((:frame :s0 :path "c/s0.png") (:frame :s1 :path "c/s1.png")
                                                                (:frame :s2 :path "c/s2.png")))
                                  :evidence (items "c/s0.png" "c/s1.png" "c/s2.png" "c/strip.png")))
           (late (t::make-result :test-id "s/g/b#demo" :outcome :unobservable
                                 :observed '(:glyph :captures ((:frame :s0 :path "c/s0.png") (:frame :s2 :path "c/s2.png")))
                                 :evidence (items "c/s0.png" "c/s2.png" "c/strip.png")))
           (plain (t::make-result :test-id "s/g/b#demo" :outcome :pass :evidence (items "c/a.png" "c/b.png"))))
      (dolist (result (list glyph late plain))
        (t::picture-only-result result "assumes s/a/base, which came out fail" reason)
        (is eq :unobservable (t::result-outcome result))
        (false (t::result-observed result)))
      (is equal '("c/s1.png") (paths glyph))
      (is equal '() (paths late))
      (is equal '("c/a.png" "c/b.png") (paths plain))
      (false (search "s2" (prin1-to-string (t::evidence-blocks (list glyph) "Fixture" nil "results/x/")))))))

(defun print-dump (rows lines)
  (t::join-octets
   (loop for row from 1 to rows
         for line = (nth (1- row) lines)
         collect (t::utf8-octets (format nil "~A~C~C" (if line (substitute #\Esc #\^ line) "") #\Return #\Newline)))))

(defun print-lines (rows lines)
  (multiple-value-bind (parsed problem) (t::parse-print-dump (print-dump rows lines) rows :attributed)
    (false problem)
    parsed))

(define-test print-dump-decodes-xterm-attributes
  :parent runner
  (let ((lines (print-lines 4 '("^#5^[0ma^[0;1mbc^[0;4md^[0;5me^[0;7mf^[0;8mg^[0;1;4;5;7mhi^[0;7m j^[0m"
                                "^#5^[0mV  YZ^[0m"
                                "^#5^[0m^[0mPp^[0;1mB^[0;3-1mR^[0m"))))
    (is equal '(:cell 1 1 "a" :attrs ()) (t::print-observe-clause lines '(:cell 1 1 "a" :attrs ())))
    (is equal '(:cell 1 2 "b" :attrs (:bold)) (t::print-observe-clause lines '(:cell 1 2 "b" :attrs ())))
    (is equal '(:cell 1 3 "c" :attrs ()) (t::print-observe-clause lines '(:cell 1 3 "c" :attrs (:bold))))
    (is equal '(:cell 1 8 "h" :attrs (:bold :underline :blink :reverse))
        (t::print-observe-clause lines '(:cell 1 8 "h" :attrs ())))
    (is equal '(:cell 1 7 "g" :attrs (:invisible)) (t::print-observe-clause lines '(:cell 1 7 "g" :attrs ())))
    (is equal '(:cell 1 10 " " :attrs (:reverse)) (t::print-observe-clause lines '(:cell 1 10 " " :attrs ())))
    (is equal '(:row 1 "abcdefghi j") (t::print-observe-clause lines '(:row 1 "")))
    (is equal '(:cell 2 2 " ") (t::print-observe-clause lines '(:cell 2 2 "x")))
    (is equal '(:cell 2 70 " ") (t::print-observe-clause lines '(:cell 2 70 "x")))
    (is equal '(:row 4 "") (t::print-observe-clause lines '(:row 4 "x")))
    (dolist (clause '((:cell 2 2 " " :attrs ()) (:cell 2 70 " " :attrs ()) (:cell 3 1 "P" :attrs ())
                      (:cell 3 4 "R" :attrs ())))
      (multiple-value-bind (reading note) (t::print-observe-clause lines clause)
        (false reading)
        (true (search "screen print cannot show the attributes" note))))
    (is equal '(:cell 3 2 "p" :attrs ()) (t::print-observe-clause lines '(:cell 3 2 "p" :attrs ())))
    (is equal '(:cell 3 3 "B" :attrs (:bold)) (t::print-observe-clause lines '(:cell 3 3 "B" :attrs ())))
    (is equal '(:cell 3 4 "R") (t::print-observe-clause lines '(:cell 3 4 "R")))))

(define-test print-dump-text-and-unreadable-cells
  :parent runner
  (let* ((text (t::utf8-octets (format nil "ABC~%~%AB  ~%")))
         (lines (t::parse-print-dump text 3 :text)))
    (is equal '(:row 1 "ABC") (t::print-observe-clause lines '(:row 1 "")))
    (is equal '(:row 3 "AB") (t::print-observe-clause lines '(:row 3 "")))
    (false (t::print-observe-clause lines '(:cell 1 1 "A" :attrs ()))))
  (let ((lines (t::parse-print-dump (t::join-octets (list (t::utf8-octets (format nil "~C#5~C[0mx" #\Esc #\Esc))
                                                          (coerce #(195 169) 't::octet-vector)
                                                          (t::utf8-octets (format nil "y~C[0m~C~C~C#6~C[0m~C~C~C~C~C[0m~C~C"
                                                                                  #\Esc #\Return #\Newline #\Esc #\Esc
                                                                                  (code-char 14) #\q (code-char 15) #\Z
                                                                                  #\Esc #\Return #\Newline))))
                                    2 :attributed)))
    (dolist (clause '((:cell 1 1 "x") (:row 1 "x") (:cell 1 2 "e") (:cell 1 3 "y") (:row 2 "") (:cell 2 1 "q") (:cell 2 2 "Z")))
      (multiple-value-bind (reading note) (t::print-observe-clause lines clause)
        (false reading)
        (true (search "outside printable ASCII" note)))))
  (dolist (case '((3 ("^#5^[0mA^[0m" "") "not the 3 rows")
                  (2 ("^#5^[0mA" "") "row 1 of the dump is malformed")
                  (2 ("^#5^[1mA^[0m" "") "row 1 of the dump is malformed")
                  (2 ("^#5^[0m^[1mA^[0m" "") "row 1 of the dump is malformed")
                  (2 ("^#5^[0mA^[0;1m^[0m" "") "row 1 of the dump is malformed")
                  (2 ("^#5^[0mA^Q^[0m" "") "row 1 of the dump is malformed")
                  (2 ("A" "") "row 1 of the dump is malformed")))
    (destructuring-bind (rows lines expected) case
      (multiple-value-bind (parsed problem)
          (t::parse-print-dump (print-dump (if (= rows 3) 2 rows) lines) rows :attributed)
        (false parsed)
        (true (search expected problem)))))
  (multiple-value-bind (parsed problem) (t::parse-print-dump (t::utf8-octets (format nil "A~%B")) 2 :text)
    (false parsed)
    (true (search "does not end with a line feed" problem)))
  (multiple-value-bind (parsed problem) (t::parse-print-dump (t::utf8-octets (format nil "A~C~%~%" #\Return)) 2 :text)
    (false parsed)
    (true (search "malformed" problem))))

(defclass print-sink-session (t::session)
  ((context :initarg :context :reader print-sink-context)
   (after-mark :initarg :after-mark :initform nil :accessor print-sink-after-mark)))

(defmethod t::session-printer-action ((session print-sink-session) operation arguments)
  (prog1 (t::e2e-xterm-printer (print-sink-context session) (list* :kind operation arguments))
    (when (and (eq operation :printer-mark) (print-sink-after-mark session))
      (funcall (shiftf (print-sink-after-mark session) nil)))))

(defclass st-print-sink-session (print-sink-session t::iofile-print-session) ())

(defclass urxvt-print-sink-session (print-sink-session t::pipe-print-session) ())

(defun make-print-session (sink &rest initargs &key (session-class 'print-sink-session) &allow-other-keys)
  (with-open-file (out sink :direction :output :element-type '(unsigned-byte 8) :if-exists :supersede)
    (write-sequence (t::utf8-octets (format nil "ttest~C~C~C" #\Return #\Newline #\Page)) out))
  (let* ((fake (apply #'make-fake-terminal :printer-sink sink
                      (loop for (key value) on initargs by #'cddr unless (eq key :session-class) append (list key value))))
         (transport (make-instance 't::scripted-transport :responder (fake-responder fake))))
    (t::transport-open transport)
    (values (make-instance session-class :transport transport :timeout 0.05
                                         :context (t::make-e2e-context :xterm-printer sink))
            fake)))

(defun append-sink (sink octets)
  (with-open-file (out sink :direction :output :element-type '(unsigned-byte 8) :if-exists :append)
    (write-sequence octets out)))

(defun print-route-step (session step)
  (let* ((probe (t::session-probe-result session))
         (env (t::probe-geometry-env session probe nil)))
    (t::perform-step session step env)))

(define-test print-calibration-proves-each-instance
  :parent runner
  (with-capture-directory (directory)
    (let ((sink (merge-pathnames "sink" directory)))
      (let* ((session (make-print-session sink))
             (probe (t::session-probe session))
             (calibration (t::print-calibration probe)))
        (is eq :attributed (getf calibration :format))
        (is equal '(:bold :underline :blink :reverse :invisible) (getf calibration :attributes))
        (is = 24 (getf calibration :rows))
        (is = 2 (length (getf calibration :dumps)))
        (true (member :print (t::session-routes session probe)))
        (true (member :print (t::session-routes session (t::session-reprobe session probe)))))
      (let ((calibration (t::print-calibration (t::session-probe (make-print-session sink :print-format :text)))))
        (is eq :text (getf calibration :format))
        (false (getf calibration :attributes)))
      (let ((probe (t::session-probe (make-print-session sink :print-filter
                                                         (lambda (dump)
                                                           (t::utf8-octets (remove #\1 (map 'string #'code-char dump))))))))
        (false (t::print-calibration probe))
        (is equal '(:uncalibrated :reason "the calibration print did not reproduce the drawn cells") (getf probe :print))
        (false (member :print (t::session-routes (make-fake-session) probe))))
      (let* ((first nil)
             (probe (t::session-probe (make-print-session sink :print-filter
                                                          (lambda (dump) (or first (setf first dump)))))))
        (false (t::print-calibration probe))
        (is equal '(:uncalibrated :reason "the negative control print did not change exactly the changed cell")
            (getf probe :print)))
      (let ((probe (t::session-probe (make-fake-session))))
        (false (getf probe :print))
        (false (member :print (t::session-routes (make-fake-session) probe))))
      (multiple-value-bind (session fake) (make-print-session sink)
        (t::session-probe session)
        (setf (fake-printer-sink fake) nil)
        (multiple-value-bind (outcome observed expected note) (print-route-step session '(:expect-grid (:row 1 "")))
          (is eq :no-grid outcome)
          (false observed)
          (false expected)
          (is equal "screen print failed: the printer sink received nothing" note))))))

(define-test print-route-reads-grid-and-refuses-untrusted-captures
  :parent runner
  (with-capture-directory (directory)
    (let ((sink (merge-pathnames "sink" directory)))
      (flet ((calibrated (&rest initargs)
               (multiple-value-bind (session fake) (apply #'make-print-session sink initargs)
                 (t::session-probe session)
                 (t::session-clear-transcript session)
                 (t::session-send session '(:csi "3;1" #\H) '(:text "AB") '(:csi "1" #\m) '(:text "C") '(:csi "0" #\m))
                 (values session fake)))
             (skipped (session step text)
               (multiple-value-bind (outcome observed expected note) (print-route-step session step)
                 (is eq :no-grid outcome)
                 (false observed)
                 (false expected)
                 (true (search text note) "~S not in ~S" text note))))
        (let ((session (calibrated)))
          (multiple-value-bind (outcome observed expected note tier routes)
              (print-route-step session '(:expect-grid (:row 3 "ABC") (:cell 3 3 "C" :attrs (:bold)) (:cursor 3 4)))
            (is eq :pass outcome)
            (is equal '(:grid (:row 3 "ABC") (:cell 3 3 "C" :attrs (:bold)) (:cursor 3 4)) observed)
            (is equal observed expected)
            (false note)
            (is = 2 tier)
            (is equal "(:route :print)" routes))
          (multiple-value-bind (outcome observed) (print-route-step session '(:expect-grid (:cell 3 1 "A" :attrs (:bold))))
            (is eq :fail outcome)
            (is equal '(:grid (:cell 3 1 "A" :attrs ())) observed))
          (let ((prints (remove-if-not (lambda (chunk) (eq :screen-print (first (getf chunk :data))))
                                       (t::session-ordered-io session))))
            (is = 2 (length prints))
            (true (search (t::utf8-octets "ttest-print-begin ") (getf (getf (first prints) :data) :bytes)))
            (is = 16 (length (getf (getf (first prints) :data) :screen-print)))
            (false (equal (getf (getf (first prints) :data) :screen-print)
                          (getf (getf (second prints) :data) :screen-print)))))
        (let ((session (calibrated)))
          (setf (print-sink-after-mark session)
                (lambda () (append-sink sink (t::utf8-octets (format nil "stale~C~C" #\Return #\Newline)))))
          (skipped session '(:expect-grid (:row 3 "ABC")) "does not start with this print's own marker"))
        (let ((session (calibrated)))
          (setf (print-sink-after-mark session)
                (lambda () (append-sink sink (t::print-bracket-octets :begin "0000000000000000"))))
          (skipped session '(:expect-grid (:row 3 "ABC")) "does not start with this print's own marker"))
        (multiple-value-bind (session fake) (calibrated)
          (setf (fake-print-filter fake)
                (lambda (dump) (fake-printer-write fake dump) (setf (fake-printer-sink fake) nil) dump))
          (skipped session '(:expect-grid (:row 3 "ABC")) "truncated or followed by other bytes"))
        (multiple-value-bind (session fake) (calibrated)
          (setf (fake-print-filter fake) (lambda (dump) (subseq dump 0 (- (length dump) 2))))
          (skipped session '(:expect-grid (:row 3 "ABC")) "the dump has 23 lines"))
        (multiple-value-bind (session fake) (calibrated)
          (setf (fake-print-filter fake)
                (lambda (dump) (t::utf8-octets (substitute #\; #\m (map 'string #'code-char dump) :count 1))))
          (skipped session '(:expect-grid (:row 3 "ABC")) "row 3 of the dump is malformed"))
        (multiple-value-bind (session fake) (calibrated)
          (setf (fake-silent fake) t)
          (skipped session '(:expect-grid (:row 3 "ABC")) "the sentinel after the print was not answered"))
        (multiple-value-bind (session fake) (calibrated)
          (setf (fake-print-extent fake) nil)
          (t::session-send session '(:csi "2;10" #\r))
          (skipped session '(:expect-grid (:row 3 "ABC")) "the dump has 9 lines"))
        (let ((session (calibrated)))
          (t::session-send session '(:csi "5" #\i) '(:text "RAW") '(:csi "4" #\i))
          (skipped session '(:expect-grid (:row 3 "ABC")) "this case uses Media Copy"))
        (let ((session (calibrated)))
          (t::session-mark-printer session :start)
          (skipped session '(:expect-grid (:row 3 "ABC")) "this case uses Media Copy"))
        (let ((session (calibrated)))
          (t::session-send session '(:csi "1\"" #\q) '(:text "P") '(:csi "0\"" #\q))
          (skipped session '(:expect-grid (:cell 3 3 "C" :attrs (:bold))) "this case set the protected attribute")
          (skipped session '(:expect-grid (:cell 3 4 "P" :attrs (:protected))) "cannot show the protected attribute")
          (is eq :unobservable (print-route-step session '(:expect-grid (:cell 3 4 "P" :attrs (:protected)) (:cell 3 1 "A"))))
          (is eq :fail (print-route-step session '(:expect-grid (:cell 3 4 "P" :attrs (:protected)) (:cell 3 1 " "))))
          (is eq :pass (print-route-step session '(:expect-grid (:row 3 "ABCP")))))
        (let ((session (calibrated)))
          (t::session-send session '(:csi "?6" #\h) '(:csi "?6" #\l))
          (multiple-value-bind (outcome observed expected note tier routes)
              (print-route-step session '(:expect-grid (:row 3 "ABC") (:cursor 1 1)))
            (declare (ignore note tier))
            (is eq :pass outcome)
            (is equal '(:grid (:row 3 "ABC")) observed)
            (is equal observed expected)
            (true (search "origin mode is not shown to be reset" routes))))
        (let ((session (calibrated :print-format :text)))
          (is eq :pass (print-route-step session '(:expect-grid (:row 3 "ABC"))))
          (skipped session '(:expect-grid (:cell 3 3 "C" :attrs (:bold))) "cannot show attributes on this terminal"))
        (let ((session (make-fake-session)))
          (setf (t::session-probe-result session)
                (t::session-probe-result (calibrated)))
          (t::session-send session '(:csi "3;1" #\H) '(:text "ABC"))
          (skipped session '(:expect-grid (:row 3 "ABC")) "the printer sink is unavailable"))))))

(define-test print-route-substitutes-for-unavailable-via-groups
  :parent runner
  (with-capture-directory (directory)
    (let ((sink (merge-pathnames "sink" directory)))
      (multiple-value-bind (session fake) (make-print-session sink)
        (declare (ignore fake))
        (t::session-probe session)
        (t::session-clear-transcript session)
        (t::session-send session '(:csi "3;1" #\H) '(:csi "7" #\m) '(:text "A") '(:csi "0" #\m))
        (multiple-value-bind (outcome observed expected note tier routes)
            (print-route-step session '(:via (:checksum (:expect-grid (:cell 3 1 "A")))
                                             (:grid-attributes (:expect-grid (:cell 3 1 "A" :attrs (:reverse))))))
          (is eq :pass outcome)
          (is equal '(:grid (:cell 3 1 "A" :attrs (:reverse))) observed)
          (is equal observed expected)
          (true (search "(:route :grid-attributes) read through the screen print route" note))
          (is = 2 tier)
          (true (search "(:route :print)" routes)))
        (multiple-value-bind (outcome observed expected note)
            (print-route-step session '(:via (:checksum (:expect-grid (:cell 3 2 " " :attrs ())))))
          (is eq :unobservable outcome)
          (false observed)
          (is equal '(:grid (:cell 3 2 " " :attrs ())) expected)
          (true (search "screen print cannot show the attributes of the blank cell" note)))
        (dolist (clauses '(((:cell 3 2 " " :attrs ()) (:cell 3 1 "A" :attrs ()))
                           ((:cell 3 1 "A" :attrs ()) (:cell 3 2 " " :attrs ()))))
          (multiple-value-bind (outcome observed expected note tier)
              (print-route-step session (list :via (list :grid-attributes (cons :expect-grid clauses))))
            (is eq :fail outcome)
            (is equal '(:grid (:cell 3 1 "A" :attrs (:reverse))) observed)
            (is equal '(:grid (:cell 3 1 "A" :attrs ())) expected)
            (true (search "blank cell" note))
            (is = 2 tier)))
        (is eq :unobservable
            (print-route-step session '(:via (:grid-attributes
                                              (:expect-grid (:cell 3 2 " " :attrs ())
                                                            (:cell 3 1 "A" :attrs (:reverse)))))))
        (multiple-value-bind (outcome observed expected)
            (print-route-step session '(:via (:checksum (:expect-grid (:cell 3 1 "A")))))
          (is eq :fail outcome)
          (is equal '(:grid (:cell 3 1 "A" :attrs (:reverse))) observed)
          (is equal '(:grid (:cell 3 1 "A" :attrs ())) expected))
        (is eq :pass (print-route-step session '(:via (:grid (:expect-grid (:cell 3 1 "A"))))))
        (multiple-value-bind (outcome observed) (print-route-step session '(:via (:print (:expect-grid (:cell 3 1 "A" :attrs (:reverse))))))
          (is eq :pass outcome)
          (is equal '(:grid (:cell 3 1 "A" :attrs (:reverse))) observed))
        (is eq :unobservable (print-route-step session '(:via (:decrqss (:expect-status "m" "0"))))))
      (let ((session (make-fake-session)))
        (t::session-probe session)
        (multiple-value-bind (outcome observed expected note)
            (print-route-step session '(:via (:checksum (:expect-grid (:cell 3 1 "A" :attrs (:reverse))))))
          (is eq :unobservable outcome)
          (false observed)
          (false expected)
          (true (search "no route: needs one of :checksum" note)))))))

(defvar *print-controller-capabilities* '(:printer t))

(defun serve-print-controller (listener context)
  (let ((server (t::e2e-accept-control listener *print-controller-capabilities*)))
    (unwind-protect
         (loop for id from 1
               for message = (handler-case (t::control-read-message server (t::deadline-after 20))
                               (error () (return)))
               do (t::control-check-envelope server message id "request")
                  (let* ((op (gethash "op" message))
                         (ack (cond ((equal op "printer-mark") (t::e2e-xterm-printer context '(:kind :printer-mark)))
                                    ((equal op "printer-read")
                                     (t::e2e-xterm-printer context (list :kind :printer-read :offset (gethash "offset" message)
                                                                         :timeout-ms (gethash "timeout_ms" message)
                                                                         :max-bytes (gethash "max_bytes" message))))
                                    ((equal op "finish-case") '(:status :ok :observed nil))
                                    (t '(:status :unavailable :observed nil :reason "not served")))))
                    (t::e2e-send-ack server id ack (get-internal-real-time) (t::deadline-after 2))))
      (t::close-control server))))

(defun call-with-print-controller (function &rest fake-initargs)
  (with-capture-directory (directory)
    (let* ((listener (t::make-e2e-listener directory "print-route"))
           (sink (merge-pathnames "sink" directory))
           (context (t::make-e2e-context :xterm-printer sink))
           (thread nil) (server-error nil))
      (with-open-file (out sink :direction :output :element-type '(unsigned-byte 8))
        (write-sequence (t::utf8-octets (format nil "ttest~C~C~C" #\Return #\Newline #\Page)) out))
      (unwind-protect
           (progn
             (setf thread (let ((capabilities *print-controller-capabilities*))
                            (sb-thread:make-thread
                             (lambda ()
                               (handler-case (let ((*print-controller-capabilities* capabilities))
                                               (serve-print-controller listener context))
                                 (error (condition) (setf server-error condition)))))))
             (let ((controller (t::open-control (t::e2e-listener-address listener) "print-route" '(24 80)
                                                :nonce (t::e2e-listener-nonce listener))))
               (multiple-value-bind (session fake) (apply #'make-fake-session :printer-sink sink fake-initargs)
                 (setf (t::session-controller session) controller)
                 (unwind-protect (funcall function session fake)
                   (t::close-control controller))))
             (sb-thread:join-thread thread)
             (false server-error))
        (when (and thread (sb-thread:thread-alive-p thread)) (sb-thread:terminate-thread thread))
        (t::close-e2e-listener listener)))))

(defvar *print-catalog* nil)

(defun print-selected-result (session case-id)
  (let* ((catalog (or *print-catalog* (setf *print-catalog* (t::load-catalog (t::system-root)))))
         (entry (t::selected-case-entry catalog "dec-vt102" case-id :include-draft t))
         (assumed (mapcar (lambda (id) (cons id :pass)) (t::behaviour-assumes (t::resolved-behaviour entry)))))
    (first (t::run-results (t::run-selected-case catalog "xterm-102" "dec-vt102" session case-id
                                                 :include-draft t :run-id "print/1/1" :nixpkgs "pin" :catalog-rev "rev"
                                                 :prerequisite-outcomes assumed)))))

(define-test print-route-selected-cases-over-control-socket
  :parent runner
  (call-with-print-controller
   (lambda (session fake)
     (declare (ignore fake))
     (let ((result (print-selected-result session "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter")))
       (is eq :pass (t::result-outcome result))
       (is = 2 (t::result-tier result))
       (is equal '(:grid (:row 3 "ABCDEFGHIJ") (:row 4 "ABCD") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))
           (t::result-observed result))
       (true (some (lambda (chunk) (eq :screen-print (first (getf chunk :data)))) (t::result-io result))))
     (let ((result (print-selected-result session "dec-vt100/sgr/sgr-attributes-combine#one-sgr")))
       (is eq :pass (t::result-outcome result))
       (is equal '(:grid (:cell 3 1 "A" :attrs (:bold :underline :blink :reverse))) (t::result-observed result)))
     (let ((result (print-selected-result session "dec-vt100/sgr/erase-leaves-cells-unattributed#el")))
       (is eq :unobservable (t::result-conformance-outcome result))
       (is eq :no-attribute-readback (first (t::effective-unobservable-reason result))))
     (let ((result (print-selected-result session "dec-vt102/printer/mc-four-resumes-display#scored")))
       (is eq :unobservable (t::result-conformance-outcome result))
       (true (search "this case uses Media Copy" (t::result-note result)))
       (is eq :no-screen-readback (first (t::effective-unobservable-reason result))))))
  (call-with-print-controller
   (lambda (session fake)
     (setf (fake-print-filter fake)
           (lambda (dump)
             (let* ((text (map 'string #'code-char dump)) (at (search "ABCDEFGHIJ" text)))
               (when at (setf (char text (+ at 3)) #\X))
               (t::utf8-octets text))))
     (let ((result (print-selected-result session "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter")))
       (is eq :fail (t::result-outcome result))
       (is equal '(:grid (:row 3 "ABCXEFGHIJ") (:row 4 "ABCD") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))
           (t::result-observed result))))))

(define-test print-route-needs-the-admitted-printer-capability
  :parent runner
  (let ((*print-controller-capabilities* '()))
    (call-with-print-controller
     (lambda (session fake)
       (declare (ignore fake))
       (let ((result (print-selected-result session "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter")))
         (false (getf (t::session-probe-result session) :print))
         (false (member :print (t::session-routes session)))
         (is eq :unobservable (t::result-conformance-outcome result))
         (true (search "no route: needs one of :grid, :checksum" (t::result-note result)))
         (is eq :no-screen-readback (first (t::effective-unobservable-reason result)))
         (false (some (lambda (chunk) (eq :screen-print (first (getf chunk :data)))) (t::result-io result))))))))

(define-test print-route-cursor-needs-origin-mode-proof
  :parent runner
  (with-capture-directory (directory)
    (let ((sink (merge-pathnames "sink" directory)))
      (flet ((calibrated (&rest initargs)
               (multiple-value-bind (session fake) (apply #'make-print-session sink initargs)
                 (t::session-probe session)
                 (t::session-clear-transcript session)
                 (t::session-send session '(:csi "3;1" #\H) '(:text "ABC"))
                 (values session fake)))
             (dropped (session)
               (multiple-value-bind (outcome observed expected note tier routes)
                   (print-route-step session '(:expect-grid (:row 3 "ABC") (:cursor 3 4)))
                 (declare (ignore note tier))
                 (is eq :pass outcome)
                 (is equal '(:grid (:row 3 "ABC")) observed)
                 (is equal observed expected)
                 (true (search "origin mode is not shown to be reset" routes)))))
        (multiple-value-bind (session fake) (calibrated :decrqm t)
          (true (member :decrqm (t::session-routes session)))
          (setf (fake-origin-mode fake) t)
          (dropped session))
        (let ((session (calibrated :decrqm t)))
          (t::session-send session '(:csi "?6" #\h) '(:csi "?6" #\l) '(:csi "3;4" #\H))
          (multiple-value-bind (outcome observed) (print-route-step session '(:expect-grid (:row 3 "ABC") (:cursor 3 4)))
            (is eq :pass outcome)
            (is equal '(:grid (:row 3 "ABC") (:cursor 3 4)) observed)))
        (let ((session (calibrated)))
          (false (member :decrqm (t::session-routes session)))
          (multiple-value-bind (outcome observed) (print-route-step session '(:expect-grid (:row 3 "ABC") (:cursor 3 4)))
            (is eq :pass outcome)
            (is equal '(:grid (:row 3 "ABC") (:cursor 3 4)) observed))
          (t::session-send session '(:dcs "1$t3;4;1;@;@;A;0;2;@;BBBB"))
          (dropped session))
        (let ((session (calibrated)))
          (t::session-send session '(:esc "7") '(:esc "8"))
          (dropped session))))))

(defclass recorded-print-session (print-sink-session)
  ((dumps :initarg :dumps :accessor recorded-print-dumps)))

(defmethod t::session-print-screen ((session recorded-print-session))
  (if (recorded-print-dumps session)
      (values (pop (recorded-print-dumps session)) nil)
      (values nil "screen print failed: the printer sink received nothing")))

(defun recorded-dump (rows lines)
  (print-dump rows (loop for row from 1 to rows collect (cdr (assoc row lines)))))

(defun recorded-calibration-dumps ()
  (let ((last (format nil "^#5^[0m~AYZ^[0m" (make-string 78 :initial-element #\Space))))
    (values (recorded-dump 24 `((1 . "^#5^[0mA^[0;1mBC^[0;4mD^[0;5mE^[0;7mF^[0;8mG^[0;1;4;5;7mHI          J^[0m")
                                (24 . ,last)))
            (recorded-dump 24 `((1 . "^#5^[0mA^[0;1mB^[0;1mK^[0;4mD^[0;5mE^[0;7mF^[0;8mG^[0;1;4;5;7mHI          J^[0m")
                                (24 . ,last))))))

(defun recorded-calibration (sink dumps)
  (with-open-file (out sink :direction :output :element-type '(unsigned-byte 8) :if-exists :supersede)
    (write-sequence (t::utf8-octets (format nil "ttest~C~C~C" #\Return #\Newline #\Page)) out))
  (let ((transport (make-instance 't::scripted-transport :responder (fake-responder (make-fake-terminal)))))
    (t::transport-open transport)
    (t::calibrate-print (make-instance 'recorded-print-session :transport transport :timeout 0.05 :dumps dumps
                                                               :context (t::make-e2e-context :xterm-printer sink))
                        '(:geometry (24 80)))))

(define-test print-route-replays-recorded-xterm-412-prints
  :parent runner
  (multiple-value-bind (first second) (recorded-calibration-dumps)
    (let ((first-sha "c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c")
          (second-sha "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))
      (is equal first-sha (t::sha256-octets first))
      (is equal second-sha (t::sha256-octets second))
      (with-capture-directory (directory)
        (let ((sink (merge-pathnames "sink" directory)))
          (is equal (list :calibrated :format :attributed :attributes '(:bold :underline :blink :reverse :invisible)
                          :rows 24 :dumps (list first-sha second-sha))
              (recorded-calibration sink (list first second)))
          (is equal '(:uncalibrated :reason "the negative control print did not change exactly the changed cell")
              (recorded-calibration sink (list first first)))
          (is equal '(:uncalibrated :reason "the calibration print did not reproduce the drawn cells")
              (recorded-calibration sink (list second first)))
          (is equal '(:uncalibrated :reason "screen print failed: the printer sink received nothing")
              (recorded-calibration sink (list first)))))))
  (let* ((dump (recorded-dump 24 '((7 . "^#5^[0m^[0;1mB^[0;1mO^[0;1mL^[0;1mD plain ^[0;4mU^[0;4mN^[0;4mD^[0;4mE^[0;4mR^[0m"))))
         (begin (t::print-bracket-octets :begin "112233445566000d"))
         (end (t::print-bracket-octets :end "112233445566000d"))
         (suffix (t::join-octets (list begin dump end))))
    (is equal "8ef91018c850d60ba5e359dfa1ccce8f89568824133c98ca372700be230e0f4c" (t::sha256-octets dump))
    (is equal "e9bd68a28a483d5eb0c549c4284155017a297eba2cac32426401a9d0af3953ca" (t::sha256-octets suffix))
    (is equalp dump (t::print-unwrap suffix begin end))
    (dolist (case (list (list (subseq suffix 0 160) begin end "truncated or followed by other bytes")
                        (list (subseq suffix 0 0) begin end "received nothing")
                        (list suffix (t::print-bracket-octets :begin "112233445566000e")
                              (t::print-bracket-octets :end "112233445566000e") "does not start with this print's own marker")
                        (list (t::join-octets (list suffix (t::print-bracket-octets :begin "112233445566000e") dump
                                                    (t::print-bracket-octets :end "112233445566000e")))
                              begin end "truncated or followed by other bytes")))
      (destructuring-bind (bytes begin end expected) case
        (multiple-value-bind (unwrapped problem) (t::print-unwrap bytes begin end)
          (false unwrapped)
          (true (search expected problem) "~S not in ~S" expected problem))))
    (let ((lines (t::parse-print-dump dump 24 :attributed)))
      (is equal '(:row 7 "BOLD plain UNDER") (t::print-observe-clause lines '(:row 7 "")))
      (is equal '(:cell 7 4 "D" :attrs (:bold)) (t::print-observe-clause lines '(:cell 7 4 "D" :attrs ())))
      (is equal '(:cell 7 6 "p" :attrs ()) (t::print-observe-clause lines '(:cell 7 6 "p" :attrs ())))
      (is equal '(:cell 7 12 "U" :attrs (:underline)) (t::print-observe-clause lines '(:cell 7 12 "U" :attrs ())))
      (false (t::print-observe-clause lines '(:cell 7 5 " " :attrs ())))))
  (let ((region (recorded-dump 6 (loop for row from 1 to 6 collect (cons row (format nil "^#5^[0mr~2,'0D^[0m" (+ row 4)))))))
    (is equal "6a5126ecd74b823d54a22014cb9c592ddf7f57cb9166b4da128f5e11c5feba28" (t::sha256-octets region))
    (multiple-value-bind (lines problem) (t::parse-print-dump region 24 :attributed)
      (false lines)
      (true (search "the dump has 6 lines, not the 24 rows of the page" problem))))
  (let* ((wide (recorded-dump 24 `((1 . ,(format nil "^#5^[0mW132~AXYZ^[0m" (make-string 125 :initial-element #\Space)))
                                   (24 . ,(format nil "^#5^[0m~A^[0;7mQR^[0m" (make-string 130 :initial-element #\Space))))))
         (lines (t::parse-print-dump wide 24 :attributed)))
    (is equal "4e807d2a191e8a4e992ee228a6ede59212a53bbf0bc601dab16e7ddfc10b50dc" (t::sha256-octets wide))
    (is equal '(:cell 1 132 "Z" :attrs ()) (t::print-observe-clause lines '(:cell 1 132 "Z" :attrs ())))
    (is equal '(:cell 24 131 "Q" :attrs (:reverse)) (t::print-observe-clause lines '(:cell 24 131 "Q" :attrs ())))
    (is equal '(:cell 24 132 "R" :attrs ()) (t::print-observe-clause lines '(:cell 24 132 "R" :attrs ()))))
  (let* ((row (t::join-octets (list (t::utf8-octets (format nil "~C#5~C[0m" #\Esc #\Esc))
                                    (coerce #(195 169 120 195 160 204 129 98) 't::octet-vector)
                                    (t::utf8-octets (format nil "~C[0;1m" #\Esc))
                                    (coerce #(195 182 122) 't::octet-vector)
                                    (t::utf8-octets (format nil "~C[0m~C~C" #\Esc #\Return #\Newline)))))
         (blank (t::utf8-octets (format nil "~C~C" #\Return #\Newline)))
         (dump (t::join-octets (append (loop repeat 5 collect blank) (list row) (loop repeat 18 collect blank))))
         (lines (t::parse-print-dump dump 24 :attributed)))
    (is equal "31e9040f8ea6d1a9d13be6f75b83bf263c49240c3551cc320f143f17134b7270" (t::sha256-octets dump))
    (dolist (clause '((:cell 6 1 "e") (:cell 6 2 "x") (:cell 6 4 "b") (:cell 6 6 "z") (:row 6 "")))
      (multiple-value-bind (reading note) (t::print-observe-clause lines clause)
        (false reading)
        (true (search "outside printable ASCII" note))))
    (is equal '(:row 5 "") (t::print-observe-clause lines '(:row 5 "x"))))
  (let ((lines (t::parse-print-dump (t::join-octets (list (t::utf8-octets (format nil "~C#5~C[0mabx" #\Esc #\Esc))
                                                          (coerce #(204 129) 't::octet-vector)
                                                          (t::utf8-octets (format nil "y~C[0m~C~C" #\Esc #\Return #\Newline))))
                                    1 :attributed)))
    (is equal '(:cell 1 1 "a") (t::print-observe-clause lines '(:cell 1 1 "?")))
    (is equal '(:cell 1 2 "b") (t::print-observe-clause lines '(:cell 1 2 "?")))
    (false (t::print-observe-clause lines '(:cell 1 3 "x")))
    (false (t::print-observe-clause lines '(:cell 1 4 "y")))))

(defun recorded-text-dump (lines)
  (t::join-octets (loop for row from 1 to 24
                        collect (t::join-octets (list (or (cdr (assoc row lines)) (t::empty-octets))
                                                      (t::utf8-octets (string #\Newline)))))))

(defun recorded-st-urxvt-prints ()
  (let* ((nonce "0123456789abcdef")
         (dump (recorded-text-dump (list (cons 1 (t::utf8-octets "SCREEN 0")))))
         (terminator (t::utf8-octets (format nil "~C[4i" #\Esc)))
         (begin (t::print-string-octets :begin nonce))
         (end (t::print-string-octets :end nonce)))
    (values (t::join-octets (list begin terminator dump end terminator))
            (t::join-octets (list begin dump end))
            dump nonce)))

(defun session-of-class (class)
  (let ((transport (make-instance 't::scripted-transport :responder (fake-responder (make-fake-terminal)))))
    (t::transport-open transport)
    (make-instance class :transport transport :timeout 0.05)))

(define-test st-and-urxvt-print-frames-replay-recorded-prints
  :parent runner
  (multiple-value-bind (st urxvt dump nonce) (recorded-st-urxvt-prints)
    (is equal "a019913c0c4ab7dfa390183be3389c9b06ff3514ab39e08300def774311c9126" (t::sha256-octets st))
    (is equal "993bf9d6f62f6a60f25385849b87348251b93be34e9c4dcd45bc2831ae1cf173" (t::sha256-octets urxvt))
    (flet ((unwrap (class bytes)
             (multiple-value-bind (forms begin end) (t::session-print-frame (session-of-class class) nonce)
               (is = 7 (length forms))
               (t::print-unwrap bytes begin end))))
      (is equalp dump (unwrap 't::iofile-print-session st))
      (is equalp dump (unwrap 't::pipe-print-session urxvt))
      (dolist (case (list (list 't::pipe-print-session st "truncated or followed by other bytes")
                          (list 't::iofile-print-session urxvt "does not start with this print's own marker")
                          (list 't::session st "does not start with this print's own marker")
                          (list 't::session urxvt "does not start with this print's own marker")))
        (destructuring-bind (class bytes expected) case
          (multiple-value-bind (unwrapped problem) (unwrap class bytes)
            (false unwrapped)
            (true (search expected problem) "~S not in ~S" expected problem))))
      (multiple-value-bind (forms begin) (t::session-print-frame (session-of-class 't::iofile-print-session) nonce)
        (is equal '(:csi "0" #\i) (fourth forms))
        (is = 27 (aref begin 0))
        (is = 94 (aref begin 1))
        (false (find 13 begin))
        (false (find 10 begin)))
      (true (t::session-print-lossy-p (session-of-class 't::iofile-print-session)))
      (false (t::session-print-lossy-p (session-of-class 't::pipe-print-session)))
      (false (t::session-print-lossy-p (session-of-class 't::session)))))
  (let ((st (recorded-text-dump (list (cons 1 (t::utf8-octets "AB")) (cons 2 (t::utf8-octets "  CD"))
                                      (cons 3 (t::utf8-octets "BOLD")) (cons 4 (t::utf8-octets "    x")))))
        (urxvt (recorded-text-dump (list (cons 1 (t::utf8-octets "AB   ")) (cons 2 (t::utf8-octets "  CD  "))
                                         (cons 3 (t::utf8-octets "BOLD")) (cons 4 (t::utf8-octets "    x"))))))
    (is equal "b480df3e6bb5247f2af611b2c7e96a8fde363bbc747c73d8c956b192d5a44394" (t::sha256-octets st))
    (is equal "7bc1a5eaccbbfbe621ed3c59b0bae97668ef47b209a9edc0d028547d79ace476" (t::sha256-octets urxvt))
    (dolist (dump (list st urxvt))
      (let ((lines (t::parse-print-dump dump 24 :text)))
        (is equal :text (t::print-dump-format dump))
        (is equal '(:row 1 "AB") (t::print-observe-clause lines '(:row 1 "")))
        (is equal '(:row 2 "  CD") (t::print-observe-clause lines '(:row 2 "")))
        (is equal '(:cell 1 3 " ") (t::print-observe-clause lines '(:cell 1 3 "x")))
        (is equal '(:cell 2 6 " ") (t::print-observe-clause lines '(:cell 2 6 "x")))
        (is equal '(:cell 4 5 "x") (t::print-observe-clause lines '(:cell 4 5 "?")))
        (multiple-value-bind (reading note) (t::print-observe-clause lines '(:cell 3 1 "B" :attrs (:bold)))
          (false reading)
          (true (search "cannot show the attributes" note))))))
  (let ((st (recorded-text-dump (list (cons 1 (t::join-octets (list (coerce #(195 169 228 184 173 0) 't::octet-vector)
                                                                    (t::utf8-octets "Z"))))
                                      (cons 2 (t::utf8-octets "qr")))))
        (urxvt (recorded-text-dump (list (cons 1 (t::join-octets (list (coerce #(195 169 228 184 173) 't::octet-vector)
                                                                       (t::utf8-octets "Z"))))
                                         (cons 2 (t::join-octets (list (coerce #(244 144 128 128) 't::octet-vector)
                                                                       (t::utf8-octets "r"))))))))
    (is equal "62ffb3b983c5a0d7adf137b3704f52665863a4869308803930935e93a5ad3562" (t::sha256-octets st))
    (is equal "244f08384f02b531e8668dbb272bd4e46dd823ca592e0275921d4e96bcb048f9" (t::sha256-octets urxvt))
    (let ((lines (t::parse-print-dump st 24 :text)))
      (multiple-value-bind (reading note) (t::print-observe-clause lines '(:cell 1 3 "Z"))
        (false reading)
        (true (search "outside printable ASCII" note)))
      (is equal '(:row 2 "qr") (t::print-observe-clause lines '(:row 2 ""))))
    (multiple-value-bind (lines problem)
        (t::parse-print-dump (recorded-text-dump (list (cons 1 (coerce #(65 0 66) 't::octet-vector)))) 24 :text)
      (false lines)
      (true (search "row 1 of the dump is malformed" problem)))
    (let ((lines (t::parse-print-dump urxvt 24 :text)))
      (dolist (clause '((:cell 1 3 "Z") (:cell 2 2 "r") (:row 2 "r")))
        (multiple-value-bind (reading note) (t::print-observe-clause lines clause)
          (false reading)
          (true (search "outside printable ASCII" note)))))))

(define-test print-route-reads-st-and-urxvt-prints
  :parent runner
  (with-capture-directory (directory)
    (let ((sink (merge-pathnames "sink" directory)))
      (dolist (variant '((:st st-print-sink-session) (:urxvt urxvt-print-sink-session)))
        (destructuring-bind (format class) variant
          (flet ((calibrated (&rest initargs)
                   (multiple-value-bind (session fake)
                       (apply #'make-print-session sink :print-format format :session-class class initargs)
                     (let ((probe (t::session-probe session)))
                       (is eq :text (getf (t::print-calibration probe) :format) "~A" format)
                       (false (getf (t::print-calibration probe) :attributes)))
                     (t::session-clear-transcript session)
                     (t::session-send session '(:csi "3;1" #\H) '(:text "AB") '(:csi "1" #\m) '(:text "C") '(:csi "0" #\m))
                     (values session fake)))
                 (skipped (session step text)
                   (multiple-value-bind (outcome observed expected note) (print-route-step session step)
                     (is eq :no-grid outcome "~A ~S" format step)
                     (false observed)
                     (false expected)
                     (true (search text note) "~A: ~S not in ~S" format text note))))
            (let ((session (calibrated)))
              (multiple-value-bind (outcome observed expected note tier routes)
                  (print-route-step session '(:expect-grid (:row 3 "ABC") (:cell 3 2 "B") (:cell 3 4 " ")))
                (is eq :pass outcome)
                (is equal '(:grid (:row 3 "ABC") (:cell 3 2 "B") (:cell 3 4 " ")) observed)
                (is equal observed expected)
                (false note)
                (is = 2 tier)
                (is equal "(:route :print)" routes))
              (is eq :fail (print-route-step session '(:expect-grid (:row 3 "ABD"))))
              (skipped session '(:expect-grid (:cell 3 3 "C" :attrs (:bold))) "cannot show attributes on this terminal")
              (let ((print (find-if (lambda (chunk) (eq :screen-print (first (getf chunk :data))))
                                    (t::session-ordered-io session))))
                (is equal (list 27 94) (coerce (subseq (getf (getf print :data) :bytes) 0 2) 'list))))
            (let ((session (calibrated)))
              (setf (print-sink-after-mark session)
                    (lambda () (append-sink sink (t::utf8-octets (format nil "stale~C" #\Newline)))))
              (skipped session '(:expect-grid (:row 3 "ABC")) "does not start with this print's own marker"))
            (let ((session (calibrated)))
              (setf (print-sink-after-mark session)
                    (lambda () (append-sink sink (t::print-string-octets :begin "0000000000000000"))))
              (skipped session '(:expect-grid (:row 3 "ABC")) "does not start with this print's own marker"))
            (multiple-value-bind (session fake) (calibrated)
              (setf (fake-print-filter fake)
                    (lambda (dump) (fake-printer-write fake dump) (setf (fake-printer-sink fake) nil) dump))
              (skipped session '(:expect-grid (:row 3 "ABC")) "truncated or followed by other bytes"))
            (multiple-value-bind (session fake) (calibrated)
              (setf (fake-print-filter fake) (lambda (dump) (subseq dump 0 (1- (length dump)))))
              (skipped session '(:expect-grid (:row 3 "ABC")) "the dump has 23 lines"))
            (multiple-value-bind (session fake) (calibrated)
              (setf (fake-print-filter fake) (lambda (dump) (t::join-octets (list (coerce #(0) 't::octet-vector) dump))))
              (skipped session '(:expect-grid (:row 3 "ABC")) "row 1 of the dump is malformed"))
            (multiple-value-bind (session fake) (calibrated)
              (setf (fake-silent fake) t)
              (skipped session '(:expect-grid (:row 3 "ABC")) "the sentinel after the print was not answered"))
            (let ((session (calibrated)))
              (t::session-send session '(:csi "5" #\i) '(:text "RAW") '(:csi "4" #\i))
              (skipped session '(:expect-grid (:row 3 "ABC")) "this case uses Media Copy"))
            (let ((session (calibrated)))
              (t::session-send session '(:csi "?5" #\i) '(:csi "?4" #\i))
              (skipped session '(:expect-grid (:row 3 "ABC")) "this case uses Media Copy"))
            (let ((session (calibrated)))
              (t::session-send session '(:csi "4;1" #\H) (list :text (format nil "q~Cr" (code-char #x301))))
              (if (eq format :st)
                  (skipped session '(:expect-grid (:row 3 "ABC")) "drops combining characters without a trace")
                  (is eq :pass (print-route-step session '(:expect-grid (:row 3 "ABC"))))))
            (let ((session (make-fake-session :print-format format)))
              (setf (t::session-probe-result session) (t::session-probe-result (calibrated)))
              (t::session-send session '(:csi "3;1" #\H) '(:text "ABC"))
              (skipped session '(:expect-grid (:row 3 "ABC")) "the printer sink is unavailable")))))
      (let ((probe (t::session-probe (make-print-session sink :print-format :st :session-class 'print-sink-session))))
        (false (t::print-calibration probe))
        (is equal '(:uncalibrated :reason "screen print failed: the dump is truncated or followed by other bytes")
            (getf probe :print)))
      (let ((probe (t::session-probe (make-print-session sink :print-format :st :session-class 'st-print-sink-session
                                                              :printer-controller t))))
        (false (t::print-calibration probe))
        (is equal '(:uncalibrated :reason "screen print failed: the sink does not start with this print's own marker")
            (getf probe :print)))
      (let ((probe (t::session-probe (make-print-session sink :print-format :urxvt :session-class 'st-print-sink-session))))
        (false (t::print-calibration probe))))))

(define-test st-preflight-printer-leaves-startup-print-mode-first
  :parent runner
  (with-capture-directory (directory)
    (let ((sink (merge-pathnames "sink" directory)))
      (flet ((suffix (format controller quiesce)
               (with-open-file (out sink :direction :output :element-type '(unsigned-byte 8) :if-exists :supersede))
               (let ((session (make-fake-session :print-format format :printer-sink sink :printer-controller controller)))
                 (t::session-send session '(:csi "?6" #\l) '(:csi "" #\r))
                 (when quiesce (t::e2e-preflight-printer-quiesce format session))
                 (let ((mark (with-open-file (in sink :element-type '(unsigned-byte 8)) (file-length in))))
                   (t::session-send session '(:csi "5" #\i) (cons :bytes (coerce t::*e2e-printer-calibration-bytes* 'list))
                                    '(:csi "4" #\i))
                   (true (t::session-cpr session))
                   (with-open-file (in sink :element-type '(unsigned-byte 8))
                     (file-position in mark)
                     (let ((bytes (make-array (- (file-length in) mark) :element-type '(unsigned-byte 8))))
                       (read-sequence bytes in)
                       bytes))))))
        (is equalp (t::e2e-printer-expected-bytes :st) (suffix :st t t))
        (false (equalp (t::e2e-printer-expected-bytes :st) (suffix :st t nil)))
        (is equalp (t::join-octets (list (t::utf8-octets (format nil "~C[5i" #\Esc)) (t::e2e-printer-expected-bytes :st)))
            (suffix :st t nil))
        (is equalp (t::e2e-printer-expected-bytes :urxvt) (suffix :urxvt nil t))
        (is equalp t::*e2e-printer-calibration-bytes* (t::e2e-printer-expected-bytes :urxvt))
        (is equalp t::*e2e-printer-calibration-bytes* (t::e2e-printer-expected-bytes :xterm)))
      (let ((session (make-fake-session :silent t :print-format :st)))
        (fail (t::e2e-preflight-printer-quiesce :st session) t::protocol-error))
      (let ((session (make-fake-session)))
        (t::e2e-preflight-printer-quiesce :xterm session)
        (t::e2e-preflight-printer-quiesce :urxvt session)
        (is = 0 (length (t::session-transcript session))))))
  (let ((action (symbol-function 't::e2e-action)) (reply nil))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-action)
                 (lambda (adapter context request) (declare (ignore adapter context request)) reply))
           (dolist (adapter '(:st :urxvt))
             (let ((context (t::make-e2e-context)))
               (setf reply '(:status :ok :observed (:offset 5)))
               (t::e2e-preflight-printer adapter context "printer-mark")
               (let ((expected (t::e2e-printer-expected-bytes adapter)))
                 (setf reply (list :status :ok :observed (list :offset (+ 5 (length expected)) :bytes (copy-seq expected))))
                 (t::e2e-preflight-printer adapter context "printer-result")
                 (true (t::e2e-context-value context :printer-proof)))))
           (dolist (bad (list (list :st t::*e2e-printer-calibration-bytes*)
                              (list :st (t::join-octets (list (t::utf8-octets (format nil "~C[5i" #\Esc))
                                                              (t::e2e-printer-expected-bytes :st))))
                              (list :urxvt (t::e2e-printer-expected-bytes :st))))
             (destructuring-bind (adapter bytes) bad
               (let ((context (t::make-e2e-context :printer-calibration-offset 5)))
                 (setf reply (list :status :ok :observed (list :offset (+ 5 (length bytes)) :bytes (copy-seq bytes))))
                 (fail (t::e2e-preflight-printer adapter context "printer-result") t::protocol-error)
                 (false (t::e2e-context-value context :printer-proof))))))
      (setf (symbol-function 't::e2e-action) action))))

(define-test printer-byte-forms-follow-the-calibrated-print
  :parent runner
  (is equal nil (t::step-problem '(:expect-printer (:bytes 65) :since :start :form :text)))
  (is equal nil (t::step-problem '(:expect-printer (:bytes 65) :since :start :form :attributed)))
  (true (t::step-problem '(:expect-printer (:bytes 65) :since :start :form :none)))
  (true (t::step-problem '(:expect-printer (:bytes 65) :since :start :form :raw)))
  (dolist (variant '((:attributed t::session :pass :pass)
                     (:st t::iofile-print-session :fail :fail)
                     (:urxvt t::pipe-print-session :fail :pass)))
    (destructuring-bind (format class mc-zero mc-five) variant
      (call-with-print-controller
       (lambda (session fake)
         (declare (ignore fake))
         (let ((result (print-selected-result session "dec-vt102/printer/mc-zero-prints-screen#scored")))
           (is eq (getf (t::print-calibration (t::session-probe-result session)) :format)
               (if (eq format :attributed) :attributed :text))
           (is eq mc-zero (t::result-outcome result) "~A mc-zero" format)
           (let ((bytes (getf (rest (t::result-observed result)) :bytes)))
             (if (eq format :attributed)
                 (is = 27 (aref bytes 0))
                 (progn (is equal "SCREEN" (map 'string #'code-char (subseq bytes 0 6)))
                        (is = 10 (aref bytes 6)))))
           (unless (eq format :attributed)
             (is equal '(:printer (:bytes 83 67 82 69 69 78 13 10))
                 (list (first (t::result-expected result)) (subseq (second (t::result-expected result)) 0 9))
                 "~A" format)))
         (let ((result (print-selected-result session "dec-vt102/printer/mc-five-routes-to-printer#scored")))
           (is eq mc-five (t::result-outcome result) "~A mc-five" format)
           (when (eq format :st)
             (is equal (list 82 65 87 13 10 27 91 52 105)
                 (coerce (getf (rest (t::result-observed result)) :bytes) 'list)))))
       :print-format format :session-class class)))
  (call-with-print-controller
   (lambda (session fake)
     (declare (ignore fake))
     (let ((result (print-selected-result session "dec-vt102/printer/mc-zero-prints-screen#scored")))
       (false (t::print-calibration (t::session-probe-result session)))
       (is eq :unobservable (t::result-conformance-outcome result))
       (true (search "printer byte form unknown" (t::result-note result)))
       (is equal '(:no-report-route "printer byte form unknown: this instance's screen print was not calibrated")
           (t::effective-unobservable-reason result))
       (is eq :printer (t::unobservable-class (t::effective-unobservable-reason result)))
       (true (search "printer output takes" (t::unobservable-reason-text result)))))
   :print-format :st :session-class 't::session)
  (let ((*print-controller-capabilities* '()))
    (call-with-print-controller
     (lambda (session fake)
       (declare (ignore fake))
       (let ((result (print-selected-result session "dec-vt102/printer/mc-zero-prints-screen#scored")))
         (is eq :unobservable (t::result-conformance-outcome result))
         (true (search "printer byte observation is unavailable" (t::result-note result)))
         (is eq :no-report-route (first (t::effective-unobservable-reason result)))
         (is eq :printer (t::unobservable-class (t::effective-unobservable-reason result)))
         (is equal "the test could not read the bytes sent to the printer" (t::unobservable-reason-text result))))
     :print-format :st :session-class 't::iofile-print-session)))

(define-test print-route-st-and-urxvt-selected-cases-over-control-socket
  :parent runner
  (dolist (variant '((:st t::iofile-print-session) (:urxvt t::pipe-print-session)))
    (destructuring-bind (format class) variant
      (call-with-print-controller
       (lambda (session fake)
         (declare (ignore fake))
         (let ((result (print-selected-result session "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter")))
           (is eq :pass (t::result-outcome result) "~A" format)
           (is equal '(:grid (:row 3 "ABCDEFGHIJ") (:row 4 "ABCD") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))
               (t::result-observed result))
           (let ((print (find-if (lambda (chunk) (eq :screen-print (first (getf chunk :data)))) (t::result-io result))))
             (true print)
             (is equal '(27 94) (coerce (subseq (getf (getf print :data) :bytes) 0 2) 'list))))
         (let ((result (print-selected-result session "dec-vt100/sgr/sgr-attributes-combine#one-sgr")))
           (is eq :unobservable (t::result-conformance-outcome result))
           (is eq :no-attribute-readback (first (t::effective-unobservable-reason result)))))
       :print-format format :session-class class)
      (call-with-print-controller
       (lambda (session fake)
         (setf (fake-print-filter fake)
               (lambda (dump)
                 (let* ((text (map 'string #'code-char dump)) (at (search "ABCDEFGHIJ" text)))
                   (when at (setf (char text (+ at 3)) #\X))
                   (t::utf8-octets text))))
         (let ((result (print-selected-result session "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter")))
           (is eq :fail (t::result-outcome result) "~A" format)
           (is equal '(:grid (:row 3 "ABCXEFGHIJ") (:row 4 "ABCD") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))
               (t::result-observed result))))
       :print-format format :session-class class)
      (let ((*print-controller-capabilities* '()))
        (call-with-print-controller
         (lambda (session fake)
           (declare (ignore fake))
           (let ((result (print-selected-result session "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter")))
             (false (getf (t::session-probe-result session) :print))
             (is eq :unobservable (t::result-conformance-outcome result))
             (is eq :no-screen-readback (first (t::effective-unobservable-reason result)))
             (false (some (lambda (chunk) (eq :screen-print (first (getf chunk :data)))) (t::result-io result)))))
         :print-format format :session-class class)))))
