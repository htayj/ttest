(in-package #:ttest/tests)

(define-test "results")

(define-test session-evidence-is-not-a-cold-pair
  :parent "results"
  (let* ((hash (make-string 64 :initial-element #\a))
         (pin (list :id "a/b/c#one" :behaviour "a/b/c" :source-hash hash))
         (rows (loop for id in '("a/b/c#one" "a/b/c#two") collect (list id "a/b/c" hash)))
         (env (list :terminal :xterm :render-profile :m3-static))
         (child (list :aggregate "run" :replay 1 :session-cases rows))
         (instance (list :id "run/1/1" :environment env :e2e child))
         (header (list :schema 3 :mode :session :replays 1 :admitted t :cleanup :verified
                       :pins (list :subject "xterm" :standard "a") :instances (list instance)))
         (results (loop for (id behaviour) in rows
                        collect (t::make-result :test-id id :behaviour-id behaviour :subject "xterm"
                                                :run-id "run" :outcome :pass)))
         (run (t::make-run :id "run" :subject "xterm" :standard-id "a" :environment env
                           :e2e header :results results)))
    (t::validate-session-roster run)
    (is eq (first results) (t::session-pinned-result run pin))
    (false (t::pinned-run-result run pin))
    ;; Historical sessions lack the field. Once supplied, the receipts
    ;; must cover every intermediate keyboard case in roster order.
    (setf (t::result-io (first results))
          '((:direction :control :ms 0 :data (:action (:kind :press :key :f)))))
    (t::validate-session-roster run)
    (let ((instance-with-checks (list* :session-key-checks nil child)))
      (setf (getf instance :e2e) instance-with-checks)
      (fail (t::validate-session-roster run) t::protocol-error)
      (setf (getf instance-with-checks :session-key-checks)
            '((:after "a/b/c#two" :key :a :actual #(97))))
      (fail (t::validate-session-roster run) t::protocol-error)
      (setf (getf instance-with-checks :session-key-checks)
            '((:after "a/b/c#one" :key :a :actual #(97))))
      (t::validate-session-roster run))
    (setf (getf instance :e2e) child (t::result-io (first results)) nil)
    (let ((known (t::make-known :subject "xterm")))
      (false (t::compare-known run known))
      (setf (t::run-results run) (rest results))
      (is equal '(("a/b/c#one" :pass :missing)) (t::compare-known run known))
      (setf (t::run-results run) results))
    (false (t::session-pinned-result run (list* :source-hash (make-string 64 :initial-element #\b) pin)))
    (loop for (field value) in '((:schema 2) (:mode :cold) (:replays 2) (:admitted nil)
                                 (:cleanup :failed) (:paired-run "other") (:replay-instances ("other/2/1")))
          for changed = (copy-tree header)
          do (setf (getf changed field) value (t::run-e2e run) changed)
             (fail (t::validate-session-roster run) t::protocol-error))
    (setf (t::run-e2e run) header)
    (dolist (invalid (list (rest rows) (reverse rows) (list (first rows) (first rows))))
      (setf (getf child :session-cases) invalid)
      (fail (t::validate-session-roster run) t::protocol-error))
    (setf (getf child :session-cases) rows (getf env :render-profile) :m4-glyph)
    (fail (t::validate-session-roster run) t::protocol-error)
    (setf (getf env :render-profile) :m3-static (t::result-leaked (second results)) t)
    (fail (t::validate-session-roster run) t::protocol-error)))

(defun results-scratch-directory ()
  (uiop:ensure-directory-pathname
   (merge-pathnames (format nil "ttest-results-~36R" (random (expt 36 8) (make-random-state t)))
                    (uiop:temporary-directory))))

(defmacro with-results-directory ((directory) &body body)
  `(let ((,directory (results-scratch-directory)))
     (unwind-protect (progn ,@body)
       (uiop:delete-directory-tree ,directory :validate t :if-does-not-exist :ignore))))

(defun results-sample-run ()
  (t::make-run
   :id "2026-11-15T201405Z-7f3a" :subject "tmux-in-xterm" :version "3.8"
   :nixpkgs "d5cc683" :catalog-rev "uncommitted" :backend :tty
   :capture-command "scripts/capture-x11.sh"
   :probe '(:da1 "?1;2;4c" :da2 ">84;0;0c" :xtversion nil :geometry (24 80)
            :geometry-source :18t :da1-pp 1)
   :standard-id "dec-vt102"
   :results (list (t::make-result :test-id "dec-vt100/wrap/decawm-pending-wrap#advance"
                                  :behaviour-id "dec-vt100/wrap/decawm-pending-wrap"
                                  :subject "tmux-in-xterm" :run-id "2026-11-15T201405Z-7f3a"
                                  :outcome :fail :observed '(:cursor 1 81)
                                  :expected '(:cursor 1 80)
                                  :transcript (t::encode-form '(:csi "1;999" #\H))
                                  :ms 11
                                  :evidence '((:kind :png :path "run.lisp.evidence/dec-vt100/wrap/decawm-pending-wrap--advance.png")))
                  (t::make-result :test-id "dec-vt100/reports/da1-vt100-parameters#da1"
                                  :behaviour-id "dec-vt100/reports/da1-vt100-parameters"
                                  :subject "tmux-in-xterm" :run-id "2026-11-15T201405Z-7f3a"
                                  :outcome :fail :observed '(:reply "CSI ?1;2;4c")
                                  :expected '(:reply (:csi :private "?" :params (6) :final #\c))
                                  :transcript (t::empty-octets) :ms 3
                                  :note "a \"quoted\" note")
                  (t::make-result :test-id "ecma-48/cursor/cup#positions"
                                  :behaviour-id "ecma-48/cursor/cup"
                                  :subject "tmux-in-xterm" :run-id "2026-11-15T201405Z-7f3a"
                                  :outcome :error :leaked t :note "reset failed: no CPR"))))

(defun results-file-lines (pathname)
  (with-open-file (stream pathname :external-format :utf-8)
    (loop for line = (read-line stream nil)
          while line
          collect line)))

(define-test run-file-round-trip
  :parent "results"
  (with-results-directory (directory)
    (let* ((run (results-sample-run))
           (pathname (merge-pathnames "nested/run.lisp" directory)))
      (t::write-run run pathname)
      (let ((lines (results-file-lines pathname))
            (copy (t::read-run pathname)))
        (is = 4 (length lines))
        (true (search "(run :id \"2026-11-15T201405Z-7f3a\" :subject :tmux-in-xterm" (first lines)))
        (true (search ":standard :dec-vt102" (first lines)))
        (true (search ":capture-command \"scripts/capture-x11.sh\"" (first lines)))
        (true (search ":transcript #(27 91 49 59 57 57 57 72)" (second lines)))
        (true (search ":evidence ((:kind :png :path \"run.lisp.evidence/dec-vt100/wrap/decawm-pending-wrap--advance.png\"))"
                      (second lines)))
        (false (search ":evidence" (third lines)))
        (is = 4 (length (t::read-data-file pathname)))
        (dolist (accessor (list #'t::run-id #'t::run-subject #'t::run-version #'t::run-nixpkgs
                                #'t::run-catalog-rev #'t::run-backend #'t::run-capture-command
                                #'t::run-probe
                                #'t::run-standard-id))
          (is equal (funcall accessor run) (funcall accessor copy)))
        (is = 3 (length (t::run-results copy)))
        (loop for original in (t::run-results run)
              for read in (t::run-results copy)
              do (dolist (accessor (list #'t::result-test-id #'t::result-behaviour-id
                                         #'t::result-subject #'t::result-run-id
                                         #'t::result-outcome #'t::result-tier
                                         #'t::result-observed #'t::result-expected
                                         #'t::result-ms #'t::result-judge #'t::result-note
                                         #'t::result-leaked #'t::result-evidence))
                   (is equal (funcall accessor original) (funcall accessor read)))
                 (is equalp (t::result-transcript original) (t::result-transcript read))
                 (true (typep (t::result-transcript read) 't::octet-vector)))))))

(define-test run-file-rejects
  :parent "results"
  (with-results-directory (directory)
    (let ((pathname (merge-pathnames "bad.lisp" directory)))
      (flet ((rejected-p (contents)
               (ensure-directories-exist pathname)
               (with-open-file (stream pathname :direction :output :if-exists :supersede)
                 (write-string contents stream))
               (handler-case (progn (t::read-run pathname) nil)
                 (t::data-error () t))))
        (true (rejected-p ""))
        (true (rejected-p "(result :test \"x\" :behaviour \"y\" :outcome :pass)"))
        (true (rejected-p "(run :id \"r\" :subject :s :standard :d :colour :red)"))
        (true (rejected-p "(run :id \"r\" :subject :s :standard :d) (result :test \"x\" :behaviour \"y\" :outcome :great)"))
        (true (rejected-p "(run :id \"r\" :subject :s :standard :d) (result :test \"x\" :behaviour \"y\" :outcome :pass :transcript #(1 300))"))
        (true (rejected-p "(run :id #.(error \"no\") :subject :s :standard :d)"))
        (true (rejected-p "(run :id \"r\" :subject :s :standard :d) (result :test \"x\" :behaviour \"y\" :outcome :pass :evidence ((:kind :unknown :path \"a.gif\")))"))
        (true (rejected-p "(run :id \"r\" :subject :s :standard :d) (result :test \"x\" :behaviour \"y\" :outcome :pass :evidence (:kind :png :path \"a.png\"))"))
        (false (rejected-p "(run :id \"r\" :subject :s :standard :d) (result :test \"x\" :behaviour \"y\" :outcome :pass :evidence ((:kind :svg :path \"a.svg\") (:kind :txt :path \"a.txt\")))"))
        (false (rejected-p "(run :id \"r\" :subject :s :standard :d) (result :test \"x\" :behaviour \"y\" :outcome :pass)")))
      (fail (t::write-run (t::make-run :id "r" :subject "s" :standard-id "d"
                                       :probe (list :da1-control (t::make-control :kind :csi)))
                          pathname)
          't::ttest-error))))

(defun results-known (&rest entries)
  (t::make-known :subject "tmux-in-xterm" :version "3.8"
                 :entries (mapcar (lambda (entry) (apply #'t::make-known-entry entry)) entries)))

(define-test composite-known-uses-only-the-selected-case-sources
  :parent "results"
  (with-results-directory (root)
    (let* ((first (results-sample-run))
           (second (results-sample-run))
           (card (results-sample-run))
           (a (first (t::run-results first)))
           (b (second (t::run-results first)))
           (replacement (first (t::run-results second)))
           (known (results-known '(:test-id "a/g/one#b" :outcome :fail)
                                 '(:test-id "a/g/one#absent" :outcome :unsupported))))
      (setf (t::run-id second) "2026-11-15T201506Z-aaaa"
            (t::run-results first) (list a b)
            (t::run-results second) (list replacement)
            (t::run-results card) (list replacement b)
            (t::result-run-id replacement) (t::run-id second)
            (t::result-outcome replacement) :pass)
      (loop for result in (list a b replacement) for suffix in '("a" "b" "a")
            do (setf (t::result-behaviour-id result) "a/g/one"
                     (t::result-test-id result) (concatenate 'string "a/g/one#" suffix)
                     (t::result-evidence result) nil))
      (let* ((sources (loop for run in (list first second) for name in '("first.lisp" "second.lisp")
                            for path = (merge-pathnames name root)
                            do (t::write-run run path)
                            collect (list :path path :run run)))
             (score (list :sources sources :composite-run card)))
        (is equal '(("a/g/one#absent" :unsupported :missing))
            (getf (t::composite-known-comparison score nil known) :known-mismatches))))))

(define-test run-file-rejects-foreign-results
  :parent "results"
  (with-results-directory (directory)
    (let ((pathname (merge-pathnames "run.lisp" directory)))
      (flet ((write-with (subject run-id)
               (let* ((run (results-sample-run))
                      (result (first (t::run-results run))))
                 (setf (t::result-subject result) subject
                       (t::result-run-id result) run-id)
                 (t::write-run run pathname))))
        (write-with "common-term-engine" "2026-11-15T201405Z-7f3a")
        (true (search "names subject common-term-engine"
                      (handler-case (progn (t::read-run pathname) nil)
                        (t::data-error (condition) (t::ttest-error-message condition)))))
        (write-with "tmux-in-xterm" "2026-11-22T100000Z-eeee")
        (true (search "run 2026-11-22T100000Z-eeee, but the file is run 2026-11-15T201405Z-7f3a"
                      (handler-case (progn (t::read-run pathname) nil)
                        (t::data-error (condition) (t::ttest-error-message condition)))))
        (write-with nil nil)
        (is = 3 (length (t::run-results (t::read-run pathname))))
        (is eq nil (t::result-subject (first (t::run-results (t::read-run pathname)))))))))

(define-test known-file-round-trip
  :parent "results"
  (with-results-directory (directory)
    (let ((known (results-known '(:test-id "a#b" :outcome :fail :since "r1" :note "CPR reports col 81")
                                '(:test-id "c#d" :outcome :unobservable)))
          (pathname (merge-pathnames "known.lisp" directory)))
      (t::write-known known pathname)
      (let ((copy (t::read-known pathname)))
        (is equal "tmux-in-xterm" (t::known-subject copy))
        (is equal "3.8" (t::known-version copy))
        (is equal '(("a#b" :fail "r1" "CPR reports col 81") ("c#d" :unobservable nil nil))
            (mapcar (lambda (entry)
                      (list (t::known-entry-test-id entry) (t::known-entry-outcome entry)
                            (t::known-entry-since entry) (t::known-entry-note entry)))
                    (t::known-entries copy))))
      (with-open-file (stream pathname :direction :output :if-exists :supersede)
        (write-string "(known :subject :x :entries ((\"a#b\" :sad)))" stream))
      (fail (t::read-known pathname) 't::data-error)
      (with-open-file (stream pathname :direction :output :if-exists :supersede)
        (write-string "(known :subject :x) (known :subject :y)" stream))
      (fail (t::read-known pathname) 't::data-error)
      (with-open-file (stream pathname :direction :output :if-exists :supersede)
        (write-string "(known :subject :x :entries ((\"a#b\" :fail :when \"now\")))" stream))
      (fail (t::read-known pathname) 't::data-error))))

(define-test compare-known
  :parent "results"
  (let ((run (results-sample-run)))
    (is equal '(("dec-vt100/wrap/decawm-pending-wrap#advance" :pass :fail)
                ("dec-vt100/reports/da1-vt100-parameters#da1" :pass :fail)
                ("ecma-48/cursor/cup#positions" :pass :error))
        (t::compare-known run (results-known)))
    (is equal '(("not/in/run#x" :fail :missing)
                ("ecma-48/cursor/cup#positions" :pass :error)
                ("dec-vt100/wrap/decawm-pending-wrap#advance" :unobservable :fail))
        (sort (t::compare-known
               run
               (results-known '(:test-id "dec-vt100/wrap/decawm-pending-wrap#advance"
                                :outcome :unobservable)
                              '(:test-id "dec-vt100/reports/da1-vt100-parameters#da1"
                                :outcome :fail)
                              '(:test-id "not/in/run#x" :outcome :fail)))
              #'string> :key #'first))
    (is eq nil (t::compare-known run (t::known-from-run run)))
    (fail (t::compare-known run (t::make-known :subject "xterm-102")) 't::ttest-error)))

(define-test known-from-run
  :parent "results"
  (let* ((run (results-sample-run))
         (previous (results-known '(:test-id "dec-vt100/wrap/decawm-pending-wrap#advance"
                                    :outcome :fail :since "older-run" :note "CPR reports col 81")
                                  '(:test-id "dec-vt100/reports/da1-vt100-parameters#da1"
                                    :outcome :unsupported :since "older-run" :note "stale")))
         (fresh (t::known-from-run run))
         (carried (t::known-from-run run previous)))
    (is equal "tmux-in-xterm" (t::known-subject fresh))
    (is equal "3.8" (t::known-version fresh))
    (is equal '("2026-11-15T201405Z-7f3a" "2026-11-15T201405Z-7f3a" "2026-11-15T201405Z-7f3a")
        (mapcar #'t::known-entry-since (t::known-entries fresh)))
    (is equal "observed (:cursor 1 81), expected (:cursor 1 80)"
        (t::known-entry-note (first (t::known-entries fresh))))
    (is equal '("older-run" "2026-11-15T201405Z-7f3a" "2026-11-15T201405Z-7f3a")
        (mapcar #'t::known-entry-since (t::known-entries carried)))
    (is equal '("CPR reports col 81" "a \"quoted\" note" "reset failed: no CPR")
        (mapcar #'t::known-entry-note (t::known-entries carried)))))

(define-test environment-facts
  :parent "results"
  (let ((id (t::make-run-id)))
    (is = 23 (length id))
    (false (find #\: id))
    (is char= #\T (char id 10)))
  (let ((revision (t::locked-nixpkgs-revision (t::system-root))))
    (is = 40 (length revision))
    (true (every (lambda (character) (digit-char-p character 16)) revision)))
  (is eq nil (t::locked-nixpkgs-revision nil))
  (let ((saved (uiop:getenv "TTEST_CATALOG_REV")))
    (unwind-protect
         (progn
           (sb-posix:unsetenv "TTEST_CATALOG_REV")
           (with-results-directory (directory)
             (ensure-directories-exist directory)
             (is equal "uncommitted" (t::catalog-revision directory)))
           (is equal "uncommitted" (t::catalog-revision nil))
           (sb-posix:setenv "TTEST_CATALOG_REV" "0123abc" 1)
           (is equal "0123abc" (t::catalog-revision nil))
           (sb-posix:setenv "TTEST_CATALOG_REV" "" 1)
           (is equal "uncommitted" (t::catalog-revision nil)))
      (if saved
          (sb-posix:setenv "TTEST_CATALOG_REV" saved 1)
          (sb-posix:unsetenv "TTEST_CATALOG_REV")))))

(defmacro with-run-environment ((variable value) &body body)
  (let ((name (gensym "VARIABLE")) (saved (gensym "SAVED")) (new (gensym "VALUE")))
    `(let* ((,name ,variable) (,saved (uiop:getenv ,name)) (,new ,value))
       (unwind-protect
            (progn
              (if ,new (sb-posix:setenv ,name ,new 1) (sb-posix:unsetenv ,name))
              ,@body)
         (if ,saved (sb-posix:setenv ,name ,saved 1) (sb-posix:unsetenv ,name))))))

(define-test default-run-destination
  :parent "results"
  (with-results-directory (root)
    (let ((state (namestring (merge-pathnames "state/" root)))
          (scratch (namestring (merge-pathnames "scratch/" root)))
          (results (merge-pathnames "results/" root))
          (link (merge-pathnames "alias" root)))
      (flet ((destination () (t::default-run-pathname root "xterm-102" "r1")))
        (let ((*error-output* (make-string-output-stream)))
          (with-run-environment ("XDG_STATE_HOME" state)
            (with-run-environment ("TTEST_RUN_DIR" scratch)
              (let ((path (destination)))
                (is equal (merge-pathnames "scratch/xterm-102/r1.lisp" root) path)
                (is string= (format nil "ttest run: ~A (outside results/); use --out to choose another location.~%" path)
                    (get-output-stream-string *error-output*))))
            (with-run-environment ("TTEST_RUN_DIR" "")
              (is equal (merge-pathnames "state/ttest/runs/xterm-102/r1.lisp" root) (destination))))
          (with-run-environment ("TTEST_RUN_DIR" nil)
            (with-run-environment ("XDG_STATE_HOME" nil)
              (is equal (merge-pathnames ".local/state/ttest/runs/xterm-102/r1.lisp" (user-homedir-pathname))
                  (destination))))
          (false (probe-file scratch))
          (with-run-environment ("TTEST_RUN_DIR" (namestring (merge-pathnames "nested/" results)))
            (fail (destination) t::ttest-error))
          (ensure-directories-exist results)
          (sb-posix:symlink (uiop:native-namestring results) (uiop:native-namestring link))
          (unwind-protect
               (with-run-environment ("TTEST_RUN_DIR" (namestring link))
                 (fail (destination) t::ttest-error))
            (delete-file link)))))))

(defun animation-sample-analysis (&optional (status :change-seen))
  (list :frames 41 :interval-ms 100 :duration-ms 4000 :period-ms 2000
        :region '(20 30 80 16) :distinct-frames (if (eq status :change-seen) 2 1)
        :changed-pixels (if (eq status :change-seen) 100 0) :status status))

(define-test animation-evidence-validation
  :parent "results"
  (let ((item (list :kind :gif :path "blink.gif" :poster "blink-poster.png"
                    :animation (animation-sample-analysis))))
    (true (t::evidence-item-p item))
    (true (t::verified-animation-p item))
    (is equal '("blink.gif" "blink-poster.png") (t::evidence-paths item))
    (true (t::evidence-item-p (read-from-string (write-to-string item))))
    (false (t::evidence-item-p (append item '(:path "duplicate.gif"))))
    (false (t::evidence-item-p (append item '(:unknown 1))))
    (setf (getf item :animation) (animation-sample-analysis :no-change))
    (true (t::evidence-item-p item))
    (false (t::verified-animation-p item))
    (true (search "No change seen during 4.0 seconds" (t::animation-caption item)))
    (setf (getf (getf item :animation) :changed-pixels) 1)
    (false (t::evidence-item-p item)))
  (true (t::evidence-item-p '(:kind :gif :path "legacy.gif")))
  (false (t::verified-animation-p '(:kind :gif :path "unverified.gif")))
  (true (t::evidence-item-p '(:kind :png :path "old.png"))))

(define-test e2e-two-axis-outcomes
  :parent "results"
  (dolist (outcome (cons nil (cons :not-applicable t::*outcome-severity*)))
    (dolist (visual '(nil :visual-match :visual-mismatch :visual-unconfirmed))
      (let* ((observations (and visual (list (list :snapshot "demo" :outcome visual :tier 4))))
             (result (t::project-result
                      (t::make-result :test-id "s/g/b#case" :behaviour-id "s/g/b"
                                      :conformance (and outcome (list :outcome outcome :tier 1))
                                      :visual observations))))
        (is eq outcome (t::result-conformance-outcome result))
        (is eq (or outcome visual :unobservable) (t::result-outcome result))
        (is = (if outcome 1 4) (t::result-tier result))
        (is eq outcome (t::combined-conformance-outcome (list result)))
        (is eq visual (t::combined-visual-outcome observations))
        (is eq (if (member outcome '(nil :not-applicable)) :pass outcome)
            (t::combined-conformance-outcome
             (list result (t::make-result :outcome :pass))))
        (when (and outcome (not (member outcome '(:pass :not-applicable))))
          (is eq outcome (t::combined-conformance-outcome
                          (list result (t::make-result :outcome :pass)))))
        (with-results-directory (directory)
          (let ((path (merge-pathnames "axes.lisp" directory))
                (run (t::make-run :id "r" :subject "s" :standard-id "s"
                                  :environment nil
                                  :e2e '(:schema 1 :instance "i") :results (list result))))
            (t::write-run run path)
            (t::e2e-write-completion path "r" (list (t::result-test-id result)) '("axes.lisp"))
            (let ((copy (t::read-run path)))
              (is equal (t::run-environment run) (t::run-environment copy))
              (is equal (t::result-conformance result)
                  (t::result-conformance (first (t::run-results copy)))))
            (when (null outcome)
              (false (t::known-entries (t::known-from-run run)))
              (false (t::compare-known run (t::make-known :subject "s"))))))))))

(define-test two-axis-rejects-disagreement
  :parent "results"
  (with-results-directory (directory)
    (let* ((run (t::make-run :id "r" :subject "s" :standard-id "s"
                             :results (list (t::make-result :outcome :fail
                                                           :conformance '(:outcome :pass :tier 1)))))
           (path (merge-pathnames "run.lisp" directory)))
      (fail (t::write-run run path) 't::data-error)
      (false (probe-file path)))))

(define-test atomic-run-preserves-old-generation
  :parent "results"
  (with-results-directory (directory)
    (let ((path (merge-pathnames "run.lisp" directory)) (run (results-sample-run)))
      (t::write-run run path)
      (let ((before (uiop:read-file-string path)))
        (setf (t::run-probe run) (list :invalid (t::make-control)))
        (fail (t::write-run run path) 't::ttest-error)
        (is equal before (uiop:read-file-string path))
        (is = 1 (length (uiop:directory-files directory)))))))

(define-test atomic-e2e-refuses-overwrite
  :parent "results"
  (with-results-directory (directory)
    (let ((path (merge-pathnames "run.lisp" directory)) (run (results-sample-run)))
      (setf (t::run-e2e run) '(:schema 1))
      (t::write-run run path)
      (let ((before (uiop:read-file-string path)))
        (fail (t::write-run run path) 'error)
        (is equal before (uiop:read-file-string path))
        (is = 1 (length (uiop:directory-files directory)))))))

(define-test atomic-e2e-scorecard-refuses-overwrite
  :parent "results"
  (with-results-directory (directory)
    (let ((path (merge-pathnames "run.card.txt" directory)))
      (t::write-new-text-file path "complete failing run")
      (fail (t::write-new-text-file path "replacement") error)
      (is equal "complete failing run" (uiop:read-file-string path))
      (is = 1 (length (uiop:directory-files directory))))))

(define-test repeat-needs-primary-generation
  :parent "results"
  (with-results-directory (directory)
    (let* ((primary (merge-pathnames "generation.lisp" directory))
           (repeat (merge-pathnames "generation.lisp.repeat.lisp" directory))
           (run (t::make-run :id "repeat" :subject "s" :standard-id "s"
                            :e2e '(:schema 1 :paired-run "primary")
                            :results (list (t::make-result :test-id "s/g/b#one" :behaviour-id "s/g/b"
                                                         :subject "s" :run-id "repeat" :outcome :fail)))))
      (t::write-run run repeat)
      (t:e2e-write-completion repeat "repeat" '("s/g/b#one") '("generation.lisp.repeat.lisp"))
      (fail (t::read-run repeat) t::protocol-error)
      (setf (t::run-id run) "primary" (t::run-e2e run) '(:schema 1))
      (t::write-run run primary)
      (fail (t::read-run repeat) t::protocol-error)
      (t:e2e-write-completion primary "primary" '("s/g/b#one")
                              '("generation.lisp" "generation.lisp.repeat.lisp"
                                "generation.lisp.repeat.lisp.complete.lisp"))
      (is equal "repeat" (t::run-id (t::read-run repeat)))
      (delete-file (t::e2e-completion-path primary))
      (t:e2e-write-completion primary "other" '("s/g/b#one")
                              '("generation.lisp" "generation.lisp.repeat.lisp"))
      (fail (t::read-run repeat) t::protocol-error))))

(defun read-run-failure (path)
  (handler-case (progn (t::read-run path) nil)
    (error (condition) (list (type-of condition) (princ-to-string condition)))))

(defun rewrite-same-size (path)
  (let ((bytes (t::read-octets path)))
    (let ((index (position-if (lambda (byte) (or (<= 65 byte 90) (<= 97 byte 122))) bytes :from-end t)))
      (setf (aref bytes index) (logxor 32 (aref bytes index))))
    (with-open-file (stream path :direction :output :if-exists :overwrite :element-type '(unsigned-byte 8))
      (write-sequence bytes stream))))

(define-test read-memo-relative-run-paths
  :parent "results"
  (with-results-directory (directory)
    (let ((left (merge-pathnames "left/" directory)) (right (merge-pathnames "right/" directory))
          (path #p"ttest.asd") (run (results-sample-run)))
      (ensure-directories-exist left)
      (ensure-directories-exist right)
      (t::write-run run (merge-pathnames path left))
      (setf (t::run-id run) "right" (t::run-results run) nil
            (t::run-probe run) (list :packet (make-array 32 :initial-element 42)))
      (t::write-run run (merge-pathnames path right))
      (sleep 2.2)
      (t::with-read-memo
        (let ((*default-pathname-defaults* left)) (t::read-run path))
        (let* ((*default-pathname-defaults* right) (first (t::read-run path))
               (packet (getf (t::run-probe first) :packet)))
          (is equal "right" (t::run-id first))
          (true (typep packet 'simple-vector))
          (setf (aref packet 0) 0)
          (is = 42 (aref (getf (t::run-probe (t::read-run path)) :packet) 0))
          (setf (t::run-id run) "RIGHT")
          (t::write-run run (merge-pathnames path right))
          (is equal "RIGHT" (t::run-id (t::read-run path))))))))

(define-test completion-uses-the-whole-relative-path
  :parent "results"
  (with-results-directory (directory)
    (let* ((run (merge-pathnames "run.lisp" directory))
           (manifest (t::e2e-completion-path run))
           (first (merge-pathnames "one/frame.txt" directory))
           (second (merge-pathnames "two/frame.txt" directory))
           (name (namestring (merge-pathnames "one" directory)))
           (moved (namestring (merge-pathnames "old" directory))))
      (t::write-text-file run "record")
      (t::write-text-file (ensure-directories-exist first) "frame one")
      (t::write-text-file (ensure-directories-exist second) "frame two")
      (let* ((data (t:e2e-write-completion run "run" '("test") '("run.lisp" "one/frame.txt" "two/frame.txt")))
             (files (getf data :files)))
        (is equal '("run.lisp" "one/frame.txt" "two/frame.txt")
            (mapcar (lambda (entry) (getf entry :path)) files))
        (t::with-read-memo
          (is equal data (t:e2e-read-completion run))
          ;; A directory symlink to the very same file is still invalid.
          (sb-posix:rename name moved)
          (sb-posix:symlink moved name)
          (unwind-protect (fail (t:e2e-read-completion run) t::protocol-error)
            (sb-posix:unlink name)
            (sb-posix:rename moved name))
          (is equal data (t:e2e-read-completion run)))
        (dolist (bad (list (rest files) (append files (list (copy-tree (second files))))))
          (let ((changed (copy-list data)))
            (setf (getf changed :files) bad)
            (t::write-data-forms (list (cons 't::e2e-complete changed)) manifest)
            (fail (t:e2e-read-completion run) t::protocol-error)))))))

(define-test read-memo-shares-only-stable-hard-link-digests
  :parent "results"
  (with-results-directory (directory)
    (let ((first (merge-pathnames "original.txt" directory))
          (second (merge-pathnames "linked.txt" directory))
          (other (merge-pathnames "separate.txt" directory)))
      (t::write-text-file first "first capture")
      (sb-posix:link (namestring first) (namestring second))
      (t::write-text-file other "other capture")
      (sleep 2.2)
      (t::with-read-memo
        (let ((hashes (t::read-memo-hashes t::*read-memo*))
              (digest (t::media-sha256 first)))
          (multiple-value-bind (copy identity settled) (t::memo-file-sha256 second)
            (true settled)
            (is equal digest copy)
            (is equal (t::memo-file-identity second) identity)
            (multiple-value-bind (file stat name) (t::e2e-owned-file-under (truename directory) "linked.txt")
              (is equal (truename second) file)
              (is equal identity (t::memo-identity-from-stat name stat))))
          (is equal digest (getf (t::e2e-completion-record directory "linked.txt") :sha256))
          (is = 1 (hash-table-count hashes))
          ;; A symlink to the same file still fails before a digest lookup.
          (sb-posix:symlink (namestring first) (namestring (merge-pathnames "alias.txt" directory)))
          (fail (t::e2e-completion-record directory "alias.txt") t::protocol-error)
          (false (equal digest (t::media-sha256 other)))
          (is = 2 (hash-table-count hashes))
          ;; A same-size edit through either name invalidates both.
          (rewrite-same-size second)
          (false (equal digest (t::media-sha256 first)))
          (is equal (t::raw-file-sha256 first) (getf (t::e2e-completion-record directory "linked.txt") :sha256))
          (is equal (t::raw-file-sha256 first) (t::media-sha256 second))
          ;; Replacing the link with a file of the same size breaks sharing.
          (delete-file second)
          (t::write-text-file second "final capture")
          (is equal (t::raw-file-sha256 second) (t::media-sha256 second))
          (false (equal (t::media-sha256 second) (t::media-sha256 first))))))))

(define-test read-memo-rechecks-sealed-files
  :parent "results"
  (with-results-directory (directory)
    (let* ((path (merge-pathnames "run.lisp" directory))
           (evidence (merge-pathnames "capture.txt" directory))
           (run (t::make-run :id "memo" :subject "s" :standard-id "s" :e2e '(:schema 1)
                             :results (list (t::make-result :test-id "s/g/b#one" :behaviour-id "s/g/b"
                                                          :subject "s" :run-id "memo" :outcome :fail
                                                          :evidence '((:kind :txt :path "capture.txt")))))))
      (t::write-text-file evidence "first capture")
      (t::write-run run path)
      (t:e2e-write-completion path "memo" '("s/g/b#one") '("run.lisp" "capture.txt"))
      (sleep 2.2)
      (t::with-read-memo
        (let ((t::*retain-run-snapshots* nil))
          (is equal "memo" (t::run-id (t::read-run path)))
          (is = 0 (hash-table-count (t::read-memo-runs t::*read-memo*)))
          (is = 2 (hash-table-count (t::read-memo-hashes t::*read-memo*)))
          (is = 1 (hash-table-count (t::read-memo-forms t::*read-memo*))))
        (let ((cached (t::read-run path)))
          (let ((digest (t::media-sha256 evidence)))
            (is equal digest (t::e2e-sha256-file evidence))
            (setf (char digest 0) #\x)
            (is equal (t::raw-file-sha256 evidence) (t::media-sha256 evidence)))
          (is = 2 (hash-table-count (t::read-memo-hashes t::*read-memo*)))
          (is = 1 (hash-table-count (t::read-memo-forms t::*read-memo*)))
          (is = 1 (hash-table-count (t::read-memo-runs t::*read-memo*)))
          (setf (char (getf (t:e2e-read-completion path) :run) 0) #\X
                (char (t::run-id cached) 0) #\X
                (char (getf (first (t::result-evidence (first (t::run-results cached)))) :path) 0) #\X
                (t::result-outcome (first (t::run-results cached))) :pass (t::run-results cached) nil))
        (is eq :fail (t::result-outcome (first (t::run-results (t::read-run path)))))
        (dolist (file (list evidence path (t::e2e-completion-path path)))
          (rewrite-same-size file)
          (let ((memoised (read-run-failure path)))
            (true memoised)
            (is equal memoised (let ((t::*retain-run-snapshots* nil)) (read-run-failure path)))
            (is equal (let ((t::*read-memo* nil)) (read-run-failure path)) memoised))
          (rewrite-same-size file)
          (is equal "memo" (t::run-id (t::read-run path))))
        (rewrite-same-size evidence)
        (is equal '(t::protocol-error "Completion file missing or hash/size changed") (read-run-failure path))))))

(defun ratchet-fixture ()
  (let* ((catalog (catalog-of (standard-form :a) '(subject :id :s :declared-claims (:a))
                              (behaviour-form "a/g/root")
                              (behaviour-form "a/g/child" :assumes '("a/g/root"))
                              (behaviour-form "a/g/leaf" :assumes '("a/g/child"))))
         (cases (t::e2e-resolve-cases catalog "a" :subject (t::find-subject catalog "s") :include-draft t))
         (run (t::make-run :id "r" :subject "s" :standard-id "a"
                           :e2e (list :schema 2 :pins '(:subject "s" :standard "a" :include-draft t)
                                      :instances (loop for case in cases collect
                                                   (list :case (getf case :id) :e2e (list :aggregate "r" :replay 1
                                                                                           :source-hash (getf case :source-hash)))))
                           :results (loop for case in cases for dep = (first (getf case :assumes)) collect
                                      (t::make-result :test-id (getf case :id) :behaviour-id (getf case :behaviour)
                                                      :subject "s" :run-id "r" :outcome (if dep :unobservable :fail)
                                                      :observed (unless dep '(:cursor 2 2))
                                                      :note (when dep (t::assumption-note (subseq dep 0 (position #\# dep))
                                                                                         (if (equal dep "a/g/root#one") :fail :unobservable))))))))
    (values run catalog (t::make-known :subject "s" :entries (list (t::make-known-entry :test-id "a/g/root#one" :outcome :fail))))))

(define-test proven-ratchet-block
  :parent "results"
  (multiple-value-bind (run catalog known) (ratchet-fixture)
    (setf (t::run-results run) (reverse (t::run-results run)))
    (multiple-value-bind (mismatches blocked) (t::compare-known run known catalog)
      (false mismatches)
      (is equal '(("a/g/leaf#one" "a/g/child#one") ("a/g/child#one" "a/g/root#one")) blocked))
    (let ((score (t::score-with-known run catalog known)))
      (is = 0 (t::ratchet-exit-code score))
      (is = 0 (count :pass (t::run-results run) :key #'t::result-conformance-outcome))
      (true (search "prerequisite-blocked: 2" (t::scorecard-text score)))
      (true (search "| `a/g/child#one` | `a/g/root#one` |" (t::scorecard-markdown score)))
      (let* ((unreviewed (t::make-known :subject "s"))
             (pair (append score (list :repeat-comparison (t::known-comparison run catalog unreviewed)))))
        (is = 1 (t::ratchet-exit-code pair))
        (true (search "cold repeat known-gap ratchet: 3 mismatches" (t::scorecard-text pair)))))
    (push (t::make-known-entry :test-id "a/g/child#one" :outcome :unobservable) (t::known-entries known))
    (true (member '("a/g/child#one" :unobservable :prerequisite-blocked) (t::compare-known run known catalog) :test #'equal))
    (is equal '("a/g/root#one") (mapcar #'t::known-entry-test-id (t::known-entries (t::known-from-run run known))))))

(define-test unproven-ratchet-block
  :parent "results"
  (dolist (fault '(:executed :observation :transcript :io :elapsed :pin :wrong-edge :other-replay :empty-root :elapsed-only-root :cleanup-only-root :lost-conformance :extra-sibling :unknown-root :passing-root :missing))
    (multiple-value-bind (run catalog known) (ratchet-fixture)
      (let ((root (runner-result run "a/g/root#one")) (child (runner-result run "a/g/child#one")))
        (ecase fault
          (:executed (setf (t::result-outcome child) :fail (t::result-observed child) '(:cursor 1 2)))
          (:observation (setf (t::result-observed child) '(:reply #(27 91 65))))
          (:transcript (setf (t::result-transcript child) #(27)))
          (:io (setf (t::result-io child) '((:bytes #(27)))))
          (:elapsed (setf (t::result-ms child) 1))
          ((:pin :other-replay)
           (let* ((instance (first (getf (t::run-e2e run) :instances))) (shard (getf instance :e2e)))
             (if (eq fault :pin) (setf (getf shard :source-hash) "other") (setf (getf shard :replay) 2))))
          (:wrong-edge (setf (t::result-note child) (t::assumption-note "a/g/leaf" :fail)))
          (:empty-root (setf (t::result-observed root) nil))
          (:elapsed-only-root (setf (t::result-observed root) nil (t::result-ms root) 1))
          (:cleanup-only-root (setf (t::result-observed root) nil (t::result-transcript root) #(27 99)
                                    (t::result-io root) '((:direction :tx :octets #(27 99) :cleanup t))))
          (:lost-conformance (setf (t::result-outcome root) :unobservable (t::result-conformance root) nil))
          (:extra-sibling
           (let ((extra (t::copy-result root)))
             (setf (t::result-test-id extra) "a/g/root#old-case")
             (push extra (t::run-results run))))
          (:unknown-root (setf (t::known-entries known) nil))
          ((:passing-root :missing)
           (setf (t::result-outcome root) :pass (t::known-entries known) nil)
           (when (eq fault :missing) (setf (t::run-results run) (remove child (t::run-results run))))))
        (multiple-value-bind (mismatches blocked) (t::compare-known run known catalog)
          (false blocked "no exemption for ~A" fault)
          (is equal (case fault (:executed :fail) (:missing :missing) (t :unobservable))
              (third (assoc "a/g/child#one" mismatches :test #'equal)))
          (when (eq fault :lost-conformance)
            (true (member '("a/g/root#one" :fail :no-conformance) mismatches :test #'equal)))
          (when (eq fault :unknown-root)
            (true (member '("a/g/root#one" :pass :fail) mismatches :test #'equal)))
          (is = 1 (t::ratchet-exit-code (t::score-with-known run catalog known))))))))

(define-test replacement-needs-case-execution
  :parent "results"
  (with-results-directory (root)
    (let* ((id "a/g/example") (file (merge-pathnames "behaviours.lisp" root))
           (digest (make-string 64 :initial-element #\a))
           (catalog (catalog-of (standard-form :a) (behaviour-form id) '(subject :id :s)))
           (t::*reference-scope-reader* (t::make-scope-reader catalog root (constantly digest)))
           (old '(:subject "s" :run "old" :superseded-by "new"))
           (new '(:subject "s" :run "new" :outcome :unobservable :tier 1))
           (r (t::make-result :behaviour-id id :test-id "a/g/example#demo" :outcome :unobservable))
           (run (t::make-run :subject "s" :standard-id "a" :results (list r)
                             :declaration-scopes (t::declaration-scopes catalog (t::find-subject catalog "s") "a")
                             :e2e `(:pins (:include-draft nil :catalog (("behaviours.lisp" ,digest)))))))
      (dolist (name '("old" "new"))
        (with-open-file (s (ensure-directories-exist (merge-pathnames (format nil "results/s/~A.lisp" name) root))
                           :direction :output) (prin1 name s)))
      (flet ((problem () (t::reference-replacement-problem root file id old (list old new)
                                                          (constantly run) (constantly digest))))
        (setf (t::result-note r) (t::assumption-note "a/g/prerequisite" :fail))
        (true (search "lacks case execution evidence for a/g/example#demo" (problem)))
        (setf (t::result-note r) nil (t::result-ms r) 1)
        (true (search "lacks case execution evidence" (problem)))
        (setf (t::result-io r) '((:direction :tx :octets #(27 99) :cleanup t)))
        (true (search "lacks case execution evidence" (problem)))
        (setf (t::result-io r) '((:direction :tx :octets #(27 99) :cleanup nil)))
        (false (problem))
        (setf new (list* :historical-only "No possible successor on this profile." new))
        (true (search "historical-only and cannot supersede" (problem)))))))

(defun scope-fixture (root override binding)
  (flet ((put (name &rest forms)
           (let ((path (merge-pathnames name root)))
             (with-open-file (s (ensure-directories-exist path) :direction :output :if-exists :supersede)
               (dolist (form forms) (write-line form s))))))
    (put "standards/index.lisp" "(standard :id :base :parameters ((:version :type :version)))"
         "(standard :id :middle :includes ((:base)))" "(standard :id :leaf :includes ((:middle)))")
    (put "standards/sources.lisp")
    (put "standards/base/behaviours/cases.lisp" "(behaviour :id base/g/key :origin :base :status :draft)"
         "(behaviour :id base/g/control :origin :base :status :draft)")
    (let ((name "standards/middle/overrides.lisp"))
      (cond (override (put name (format nil "(override :in :middle :of base/g/key :description ~S)" override)))
            ((probe-file (merge-pathnames name root)) (delete-file (merge-pathnames name root)))))
    (put "subjects/s.lisp" (format nil "(subject :id :s :declared-claims (:leaf :base)~@[ :config (:claim-bindings ((:leaf :version ~S)))~])" binding))
    (put "subjects/control.lisp" "(subject :id :control :declared-claims (:leaf :base))")))

(defun record-scope-fixture (root catalog subject standard scopes)
  (let* ((id (format nil "~A-~A" standard (if scopes "new" "legacy")))
         (output (merge-pathnames (format nil "results/~A/~A.lisp" subject id) root))
         (files (append (t::sorted-files root "standards/**/*.lisp") (t::sorted-files root "subjects/*.lisp")))
         (pins (loop for path in files for sha = (t::e2e-sha256-file path)
                     for copy = (merge-pathnames (format nil "standards/reference-scope/~A.source" sha) root)
                     unless (probe-file copy) do (uiop:copy-file path (ensure-directories-exist copy))
                     collect (list (enough-namestring path root) sha))))
    (t::write-run
     (t::make-run :id id :subject subject :standard-id standard :catalog-rev "uncommitted"
                  :declaration-scopes (and scopes (t::declaration-scopes catalog (t::find-subject catalog subject) standard))
                  :e2e (list :pins (list :subject subject :standard standard :catalog pins))
                  :results (loop for bid in '("base/g/key" "base/g/control")
                                 collect (t::make-result :test-id (concatenate 'string bid "#one")
                                                         :behaviour-id bid :outcome :pass :tier 1)))
     output)
    (t::e2e-write-completion output id '("base/g/key#one" "base/g/control#one") (list (file-namestring output)))
    (list :subject subject :run id)))

(define-test effective-reference-mutations
  :parent "results"
  (dolist (kind '(:override :binding))
    (dolist (change '((nil "1") ("1" nil) ("1" "2")))
      (with-results-directory (root)
        (flet ((install (value)
                 (scope-fixture root (and (eq kind :override) value) (and (eq kind :binding) value))))
          (install (first change))
          (let* ((before (t::load-catalog root))
                 (queries (loop for scopes in '(nil t) append
                                (loop for (subject standard) in '(("s" "leaf") ("s" "base") ("control" "leaf"))
                                      collect (list subject standard (record-scope-fixture root before subject standard scopes))))))
            (install (second change))
            (let ((after (t::load-catalog root)))
              (t::call-with-reference-readers root
                (lambda (read-file hash-file)
                  (loop for (subject standard entry) in queries do
                    (dolist (bid '("base/g/key" "base/g/control"))
                      (let ((reason (t::stale-reason root (gethash bid (t::catalog-locations after)) bid entry read-file hash-file)))
                        (if (and (equal standard "leaf")
                                 (if (eq kind :override) (equal bid "base/g/key") (equal subject "s")))
                            (true (and reason (search (if (eq kind :override) "override" "binding") reason))
                                  "~S ~S ~A ~A: ~A" kind change entry bid reason)
                            (false reason "~S ~S ~A ~A" kind change entry bid))))))
                after))))))))

(define-test unknown-effective-declaration
  :parent "results"
  (with-results-directory (root)
    (scope-fixture root "historical" nil)
    (let* ((before (t::load-catalog root)) (id "base/g/key")
           (entry (record-scope-fixture root before "s" "leaf" nil))
           (old-file (merge-pathnames "standards/middle/overrides.lisp" root))
           (archive (merge-pathnames (format nil "standards/reference-scope/~A.source" (t::e2e-sha256-file old-file)) root)))
      (scope-fixture root nil nil)
      (with-open-file (out archive :direction :output :if-exists :supersede) (write-line "" out))
      (let ((after (t::load-catalog root)))
        (t::call-with-reference-readers root
          (lambda (read-file hash-file)
            (true (search "no verifiable effective declaration"
                          (t::stale-reason root (gethash id (t::catalog-locations after)) id entry read-file hash-file))))
          after)))))

(defun rescope-fixture (root entry id function)
  (let* ((subject (getf entry :subject))
         (run (t::read-run (merge-pathnames (format nil "results/~A/~A.lisp" subject (getf entry :run)) root)))
         (output (merge-pathnames (format nil "results/~A/~A.lisp" subject id) root)))
    (setf (t::run-id run) id)
    (dolist (result (t::run-results run))
      (when (t::result-run-id result) (setf (t::result-run-id result) id)))
    (funcall function run)
    (t::write-run run output)
    (t::e2e-write-completion output id (mapcar #'t::result-test-id (t::run-results run)) (list (file-namestring output)))
    (list :subject subject :run id)))

(define-test unprovable-or-unselected-effective-declaration
  :parent "results"
  (with-results-directory (root)
    (scope-fixture root "1" nil)
    (let* ((before (t::load-catalog root))
           (new (record-scope-fixture root before "s" "leaf" t))
           (legacy (record-scope-fixture root before "s" "leaf" nil))
           (dropped (rescope-fixture root new "dropped-row"
                                     (lambda (run)
                                       (setf (t::run-declaration-scopes run)
                                             (remove "base/g/key" (t::run-declaration-scopes run) :key #'first :test #'equal)))))
           (foreign (rescope-fixture root legacy "foreign-subject"
                                     (lambda (run) (setf (getf (getf (t::run-e2e run) :pins) :subject) "control"))))
           (indexless (rescope-fixture root legacy "no-index"
                                       (lambda (run)
                                         (setf (getf (getf (t::run-e2e run) :pins) :catalog)
                                               (remove "standards/index.lisp" (getf (getf (t::run-e2e run) :pins) :catalog)
                                                       :key #'first :test #'equal))))))
      (flet ((reasons (catalog)
               (t::call-with-reference-readers root
                 (lambda (read-file hash-file)
                   (loop for entry in (list new legacy dropped foreign indexless)
                         collect (loop for bid in '("base/g/key" "base/g/control")
                                       collect (t::stale-reason root (gethash bid (t::catalog-locations catalog)) bid
                                                                entry read-file hash-file))))
                 catalog)))
        (destructuring-bind (fresh-new fresh-legacy row foreign-pins index-pins) (reasons before)
          (false (or (first fresh-new) (second fresh-new) (first fresh-legacy) (second fresh-legacy)))
          (true (search "no verifiable effective declaration" (first row)))
          (false (second row))
          (dolist (reason (append foreign-pins index-pins))
            (true (search "no verifiable effective declaration" reason))))
        (with-open-file (s (merge-pathnames "standards/index.lisp" root) :direction :output :if-exists :supersede)
          (dolist (form '("(standard :id :base :parameters ((:version :type :version)))"
                          "(standard :id :middle :includes ((:base)))" "(standard :id :leaf)"))
            (write-line form s)))
        (destructuring-bind (unselected-new unselected-legacy &rest ignore) (reasons (t::load-catalog root))
          (declare (ignore ignore))
          (dolist (reason (append unselected-new unselected-legacy))
            (true (search "behaviour no longer selected" reason))))))))

(define-test "unobservable result reason schema" :parent "results"
  (let* ((reason '(:blocked-by-prerequisite ("ecma-48/edit/ich" . :fail)))
         (form `(t::result :test "test" :behaviour "behaviour" :outcome :unobservable
                           :unobservable-reason ,reason))
         (result (t::parse-result form nil)))
    (is equal reason (t::result-unobservable-reason result))
    (is equal reason (getf (rest (t::result-form result)) :unobservable-reason))
    (fail (t::parse-result '(t::result :test "test" :behaviour "behaviour" :outcome :unobservable
                                      :unobservable-reason (:unlisted "Some reason.")) nil)
          't::data-error)
    (fail (t::parse-result '(t::result :test "test" :behaviour "behaviour" :outcome :unobservable
                                      :unobservable-reason (:blocked-by-prerequisite "No upstream.")) nil)
          't::data-error)
    (fail (t::parse-result '(t::result :test "test" :behaviour "behaviour" :outcome :pass
                                      :unobservable-reason (:by-design "No renderer.")) nil)
          't::data-error)))

(define-test "only a blocking outcome can explain a skipped check" :parent "results"
  (dolist (reason '(nil (:blocked-by-prerequisite ("upstream" . :pass))))
    (fail (t::parse-result `(t::result :test "case" :behaviour "behaviour" :outcome :unobservable
                                      :unobservable-reason ,reason) nil) 't::data-error))
  (false (t::legacy-blocked-reason "assumes upstream, which came out pass")))

(define-test "a capped checksum report is not an unreadable attribute" :parent "results"
  (multiple-value-bind (outcome observed expected note)
      (t::expect-checksum nil '((3 1 3 12) :reply-shape t) (t::make-step-env :probe '(:max-level 2)))
    (let ((result (t::make-result :outcome outcome :observed observed :expected expected :note note)))
      (is eq :unobservable outcome)
      (is eq :no-report-route (first (getf (cdr (t::result-form result)) :unobservable-reason))))))

(define-test "Ghostty VT printer observations are unavailable by design" :parent "results"
  (let ((result (t::make-result :behaviour-id "dec-vt102/printer/mc-zero-prints-screen"
                                :outcome :unobservable :note "printer byte observation is unavailable")))
    (is eq :by-design (first (t::effective-unobservable-reason result "ghostty-vt")))
    (is eq :no-report-route (first (t::effective-unobservable-reason result "st")))))

(define-test "reviewed selector silence requires this scope and an authored fence" :parent "results"
  (let* ((run (t::make-run :id "r" :subject "ghostty" :backend :tty :version "1.4.0"
                           :standard-id "xterm-modified-keys" :probe '(:level 2 :da1 "?62;22;52c")
                           :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9"))
         (io (loop for (dir form) in '((:tx (:dcs "$q>4m")) (:tx (:csi "" #\c)) (:rx (:csi "?62;22;52" #\c)))
                   collect (list :direction dir :octets (t::encode-form form) :cleanup nil)))
         (result (t::make-result :behaviour-id "xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss"
                                 :run-id "r" :subject "ghostty" :outcome :unobservable :note "DECRQSS not answered"
                                 :expected '(:status ">4m" :params (4 2)) :io io)))
    (flet ((reason () (t::reviewed-silence-reason run result)))
      (is eq :by-design (first (reason)))
      (setf (t::run-standard-id run) "xterm-terminal") (is eq :by-design (first (reason)))
      (setf (t::run-standard-id run) "xterm") (false (reason))
      (setf (t::run-standard-id run) "xterm-modified-keys" (t::run-max-level run) 1) (false (reason))
      (setf (t::run-max-level run) nil (t::run-version run) "other") (false (reason))
      (setf (t::run-version run) "1.4.0" (t::result-io result) (butlast io)) (false (reason))
      (setf (t::result-io result) io (getf (third io) :cleanup) t) (false (reason))
      (setf (getf (third io) :cleanup) nil (t::result-outcome result) :pass) (false (reason)))))

(define-test "an incomplete reset timing window is a diagnostic" :parent "results"
  (let* ((data (list :reset t :accounted 1 :requests 2 :sent-ms '(0 1000) :replies '(1018) :quiet t))
         (test (t::make-result :behaviour-id "dec-vt100/reset/ris-reply-timing" :outcome :unobservable
                               :observed (cons :reset-timing data)
                               :expected '(:reset-timing :reset t :requests 2 :limit-ms 2500))))
    (is eq :incomplete-timing (first (t::effective-unobservable-reason test)))
    (true (search "1 of 2" (t::unobservable-reason-text test)))
    (setf (getf data :quiet) nil)
    (false (t::incomplete-reset-timing test))
    (setf (getf data :quiet) t (getf data :accounted) 2)
    (false (t::incomplete-reset-timing test))))

(define-test "post-release bytes do not prove an in-hold reply" :parent "results"
  (let* ((io (loop for (dir . forms) in '((:tx (:csi "?2026" #\h)) (:tx (:csi "?2026$" #\p))
                                          (:tx (:csi "" #\c)) (:tx (:csi "?2026" #\l))
                                          (:rx (:csi "?2026;2$" #\y) (:csi "?65;4;6;18;22;52" #\c)))
                   collect (list :direction dir :octets (t::encode-forms forms) :cleanup nil)))
         (result (t::make-result :io io)))
    (true (t::held-report-deferred-p result))
    (setf (t::result-io result) (append (subseq io 0 3) (last io) (nthcdr 3 io)))
    (false (t::held-report-deferred-p result))
    (setf (t::result-io result) (append (butlast io) (list (second io)) (last io)))
    (false (t::held-report-deferred-p result))
    (setf (t::result-io result) (butlast io)) (false (t::held-report-deferred-p result))
    (setf (t::result-io result) io (getf (fourth io) :cleanup) t) (false (t::held-report-deferred-p result))
    (setf (getf (fifth io) :cleanup) t) (true (t::held-report-deferred-p result))
    (let ((run (t::make-run :id "r" :subject "wezterm-kitty-keyboard" :backend :tty
                            :version "0-unstable-2026-11-08" :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9"
                            :standard-id "synchronized-output-2026" :probe '(:level 5))))
      (setf (t::result-behaviour-id result) "synchronized-output-2026/modes/sync-mode-is-stored"
            (t::result-subject result) (t::run-subject run) (t::result-run-id result) "r"
            (t::result-note result) "DECRQM not answered" (t::result-outcome result) :unobservable
            (t::result-expected result) '(:mode (:dec 2026) :set))
      (is eq :by-design (first (t::reviewed-silence-reason run result)))
      (setf (t::run-version run) "other") (false (t::reviewed-silence-reason run result)))
    (setf (getf (third io) :cleanup) t) (false (t::held-report-deferred-p result))))

(define-test "reviewed library silence requires its own fence, route and claim" :parent "results"
  (let* ((run (t::make-run :id "r" :subject "ghostty-vt" :backend :ghostty-vt :version "0.1.0-unstable-2026-08-06"
                           :standard-id "dec-vt320" :probe (list :level 2 :da1 "?62;22c" :decrqcra :unanswered)
                           :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9"))
         (io (loop for (dir form) in '((:tx (:csi "4$" #\p)) (:tx (:csi "" #\c)) (:rx (:csi "?62;22" #\c)))
                   collect (list :direction dir :octets (t::encode-form form) :cleanup nil)))
         (result (t::make-result :behaviour-id "dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset"
                                 :run-id "r" :subject "ghostty-vt" :outcome :unobservable :note "DECRQM not answered"
                                 :expected '(:mode (:ansi 4) :set) :io io)))
    (flet ((reason () (first (t::reviewed-silence-reason run result))))
      (is eq :by-design (reason))
      (setf (t::run-standard-id run) "xterm-terminal") (is eq :by-design (reason))
      (setf (t::result-expected result) '(:mode (:dec 4) :set)) (false (reason))
      (setf (t::result-expected result) '(:mode (:ansi 20) :set)) (false (reason))
      (setf (t::result-expected result) '(:mode (:ansi 4) :set) (t::result-io result) (list (first io) (third io)))
      (false (reason))
      (setf (t::result-io result) io (t::run-max-level run) 2) (false (reason))
      (setf (t::run-max-level run) nil (t::run-standard-id run) "dec-vt220") (false (reason))
      (setf (t::run-standard-id run) "dec-vt420"
            (t::result-behaviour-id result) "dec-vt420/checksum/decrqcra-echoes-request-id"
            (t::result-note result) "DECRQCRA not answered" (t::result-expected result) '(:checksum (3 1 3 12) :pid 11))
      (is eq :no-report-route (reason))
      (setf (t::run-standard-id run) "xterm-terminal") (is eq :no-report-route (reason))
      (setf (getf (t::run-probe run) :decrqcra) :answered) (false (reason)))))

(define-test "reviewed eight-bit width silence requires the decoded identification reply" :parent "results"
  (let* ((run (t::make-run :id "r" :subject "xterm-220-8bit" :backend :tty :version "412" :standard-id "wcwidth-spec"
                           :max-level 2 :probe '(:level 2) :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9"))
         (da '(:csi "?62;1;2;6;9;15;16;22;28;29" #\c))
         (io (list (list :direction :tx :octets (t::encode-form '(:bytes #xe2 #x8c #x9a #xef #xb8 #x8e)) :cleanup nil)
                   (list :direction :tx :octets (t::encode-form t::*cpr-request*) :cleanup nil)
                   (list :direction :tx :octets (t::encode-form t::*da1-request*) :cleanup nil)
                   (list :direction :rx :octets (t::encode-forms (list da '(:csi "10;13" #\R) da)) :cleanup nil)))
         (result (t::make-result :behaviour-id "wcwidth-spec/width/vs15" :run-id "r" :subject "xterm-220-8bit"
                                 :outcome :unobservable :note "sample ending CPR missing"
                                 :expected '(:width :sample :u00231a-00fe0e :advance 1 :profile :wcwidth-spec) :io io)))
    (flet ((reason () (first (t::reviewed-silence-reason run result))))
      (is eq :by-design (reason))
      (setf (t::result-io result)
            (append (butlast io)
                    (list (list :direction :rx :octets (t::encode-forms (list '(:csi "10;13" #\R) da)) :cleanup nil))))
      (false (reason))
      (setf (t::result-io result) io (t::run-max-level run) nil) (false (reason))
      (setf (t::run-max-level run) 2 (t::result-expected result) '(:width :sample :u00263a-00fe0e :advance 1))
      (false (reason)))))

(defun evidence-tool (results &rest arguments)
  (multiple-value-bind (output error status)
      (uiop:run-program (list* "python3" "-I" (uiop:native-namestring
                                                (asdf:system-relative-pathname "ttest" "scripts/evidence.py"))
                               "--results" (uiop:native-namestring results) arguments)
                        :output :string :error-output :string :ignore-error-status t)
    (unless (zerop status)
      (error "evidence.py ~{~A~^ ~} failed: ~A~A" arguments output error))
    output))

(defun evidence-filler (seed bytes)
  (let ((state (sb-ext:seed-random-state seed))
        (words #("(:result" ":outcome" ":pass" ":observed" "(:cursor" ":transcript" "#(27 91 72)" ":ms" "nil)")))
    (with-output-to-string (stream)
      (loop while (< (file-position stream) bytes)
            do (format stream "~{~A~^ ~} ~D~%" (loop repeat 10 collect (aref words (random (length words) state)))
                       (random 1000000 state))))))

(defun evidence-fresh-process ()
  (clrhash t::*materialized-results*)
  (clrhash t::*results-layouts*)
  (clrhash t::*results-markers*))

(define-test bundled-results-refuse-stale-or-partial-materialization
  :parent "results"
  (with-results-directory (root)
    (let* ((t::*markdown-bundle-root* root)
           (results (merge-pathnames "results/" root))
           (run (results-sample-run))
           (path (merge-pathnames "alpha/run.lisp" results))
           (picture (merge-pathnames "alpha/run.lisp.evidence/dec-vt100/wrap/decawm-pending-wrap--advance.png" results))
           (dictionary (merge-pathnames "scratch/dict-1" root))
           (stamp (merge-pathnames (make-pathname :name ".materialized") results)))
      (t::write-run run path)
      (t::write-text-file picture "not really a png")
      (dotimes (part 24)
        (t::write-text-file (merge-pathnames (format nil "beta/width/part-~D.lisp" part) results)
                            (evidence-filler part 12000)))
      (t::write-text-file (merge-pathnames "acquisitions.lisp" results) "")
      (is eq :plain (t::results-layout results))
      (true (t::read-run path))
      (is equal nil (t::acquisition-index root))
      (false (t::markdown-bundle-mapper '("results" "alpha")))
      (evidence-tool results "train" "--all" "--size" "2048" "--out" (uiop:native-namestring dictionary))
      (evidence-tool results "pack" "--all" "--dict" (uiop:native-namestring dictionary))
      (evidence-fresh-process)
      (is eq :bundled (t::results-layout results))
      (fail (t::read-run path) 't::results-not-materialized)
      (fail (t::acquisition-index root) 't::results-not-materialized)
      (fail (t::run-pathnames root) 't::results-not-materialized)
      (fail (t::run-file-for root '(:subject "alpha" :run "run")) 't::results-not-materialized)
      (evidence-tool results "materialize")
      (evidence-fresh-process)
      (is equal (t::run-form run) (t::run-form (t::read-run path)))
      (is equal (list (truename path)) (t::run-pathnames root))
      (is equal (truename path) (t::run-file-for root '(:subject "alpha" :run "run")))
      (is equal (getf (rest (first (t::read-data-file stamp))) :digest)
          (t::evidence-layout-digest (t::evidence-layout-files (truename results))))
      (true (find "bundles/dict-1" (t::evidence-layout-files results) :key #'car :test #'string=))
      (delete-file picture)
      (fail (t::acquisition-index root) 't::results-not-materialized)
      (evidence-tool results "materialize")
      (let* ((media (t::evidence-media-path (namestring picture) picture))
             (stored (merge-pathnames media results))
             (saved (merge-pathnames "scratch/saved.png" root)))
        (rename-file stored saved)
        (fail (t::read-run path) 't::results-not-materialized)
        (rename-file saved stored))
      (t::write-text-file (merge-pathnames "beta/width/unexpected.txt" results) "extra")
      (fail (t::run-pathnames root) 't::results-not-materialized)
      (evidence-tool results "materialize")
      (delete-file path)
      (evidence-fresh-process)
      (fail (t::read-run path) 't::results-not-materialized)
      (evidence-tool results "materialize")
      (evidence-fresh-process)
      (true (t::read-run path))
      (rename-file (merge-pathnames "bundles/dict-1" results) (merge-pathnames "scratch/dict-moved" root))
      (evidence-fresh-process)
      (fail (t::read-run path) 't::results-not-materialized)
      (rename-file (merge-pathnames "scratch/dict-moved" root) (merge-pathnames "bundles/dict-1" results))
      (evidence-fresh-process)
      (true (t::read-run path))
      (delete-file stamp)
      (evidence-fresh-process)
      (fail (t::read-run path) 't::results-not-materialized)
      (fail (t::acquisition-index root) 't::results-not-materialized)
      (t::write-text-file stamp "(:materialized :schema 1)")
      (evidence-fresh-process)
      (fail (t::read-run path) 't::results-not-materialized)
      (delete-file stamp)
      (evidence-tool results "materialize")
      (evidence-fresh-process)
      (true (t::read-run path)))))

(define-test bundled-markdown-links-use-the-media-store-and-bundles
  :parent "results"
  (with-results-directory (root)
    (let* ((results (merge-pathnames "results/" root))
           (path (merge-pathnames "alpha/run.lisp" results))
           (evidence "run.lisp.evidence/dec-vt100/wrap/decawm-pending-wrap--advance.png")
           (picture (merge-pathnames (concatenate 'string "alpha/" evidence) results)))
      (t::write-run (results-sample-run) path)
      (t::write-text-file (merge-pathnames "acquisitions.lisp" results) "")
      (t::write-text-file picture "picture bytes")
      (let ((plain (let ((t::*markdown-bundle-root* root)) (t::make-resolver :markdown '("results" "alpha")))))
        (is equal evidence (funcall plain (list :evidence "results/alpha/" evidence)))
        (is equal "run.lisp" (funcall plain (list :generation "results/alpha/run.lisp" "alpha" "r"))))
      (evidence-tool results "pack" "--all" "--no-dict")
      (evidence-tool results "materialize")
      (evidence-fresh-process)
      (let* ((sha256 (t::media-sha256 picture))
             (t::*markdown-bundle-root* root)
             (resolver (t::make-resolver :markdown '("results" "alpha")))
             (inside (t::make-resolver :markdown '("results" "alpha" "run.lisp.evidence")))
             (library (t::make-resolver :markdown '("library" "dec-vt100"))))
        (is equal (format nil "../media/~A/~A.png" (subseq sha256 0 2) sha256)
            (funcall resolver (list :evidence "results/alpha/" evidence)))
        (is equal "run.lisp.tar.zst" (funcall resolver (list :generation "results/alpha/run.lisp" "alpha" "r")))
        (is equal "../../results/alpha/run.lisp.tar.zst"
            (funcall library (list :generation "results/alpha/run.lisp" "alpha" "r")))
        (is equal "../xterm.card.md" (funcall resolver (list :card "xterm" "xterm" "results/xterm.card.md")))
        (is equal "dec-vt100/wrap/decawm-pending-wrap--advance.png"
            (funcall inside (list :evidence "results/alpha/" evidence)))
        (is equal "cards/media/x.png" (funcall (t::make-resolver :html '()) (list :media "x.png")))))))

(define-test bulk-bundled-reads-without-read-memo :parent "results"
  (with-results-directory (root)
    (let* ((results (merge-pathnames "results/" root))
           (run (results-sample-run))
           (t::*read-memo* nil))
      (t::write-text-file (merge-pathnames "acquisitions.lisp" results) "")
      (dotimes (i 24)
        (t::write-run run (merge-pathnames (format nil "alpha/run-~D.lisp" i) results)))
      (evidence-tool results "pack" "--all" "--no-dict")
      (evidence-tool results "materialize")
      (let* ((start (get-internal-real-time))
             (runs (mapcar #'t::read-run (t::run-pathnames root)))
             (seconds (/ (- (get-internal-real-time) start) internal-time-units-per-second)))
        (is = 24 (length runs))
        (format t "~&24 bundled reads, no read memo: ~,3F s~%" seconds)
        (true (< seconds 30))))))
