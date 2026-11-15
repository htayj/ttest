(in-package #:ttest/tests)

(define-test scorecard)

(defun scorecard-run (&rest fake-initargs)
  (let ((catalog (t::load-catalog)))
    (values (apply #'runner-run catalog fake-initargs) catalog)))

(defun scorecard-row (score set label)
  (find label (getf score set) :key (lambda (row) (getf row :label)) :test #'string=))

(defun scorecard-row-summary (row)
  (list (getf row :n) (getf row :determinable) (getf row :not-applicable)
        (getf row :pass) (getf row :fail) (getf row :unobservable)
        (getf row :det-score) (getf row :coverage) (getf row :reliable)))

(defun scorecard-text-of (score)
  (with-output-to-string (stream)
    (t::print-scorecard score stream)))

(define-test score-row
  :parent scorecard
  (let ((row (t::score-row "x" '((:pass t) (:pass t) (:fail t) (:deviant t)
                                 (:unsupported t) (:unsupported nil) (:unobservable t)
                                 (:not-applicable t) (:error t) (:refused-by-policy t)))))
    (is equal "x" (getf row :label))
    (is = 10 (getf row :n))
    (is = 5 (getf row :determinable))
    (is = 2 (getf row :not-applicable))
    (is = 2 (getf row :unsupported))
    (is = 1 (getf row :refused-by-policy))
    (is = 2/5 (getf row :det-score))
    (is = 5/8 (getf row :coverage))
    (false (getf row :reliable)))
  (let ((empty (t::score-row "empty" '())))
    (is eq nil (getf empty :det-score))
    (is eq nil (getf empty :coverage))
    (is equal "—" (t::format-det-score empty))
    (is equal "—" (t::format-coverage empty)))
  (let ((large (t::score-row "large" (append (make-list 9 :initial-element '(:pass t))
                                             (list '(:fail t) '(:not-applicable t))))))
    (true (getf large :reliable))
    (is equal "90% (9/10)" (t::format-det-score large))
    (is equal "100% (10/10)" (t::format-coverage large)))
  (is equal "62.5%" (t::format-percent 5/8)))

(define-test xterm-like-score
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (let ((score (t::score-run run catalog)))
      (is equal "xterm-102" (getf score :subject))
      (is equal "dec-vt102" (getf score :standard))
      (is equal '(10 10 0 10 0 0 1 1 t)
          (scorecard-row-summary (scorecard-row score :provisional "dec-vt102")))
      (is equal '(0 0 0 0 0 0 nil nil nil)
          (scorecard-row-summary (scorecard-row score :headline "dec-vt102")))
      (is equal '(1 1 0 1 0 0 1 1 nil)
          (scorecard-row-summary (scorecard-row score :provisional "dec-vt102 (own)")))
      (is = 5 (getf (scorecard-row score :provisional "dec-vt100 (own)") :n))
      (is equal "dec-vt102"
          (getf (find "dec-vt100/reports/da1-vt100-parameters" (getf score :behaviours)
                      :key (lambda (entry) (getf entry :id)) :test #'string=)
                :overridden-in))
      (is = 4 (getf (scorecard-row score :provisional "ecma-48 (own)") :n))
      (false (scorecard-row score :provisional "dec-vt52 (own)"))
      (is = 10 (length (getf score :behaviours)))
      (let ((text (scorecard-text-of score)))
        (true (search "ttest scorecard: xterm-102" text))
        (true (search "against dec-vt102" text))
        (true (search "100% (10/10)" text))
        (true (search "100% (10/10)" text))
        (true (search "DA1 ?6c" text))
        (true (search "geometry 24×80 (18t)" text))
        (false (search "known-gap" text))))))

(define-test tmux-like-score
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run :tmux-like t :da1 "?1;2;4c")
    (let* ((score (t::score-run run catalog))
           (row (scorecard-row score :provisional "dec-vt102")))
      (is equal '(10 9 0 6 3 1 2/3 9/10 nil) (scorecard-row-summary row))
      (is equal "— (6/9, n<10)" (t::format-det-score row))
      (is equal "90% (9/10)" (t::format-coverage row))
      (let ((text (scorecard-text-of
                   (append score (list :known-mismatches
                                       '(("a#b" :pass :fail)))))))
        (true (search "known-gap ratchet: 1 mismatch" text))
        (true (search "a#b expected pass, got fail" text))
        (true (search "unobservable" text)))
      (true (search "known-gap ratchet: no mismatches"
                    (scorecard-text-of (append score (list :known-mismatches '()))))))))

(defun scorecard-markdown-of (score)
  (with-output-to-string (stream)
    (t::print-markdown-scorecard score stream)))

(define-test markdown-scorecard
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run :tmux-like t :da1 "?1;2;4c")
    (let* ((score (t::score-run run catalog))
           (markdown (scorecard-markdown-of score)))
      (true (search "# ttest scorecard: xterm-102" markdown))
      (true (search "against dec-vt102" markdown))
      (true (search "## Headline set" markdown))
      (true (search "## Provisional set" markdown))
      (true (search "| row | det-score | coverage |" markdown))
      (true (search "| dec-vt102 | — (6/9, n<10) | 90% (9/10) | 10 | 6 | 3 |" markdown))
      (true (search "| DA1 | `?1;2;4c` |" markdown))
      (true (search "| ❌ fail | `dec-vt100/wrap/decawm-pending-wrap` | verified-provisional |" markdown))
      (true (search "| ❔ unobservable | `dec-vt100/cursor/cup-honours-origin-mode` |" markdown))
      (true (search "overridden in dec-vt102" markdown))
      (false (search "Known-gap ratchet" markdown))
      (let ((ratchet (scorecard-markdown-of (append score (list :known-mismatches
                                                                '(("a#b" :pass :fail)))))))
        (true (search "## Known-gap ratchet" ratchet))
        (true (search "| `a#b` | pass | fail |" ratchet)))
      (true (search "No mismatches."
                    (scorecard-markdown-of (append score (list :known-mismatches '()))))))))

(define-test markdown-escaping
  :parent scorecard
  (is string= "a\\|b c" (t::markdown-cell (format nil "a|b~%c")))
  (is string= "`x`" (t::markdown-code "x"))
  (is string= "``a`b``" (t::markdown-code "a`b"))
  (is string= "`>\\|XTerm`" (t::markdown-code ">|XTerm"))
  (is string= "—" (t::markdown-code nil))
  (is string= "✅ pass" (t::markdown-outcome :pass))
  (is string= "missing" (t::markdown-outcome :missing)))

(defun scorecard-main (&rest argv)
  (let ((code nil)
        (error-text nil))
    (let ((output (with-output-to-string (*standard-output*)
                    (setf error-text (with-output-to-string (*error-output*)
                                       (setf code (t:main argv)))))))
      (values code output error-text))))

(define-test cli-commands
  :parent scorecard
  (multiple-value-bind (code output) (scorecard-main "validate")
    (is = 0 code)
    (true (search "catalog: 0 errors" output)))
  (multiple-value-bind (code output) (scorecard-main "index" "dec-vt102")
    (is = 0 code)
    (true (search "eff(dec-vt102): 10 behaviours" output))
    (true (search "linearisation: dec-vt102 dec-vt100 ecma-48 ecma-35 dec-vt52" output))
    (true (search "overridden in dec-vt102" output))
    (true (search "via dec-vt102 > dec-vt100 > ecma-48" output)))
  (multiple-value-bind (code output) (scorecard-main "help")
    (is = 0 code)
    (true (search "usage: ttest run" output)))
  (dolist (argv '(("frobnicate") ("run" "--subject" "xterm-102") ("run" "--standard")
                  ("index") ("index" "no-such-standard") ("score" "/nonexistent/run.lisp")
                  ("run" "--standard" "dec-vt102" "--subject" "xterm-102" "--colour")))
    (multiple-value-bind (code output error-text) (apply #'scorecard-main argv)
      (is = 2 code "exit code for ~S" argv)
      (is string= "" output)
      (true (search "ttest: " error-text)))))

(define-test cli-score-and-known
  :parent scorecard
  (with-results-directory (directory)
    (let ((run-path (merge-pathnames "run.lisp" directory))
          (known-path (merge-pathnames "known.lisp" directory)))
      (t::write-run (scorecard-run :tmux-like t :da1 "?1;2;4c") run-path)
      (multiple-value-bind (code output) (scorecard-main "score" (namestring run-path))
        (is = 0 code)
        (true (search "— (6/9, n<10)" output)))
      (multiple-value-bind (code output)
          (scorecard-main "score" (namestring run-path) "--format" "markdown")
        (is = 0 code)
        (true (search "# ttest scorecard: " output))
        (true (search "| dec-vt102 | — (6/9, n<10) |" output)))
      (multiple-value-bind (code output error-text)
          (scorecard-main "score" (namestring run-path) "--format" "html")
        (is = 2 code)
        (is string= "" output)
        (true (search "--format must be text or markdown" error-text)))
      (multiple-value-bind (code output)
          (scorecard-main "known" (namestring run-path) "--out" (namestring known-path))
        (is = 0 code)
        (true (search "8 known gaps" output)))
      (multiple-value-bind (code output)
          (scorecard-main "score" (namestring run-path) "--known" (namestring known-path))
        (is = 0 code)
        (true (search "no mismatches" output)))
      (t::write-known (t::make-known :subject "tmux-in-xterm") known-path)
      (multiple-value-bind (code output error-text)
          (scorecard-main "score" (namestring run-path) "--known" (namestring known-path))
        (declare (ignore output))
        (is = 2 code)
        (true (search "known file is for tmux-in-xterm" error-text)))
      (t::write-known (t::make-known :subject "xterm-102") known-path)
      (multiple-value-bind (code output)
          (scorecard-main "score" (namestring run-path) "--known" (namestring known-path))
        (is = 1 code)
        (true (search "8 mismatches" output))))))

(defun scorecard-serve-fake (master fake stop)
  (loop until (car stop)
        do (let ((octets (read-available master 0.02)))
             (when (plusp (length octets))
               (let ((reply (fake-respond fake octets)))
                 (when (plusp (length reply))
                   (sb-unix:unix-write master reply 0 (length reply))))))))

(define-test cli-run-on-a-pty
  :parent scorecard
  (with-results-directory (directory)
    (with-pty (master slave-path observer)
      (let* ((fake (make-fake-terminal :xtversion "XTerm(412)"))
             (stop (list nil))
             (server (sb-thread:make-thread #'scorecard-serve-fake
                                            :arguments (list master fake stop)))
             (out (merge-pathnames "xterm/run.lisp" directory))
             (known (merge-pathnames "known.lisp" directory)))
        (t::write-known (t::make-known
                         :subject "xterm-102"
                         :entries (list (t::make-known-entry :test-id "ecma-48/cursor/cup#positions"
                                                             :outcome :fail)))
                        known)
        (unwind-protect
             (multiple-value-bind (code output)
                 (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102"
                                 "--include-draft" "--tty" slave-path
                                 "--out" (namestring out) "--known" (namestring known)
                                 "--timeout" "0.5")
               (is = 0 code)
               (true (search "100% (10/10)" output))
               (true (search "ecma-48/cursor/cup#positions expected fail, got pass" output))
               (let ((run (t::read-run out)))
                 (is = 24 (length (t::run-results run)))
                 (true (every (lambda (result) (eq :pass (t::result-outcome result)))
                              (t::run-results run)))
                 (is equal '(24 80) (getf (t::run-probe run) :geometry)))
               (is string= output (uiop:read-file-string
                                   (t::sibling-pathname out ".card.txt")))
               (true (search "# ttest scorecard: xterm-102"
                             (uiop:read-file-string (t::sibling-pathname out ".card.md"))))
               (false (probe-file (t::sibling-pathname out ".error.txt"))))
          (setf (car stop) t)
          (sb-thread:join-thread server))))))

(define-test cli-run-errors-leave-an-error-file
  :parent scorecard
  (with-results-directory (directory)
    (let ((out (merge-pathnames "nosuch/run.lisp" directory)))
      (multiple-value-bind (code output error-text)
          (scorecard-main "run" "--standard" "dec-vt102" "--subject" "nosuch"
                          "--out" (namestring out))
        (is = 2 code)
        (is string= "" output)
        (true (search "unknown subject nosuch" error-text))
        (true (search "unknown subject nosuch"
                      (uiop:read-file-string (t::sibling-pathname out ".error.txt"))))))
    (let ((out (merge-pathnames "missing-known/run.lisp" directory)))
      (is = 2 (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102"
                              "--out" (namestring out)
                              "--known" (namestring (merge-pathnames "absent.lisp" directory))))
      (true (probe-file (t::sibling-pathname out ".error.txt")))))
  (dolist (timeout '("abc" "0" "-1" "#.(error \"x\")"))
    (multiple-value-bind (code output error-text)
        (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102"
                        "--timeout" timeout)
      (is = 2 code)
      (is string= "" output)
      (true (search "--timeout" error-text)))))

(define-test cli-run-backend-must-match-the-subject
  :parent scorecard
  (with-results-directory (directory)
    (loop for (argv fragment) in '((("--subject" "xterm-102" "--backend" "ghostty-vt")
                                    "subject xterm-102 runs on the tty backend")
                                   (("--subject" "ghostty-vt" "--backend" "tty")
                                    "subject ghostty-vt runs on the ghostty-vt backend")
                                   (("--subject" "ghostty-vt" "--tty" "/dev/null")
                                    "--tty goes with the tty backend")
                                   (("--subject" "xterm-102" "--backend" "frob")
                                    "--backend must be tty or ghostty-vt"))
          for index from 0
          for out = (merge-pathnames (format nil "case-~D/run.lisp" index) directory)
          do (multiple-value-bind (code output error-text)
                 (apply #'scorecard-main "run" "--standard" "dec-vt102" "--out" (namestring out)
                        argv)
               (is = 2 code "exit code for ~S" argv)
               (is string= "" output)
               (true (search fragment error-text) "~S in ~S" fragment error-text)
               (false (probe-file out))))))

(define-test scorecard-header-names-the-backend
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (setf (t::run-backend run) :ghostty-vt)
    (let ((score (t::score-run run catalog)))
      (is eq :ghostty-vt (getf score :backend))
      (true (search "backend ghostty-vt" (scorecard-text-of score)))
      (true (search "| backend | `ghostty-vt` |" (scorecard-markdown-of score))))))
