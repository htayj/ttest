;;; Emit the full Cartesian product before checking adapter capabilities.
;;; One row for every case, including configuration exclusions and cases
;;; for which the adapter has no admitted key. No result tree is required.
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:getcwd)))
(let ((*standard-output* (make-broadcast-stream)))
  (asdf:load-system "ttest/e2e"))
(in-package #:ttest)

(defun matrix-plan-target (catalog subject id definitions)
  (let* ((adapter (matrix-route subject))
         (controller (gethash adapter *e2e-adapters*))
         (version (resolve-subject-version catalog subject))
         (scopes (bound-resolution catalog subject id))
         (memo (make-id-table))
         (seen (make-id-table)))
    (dolist (entry (matrix-entries catalog subject id))
      (let* ((behaviour (resolved-behaviour entry))
             (excluded (matrix-inapplicable-reason entry subject version))
             (group (matrix-case-group entry scopes memo definitions)))
        (loop for case in (resolved-tests entry)
              for pin in (matrix-case-pins entry definitions) do
          (let* ((test (ttest-case-id case))
                 (steps (case-steps case))
                 (keys (case-key-stimuli case))
                 (plan (list :id test :key-stimuli keys
                             :escape-hold (some (lambda (key) (member (fourth key) '(:hold-on :hold-off))) keys)
                             :extended-key-stimuli (case-extended-key-stimuli case)))
                 (isolation (e2e-session-isolation case behaviour plan adapter))
                 (key-gap (and controller
                               (first (e2e-key-stimulus-problems
                                       adapter (list plan)
                                       :isolated-shortcut (eq isolation :isolated-shortcut))))))
            (when (gethash test seen)
              (error "Duplicate case ~A on ~A ~A" test (subject-id subject) id))
            (setf (gethash test seen) t)
            (matrix-tsv (subject-id subject) (if (eq adapter :telnet)
                                                (getf (subject-config subject) :e2e-adapter) adapter)
                        (standard-role catalog id) id
                        (behaviour-id behaviour) test (getf pin :source-hash)
                        group excluded (getf key-gap :key)
                        isolation
                        (cond (keys :key) ((check-tree-has-head-p :input steps) :input))
                        (cond ((or (check-tree-has-head-p :glyph steps)
                                   (check-tree-has-head-p :glyph-scaled steps)) :glyph)
                              ((some (lambda (step) (and (eq (car step) :snapshot)
                                                         (getf (cdr step) :animation))) steps) :animation)
                              ((demo-case-p case) :demo))
                        (when (matrix-required-row entry test) :rows)
                        (format nil "~{~A~^,~}" (behaviour-assumes behaviour))
                        (or (resolved-overridden-in entry) (behaviour-home behaviour))
                        (adapter-case-acquisition adapter case isolation :subject-id (subject-id subject) :entry entry)
                        (standard-session-profile adapter))))))
    (unless (plusp (hash-table-count seen))
      (error "Empty matrix selection ~A ~A" (subject-id subject) id))))

(let* ((catalog (load-catalog))
       (definitions (make-id-table))
       (requested (rest sb-ext:*posix-argv*))
       (subjects (if requested (mapcar (lambda (id) (find-subject catalog id)) requested)
                     (matrix-subjects catalog))))
  (matrix-tsv "subject" "adapter" "matrix" "standard" "behaviour" "case" "source" "group"
              "inapplicable" "unmapped_key" "isolation" "input" "visual" "family" "assumes" "origin"
              "acquisition" "default_profile")
  (dolist (subject subjects)
    (unless (matrix-targets subject)
      (error "No overview route for ~A" (subject-id subject)))
    (dolist (target (matrix-targets subject))
      (matrix-plan-target catalog subject target definitions))))
