;;; A row for every selection, including missing and inapplicable cases.
;;; Use the report reader so that all normal admission and bundle checks run.
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:getcwd)))
(let ((*standard-output* (make-broadcast-stream)))
  (asdf:load-system "ttest/e2e"))
(in-package #:ttest)

(let* ((args (rest sb-ext:*posix-argv*))
       (summary (member "--summary" args :test #'equal))
       (open-only (member "--open-only" args :test #'equal))
       (recorded (member "--require-recorded" args :test #'equal))
       (strict (member "--require-complete" args :test #'equal))
       (root (uiop:getcwd)) (catalog (load-catalog root)))
  (when (set-difference args '("--summary" "--open-only" "--require-complete" "--require-recorded") :test #'equal)
    (format *error-output* "Usage: sbcl --script scripts/matrix-coverage.lisp [--summary] [--open-only] [--require-complete] [--require-recorded]~%")
    (sb-ext:exit :code 2))
  (unless summary
    (matrix-tsv "subject" "standard" "case" "source" "group" "state" "outcome"
                "kind" "recorded_standard" "run" "path" "reason" "paired_row"))
  (let ((cells
          (audit-matrices
           catalog root
           (unless summary
             (lambda (target entry test state reason source)
               (when (or (not open-only) (member state *matrix-open-states*))
                 (matrix-tsv
                  (subject-id (matrix-target-subject target)) (matrix-target-standard target)
                  test (getf (gethash test (matrix-target-pins target)) :source-hash)
                  (third (matrix-group-key target entry test)) state
                  (when source (matrix-observation-outcome source))
                  (when source (matrix-observation-kind source))
                  (when source (matrix-observation-standard source))
                  (when source (matrix-observation-run source))
                  (when source (root-relative (matrix-observation-path source) root))
                  (census-field (or reason (when source (matrix-observation-reason source))))
                  (when (and source (matrix-observation-paired-row source)) "yes"))))))))
    (when summary
      (let ((fields '(:subject :standard :selected :inapplicable :not-applicable :executed :shared
                      :passed :failed :unsupported :unobservable :refused :visual :unobserved :prerequisite :missing :error)))
        (apply #'matrix-tsv (append fields '(:applicable :open)))
        (dolist (cell cells)
          (when (or (not open-only) (plusp (matrix-open-count cell)))
            (apply #'matrix-tsv (append (loop for field in fields collect (getf cell field))
                                        (list (matrix-applicable cell) (matrix-open-count cell))))))))
    (multiple-value-bind (applicable complete covered excluded) (matrix-comparison-counts cells)
      (format *error-output* "~D pairs~%~D with applicable cases~%~D with no applicable cases~%~D complete~%~D with all cases recorded~%"
              (length cells) applicable excluded complete covered)
      (dolist (key '(:selected :inapplicable :executed :shared :passed :failed :unsupported :unobservable
                     :refused :visual :unobserved :prerequisite :not-applicable :error :missing))
        (format *error-output* "~(~A~) ~D~%" key (loop for cell in cells sum (getf cell key))))
      (when (or (and strict (or (zerop applicable) (< complete applicable)))
                (and recorded (or (zerop applicable) (< covered applicable))))
        (sb-ext:exit :code 1)))))
