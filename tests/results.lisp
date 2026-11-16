(in-package #:ttest/tests)

(define-test "results")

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
          (sb-posix:unsetenv "TTEST_CATALOG_REV"))))
  (is equal "results/xterm-102/r1.lisp"
      (enough-namestring (t::default-run-pathname (t::system-root) "xterm-102" "r1")
                         (t::system-root))))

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
