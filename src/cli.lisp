(in-package #:ttest)

(define-condition usage-error (ttest-error) ())

(defparameter *usage*
  "usage: ttest run --standard ID --subject ID [--include-draft] [--no-probe] [--out PATH]
                 [--known PATH] [--backend tty|ghostty-vt] [--tty PATH] [--timeout SECONDS]
                 [--max-level 1-5]
       ttest e2e-baseline --from RUN --repeat RUN --review FILE --test ID --snapshot NAME
                          --region TOP,LEFT,BOTTOM,RIGHT --site DIR [--method rgba-exact|palette-cells]
       ttest validate
       ttest index ID | --graph ID | --snapshot [--file PATH] | --diff [--file PATH] | --reference ID
       ttest functions [NAME] | --check-deltas | --behaviours NAME
       ttest verify [--standard ID] | --stale | --from-runs RUN-PATH…
       ttest score RUN-PATH [--known PATH] [--format text|markdown]
       ttest known RUN-PATH [--out PATH]
       ttest library [--out DIR] [--import-exemplars RUN-PATH --site DIR]
       ttest report [--out PATH]   (also rewrites each run's .card.md beside PATH)
       ttest prune-runs [--delete] (dry run by default)
       ttest site [--out DIR]     (the public HTML scorecard site; default _site/)")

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

(defun scorecard-markdown (score &key card-directory)
  (with-output-to-string (stream)
    (print-markdown-scorecard score stream :card-directory card-directory)))

(defun scorecard-printer (format-name &optional card-directory)
  (cond ((or (null format-name) (string= format-name "text")) #'print-scorecard)
        ((member format-name '("markdown" "md") :test #'string=)
         (lambda (score stream)
           (print-markdown-scorecard score stream :card-directory card-directory)))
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

(defun parse-max-level (text)
  (let ((value (and text (every #'digit-char-p text) (plusp (length text)) (parse-integer text))))
    (unless (and value (<= 1 value 5))
      (usage-fail "--max-level needs a DEC level from 1 to 5, not ~A" text))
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

(defun perform-run (catalog options run-id timeout out)
  (let* ((root (catalog-root catalog))
         (standard (find-standard catalog (getf options :standard)))
         (versions (catalog-versions catalog))
         (nixpkgs (or (locked-nixpkgs-revision root)
                      (and versions (versions-nixpkgs versions))))
         (catalog-rev (catalog-revision root))
         (capture (environment-capture out)))
    (multiple-value-bind (unopened backend) (backend-transport catalog options)
      (with-transport (transport unopened)
        (let ((run (run-standard catalog (getf options :subject) (standard-id standard)
                                 (apply #'make-instance 'session
                                        :transport transport
                                        :capture capture
                                        :encoding (find-encoding (standard-encoding standard))
                                        (and timeout (list :timeout timeout)))
                                 :include-draft (getf options :include-draft)
                                 :no-probe (getf options :no-probe)
                                 :max-level (getf options :max-level)
                                 :run-id run-id
                                 :nixpkgs nixpkgs
                                 :catalog-rev catalog-rev)))
          (setf (run-backend run) backend
                (run-capture-command run) (and (eq backend :tty)
                                               (provenance-capture-command (capture-command capture)
                                                                           root)))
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
                                            "timeout" "max-level"))
    (expect-positionals positionals 0 "run")
    (when (getf options :max-level)
      (setf (getf options :max-level) (parse-max-level (getf options :max-level))))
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
           (let* ((run (perform-run catalog options run-id timeout out))
                  (score (score-with-known run catalog known))
                  (card (scorecard-text score)))
             (write-run run out)
             (write-text-file (sibling-pathname out ".card.txt") card)
             (write-text-file (sibling-pathname out ".card.md")
                              (scorecard-markdown score :card-directory
                                                  (uiop:pathname-directory-pathname out)))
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
      (parse-arguments arguments :flags '("snapshot" "diff") :options '("graph" "file" "reference"))
    (when (getf options :reference)
      (expect-positionals positionals 0 "index --reference")
      (let ((standard (find-standard (load-catalog) (getf options :reference))))
        (unless (reference-plan standard)
          (usage-fail "~A has no :reference-impl in standards/index.lisp" (standard-id standard)))
        (print-reference-plan standard *standard-output*)
        (return-from command-index 0)))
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
    (let* ((run-path (user-pathname (first positionals)))
           (printer (scorecard-printer (getf options :format)
                                       (uiop:pathname-directory-pathname run-path)))
           (run (read-run run-path))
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

(defun print-imports (imports stream)
  (dolist (import imports)
    (format stream "~A~@[ in ~A~]: ~:[~A~;~:*~{~A~^, ~}~*~]~{ (missing ~A)~}~%"
            (getf import :behaviour) (getf import :override-in)
            (mapcar (lambda (item) (getf item :path)) (getf import :files))
            (or (getf import :problem) "no files")
            (getf import :missing)))
  (format stream "~D exemplar~:P imported~%" (imported-count imports)))

(defun imported-count (imports)
  (count-if (lambda (import) (getf import :files)) imports))

(defun import-exit-code (imports)
  (if (or (some #'import-problem-p imports) (zerop (imported-count imports))) 1 0))

(defun command-library (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :options '("out" "import-exemplars" "site"))
    (expect-positionals positionals 0 "library")
    (let* ((root (system-root))
           (catalog (load-catalog root))
           (out (truename (ensure-directories-exist
                           (uiop:ensure-directory-pathname
                            (if (getf options :out)
                                (user-pathname (getf options :out))
                                (merge-pathnames "library/" root))))))
           (importing (getf options :import-exemplars))
           (imports (and importing
                         (import-exemplars-with-storage
                          catalog (user-pathname importing) out root
                          (user-pathname (required-option options :site))))))
      (when importing
        (print-imports imports *standard-output*))
      (multiple-value-bind (written stale) (write-library catalog root out)
        (format t "~A: ~D page~:P written~%" (uiop:native-namestring out) (length written))
        (dolist (page stale)
          (format t "stale: ~A is no longer generated~%" page)))
      (let ((missing (missing-media catalog root out)))
        (dolist (path missing)
          (format t "missing: ~A is referenced but not on disk~%" path))
        (if (or missing (and importing (= 1 (import-exit-code imports)))) 1 0)))))

(defun parse-golden-region (text)
  (let ((coordinates (mapcar (lambda (part)
                              (and (plusp (length part)) (every #'digit-char-p part)
                                   (parse-integer part)))
                            (uiop:split-string text :separator ","))))
    (unless (and (= 4 (length coordinates))
                 (every (lambda (value) (typep value '(integer 1 65536))) coordinates)
                 (<= (first coordinates) (third coordinates))
                 (<= (second coordinates) (fourth coordinates)))
      (usage-fail "--region requires ordered positive TOP,LEFT,BOTTOM,RIGHT cell coordinates"))
    (cons :cells coordinates)))

(defun prospective-storage-admission (inventory candidates)
  (unless (and (hash-table-p inventory)
               (eql 1 (gethash "schema" inventory))
               (vectorp (gethash "oversized_files" inventory))
               (zerop (length (gethash "oversized_files" inventory))))
    (error 'ttest-error :message "Strict media inventory failed; oversized or missing inventory data"))
  (let ((new (gethash "new_unique_bytes" inventory))
        (site-bytes (gethash "site_bytes" inventory))
        (seen nil))
    (check-storage-admission new site-bytes)
    (dolist (candidate candidates)
      (check-media-budget candidate (intern (string-upcase (or (pathname-type candidate) "")) :keyword))
      (let ((hash (media-sha256 candidate))
            (size (with-open-file (stream candidate :element-type 'octet) (file-length stream))))
        (unless (member hash seen :test #'equal)
          (push hash seen)
          (unless (find hash (gethash "files" inventory)
                        :key (lambda (file) (gethash "sha256" file)) :test #'equal)
            (incf new size))
          (incf site-bytes size))))
    (check-storage-admission new site-bytes)
    (list :new-unique-bytes new :site-bytes site-bytes)))

(defun measured-storage-admission (root site candidates)
  (let* ((tools (system-root))
         (text (uiop:run-program
                (list "python3" "-I" (namestring (merge-pathnames "scripts/evidence-inventory.py" tools))
                      "--root" (namestring root) "--site" (namestring site)
                      "--baseline" (namestring (merge-pathnames "scripts/evidence-baseline.json" tools))
                      "--check")
                :output :string :error-output *error-output*)))
    (prospective-storage-admission (com.inuoe.jzon:parse text)
                                   (if (listp candidates) candidates (list candidates)))))

(defun import-exemplars-with-storage (catalog path library root site)
  (let* ((run (read-run path))
         (directory (uiop:pathname-directory-pathname path))
         (candidates (loop for result in (run-results run)
                           append (loop for item in (result-evidence result)
                                        append (cons (checked-media-path directory (getf item :path) (getf item :sha256))
                                                     (when (getf item :poster)
                                                       (list (checked-media-path directory (getf item :poster)))))))))
    (import-exemplars catalog path library
                      :storage-admission (measured-storage-admission root site candidates))))

(defun check-baseline-run-completion (path run)
  (validate-run-completion path run))

(defun command-e2e-baseline (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :options '("from" "repeat" "review" "test" "snapshot" "region" "method" "site"))
    (expect-positionals positionals 0 "e2e-baseline")
    (let* ((from (user-pathname (required-option options :from)))
           (repeat (user-pathname (required-option options :repeat)))
           (review (user-pathname (required-option options :review)))
           (test (required-option options :test))
           (snapshot (required-option options :snapshot))
           (region (parse-golden-region (required-option options :region)))
           (site (user-pathname (required-option options :site)))
           (method (getf options :method "rgba-exact")))
      (unless (member method '("rgba-exact" "palette-cells") :test #'equal)
        (usage-fail "--method must be rgba-exact or palette-cells"))
      (let* ((run (read-run from)) (other (read-run repeat))
             (item (paired-static-evidence run test snapshot)))
        (check-baseline-run-completion from run)
        (check-baseline-run-completion repeat other)
        (unless item (usage-fail "No independently paired static capture for the selected test/snapshot"))
        (let* ((source (checked-media-path (uiop:pathname-directory-pathname from)
                                           (getf item :path) (getf item :sha256)))
               (root (system-root))
               (admission (measured-storage-admission root site source))
               (path (import-regression-baseline from repeat review (merge-pathnames "goldens/" root)
                                                :test-id test :snapshot snapshot :region region
                                                :method (option-keyword method) :storage-admission admission)))
          (format t "Regression baseline: ~A~%" (namestring path))
          0)))))

(defun known-pathname-for (root subject-id standard-id)
  (merge-pathnames (make-pathname :directory (list :relative "results" subject-id)
                                  :name (format nil "known-~A" standard-id) :type "lisp")
                   root))

(defun rewrite-cards (catalog root out-directory)
  (loop for path in (run-pathnames root)
        for run = (read-run path)
        for known-path = (probe-file (known-pathname-for root (run-subject run) (run-standard-id run)))
        for score = (score-with-known run catalog (and known-path (read-known known-path)))
        for card = (merge-pathnames (uiop:parse-unix-namestring
                                     (root-relative (sibling-pathname path ".card.md") root))
                                    out-directory)
        do (write-text-file card (scorecard-markdown score :card-directory
                                                     (uiop:pathname-directory-pathname path)))
        collect card))

(defun command-report (arguments)
  (multiple-value-bind (positionals options) (parse-arguments arguments :options '("out"))
    (expect-positionals positionals 0 "report")
    (let* ((root (system-root))
           (out (if (getf options :out)
                    (user-pathname (getf options :out))
                    (merge-pathnames "README.md" root))))
      (let ((catalog (load-catalog root)))
        (write-text-file out (readme-text catalog root))
        (format t "~A written~%" (uiop:native-namestring out))
        (format t "~D scorecard~:P rewritten~%"
                (length (rewrite-cards catalog root (uiop:pathname-directory-pathname out)))))
      0)))

(defun command-site (arguments)
  (multiple-value-bind (positionals options) (parse-arguments arguments :options '("out"))
    (expect-positionals positionals 0 "site")
    (let* ((root (system-root))
           (out (uiop:ensure-directory-pathname
                 (if (getf options :out)
                     (user-pathname (getf options :out))
                     (merge-pathnames "_site/" root)))))
      (multiple-value-bind (pages files commit) (write-site (load-catalog root) root out)
        (let ((html (count-if (lambda (path) (uiop:string-suffix-p path ".html")) pages)))
          (format t "~A: ~D page~:P and ~D other file~:P written from commit ~A~%"
                  (uiop:native-namestring out) html (+ (length files) (- (length pages) html)) commit)))
      0)))

(defun command-functions (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :flags '("check-deltas") :options '("behaviours"))
    (let ((catalog (load-catalog)))
      (cond ((getf options :check-deltas)
             (expect-positionals positionals 0 "functions --check-deltas")
             (print-function-deltas catalog *standard-output*)
             0)
            ((getf options :behaviours)
             (expect-positionals positionals 0 "functions --behaviours")
             (if (print-function-behaviours catalog (getf options :behaviours) *standard-output*) 0 1))
            ((= 1 (length positionals))
             (let ((entry (or (registry-entry catalog (first positionals))
                              (registry-alias-owner catalog (first positionals)))))
               (cond (entry
                      (print-function-entry entry *standard-output*)
                      (format t "~@[  sequence ~S~%~]~@[  ~A~%~]  sources ~S~%"
                              (control-function-sequence entry) (control-function-notes entry)
                              (control-function-sources entry))
                      0)
                     (t (format t "~A is not in the registry~@[; ~A~]~%" (string-upcase (first positionals))
                                (registry-suggestion catalog (first positionals)))
                        1))))
            (t
             (expect-positionals positionals 0 "functions")
             (dolist (entry (registry-entries catalog))
               (print-function-entry entry *standard-output*))
             (format t "~D function~:P in standards/functions.lisp~%"
                     (hash-table-count (catalog-functions catalog)))
             0)))))

(defun command-verify (arguments)
  (multiple-value-bind (positionals options)
      (parse-arguments arguments :flags '("stale" "from-runs") :options '("standard"))
    (let ((root (system-root)))
      (cond ((getf options :from-runs)
             (when (null positionals)
               (usage-fail "--from-runs needs one or more run files"))
             (print-reference-entries (mapcar #'user-pathname positionals) *standard-output*)
             0)
            ((getf options :stale)
             (expect-positionals positionals 0 "verify --stale")
             (let ((stale (stale-records (load-catalog root) root)))
               (loop for (behaviour standard reason) in stale
                     do (format t "~A in ~A: ~A~%" behaviour standard reason))
               (format t "~D stale reference~:P~%" (length stale))
               (if stale 1 0)))
            (t
             (expect-positionals positionals 0 "verify")
             (let* ((catalog (load-catalog root))
                    (rows (verification-rows catalog))
                    (standard (getf options :standard)))
               (when standard
                 (setf rows (remove (catalog-id standard) rows
                                    :key (lambda (row) (getf row :standard)) :test #'string/=)))
               (print-verification-rows rows *standard-output*)
               (if (some (lambda (row) (> (status-rank (getf row :status))
                                          (status-rank (getf row :supported))))
                         rows)
                   1
                   0)))))))

(defun command-prune-runs (arguments)
  (multiple-value-bind (positionals options) (parse-arguments arguments :flags '("delete"))
    (expect-positionals positionals 0 "prune-runs")
    (let ((root (system-root)))
      (prune-runs (load-catalog root) root :delete (getf options :delete)))
    0))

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
          ((string= command "library") (command-library arguments))
          ((string= command "e2e-baseline") (command-e2e-baseline arguments))
          ((string= command "report") (command-report arguments))
          ((string= command "prune-runs") (command-prune-runs arguments))
          ((string= command "site") (command-site arguments))
          ((string= command "functions") (command-functions arguments))
          ((string= command "verify") (command-verify arguments))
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
