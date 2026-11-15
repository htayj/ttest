(in-package #:ttest/tests)

(define-test runner)

(defun runner-catalog ()
  (t::load-catalog))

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
      (is equal "assumes s/g/missing, which was not run"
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
        (is eq :pass (t::result-outcome result))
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
           (results (t::run-behaviour session
                                      (runner-resolved (runner-behaviour "s/g/u" :assumes '("s/g/bad"))
                                                       demo plain)
                                      *runner-probe* outcomes nil)))
      (destructuring-bind (demo-result plain-result) results
        (is eq :unobservable (t::result-outcome demo-result))
        (is eq nil (t::result-observed demo-result))
        (is eq nil (t::result-expected demo-result))
        (is string= "assumes s/g/bad, which was not run; the demo ran only to capture the screen"
            (t::result-note demo-result))
        (true (t::assumption-note-p (t::result-note demo-result)))
        (false (t::assumption-note-p "the demo ran only to capture the screen"))
        (is equal '((:kind :png :path "run-x.lisp.evidence/s/g/u--demo.png")) (t::result-evidence demo-result))
        (true (search "picture" (transcript-text demo-result)))
        (is eq :unobservable (t::result-outcome plain-result))
        (is = 0 (length (t::result-transcript plain-result)))
        (is equal '() (t::result-evidence plain-result))))))
