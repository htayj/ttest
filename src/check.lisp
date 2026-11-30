(in-package #:ttest)

(defparameter *check-usage*
  "       ttest check --terminal NAME --standard ID [--subject ID] [--case ID ...] [--include-draft] [--visual]
                 [--max-level 1-5] [--baseline CHECK-JSON|RUN] [--out NEW-SCRATCH-DIR] [--timeout SECONDS]
                 (development loop: one warm terminal; cold launches only for checks that read startup
                 state, send RIS or DECSCL, need pointer or window isolation, or select partial behaviours; waits for the
                 acquisition dispatcher; writes only scratch; never published; also ttest e2e --fast …)")

(defparameter *e2e-value-options*
  '("terminal" "standard" "subject" "out" "known" "work-dir" "display-base" "render-profile"
    "repeat-captures" "max-level" "timeout" "watchdog" "catalog-root" "job" "case"))

(defvar *check-lease-probe* nil)

(defun fast-e2e-arguments (arguments)
  (let ((fast nil) (kept '()))
    (loop while arguments
          do (let ((argument (pop arguments)))
               (cond ((and (not fast) (string= argument "--fast")) (setf fast t))
                     (t (push argument kept)
                        (when (and arguments (> (length argument) 2) (string= "--" argument :end2 2)
                                   (member (subseq argument 2) *e2e-value-options* :test #'string=))
                          (push (pop arguments) kept))))))
    (values fast (nreverse kept))))

(defun command-e2e-guarded (arguments)
  (multiple-value-bind (fast kept) (fast-e2e-arguments arguments)
    (if fast
        (command-check kept)
        (command-e2e arguments))))

(defun dispatcher-script ()
  (namestring (merge-pathnames "scripts/e2e-dispatch.py" (system-root))))

(defun check-under-lease-p ()
  (if *check-lease-probe*
      (funcall *check-lease-probe*)
      (zerop (nth-value 2 (uiop:run-program (list "python3" "-I" (dispatcher-script) "--check")
                                            :output nil :error-output nil :ignore-error-status t)))))

(defun check-dispatch (arguments)
  (unless (check-under-lease-p)
    (when (uiop:getenv "TTEST_CHECK_DISPATCHED")
      (usage-fail "ttest check was dispatched but holds no acquisition lease; it never dispatches twice"))
    (format t "ttest check: waiting for the acquisition dispatcher (one runner)~%")
    (finish-output)
    (nth-value 2 (uiop:run-program (append (list "env" "TTEST_CHECK_DISPATCHED=1" "python3" "-I" (dispatcher-script)
                                                 "--runners" "1" "--"
                                                 (namestring (merge-pathnames "bin/ttest" (system-root))) "check")
                                           arguments)
                                   :input :interactive :output :interactive :error-output :interactive
                                   :ignore-error-status t))))

(defun check-scratch-output (namestring subject standard)
  (dev-scratch-directory namestring
                         (merge-pathnames (format nil "ttest-check/~A-~A-~A/" subject standard (make-run-id))
                                          (uiop:temporary-directory))
                         "results" :fresh t))

(defun command-check (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :flags '("include-draft" "child" "visual")
                                 :options '("terminal" "standard" "subject" "out" "baseline" "max-level" "timeout"
                                            "job" "e2e-plan" "control")
                                 :repeated-options '("case"))
    (expect-positionals positionals 0 "check")
    (cond ((getf options :job)
           (unless (= 2 (length options)) (usage-fail "the internal check job takes no public options"))
           (load-quietly "ttest/e2e")
           (check-internal-job (getf options :job)))
          ((getf options :child)
           (unless (and (every (lambda (key) (getf options key)) '(:e2e-plan :control :out :subject :standard))
                        (notany (lambda (key) (getf options key)) '(:terminal :baseline :timeout :case)))
             (usage-fail "the internal check child takes its plan, control socket, output, subject and standard"))
           (load-quietly "ttest/e2e")
           (check-internal-child options))
          ((some (lambda (key) (getf options key)) '(:e2e-plan :control))
           (usage-fail "--e2e-plan and --control belong to the internal check child"))
          (t
           (or (check-dispatch arguments)
               (progn
                 (load-quietly "ttest/e2e")
                 (check-command-leased options)))))))

(register-command "check" 'command-check :usage *check-usage*)
(register-command "e2e" 'command-e2e-guarded)
