(in-package #:ttest)

(define-condition usage-error (ttest-error) ())

(defparameter *usage*
  "usage: ttest run --standard ID --subject ID [--include-draft] [--no-probe] [--out PATH]
                 [--known PATH] [--backend tty|ghostty-vt] [--tty PATH] [--timeout SECONDS]
       ttest validate
       ttest index ID | --graph ID | --snapshot [--file PATH] | --diff [--file PATH]
       ttest score RUN-PATH [--known PATH] [--format text|markdown]
       ttest known RUN-PATH [--out PATH]")

(defun usage-fail (control &rest arguments)
  (error 'usage-error :message (apply #'format nil control arguments)))

(defun option-keyword (name)
  (intern (string-upcase name) '#:keyword))

(defun parse-arguments (arguments &key flags options)
  (let ((positionals '())
        (plist '()))
    (loop while arguments
          do (let ((argument (pop arguments)))
               (cond ((not (and (> (length argument) 2) (string= "--" argument :end2 2)))
                      (push argument positionals))
                     ((member (subseq argument 2) flags :test #'string=)
                      (setf (getf plist (option-keyword (subseq argument 2))) t))
                     ((member (subseq argument 2) options :test #'string=)
                      (unless arguments
                        (usage-fail "~A needs a value" argument))
                      (setf (getf plist (option-keyword (subseq argument 2))) (pop arguments)))
                     (t (usage-fail "unknown option ~A" argument)))))
    (values (nreverse positionals) plist)))

(defun required-option (plist key)
  (or (getf plist key)
      (usage-fail "--~(~A~) is required" key)))

(defun expect-positionals (positionals count command)
  (unless (= count (length positionals))
    (usage-fail "ttest ~A takes ~D argument~:P, not ~{~S~^ ~}" command count positionals)))

(defun user-pathname (namestring)
  (merge-pathnames (uiop:parse-native-namestring namestring) (uiop:getcwd)))

(defun sibling-pathname (pathname suffix)
  (uiop:parse-native-namestring (concatenate 'string (uiop:native-namestring pathname) suffix)))

(defun write-text-file (pathname text)
  (ensure-directories-exist pathname)
  (with-open-file (stream pathname :direction :output :if-exists :supersede
                                   :external-format :utf-8)
    (write-string text stream))
  pathname)

(defun scorecard-text (score)
  (with-output-to-string (stream)
    (print-scorecard score stream)))

(defun scorecard-markdown (score)
  (with-output-to-string (stream)
    (print-markdown-scorecard score stream)))

(defun scorecard-printer (format-name)
  (cond ((or (null format-name) (string= format-name "text")) #'print-scorecard)
        ((member format-name '("markdown" "md") :test #'string=) #'print-markdown-scorecard)
        (t (usage-fail "--format must be text or markdown, not ~A" format-name))))

(defun score-with-known (run catalog known)
  (let ((score (score-run run catalog)))
    (if known
        (append score (list :known-mismatches (compare-known run known)))
        score)))

(defun ratchet-exit-code (score)
  (if (getf score :known-mismatches) 1 0))

(defun parse-seconds (text)
  (let ((value (ignore-errors
                (with-standard-io-syntax
                  (let ((*read-eval* nil))
                    (read-from-string text))))))
    (unless (and (realp value) (plusp value))
      (usage-fail "--timeout needs a positive number of seconds, not ~A" text))
    value))

(defun load-quietly (system)
  (let ((*standard-output* (make-broadcast-stream)))
    (asdf:load-system system)))

(defun library-geometry-initargs (subject)
  (destructuring-bind (&optional (rows 24) (cols 80)) (getf (subject-config subject) :geometry)
    (list :rows rows :cols cols)))

(defparameter *backends* '("tty" "ghostty-vt"))

(defun run-backend-name (subject options)
  (let* ((declared (catalog-id (getf (subject-config subject) :backend :tty)))
         (backend (or (getf options :backend) declared)))
    (unless (member backend *backends* :test #'string=)
      (usage-fail "--backend must be ~{~A~^ or ~}, not ~A" *backends* backend))
    (unless (string= backend declared)
      (usage-fail "subject ~A runs on the ~A backend; --backend ~A would file another terminal's results under it"
                  (subject-id subject) declared backend))
    (when (and (getf options :tty) (string/= backend "tty"))
      (usage-fail "--tty goes with the tty backend, not ~A" backend))
    backend))

(defun backend-transport (catalog options)
  (let* ((subject (find-subject catalog (getf options :subject)))
         (backend (run-backend-name subject options)))
    (cond ((string= backend "tty")
           (values (make-instance 'tty-transport :path (getf options :tty "/dev/tty")) :tty))
          ((string= backend "ghostty-vt")
           (load-quietly "ttest/ghostty-vt")
           (values (apply #'make-instance (find-class 'ghostty-vt-transport)
                          (library-geometry-initargs subject))
                   :ghostty-vt)))))

(defun perform-run (catalog options run-id timeout)
  (let* ((root (catalog-root catalog))
         (standard (find-standard catalog (getf options :standard)))
         (versions (catalog-versions catalog))
         (nixpkgs (or (locked-nixpkgs-revision root)
                      (and versions (versions-nixpkgs versions))))
         (catalog-rev (catalog-revision root)))
    (multiple-value-bind (unopened backend) (backend-transport catalog options)
      (with-transport (transport unopened)
        (let ((run (run-standard catalog (getf options :subject) (standard-id standard)
                                 (apply #'make-instance 'session
                                        :transport transport
                                        :encoding (find-encoding (standard-encoding standard))
                                        (and timeout (list :timeout timeout)))
                                 :include-draft (getf options :include-draft)
                                 :no-probe (getf options :no-probe)
                                 :run-id run-id
                                 :nixpkgs nixpkgs
                                 :catalog-rev catalog-rev)))
          (setf (run-backend run) backend)
          run)))))

(defun call-with-error-file (pathname function)
  (handler-bind ((serious-condition
                   (lambda (condition)
                     (ignore-errors
                      (write-text-file (sibling-pathname pathname ".error.txt")
                                       (format nil "~A~%" condition))))))
    (funcall function)))

(defun command-run (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :flags '("include-draft" "no-probe")
                                 :options '("standard" "subject" "out" "known" "backend" "tty"
                                            "timeout"))
    (expect-positionals positionals 0 "run")
    (let* ((standard-id (required-option options :standard))
           (subject-id (required-option options :subject))
           (timeout (and (getf options :timeout) (parse-seconds (getf options :timeout))))
           (run-id (make-run-id))
           (out (if (getf options :out)
                    (user-pathname (getf options :out))
                    (default-run-pathname (system-root) (catalog-id subject-id) run-id))))
      (call-with-error-file
       out
       (lambda ()
         (let ((catalog (check-catalog (load-catalog)))
               (known (and (getf options :known)
                           (read-known (user-pathname (getf options :known))))))
           (find-subject catalog subject-id)
           (find-standard catalog standard-id)
           (let* ((run (perform-run catalog options run-id timeout))
                  (score (score-with-known run catalog known))
                  (card (scorecard-text score)))
             (write-run run out)
             (write-text-file (sibling-pathname out ".card.txt") card)
             (write-text-file (sibling-pathname out ".card.md") (scorecard-markdown score))
             (write-string card)
             0)))))))

(defun print-problem (problem stream)
  (format stream "~(~A~): ~@[~A: ~]~A~%"
          (problem-severity problem) (problem-where problem) (problem-message problem)))

(defun command-validate (arguments)
  (expect-positionals arguments 0 "validate")
  (let* ((problems (validate-catalog (load-catalog)))
         (errors (count :error problems :key #'problem-severity)))
    (dolist (problem problems)
      (print-problem problem *standard-output*))
    (format t "catalog: ~D error~:P, ~D warning~:P~%" errors (- (length problems) errors))
    (if (zerop errors) 0 1)))

(defun print-resolved (entry stream)
  (let ((behaviour (resolved-behaviour entry))
        (context (resolved-context entry)))
    (format stream "~A  [~(~A~), ~D test~:P]~%    via ~{~A~^ > ~}~%"
            (behaviour-id behaviour) (behaviour-status behaviour)
            (length (resolved-tests entry)) (resolved-provenance entry))
    (when (resolved-overridden-in entry)
      (format stream "    overridden in ~A~%" (resolved-overridden-in entry)))
    (when context
      (format stream "    under ~(~S~) from the edge to ~A~%" (edge-under context) (edge-target context)))))

(defun print-effective-set (catalog id)
  (let ((entries (effective-behaviours catalog id)))
    (format t "eff(~A): ~D behaviour~:P~%linearisation: ~{~A~^ ~}~%~%"
            id (length entries) (linearize catalog id))
    (dolist (entry entries)
      (print-resolved entry *standard-output*))))

(defun command-index (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :flags '("snapshot" "diff") :options '("graph" "file"))
    (let ((modes (count-if (lambda (key) (getf options key)) '(:graph :snapshot :diff)))
          (catalog (load-catalog))
          (file (if (getf options :file)
                    (user-pathname (getf options :file))
                    (default-index-snapshot-pathname (system-root)))))
      (when (> modes 1)
        (usage-fail "ttest index takes one of --graph, --snapshot and --diff"))
      (when (and (getf options :file) (not (or (getf options :snapshot) (getf options :diff))))
        (usage-fail "--file goes with --snapshot or --diff"))
      (expect-positionals positionals (if (plusp modes) 0 1) "index")
      (cond ((getf options :graph)
             (print-includes-tree catalog (catalog-id (getf options :graph)) *standard-output*))
            ((getf options :snapshot)
             (let ((entries (index-snapshot-entries (check-catalog catalog))))
               (write-index-snapshot entries file
                                     :taken (utc-timestamp)
                                     :catalog-rev (catalog-revision (system-root)))
               (format t "~A: ~D standards, ~D effective-set entries~%"
                       (uiop:native-namestring file) (length entries)
                       (reduce #'+ entries :key (lambda (entry) (length (rest entry)))))))
            ((getf options :diff)
             (multiple-value-bind (old plist) (read-index-snapshot file)
               (print-index-diff (index-diff old (index-snapshot-entries (check-catalog catalog)))
                                 *standard-output* :snapshot-plist plist)))
            (t (print-effective-set catalog (catalog-id (first positionals)))))
      0)))

(defun command-score (arguments)
  (multiple-value-bind (positionals options) (parse-arguments arguments :options '("known" "format"))
    (expect-positionals positionals 1 "score")
    (let* ((printer (scorecard-printer (getf options :format)))
           (run (read-run (user-pathname (first positionals))))
           (known (and (getf options :known) (read-known (user-pathname (getf options :known)))))
           (score (score-with-known run (load-catalog) known)))
      (funcall printer score *standard-output*)
      (ratchet-exit-code score))))

(defun command-known (arguments)
  (multiple-value-bind (positionals options) (parse-arguments arguments :options '("out"))
    (expect-positionals positionals 1 "known")
    (let* ((run (read-run (user-pathname (first positionals))))
           (out (if (getf options :out)
                    (user-pathname (getf options :out))
                    (merge-pathnames (make-pathname :directory (list :relative "results"
                                                                     (run-subject run))
                                                    :name "known" :type "lisp")
                                     (system-root))))
           (previous (and (probe-file out) (read-known out)))
           (known (known-from-run run previous)))
      (write-known known out)
      (format t "~A: ~D known gap~:P~%" (uiop:native-namestring out) (length (known-entries known)))
      0)))

(defun dispatch-command (argv)
  (let ((command (first argv))
        (arguments (rest argv)))
    (cond ((or (null command) (member command '("help" "--help" "-h") :test #'string=))
           (format t "~A~%" *usage*)
           0)
          ((string= command "run") (command-run arguments))
          ((string= command "validate") (command-validate arguments))
          ((string= command "index") (command-index arguments))
          ((string= command "score") (command-score arguments))
          ((string= command "known") (command-known arguments))
          (t (usage-fail "unknown command ~A" command)))))

(defun abort-on-signal (signal info context)
  (declare (ignore info context))
  (error 'run-aborted :message (format nil "signal ~D arrived; the run was abandoned" signal)))

(defun main (argv)
  (handler-case (dispatch-command argv)
    (usage-error (condition)
      (format *error-output* "ttest: ~A~%~A~%" condition *usage*)
      2)
    (serious-condition (condition)
      (format *error-output* "ttest: ~A~%" condition)
      2)))

(defun script-main (argv)
  (dolist (signal (list sb-unix:sigint sb-unix:sigterm sb-unix:sighup))
    (sb-sys:enable-interrupt signal #'abort-on-signal))
  (main argv))
