(in-package #:ttest)

(defparameter *check-usage*
  "       ttest check --terminal NAME --standard ID [--subject ID] [--case ID ...] [--include-draft] [--visual]
                 [--max-level 1-5] [--baseline CHECK-JSON|RUN] [--out NEW-SCRATCH-DIR] [--timeout SECONDS]
                 [--program PATH] [--no-wait | --wait SECONDS]
                 (development loop: one warm terminal; cold launches only for checks that read startup
                 state, send RIS or DECSCL, need pointer or window isolation, or select partial behaviours;
                 waits up to 1200 s for acquisition by default; --wait 0 waits indefinitely; --no-wait tries once;
                 exits 75 if still busy without running a check; writes only scratch; never published; also ttest e2e --fast …)")

(defparameter *e2e-value-options*
  '("terminal" "standard" "subject" "out" "known" "work-dir" "display-base" "render-profile"
    "repeat-captures" "max-level" "timeout" "watchdog" "catalog-root" "job" "case" "wait" "program"))

(defvar *check-lease-probe* nil)
(defvar *check-dispatcher-call* #'uiop:run-program)
(defvar *check-dispatch-clock* #'get-internal-real-time)
(defvar *check-dispatch-sleep* #'sleep)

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

(defun check-call-dispatcher (command &optional marker)
  (nth-value 2 (funcall *check-dispatcher-call*
                       (append (list "env" "TTEST_CHECK_DISPATCHED=1" "python3" "-I" (dispatcher-script)
                                     "--runners" "1")
                               (if marker
                                   (list "--try-lock" "--" "sh" "-c" ": > \"$1\" || exit 1; shift; exec \"$@\""
                                         "ttest-check-admitted" (uiop:native-namestring marker))
                                   (list "--"))
                               command)
                       :input :interactive :output :interactive :error-output :interactive
                       :ignore-error-status t)))

(defun check-dispatch-bounded (command wait)
  (let* ((directory (uiop:ensure-directory-pathname
                     (sb-posix:mkdtemp (merge-pathnames "ttest-check-admission-XXXXXX" (uiop:temporary-directory)))))
         (marker (merge-pathnames "admitted" directory)))
    (unwind-protect
         (let ((start (funcall *check-dispatch-clock*)))
           (flet ((remaining ()
                    (if wait
                        (- (rational wait) (/ (- (funcall *check-dispatch-clock*) start) internal-time-units-per-second))
                        0)))
             (loop for first = t then nil
                   while (or first (plusp (remaining)))
                   do (let ((status (check-call-dispatcher command marker)))
                        (unless (and (eql 75 status) (not (probe-file marker)))
                          (return-from check-dispatch-bounded status)))
                      (let ((left (remaining)))
                        (unless (plusp left) (return))
                        (when first
                          (format t "ttest check: waiting up to ~A s for the acquisition dispatcher~%" wait)
                          (finish-output))
                        (funcall *check-dispatch-sleep* (min 30 left))))))
      (uiop:delete-directory-tree directory :validate t))
    (format *error-output* "ttest check: acquisition busy~@[ after waiting up to ~A s~]; no check ran. Use --wait SECONDS to wait longer or --wait 0 to wait indefinitely.~%"
            wait)
    75))

(defun check-dispatch (arguments wait)
  (unless (check-under-lease-p)
    (when (uiop:getenv "TTEST_CHECK_DISPATCHED")
      (usage-fail "ttest check was dispatched but holds no acquisition lease; it never dispatches twice"))
    (let ((command (list* (namestring (merge-pathnames "bin/ttest" (system-root))) "check" arguments)))
      (if (and wait (zerop wait))
          (progn
            (format t "ttest check: waiting for the acquisition dispatcher (one runner)~%")
            (finish-output)
            (check-call-dispatcher command))
          (check-dispatch-bounded command wait)))))

(defun check-scratch-output (namestring subject standard)
  (dev-scratch-directory namestring
                         (merge-pathnames (format nil "ttest-check/~A-~A-~A/" subject standard (make-run-id))
                                          (uiop:temporary-directory))
                         "results" :fresh t))

(defun check-read-baseline-json (path)
  (let ((json (handler-case (com.inuoe.jzon:parse path :max-depth 16)
                (error (condition)
                  (usage-fail "Cannot parse baseline JSON ~A: ~A" path condition)))))
    (unless (and (hash-table-p json) (eql 2 (gethash "schema" json)) (eq t (gethash "dev" json))
                 (vectorp (gethash "results" json)) (not (stringp (gethash "results" json))))
      (usage-fail "~A is not a scoped ttest check summary" path))
    json))

(defun check-wait-seconds (text)
  (multiple-value-bind (value end)
      (ignore-errors
        (with-standard-io-syntax
          (let ((*read-eval* nil))
            (read-from-string text))))
    (unless (and (realp value) (not (minusp value))
                 (every (lambda (char) (member char '(#\Space #\Tab #\Newline #\Return #\Page)))
                        (subseq text end)))
      (usage-fail "--wait needs a non-negative number of seconds, not ~A" text))
    value))

(defun check-validate-request (options)
  (required-option options :terminal)
  (required-option options :standard)
  (when (and (getf options :no-wait) (getf options :wait))
    (usage-fail "--no-wait and --wait cannot be combined"))
  (when (getf options :timeout) (parse-seconds (getf options :timeout)))
  (when (getf options :max-level) (parse-max-level (getf options :max-level)))
  (when (getf options :out)
    (let ((directory (uiop:ensure-directory-pathname (user-pathname (getf options :out)))))
      (when (probe-file directory)
        (usage-fail "ttest dev writes each run's results into a new directory of its own; ~A already exists"
                    (uiop:native-namestring directory)))
      (check-dev-scratch-location directory "results")))
  (when (getf options :baseline)
    (let ((path (user-pathname (getf options :baseline))))
      (unless (uiop:file-exists-p path) (usage-fail "--baseline does not exist: ~A" path))
      (when (equal "json" (pathname-type path)) (check-read-baseline-json path))))
  (cond ((getf options :no-wait) nil)
        ((getf options :wait) (check-wait-seconds (getf options :wait)))
        (t 1200)))

(defun command-check (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :flags '("include-draft" "child" "visual" "no-wait")
                                 :options '("terminal" "standard" "subject" "out" "baseline" "max-level" "timeout"
                                            "job" "e2e-plan" "control" "wait" "program")
                                 :repeated-options '("case"))
    (expect-positionals positionals 0 "check")
    (cond ((getf options :job)
           (unless (= 2 (length options)) (usage-fail "the internal check job takes no public options"))
           (load-quietly "ttest/e2e")
           (check-internal-job (getf options :job)))
          ((getf options :child)
           (unless (and (every (lambda (key) (getf options key)) '(:e2e-plan :control :out :subject :standard))
                        (notany (lambda (key) (getf options key)) '(:terminal :baseline :timeout :case :no-wait :wait :program)))
             (usage-fail "the internal check child takes its plan, control socket, output, subject and standard"))
           (load-quietly "ttest/e2e")
           (check-internal-child options))
          ((some (lambda (key) (getf options key)) '(:e2e-plan :control))
           (usage-fail "--e2e-plan and --control belong to the internal check child"))
          (t
           (let ((wait (check-validate-request options)))
             (when (getf options :program) (load-quietly "ttest/e2e"))
             (flet ((dispatch ()
                      (or (check-dispatch arguments wait)
                          (progn
                            (unless (getf options :program) (load-quietly "ttest/e2e"))
                            (check-command-leased options)))))
               (if (and (getf options :program) (not (uiop:getenv "TTEST_CHECK_DISPATCHED")))
                   (call-with-check-program options #'dispatch)
                   (dispatch))))))))

(register-command "check" 'command-check :usage *check-usage*)
(register-command "e2e" 'command-e2e-guarded)
