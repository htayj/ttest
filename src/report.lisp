(in-package #:ttest)

(defparameter *evidence-labels*
  '((:gif . "animation") (:png . "screenshot") (:svg . "screen render") (:mp4 . "video") (:txt . "screen as text")))

(defun root-relative (pathname root)
  (let ((relative (uiop:subpathp pathname root)))
    (unless relative
      (error 'ttest-error :message (format nil "~A is outside ~A" pathname root)))
    (uiop:unix-namestring relative)))

(defun known-file-name-p (name)
  (or (string= name "known") (uiop:string-prefix-p "known-" name)))

(defun run-pathnames (root)
  (check-materialized-results root)
  (remove-if (lambda (path)
               (or (known-file-name-p (pathname-name path))
                   (uiop:string-suffix-p (pathname-name path) ".complete")))
             (sorted-files root "results/*/*.lisp")))

(defun newer-run-p (run path than-run than-path)
  (let ((id (or (run-id run) ""))
        (than-id (or (run-id than-run) "")))
    (or (string> id than-id)
        (and (string= id than-id)
             (string> (namestring path) (namestring than-path))))))

(defun standard-rank (catalog standard-id)
  (or (position standard-id (catalog-standard-order catalog) :test #'string=)
      (length (catalog-standard-order catalog))))

(defun read-loose-report-run (path root)
  (let ((run (read-run path)))
    (refuse-unpublishable-common-term-run run nil path root)
    (refuse-dev-run run path)))

(defun latest-runs (catalog root)
  (let ((latest (make-hash-table :test 'equal)))
    (dolist (path (run-pathnames root))
      (let* ((run (read-loose-report-run path root))
             (key (progn (refuse-dev-run run path) (cons (run-subject run) (run-standard-id run))))
             (current (gethash key latest)))
        (when (or (null current) (newer-run-p run path (car current) (cdr current)))
          (setf (gethash key latest) (cons run path)))))
    (loop for (run . path) being the hash-values of latest
          do (refuse-stale-engine-run run path root))
    (sort (loop for (run . path) being the hash-values of latest
                collect (list :run run :path path))
          (lambda (left right)
            (let ((left-run (getf left :run))
                  (right-run (getf right :run)))
              (if (string= (run-subject left-run) (run-subject right-run))
                  (< (standard-rank catalog (run-standard-id left-run))
                     (standard-rank catalog (run-standard-id right-run)))
                  (string< (run-subject left-run) (run-subject right-run))))))))

(defun run-artifact-base (path root)
  (let* ((relative (root-relative path root))
         (marker (search ".lisp" relative)))
    (when (and marker
               (or (= (+ marker 5) (length relative))
                   (char= #\. (char relative (+ marker 5)))))
      (subseq relative 0 (+ marker 5)))))

(defun run-prune-plan (catalog root)
  (let ((keep (make-hash-table :test 'equal))
        (groups (make-hash-table :test 'equal))
        (archived (make-hash-table :test 'equal))
        (runs (mapcar (lambda (path) (cons path (read-run path))) (run-pathnames root))))
    (labels ((retain (path)
               (when path
                 (setf (gethash (root-relative path root) keep) t))))
      (map-acquisitions root (lambda (path run repeat lane)
                               (declare (ignore lane))
                               (let ((relative (root-relative path root)))
                                 (setf (gethash (run-id run) archived) t (gethash relative archived) t
                                       (gethash relative keep) t (gethash relative groups) (list path))
                                 (when repeat (setf (gethash (run-id repeat) archived) t)))))
      (dolist (entry (latest-runs catalog root))
        (retain (getf entry :path)))
      (loop for behaviours being the hash-values of (current-result-groups catalog root)
            do (loop for (nil current nil cases) in (current-selections behaviours)
                     do (retain (getf current :path))
                        (loop for (nil . source) in cases do (retain (getf source :path)))))
      (dolist (record (catalog-verifications catalog))
        (dolist (entry (verification-record-reference record))
          (retain (run-file-for root entry))))
      (dolist (file (directory (merge-pathnames "library/**/exemplar.lisp" root)))
        (let* ((provenance (rest (first (read-data-file file))))
               (name (getf provenance :run))
               (subject (or (getf provenance :subject) (getf provenance :system))))
          (when (stringp name)
            (dolist (entry runs)
              (let ((path (car entry)) (run (cdr entry)))
                (when (or (string= name (root-relative path root))
                          (string= name (namestring path))
                          (and subject
                               (string= (catalog-id subject) (run-subject run))
                               (or (string= name (file-namestring path))
                                   (string= name (pathname-name path))
                                   (string= name (run-id run)))))
                  (retain path)))))))
      (dolist (file (directory (merge-pathnames "goldens/**/baseline.lisp" root)))
        (let ((baseline (read-golden file)))
          (dolist (name (getf baseline :source-runs))
            (unless (or (gethash name archived)
                        (some (lambda (entry)
                                (or (equal name (run-id (cdr entry)))
                                    (equal name (root-relative (car entry) root)))) runs))
              (error "Baseline provenance references a missing run; pruning refused"))
            (dolist (entry runs)
              (when (or (equal name (run-id (cdr entry)))
                        (equal name (root-relative (car entry) root)))
                (retain (car entry)))))))
      (loop with changed = t while changed
            do (setf changed nil)
               (dolist (entry runs)
                 (when (gethash (root-relative (car entry) root) keep)
                   (dolist (result (run-results (cdr entry)))
                     (dolist (item (result-evidence result))
                       (let ((name (getf (getf item :repeat) :run)))
                         (when name
                           (unless (some (lambda (candidate)
                                           (or (equal name (run-id (cdr candidate)))
                                               (equal name (root-relative (car candidate) root)))) runs)
                             (error "Replay provenance references a missing run; pruning refused"))
                           (dolist (candidate runs)
                             (when (and (or (equal name (run-id (cdr candidate)))
                                            (equal name (root-relative (car candidate) root)))
                                        (not (gethash (root-relative (car candidate) root) keep)))
                               (retain (car candidate)) (setf changed t))))))))))
      (dolist (subject-directory (uiop:subdirectories (merge-pathnames "results/" root)))
        (dolist (path (append (uiop:directory-files subject-directory)
                             (uiop:subdirectories subject-directory)))
          (let ((base (run-artifact-base path root)))
            (when (and base (not (known-file-name-p (pathname-name (pathname base)))))
              (push path (gethash base groups))))))
      (values (sort (loop for base being the hash-keys of groups
                          when (gethash base keep) collect base) #'string<)
              (sort (loop for base being the hash-keys of groups
                          unless (gethash base keep) collect base) #'string<)
              groups))))

(defun prune-runs (catalog root &key delete (stream *standard-output*))
  (multiple-value-bind (kept removed groups) (with-read-memo (run-prune-plan catalog root))
    (dolist (base kept) (format stream "keep: ~A~%" base))
    (dolist (base removed)
      (format stream "~A: ~A~%" (if delete "delete" "would delete") base)
      (when delete
        (dolist (path (gethash base groups))
          (if (uiop:directory-pathname-p path)
              (uiop:delete-directory-tree path :validate t)
              (delete-file path)))))
    (format stream "~D kept; ~D ~A~%" (length kept) (length removed)
            (if delete "deleted" "would be deleted (dry run)"))
    (values kept removed)))

(defun scored-run (catalog root entry)
  (let* ((run (getf entry :run))
         (path (getf entry :path))
         (card (sibling-pathname path ".card.md")))
    (list :run run
          :path path
          :score (score-run run catalog)
          :directory (root-relative (uiop:pathname-directory-pathname path) root)
          :card (and (probe-file card) (root-relative card root)))))

(defun scored-runs (catalog root)
  (mapcar (lambda (entry) (scored-run catalog root entry)) (latest-runs catalog root)))

(defun provisional-row (score)
  (first (getf score :provisional)))

(defun headline-row (score)
  (first (getf score :headline)))

(defun exemplar-system-id (exemplar)
  (let ((system (and (consp exemplar) (getf exemplar :system))))
    (and system (or (stringp system) (symbolp system)) (catalog-id system))))

(defun exemplar-subdirectory (behaviour-id &optional override-in)
  (format nil "~A/~@[~A/~]" behaviour-id (and override-in (override-anchor override-in))))

(defun read-exemplar-provenance (library-directory behaviour-id &optional override-in)
  (let ((file (probe-file (merge-pathnames (uiop:parse-unix-namestring
                                            (concatenate 'string
                                                         (exemplar-subdirectory behaviour-id override-in)
                                                         "exemplar.lisp"))
                                           library-directory))))
    (when file
      (let ((form (first (read-data-file file))))
        (and (consp form)
             (symbolp (first form))
             (string= (symbol-name (first form)) "EXEMPLAR")
             (rest form))))))

(defun overrides-of (catalog behaviour-id)
  (sort (loop for override in (all-overrides catalog)
              when (string= (override-of override) behaviour-id)
                collect override)
        #'< :key (lambda (override) (standard-rank catalog (override-in override)))))

(defun standard-display-name (catalog standard-id)
  (let ((standard (gethash standard-id (catalog-standards catalog))))
    (or (and standard (standard-name standard)) standard-id)))

(defun subject-display-name (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (format nil "~A~@[ ~A~]" subject-id (and subject (subject-version subject)))))

(defun subject-plain-name (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (or (and subject (subject-plain-title subject)) subject-id)))

(defun exemplar-text (library-directory behaviour-id override-in item)
  (when library-directory
    (let ((directory (merge-pathnames (uiop:parse-unix-namestring (exemplar-subdirectory behaviour-id override-in))
                                      library-directory))
          (path (getf item :path)))
      (when (probe-file (merge-pathnames (uiop:parse-unix-namestring path) directory))
        (uiop:read-file-string (checked-media-path directory path (getf item :sha256)) :external-format :utf-8)))))

(defun exemplar-media-blocks (provenance alt behaviour-id override-in &optional library-directory)
  (loop for item in (getf provenance :evidence)
        for target = (list :exemplar behaviour-id override-in (getf item :path))
        for text = (and (eq (getf item :kind) :txt)
                        (exemplar-text library-directory behaviour-id override-in item))
        collect (case (getf item :kind)
                  (:txt (if text
                            (list :details (inlines "The screen as text") text)
                            (list :paragraph (inlines (list :link target "The screen as text")))))
                  (:gif (list :image target alt :caption (inlines (animation-caption item))
                              :poster (and (getf item :poster)
                                           (list :exemplar behaviour-id override-in (getf item :poster)))))
                  ((:png :svg) (list :image target alt))
                  (:mp4 (list :video target alt))
                  (t (list :paragraph
                           (inlines (list :link target
                                          (format nil "The ~A"
                                                  (or (cdr (assoc (getf item :kind) *evidence-labels*))
                                                      "capture")))))))))

(defun exemplar-blocks (catalog spec provenance alt behaviour-id override-in &optional library-directory)
  (let ((wanted (exemplar-system-id spec))
        (captured (exemplar-system-id provenance))
        (caveat (or (and (not (getf spec :gap)) (getf provenance :render-route-caveat))
                    (getf spec :caveat) (getf provenance :caveat)))
        (outcome (getf provenance :outcome)))
    (when (and provenance
               (animated-demo-test (find-behaviour catalog behaviour-id)
                                   (find-override catalog behaviour-id override-in))
               (not (some #'verified-animation-p (getf provenance :evidence))))
      (return-from exemplar-blocks
        (list (list :paragraph (inlines "Stale exemplar: this demo requires verified animation; pending recapture. A still cannot establish blinking.")))))
    (append
     (cond ((getf spec :gap)
            (list (list :paragraph (inlines (getf spec :gap)))))
           (provenance
            (append
             (exemplar-media-blocks provenance alt behaviour-id override-in library-directory)
             (list (list :paragraph
                         (inlines "Captured on "
                                  (list :strong (format nil "~A~:[~; (stand-in)~]"
                                                        (subject-plain-name catalog captured)
                                                        (exemplar-stand-in spec)))
                                  "."))
                   (list :about (inlines "About this capture")
                         (list (inlines (list :code (subject-display-name catalog captured))
                                        " · run " (list :code (getf provenance :run))
                                        ", " (or (getf provenance :captured-at) "time not recorded")
                                        ", test " (list :code (getf provenance :test)))
                               (inlines (if (getf provenance :environment)
                                            "Capture environment recorded; paired-acquisition metadata is retained when available."
                                            "Legacy capture: rendering environment unpinned.")))))
             (when (and outcome (not (eq outcome :pass)))
               (list (list :paragraph
                           (inlines '(:strong "Warning:")
                                    (list :verbatim
                                          (format nil " this capture's test came out ~(~A~) on the original, so the picture may not show the behaviour working; it needs redoing."
                                                  outcome))))))
             (when (and wanted (string/= wanted captured))
               (list (list :paragraph
                           (inlines "The catalog now names "
                                    (list :strong (subject-plain-name catalog wanted))
                                    " as the exemplar system; this capture needs redoing."))))))
           (wanted
            (list (list :paragraph
                        (inlines "No exemplar has been captured yet; it will come from "
                                 (list :strong (subject-plain-name catalog wanted)) "."))))
           (t
            (list (list :paragraph (inlines "No exemplar system has been chosen for this behaviour yet.")))))
     (when caveat
       (list (list :paragraph (inlines '(:em "Caveat:") " " caveat)))))))

(defun citation-inlines (catalog citation)
  (if (and (consp citation) (eq (first citation) :doc))
      (let* ((id (and (second citation) (catalog-id (second citation))))
             (source (and id (gethash id (catalog-sources catalog))))
             (where (getf (cddr citation) :where)))
        (inlines (if source
                     (list :link (source-url source) (source-title source))
                     (list :code id))
                 (and source (source-edition source) (inlines ", " (source-edition source)))
                 (and where (inlines " — " where))))
      (inlines (list :code (prin1-to-string citation)))))

(defun sources-blocks (catalog sources level)
  (when (and sources (proper-list-p sources))
    (list (list :heading level (inlines "Sources"))
          (list :list (mapcar (lambda (citation) (citation-inlines catalog citation)) sources)))))

(defparameter *basis-labels*
  '((:documented "documented" "Documented: a cited passage states the rule.")
    (:observed "observed on the original" "Observed: seen on the original; not written down.")
    (:convention "test-suite convention"
     "Convention: relied on by programs and checked by a long-standing test suite; not written down.")
    (:unsupported "no support found" "Reviewed; no qualifying evidence was found for the whole rule.")
    (:disputed "sources disagree" "Reviewed; the sources disagree.")
    (:evidence-not-current "evidence not current"
     "Evidence not current: a basis was recorded, but the evidence it rests on no longer holds, so it is not counted as support.")
    (:unaudited "not yet audited"
     "Not yet audited: nobody has checked whether a document, the original or a test suite supports this.")))

(defparameter *affirmed-bases* '(:documented :observed :convention))

(defparameter *library-list-bases* '(:documented :observed :convention :unsupported :disputed))

(defun basis-label (state)
  (second (assoc state *basis-labels*)))

(defun basis-sentence (state)
  (third (assoc state *basis-labels*)))

(defun basis-small-print (catalog root behaviour-id &optional standard-id)
  (let ((state (effective-basis catalog root behaviour-id standard-id)))
    (when (member state *library-list-bases*)
      (inlines " · " (basis-label state)))))

(defun basis-counts (catalog root assertions)
  (let ((counts (loop for (state) in *basis-labels* collect (cons state 0))))
    (loop for (id . standard-id) in assertions
          do (incf (cdr (assoc (effective-basis catalog root id standard-id) counts))))
    counts))

(defun basis-counts-text (counts)
  (format nil "~{~A~^ · ~}"
          (loop for (state . n) in counts
                when (plusp n) collect (format nil "~:D ~A" n (basis-label state)))))

(defun override-assertions (catalog standard-id)
  (loop for override in (gethash standard-id (catalog-overrides catalog))
        when (own-assertion-p override)
          collect (cons (override-of override) standard-id)))

(defun catalogue-assertions (catalog)
  (append (loop for behaviour in (all-behaviours catalog)
                collect (cons (behaviour-id behaviour) nil))
          (loop for standard-id in (catalog-standard-order catalog)
                append (override-assertions catalog standard-id))))

(defun standard-assertions (catalog standard-id)
  (if (eq :compatibility (standard-role catalog standard-id))
      (handler-case (loop for entry in (effective-behaviours catalog standard-id)
                          collect (cons (behaviour-id (resolved-behaviour entry)) standard-id))
        (ttest-error () nil))
      (append (loop for behaviour in (own-behaviours catalog standard-id)
                    collect (cons (behaviour-id behaviour) nil))
              (override-assertions catalog standard-id))))

(defun run-timestamp (name)
  (and (stringp name)
       (loop for index from 10 below (- (length name) 7)
             for date = (subseq name (- index 10) index)
             when (and (char= #\T (char name index))
                       (char= #\Z (char name (+ index 7)))
                       (every (lambda (character position)
                                (if (member position '(4 7)) (char= #\- character) (digit-char-p character)))
                              date '(0 1 2 3 4 5 6 7 8 9))
                       (every #'digit-char-p (subseq name (1+ index) (+ index 7))))
               return (subseq name (- index 10) (+ index 8)))))

(defun run-name-time (name)
  (let ((stamp (run-timestamp name)))
    (if stamp
        (format nil "run of ~A ~A:~A UTC" (subseq stamp 0 10)
                (subseq stamp 11 13) (subseq stamp 13 15))
        (format nil "run ~A" name))))

(defun witness-row (root behaviour-id rows subject run)
  (let ((path (and root (run-file-for root (list :subject subject :run run)))))
    (when path
      (find-if (lambda (scored)
                 (and (equal subject (run-subject (getf scored :run)))
                      (getf scored :path)
                      (equal path (probe-file (getf scored :path)))
                      (find behaviour-id (getf (getf scored :score) :behaviours)
                            :key (lambda (entry) (getf entry :id)) :test #'equal)))
               rows))))

(defun basis-evidence-inlines (catalog root behaviour-id rows item)
  (flet ((doc (id where) (citation-inlines catalog (list :doc id :where where)))
         (said (text) (inlines ": " (quoted-text text))))
    (destructuring-bind (kind &rest args) item
      (ecase kind
        (:doc (inlines (doc (first args) (getf (rest args) :where)) (said (getf (rest args) :states))))
        (:hardware (inlines "Published observation of the hardware: "
                            (doc (getf args :doc) (getf args :where)) (said (getf args :states))))
        (:original
         (let* ((subject (catalog-id (getf args :subject)))
                (row (witness-row root behaviour-id rows subject (getf args :run)))
                (text (format nil "~A, ~A" (subject-plain-name catalog subject) (run-name-time (getf args :run)))))
           (inlines "Reference run on the original: "
                    (if row (list :link (card-target row (behaviour-anchor behaviour-id)) text) text))))
        (:suite (inlines (string-downcase (first args)) " test suite: "
                         (doc (getf (rest args) :source) (getf (rest args) :where))
                         (said (getf (rest args) :asserts))))
        (:capability
         (let ((source (catalog-id (getf (rest args) :source))))
           (inlines "Terminal capability " (list :code (first args)) " in entry "
                    (list :code (getf (rest args) :entry)) ": "
                    (doc (if (equal source "user-caps") "ncurses-user-caps-doc" source) nil))))))))

(defun basis-blocks (catalog root behaviour-id standard-id rows level)
  (multiple-value-bind (state record supported) (effective-basis catalog root behaviour-id standard-id)
    (append
     (list (list :heading level (inlines "How we know"))
           (list :paragraph (inlines (basis-sentence state))))
     (when (member state *affirmed-bases*)
       (append
        (list (list :list (loop for item in supported
                                collect (basis-evidence-inlines catalog root behaviour-id rows item))))
        (when (basis-record-notes record)
          (list (list :paragraph (inlines (basis-record-notes record)))))
        (list (list :paragraph
                    (inlines (list* :sub (verbatim "Audited ~A" (getf (basis-record-audit record) :date)))))))))))

(defun override-section-blocks (catalog behaviour override library-directory root rows)
  (let* ((in (override-in override))
         (fields (plain-fields behaviour override))
         (title (getf fields :plain-title))
         (explain (or (override-explain override) (override-description override))))
    (append
     (list (list :heading 2 (inlines "In " (standard-display-name catalog in) " " (list :sub (list :code in)))
                 :id (override-anchor in))
           (list :paragraph
                 (inlines (list :code in)
                          (if (or (override-plain-title override) (override-explain override)
                                  (override-description override))
                              " replaces this behaviour's tests and description for this standard."
                              " replaces this behaviour's tests for this standard.")
                          (list* :sub (verbatim " Status: ~A" (behaviour-status-label catalog behaviour in))))))
     (when (override-plain-title override)
       (list (list :paragraph (inlines (list :strong title)))))
     (when explain
       (list (list :paragraph (inlines explain))))
     (when (override-you-should-see override)
       (list (list :paragraph (inlines '(:strong "What you should see:") " "
                                       (override-you-should-see override)))))
     (exemplar-blocks catalog (getf fields :exemplar)
                      (read-exemplar-provenance library-directory (behaviour-id behaviour) in)
                      (format nil "~A as the original showed it" title)
                      (behaviour-id behaviour) in library-directory)
     (basis-blocks catalog root (behaviour-id behaviour) in rows 3)
     (sources-blocks catalog (override-sources override) 3))))

(defun behaviour-run-rows (behaviour-id runs)
  (loop for scored in runs
        for entry = (find behaviour-id (getf (getf scored :score) :behaviours)
                          :key (lambda (entry) (getf entry :id)) :test #'string=)
        when entry
          collect (cons scored entry)))

(defun evidence-links (scored entry)
  (loop for (result . item) in (evidence-items (getf entry :results))
        for target = (evidence-target (getf (or (case-source entry result) scored) :directory) item)
        for label = (format nil "~A ~A"
                            (or (cdr (assoc (getf item :kind) *evidence-labels*)) "capture")
                            (test-slug-text (result-test-id result)))
        unless (glyph-hidden-frame-p result item)
        collect (cond ((member (getf item :kind) *picture-evidence-kinds*)
                       (inlines (list :thumbnail target label (card-target scored (behaviour-anchor (getf entry :id))))))
                      ((member (getf item :kind) '(:txt :mp4))
                       (inlines (list :link (list :flavoured target
                                                  (card-target scored (behaviour-anchor (getf entry :id))))
                                      label)))
                      (t (inlines (list :link target label))))))

(defun card-target (scored &optional anchor)
  (let ((run (getf scored :run)))
    (cond ((getf scored :generation))
          ((getf scored :card) (list :card (run-subject run) (run-standard-id run) (getf scored :card) anchor))
          (t (list :generation (concatenate 'string (getf scored :directory) (file-namestring (getf scored :path)))
                   (run-subject run) (run-id run))))))

(defun earlier-runs-inlines (scored behaviour-id)
  (let ((earlier (getf scored :earlier)))
    (when earlier
      (inlines (list :br)
               (list* :sub (inlines "Earlier runs: "
                                    (join-inlines
                                     (loop for old in earlier
                                           collect (inlines (list :link (card-target old (behaviour-anchor behaviour-id))
                                                                  (run-id (getf old :run)))))
                                     ", ")))))))

(defun run-rows-blocks (catalog behaviour-id runs)
  (let ((rows (behaviour-run-rows behaviour-id runs)))
    (list (list :heading 2 (inlines "How scored terminals did"))
          (if (null rows)
              (list :paragraph (inlines "No whole-standard score is shown for this behaviour."))
              (list :table (mapcar #'inlines '("terminal" "scored against" "outcome" "evidence"))
                    (loop for (scored . entry) in rows
                          for run = (getf scored :run)
                          for overridden-in = (getf entry :overridden-in)
                          for levelled = (< 1 (count (butlast (library-row-key scored)) rows
                                                     :key (lambda (row) (butlast (library-row-key (car row))))
                                                     :test #'equal))
                          collect (list
                                   (inlines (list :link (card-target scored (behaviour-anchor behaviour-id))
                                                  (subject-plain-name catalog (run-subject run)))
                                            (earlier-runs-inlines scored behaviour-id))
                                   (inlines (standard-display-name catalog (run-standard-id run))
                                            (when levelled
                                              (if (run-level run)
                                                  (format nil " · capped at level ~D" (run-level run))
                                                  " · all levels"))
                                            (when overridden-in
                                              (let ((anchor (format nil "#~A" (override-anchor overridden-in))))
                                                (if (string= overridden-in (run-standard-id run))
                                                    (inlines " (scored by " (list :link anchor "its own version")
                                                             " above)")
                                                    (inlines " (scored by the "
                                                             (list :link anchor
                                                                   (standard-display-name catalog overridden-in)
                                                                   " version")
                                                             " above)")))))
                                   (entry-outcome-inlines entry)
                                   (join-inlines (evidence-links scored entry) (list :br)))))))))

(defun origin-text (origin)
  (cond ((eq origin :unverified) "unverified")
        ((and (consp origin) (eq (first origin) :disputed))
         (format nil "disputed between ~{~A~^, ~}" (rest origin)))
        (t (princ-to-string origin))))

(defun verification-freshness-block ()
  (list :paragraph
        (inlines "Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.")))

(defparameter *transport-demo-library-text*
  "This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.")

(defun behaviour-document (catalog behaviour runs library-directory
                           &optional acquisition-groups (root (catalog-root catalog)))
  (let* ((id (behaviour-id behaviour))
         (fields (plain-fields behaviour nil))
         (title (getf fields :plain-title)))
    (make-document
     :title (princ-to-string title)
     :blocks
     (append
      (list (list :heading 1 (inlines title)))
      (when (getf fields :explain)
        (list (list :paragraph (inlines (getf fields :explain)))))
      (list (list :heading 2 (inlines "What you should see"))
            (list :paragraph (inlines (or (behaviour-you-should-see behaviour)
                                          "This behaviour has no demo description yet."))))
      (when (some #'transport-demo-test-p (behaviour-tests behaviour))
        (list (list :paragraph (inlines *transport-demo-library-text*))))
      (list (list :heading 2 (inlines "The original")))
      (exemplar-blocks catalog (getf fields :exemplar)
                       (read-exemplar-provenance library-directory id)
                       (format nil "~A as the original showed it" title) id nil library-directory)
      (loop for override in (overrides-of catalog id)
            append (override-section-blocks catalog behaviour override library-directory root runs))
      (run-rows-blocks catalog id runs)
      (when acquisition-groups
        (list (list :paragraph
                    (inlines "Selected cold-run evidence: "
                             (join-inlines (loop for group in (sort (copy-list acquisition-groups) #'string<)
                                                 collect (inlines (list :link (list :acquisition group) group))) ", ")
                             ". In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately."))))
      (let* ((record (home-record catalog behaviour)) (reason (and record (verification-record-draft-reason record))))
        (when reason (list (list :paragraph (inlines (list :strong "Why this rule is still a draft:") " " reason)))))
      (basis-blocks catalog root id nil runs 2)
      (sources-blocks catalog (behaviour-sources behaviour) 2)
      (list (verification-freshness-block)
            (list :paragraph (inlines '(:link (:library) "All behaviours") " · "
                                      '(:link (:standards) "all standards")))
            (list :paragraph
                  (inlines (list* :sub
                                  (inlines (list :code id)
                                           (verbatim " · status ~A" (behaviour-status-label catalog behaviour))
                                           " · origin " (origin-text (behaviour-origin behaviour))
                                           " · home " (list :code (behaviour-home behaviour))
                                           (when (behaviour-sequences behaviour)
                                             (inlines " · sequences "
                                                      (join-inlines
                                                       (mapcar (lambda (form)
                                                                 (inlines (list :code (sequence-text form))))
                                                               (behaviour-sequences behaviour))
                                                       ", "))))))))))))

(defun behaviour-location (behaviour-id)
  (list* "library" (split-path behaviour-id)))

(defun comparison-subject-noun (standard)
  ;; Telnet tests the client that carries the connection to a remote host.
  (if (equal standard "telnet-nvt") "client" "terminal"))

(defparameter *compare-marks*
  '((:pass . "✅") (:fail . "❌") (:unsupported . "🚫") (:undecided . "❔") (:not-applicable . "➖")))

(defparameter *compare-reasons*
  '((:partial-family . "not every required step measured")
    (:observation . "an observation only")
    (:status . "rule disputed or unsettled")
    (:by-design . "cannot be checked here")
    (:blocked . "blocked by another check")
    (:not-checked-yet . "not checked yet")
    (:unobservable . "could not be observed")
    (:refused-by-policy . "refused by policy")
    (:needs-interaction . "needs a person to respond")
    (:error . "the check broke down")
    (:visual-match . "picture unchanged, not scored")
    (:visual-mismatch . "picture changed, not scored")
    (:visual-unconfirmed . "picture not comparable")))

(defparameter *compare-footer-label* "gave a definite result")

(defparameter *compare-unselected-text* "not selected")

(defun index-row (catalog title target small-print explain exemplar captured)
  (let ((system (exemplar-system-id exemplar)))
    (list (inlines (list :link target title) " " (list* :sub (inlines small-print)))
          (inlines (first-sentence (or explain "")))
          (inlines (if (null system)
                       "—"
                       (format nil "~A~:[~; (stand-in)~]~:[ (not captured yet)~;~]"
                               (subject-plain-name catalog system)
                               (exemplar-stand-in exemplar) captured))))))

(defun standard-index-rows (catalog standard-id library-directory &optional (root (catalog-root catalog)))
  (append
   (loop for behaviour in (own-behaviours catalog standard-id)
         for id = (behaviour-id behaviour)
         for fields = (plain-fields behaviour nil)
         collect (index-row catalog (getf fields :plain-title)
                            (list :behaviour id)
                            (inlines (list :code id) " · " (behaviour-status-label catalog behaviour)
                                     (basis-small-print catalog root id))
                            (getf fields :explain)
                            (getf fields :exemplar)
                            (read-exemplar-provenance library-directory id)))
   (loop for override in (gethash standard-id (catalog-overrides catalog))
         for of = (override-of override)
         for behaviour = (gethash of (catalog-behaviours catalog))
         for fields = (plain-fields behaviour override)
         collect (index-row catalog (getf fields :plain-title)
                            (list :behaviour of (override-anchor standard-id))
                            (inlines "replaces " (quoted-text (getf (plain-fields behaviour nil) :plain-title))
                                     " from " (standard-display-name catalog (behaviour-home behaviour))
                                     " for this standard · " (list :code of) " · " (behaviour-status-label catalog behaviour standard-id)
                                     (basis-small-print catalog root of standard-id))
                            (getf fields :explain)
                            (getf fields :exemplar)
                            (read-exemplar-provenance library-directory of standard-id)))))

(defun library-index-document (catalog library-directory &optional (root (catalog-root catalog)) compared)
  (make-document
   :title "Behaviour library"
   :blank-line-at-end t
   :blocks
   (append
    (list (list :heading 1 (inlines "Behaviour library"))
          (list :paragraph
                (inlines "Every behaviour ttest checks, explained in plain language. Each page shows what you should see when a terminal gets it right, a capture of how it looked on the system it comes from (its "
                         '(:em "exemplar")
                         "), and how every scored terminal did, so you can compare the original with each one."))
          (list :paragraph (inlines "See also: " '(:link (:standards) "all standards") " · "
                                    '(:link (:overview) "overview"))))
    (loop for standard-id in (catalog-standard-order catalog)
          for rows = (standard-index-rows catalog standard-id library-directory root)
          for compare-p = (member standard-id compared :test #'string=)
          when (or rows compare-p)
            append (remove nil
                           (list (list :heading 2 (inlines (standard-display-name catalog standard-id) " "
                                                           (list :sub (list :code standard-id))
                                                           (when compare-p
                                                             (inlines " · " (list :link (list :compare standard-id "results")
                                                                                  (format nil "compare ~As" (comparison-subject-noun standard-id))))))
                                       :id standard-id)
                                 (standard-closure-block catalog standard-id (length rows))
                                 (when rows
                                   (list :table (mapcar #'inlines '("behaviour" "what it is" "exemplar")) rows))))))))

(defun standard-closure-block (catalog standard-id listed)
  (let* ((sources (handler-case (closure-sources catalog standard-id) (ttest-error () nil)))
         (total (reduce #'+ sources :key #'cdr))
         (own (or (cdr (assoc standard-id sources :test #'string=)) 0))
         (others (remove standard-id sources :key #'car :test #'string=))
         (name (standard-display-name catalog standard-id))
         (conditional (- listed own)))
    (unless (and (zerop total) (zerop listed))
      (list :paragraph
            (if (zerop total)
                (inlines (format nil "Every behaviour listed below applies only to some versions or settings of ~A, so none is counted for it as a whole."
                                 name))
                (inlines
                 (cond ((null others) (format nil "~A has ~D behaviour~:P~:*~[~;~:;, all~] of its own, listed below." name total))
                       ((zerop own) (format nil "~A has ~D behaviours in all, all taken from " name total))
                       (t (format nil "~A has ~D behaviours in all: ~D of its own, listed below, and ~D it takes from "
                                  name total own (- total own))))
                 (when others
                   (inlines (and-inlines (loop for (id . count) in others
                                               collect (inlines (list :link (list :library id) (made-of-name catalog id))
                                                                (format nil " (~D)" count))))
                            (format nil ". A scorecard for this standard can show results for any of the ~D." total)))
                 (when (plusp conditional)
                   (format nil " ~D more listed below appl~:*~[y~;ies~:;y~] only to some versions or settings and ~:*~[are~;is~:;are~] not in that count."
                           conditional))))))))

(defun effective-count (catalog standard-id)
  (handler-case (length (effective-behaviours catalog standard-id))
    (ttest-error () nil)))

(defun tier-order (catalog)
  (let ((order (catalog-standard-order catalog)))
    (stable-sort (copy-list order) #'<
                 :key (lambda (id)
                        (let ((tier (standard-tier (gethash id (catalog-standards catalog)))))
                          (if (realp tier) tier most-positive-fixnum))))))

(defun status-summary (catalog behaviours)
  (let ((statuses (mapcar (lambda (behaviour) (effective-status catalog behaviour)) behaviours)))
    (format nil "~{~A~^; ~}" (loop for status in '(:verified :verified-provisional :awaiting-reverification
                                                  :draft :disputed :misattributed :stub)
                                  for n = (count status statuses) when (plusp n)
                                    collect (format nil "~A: ~D" (status-label status) n)))))

(defun standard-origin-inlines (catalog standard)
  (let* ((origin (standard-origin standard))
         (ids (remove-if-not (lambda (id) (gethash (catalog-id id) (catalog-standards catalog)))
                             (if (consp origin) (origin-ids origin) (and origin (list origin))))))
    (when ids
      (inlines (if (consp origin) "; origin disputed: " "; first defined by ")
               (join-inlines (mapcar (lambda (id) (inlines (list :code (catalog-id id)))) ids) " or ")))))

(defun standard-kind-inlines (catalog standard)
  (inlines (case (standard-kind standard)
             (:spec "written standard")
             (:protocol "published protocol or extension")
             (:de-facto "unwritten convention shared by terminals")
             (:hardware "hardware terminal")
             (:profile "software terminal")
             (:reference "lineage note")
             (:emulator (case (standard-role catalog (standard-id standard))
                          (:standards "a terminal's own extension set")
                          (:compatibility "a terminal described as a whole")
                          (otherwise "emulator lineage, not yet classified")))
             (otherwise "—"))
           (standard-origin-inlines catalog standard)))

(defparameter *standards-groups*
  '((:compatibility "Whole terminals"
     "Hardware and software terminals described as a whole. Comparisons include the tests they inherit from other terminals and standards.")
    (:standards "Standards, protocols and extension sets"
     "Written standards, published protocols and terminal extensions. Comparisons cover the tests each defines itself. “First defined by” names the terminal whose own documents define a protocol.")
    (:unclassified "Lineage and not yet classified"
     "Entries kept to record where things came from, and emulators whose sources have not been read yet. These have no comparison on the overview.")))

(defun standard-basis-inlines (catalog root standard-id linked)
  (let ((text (basis-counts-text (basis-counts catalog root (standard-assertions catalog standard-id)))))
    (cond ((string= text "") (inlines "—"))
          (linked (inlines (list :link (list :library standard-id) text)))
          (t (inlines text)))))

(defun standard-row-anchor (id)
  (format nil "standard-~A" id))

(defun standards-table (catalog standard-ids root)
  (list :table
        (mapcar #'inlines '("standard" "id" "kind" "tier" "status" "own" "effective" "how we know" "summary"))
        (loop for standard-id in standard-ids
              for standard = (gethash standard-id (catalog-standards catalog))
              for overrides = (gethash standard-id (catalog-overrides catalog))
              for own = (+ (length (own-behaviours catalog standard-id)) (length overrides))
              collect (list (inlines (when (zerop own) (list :anchor (standard-row-anchor standard-id)))
                                     (or (standard-name standard) standard-id))
                            (inlines (list :code standard-id))
                            (standard-kind-inlines catalog standard)
                            (verbatim "~@[~A~]" (standard-tier standard))
                            (verbatim "~(~A~)" (or (standard-status standard) "—"))
                            (if (or (plusp own) overrides)
                                (inlines (list :link (list :library standard-id) (list :verbatim (format nil "~D" own))))
                                (inlines "0"))
                            (verbatim "~:[—~;~:*~D~]" (effective-count catalog standard-id))
                            (standard-basis-inlines catalog root standard-id (or (plusp own) overrides))
                            (inlines (or (standard-summary standard) ""))))
        :align '(:left :left :left :right :left :right :right :left :left)))

(defun standards-document (catalog &optional (root (catalog-root catalog)))
  (let ((order (tier-order catalog)))
    (make-document
     :title "Standards"
     :blocks
     (append
      (list
       (list :heading 1 (inlines "Standards"))
       (list :paragraph
             (inlines "The catalog groups written specifications, hardware terminals, emulators and protocols by what they describe. "
                      '(:em "Kind") " says in plain words what each one is; " '(:em "tier")
                      " groups standards by family, from the formal standards and the DEC terminals built on them through to emulator families and protocols; "
                      '(:em "status")
                      " is how far its description has got (a stub is named but has no behaviours of its own yet; stubs with no behaviours at all, of their own or from the standards they include, are folded away under each table). "
                      '(:em "Own")
                      " counts the behaviours that live in the standard plus those it changes for itself (overrides), as the scorecards' "
                      '(:em "(own)") " rows do; " '(:em "effective")
                      " counts every behaviour it ends up with, including those it takes from the standards it includes. "
                      '(:em "How we know")
                      " says whether anyone has checked that a manual or standard, the original terminal or a long-standing test suite supports each behaviour. It counts a standard's own behaviours, and for a whole terminal everything it includes; a behaviour a standard changes for itself is counted as its own rule. “Not yet audited” means nobody has checked yet, not that the behaviour lacks support."))
       (list :paragraph (inlines "See also: " '(:link (:library) "behaviour library") " · "
                                 '(:link (:made-of) "what each terminal is made of") " · "
                                 '(:link (:overview) "overview"))))
      (loop for (role heading explanation) in *standards-groups*
            for ids = (remove-if-not (lambda (id) (eq role (standard-role catalog id))) order)
            for empty = (remove-if-not (lambda (id) (empty-stub-standard-p catalog id)) ids)
            for active = (remove-if (lambda (id) (member id empty :test #'string=)) ids)
            when ids
              append (append (list (list :heading 2 (inlines heading))
                                   (list :paragraph (inlines explanation)))
                             (when active (list (standards-table catalog active root)))
                             (when empty
                               (list (empty-stubs-block catalog empty)))))))))

(defun has-documented-behaviour-p (catalog standard-id &optional edges excluded)
  (or (some (lambda (behaviour)
              (every (lambda (edge) (edge-admits-p edge behaviour)) edges))
            (own-behaviours catalog standard-id))
      (some (lambda (edge)
              (let ((below (append (edge-without edge) excluded)))
                (and (not (member (edge-target edge) below :test #'string=))
                     (has-documented-behaviour-p catalog (edge-target edge) (cons edge edges) below))))
            (standard-includes (find-standard catalog standard-id)))))

(defun empty-stub-standard-p (catalog standard-id)
  (and (eq :stub (standard-status (find-standard catalog standard-id)))
       (null (gethash standard-id (catalog-overrides catalog)))
       (eql 0 (effective-count catalog standard-id))
       (not (has-documented-behaviour-p catalog standard-id))))

(defun empty-stubs-block (catalog ids)
  (list :about
        (inlines (format nil "~D more ~:*~[are~;is~:;are~] only named so far, with no behaviours yet" (length ids)))
        (loop for id in ids
              for standard = (gethash id (catalog-standards catalog))
              collect (inlines (list :anchor (standard-row-anchor id))
                               (list :strong (or (standard-name standard) id))
                               " " (list :sub (list :code id))
                               " — " (standard-kind-inlines catalog standard)
                               (when (standard-summary standard) (inlines ". " (standard-summary standard)))))))

(defparameter *made-of-indent* (string (code-char #x2003)))

(defun made-of-name (catalog standard-id)
  (or (known-short-name standard-id) (standard-display-name catalog standard-id)))

(defun and-inlines (items)
  (loop for (item . more) on items
        append (inlines item (cond ((null more) nil) ((rest more) ", ") (t " and ")))))

(defun made-of-names (catalog ids)
  (and-inlines (mapcar (lambda (id) (inlines (made-of-name catalog id))) ids)))

(defun made-of-link (catalog standard-id sections text)
  (cond ((member standard-id sections :test #'string=) (list :link (format nil "#~A" standard-id) text))
        ((or (own-behaviours catalog standard-id) (gethash standard-id (catalog-overrides catalog)))
         (list :link (list :library standard-id) text))
        (t (list :link (list :standards (standard-row-anchor standard-id)) text))))

(defun made-of-behaviour-link (catalog behaviour-id)
  (let ((behaviour (gethash behaviour-id (catalog-behaviours catalog))))
    (if behaviour
        (list :link (list :behaviour behaviour-id) (or (getf (plain-fields behaviour nil) :plain-title) behaviour-id))
        (list :code behaviour-id))))

(defun made-of-mode-text (edge)
  (let ((under (edge-under edge)))
    (format nil "only ~A~@[, entered with ~A~]~@[ and left with ~A~]"
            (if (and (eq :mode (first under)) (= 3 (length under)))
                (format nil "while ~:@(~A~) is ~(~A~)" (second under) (third under))
                (format nil "under ~(~S~)" under))
            (and (edge-enter edge) (sequence-text (edge-enter edge)))
            (and (edge-exit edge) (sequence-text (edge-exit edge))))))

(defun made-of-condition-text (form)
  (flet ((word (item)
           (if (keywordp item)
               (substitute #\Space #\- (string-downcase (symbol-name item)))
               (princ-to-string item))))
    (let* ((operator (and (consp form) (symbolp (first form)) (symbol-name (first form))))
           (phrase (cdr (assoc operator '((">=" . "with ~A ~A or later") (">" . "with ~A later than ~A")
                                          ("<=" . "with ~A ~A or earlier") ("<" . "with ~A earlier than ~A")
                                          ("=" . "with ~A ~A") ("/=" . "with ~A other than ~A"))
                               :test #'equal))))
      (cond ((and phrase (= 3 (length form)) (keywordp (second form))
                  (atom (third form)) (not (keywordp (third form))))
             (format nil phrase (word (second form)) (word (third form))))
            ((and (member operator '("AND" "OR") :test #'equal) (rest form))
             (format nil (if (string= operator "AND") "~{~A~^ and ~}" "~{~A~^ or ~}")
                     (mapcar #'made-of-condition-text (rest form))))
            (t (format nil "when ~A" (when-string form)))))))

(defun made-of-part-notes (catalog part entries)
  (let ((edge (part-edge part)))
    (remove nil
            (list
             (when (edge-functions edge)
               (let ((functions (edge-functions edge)))
                 (inlines (if (> (length functions) 3)
                              (format nil "takes only these ~D functions: ~{~A~^, ~}" (length functions) functions)
                              (format nil "takes only ~{~A~^, ~}" functions)))))
             (when (edge-except edge)
               (inlines "leaves out "
                        (join-inlines
                         (loop for of in (edge-except edge)
                               for replacement = (find of entries :test #'equal
                                                          :key (lambda (entry)
                                                                 (behaviour-alternative-to (resolved-behaviour entry))))
                               collect (inlines (made-of-behaviour-link catalog of)
                                                (when replacement
                                                  (let ((behaviour (resolved-behaviour replacement)))
                                                    (inlines ", replaced by "
                                                             (made-of-behaviour-link catalog (behaviour-id behaviour))
                                                             " from " (made-of-name catalog (behaviour-home behaviour)))))))
                         "; ")))
             (when (edge-without edge)
               (inlines "leaves out whatever comes through " (made-of-names catalog (edge-without edge))))
             (when (edge-under edge)
               (inlines (made-of-mode-text edge)))
             (when (edge-when edge)
               (inlines (format nil "only ~A~:[; not counted in this table~;~]"
                                (made-of-condition-text (edge-when edge)) (part-active part))))
             (when (plusp (part-later part))
               (inlines (format nil "~D more come in through a later line" (part-later part))))
             (when (plusp (part-unreached part))
               (inlines (format nil "~D more reach this line but are not admitted: the line above takes them through another path first and filters them out"
                                (part-unreached part))))))))

(defun made-of-rows (catalog tree sections entries)
  (loop for part in (part-nodes tree)
        for depth = (1- (length (part-path part)))
        for notes = (and (part-edge part) (made-of-part-notes catalog part entries))
        collect (list (if (zerop depth)
                          (inlines (made-of-link catalog (part-standard part) '() "its own behaviours"))
                          (inlines (format nil "~{~A~}↳ " (make-list (1- depth) :initial-element *made-of-indent*))
                                   (made-of-link catalog (part-standard part) sections
                                                 (standard-display-name catalog (part-standard part)))
                                   (when notes
                                     (inlines '(:br) (list* :sub (join-inlines notes "; "))))))
                      (if (part-active part) (verbatim "~D" (part-adds part)) (inlines "—"))
                      (if (plusp (part-above part)) (verbatim "~D" (part-above part)) (inlines "")))))

(defun made-of-persona-blocks (catalog standard-id sections)
  (let ((persona (persona-subjects standard-id))
        (standard (find-standard catalog standard-id)))
    (when persona
      (let ((groups '()))
        (loop for (subject . target) in (getf persona :configured)
              do (let ((cell (assoc target groups :test #'string=)))
                   (if cell (push subject (cdr cell)) (push (list target subject) groups))))
        (remove nil
                (list
                 (list :paragraph
                       (inlines "ttest runs it as: "
                                (join-inlines (mapcar (lambda (id) (inlines (subject-plain-name catalog id)))
                                                      (getf persona :default))
                                              "; ")
                                ". This profile includes "
                                (made-of-names catalog (mapcar #'edge-target (standard-includes standard)))
                                "."))
                 (when groups
                   (list :paragraph
                         (inlines "Can also be set to act as other terminals. ttest runs these settings: "
                                  (join-inlines
                                   (loop for (target . subjects) in (nreverse groups)
                                         collect (inlines (made-of-link catalog target sections (made-of-name catalog target))
                                                          " ("
                                                          (join-inlines (mapcar (lambda (id) (inlines (subject-short-name id)))
                                                                                (reverse subjects))
                                                                        ", ")
                                                          ")"))
                                   "; ")
                                  ".")))
                 (when (getf persona :limit)
                   (list :paragraph (inlines (getf persona :limit))))))))))

(defun made-of-related-block (catalog standard)
  (let ((parts (remove nil
                       (list (when (standard-emulates standard)
                               (inlines "its documents say it can emulate "
                                        (made-of-names catalog (standard-emulates standard))))
                             (when (standard-adopts standard)
                               (inlines "it adopts "
                                        (and-inlines (loop for adoption in (standard-adopts standard)
                                                           collect (inlines (made-of-name catalog (adoption-target adoption))
                                                                            (when (adoption-when adoption)
                                                                              (format nil " (~A)" (made-of-condition-text (adoption-when adoption)))))))))
                             (when (standard-deviates standard)
                               (inlines "it deliberately differs from "
                                        (made-of-names catalog (standard-deviates standard))))))))
    (when parts
      (list :paragraph (inlines "Related, not counted above: " (join-inlines parts "; ") ".")))))

(defun made-of-conditional-blocks (catalog standard-id)
  (let ((seen '()))
    (loop for subject in (sort (loop for subject being the hash-values of (catalog-subjects catalog) collect subject)
                               #'string< :key #'subject-id)
          for bindings = (subject-claim-bindings subject standard-id)
          when bindings
            do (let ((cell (assoc bindings seen :test #'equal)))
                 (if cell (push (subject-id subject) (cdr cell)) (push (list bindings (subject-id subject)) seen))))
    (when seen
      (list (list :paragraph (inlines "The table leaves out behaviours that apply only to some versions or settings. Counting those, each configuration ttest runs has:"))
            (list :list (loop for (bindings . subjects) in (nreverse seen)
                              collect (inlines (join-inlines (mapcar (lambda (id) (inlines (subject-short-name id)))
                                                                     (reverse subjects))
                                                             ", ")
                                               (format nil ": ~D behaviour~:P"
                                                       (length (effective-behaviours catalog standard-id :bindings bindings))))))))))

(defun made-of-section-blocks (catalog standard-id sections)
  (multiple-value-bind (tree total) (made-of-tree catalog standard-id)
    (unless (= total (part-total tree))
      (error "Made-of numbers for ~A add up to ~D, not ~D" standard-id (part-total tree) total))
    (let* ((standard (find-standard catalog standard-id))
           (entries (effective-behaviours catalog standard-id))
           (own (part-adds tree))
           (others (length (remove-duplicates (mapcar #'part-standard (rest (part-nodes tree))) :test #'string=))))
      (append
       (list (list :heading 2 (inlines (standard-display-name catalog standard-id)) :id standard-id)
             (list :paragraph (inlines (list* :sub (inlines (list :code standard-id) " · "
                                                            (standard-kind-inlines catalog standard) " · "
                                                            (format nil "~(~A~)" (standard-status standard)))))))
       (when (standard-summary standard)
         (list (list :paragraph (inlines (standard-summary standard)))))
       (list (list :paragraph
                   (inlines (cond ((zerop total) "Nothing is described for it yet.")
                                  ((zerop others) (format nil "~D behaviour~:P, all its own." total))
                                  ((zerop own) (format nil "~D behaviour~:P in all, none of its own: all are taken in through the ~D standard~:P below."
                                                       total others))
                                  ((= own total) (format nil "~D behaviour~:P, all its own; the ~D standard~:P below add~:[~;s~] nothing."
                                                         total others (= 1 others)))
                                  (t (format nil "~D behaviour~:P in all: ~D of its own and ~D taken in through the ~D other standard~:P below."
                                             total own (- total own) others))))))
       (made-of-persona-blocks catalog standard-id sections)
       (list (list :table (mapcar #'inlines '("part" "adds" "already admitted above"))
                   (made-of-rows catalog tree sections entries)
                   :align '(:left :right :right) :class "made-of"))
       (or (made-of-conditional-blocks catalog standard-id)
           (when (conditional-part-p tree)
             (list (list :paragraph (inlines "No configuration settings are recorded for this terminal.")))))
       (let ((related (made-of-related-block catalog standard)))
         (and related (list related)))))))

(defun made-of-matrix-block (catalog sections)
  (let* ((trees (mapcar (lambda (id) (made-of-tree catalog id)) sections))
         (counts (mapcar #'part-counts trees))
         (columns (remove-if-not (lambda (id) (some (lambda (row) (assoc id row :test #'string=)) counts))
                                 (catalog-standard-order catalog))))
    (flet ((cell (n title)
             (inlines (list :span (list :class "count" :title title) (format nil "~D" n)))))
      (list :table
            (list* (inlines "terminal")
                   (inlines (list :span (list :class "col-label") "in all"))
                   (mapcar (lambda (id)
                             (inlines (list :span (list :class "col-label" :title (standard-display-name catalog id))
                                            (made-of-name catalog id))))
                           columns))
            (loop for id in sections
                  for tree in trees
                  for row in counts
                  for name = (made-of-name catalog id)
                  collect (list* (inlines (list :span (list :title (standard-display-name catalog id))
                                                (list :link (format nil "#~A" id) name)))
                                 (cell (part-total tree) (format nil "~A: ~D behaviours in all" name (part-total tree)))
                                 (mapcar (lambda (column)
                                           (let ((n (cdr (assoc column row :test #'string=))))
                                             (and n (cell n (if (string= column id)
                                                                    (format nil "~A: ~D of its own" name n)
                                                                    (format nil "~A takes ~D from ~A" name n
                                                                            (made-of-name catalog column)))))))
                                         columns)))
            :class "matrix" :row-headers t))))

(defun made-of-document (catalog cards)
  (let ((sections (made-of-sections catalog (remove-duplicates
                                             (mapcar (lambda (card) (run-standard-id (getf card :run))) cards)
                                             :test #'string=))))
    (make-document
     :title "Terminals"
     :blocks
     (append
      (list (list :heading 1 (inlines "What each terminal is made of"))
            (list :paragraph
                  (inlines "Each whole terminal in the catalog is built from parts: the behaviours it defines itself, and what it takes in from older terminals and from written standards. This page counts behaviours in the catalogue, not tests passed. The overview shows which of them have results."))
            (list :paragraph
                  (inlines "How to read a section: a part listed under another is taken in through it. "
                           '(:em "Adds") " is how many behaviours reach the terminal through that line for the first time. A standard can be reached more than once, for example ECMA-48 through each DEC terminal in a chain, and each time it may take a different selection, so every path gets its own line and its own count. "
                           '(:em "Already admitted above")
                           " counts behaviours that a line would bring but that an earlier line brought in already. The adds of a section add up to its total."))
            (list :paragraph
                  (inlines "The small print under a part shows which functions it includes, which behaviours it leaves out, or when it applies. For example, a VT100 uses its VT52 controls only in VT52 mode."))
            (list :paragraph (inlines "See also: " '(:link (:overview) "overview") " · "
                                      '(:link (:standards) "all standards") " · "
                                      '(:link (:library) "behaviour library")))
            (list :heading 2 (inlines "At a glance") :id "at-a-glance")
            (list :paragraph
                  (inlines "One row per terminal, one column per part it is built from. A number is how many of the terminal's behaviours come from that part, over all its paths; a blank means none. Behaviours that apply only to some versions or settings are left out here. Open a terminal's name for the details, including the count for each configuration ttest runs."))
            (made-of-matrix-block catalog sections))
      (loop for id in sections
            append (made-of-section-blocks catalog id sections))))))

(defun derived-target-relative (cell)
  (format nil "targets/~A/~A.md" (getf cell :persona) (getf cell :subject)))

(defun derived-source-inlines (cards subject-id entry)
  (let ((id (getf entry :id)))
    (if (eq :direct (getf entry :origin))
        (let ((row (getf entry :row)))
          (inlines (if row
                       (list :link (card-target row (behaviour-anchor id)) "this terminal's own run of the target")
                       "this terminal's own run of the target")
                   (uncounted-note (getf entry :uncounted))))
        (let* ((loan (getf entry :loan))
               (standard-id (loan-source-standard loan))
               (card (find-scored cards subject-id standard-id))
               (row (and card (cdr (assoc id (getf card :rows) :test #'equal))))
               (text (format nil "lent from its ~A results" (standard-short-name standard-id))))
          (inlines (if (and row (equal (namestring (getf row :path)) (namestring (loan-path loan))))
                       (list :link (card-target row (behaviour-anchor id)) text)
                       text)
                   (list :sub (format nil " · run ~A, ~A" (run-id (getf (loan-candidate loan) :run))
                                      (if (loan-self-checked-p entry)
                                          "checked against that run's own second recording, its only direct run of this test"
                                          (format nil "checked against ~{run ~A~^, ~}"
                                                  (loop for path in (getf entry :checked)
                                                        unless (string= path (namestring (loan-path loan)))
                                                          collect (car (last (pathname-directory path))))))))
                   (when (loan-disagreeing loan)
                     (inlines (format nil "; ~D older eligible result~:P disagreed: ~{~(~A~)~^, ~}"
                                      (length (loan-disagreeing loan)) (mapcar #'third (loan-disagreeing loan))))))))))

(defun derived-withheld-inlines (item)
  (destructuring-bind (loan verdict details) item
    (inlines
     (ecase verdict
       (:disagrees
        (format nil "a direct run of the same test disagreed: lent ~(~A~), direct ~{~A~^; ~}"
                (third (first details))
                (loop for (case nil nil primary again) in details
                      collect (format nil "~(~A~)/~(~A~) for ~A" primary again (subseq case (1+ (or (position #\# case) -1)))))))
       (:no-direct-measurement
        (format nil "no direct run of the same test at the same settings: ~{~A~^, ~}"
                (mapcar (lambda (case) (subseq case (1+ (or (position #\# case) -1)))) details))))
     (list :sub (format nil " · lent from ~A" (standard-short-name (loan-source-standard loan)))))))

(defun derived-target-document (catalog cards cell)
  (let* ((persona (getf cell :persona)) (subject-id (getf cell :subject))
         (accounting (getf (getf cell :accounting) :provisional))
         (row (getf accounting :row))
         (direct (getf cell :direct))
         (title (format nil "How ~A did against ~A, put together"
                        (subject-plain-name catalog subject-id) (standard-display-name catalog persona)))
         (entries (stable-sort (remove-if-not (lambda (entry) (member (getf entry :status) (score-set-statuses :provisional)))
                                              (copy-list (getf cell :entries)))
                               #'reading-order< :key (lambda (entry) (catalog-reading-rank catalog (getf entry :id))))))
    (make-document
     :title title
     :blocks
     (append
      (list (list :heading 1 (inlines title))
            (list :paragraph
                  (inlines "Nothing was run for this page. It puts one score together for "
                           (list :strong (subject-plain-name catalog subject-id)) " against "
                           (list :link (list :made-of persona) (standard-display-name catalog persona))
                           " from results already recorded: "
                           (format nil "~D ~:*~[come~;comes~:;come~] from " (getf accounting :direct))
                           (if direct
                               (list :link (card-target direct) "this terminal's own run of the target")
                               "this terminal's own run of the target")
                           (format nil ", and ~D ~:*~[are~;is~:;are~] lent from runs of the same terminal against other targets whose tests are exactly the same today. A lent result is shown only when a direct run of the same test, with the same terminal settings and test harness, gave the same outcome." (getf accounting :lent))
                           (let ((self (count-if (lambda (entry) (and (eq :lent (getf entry :origin)) (loan-self-checked-p entry)))
                                                 entries)))
                             (when (plusp self)
                               (format nil " For ~D lent result~:P the run lent from is also the only direct run of that test, so the check compares the two separate recordings that run made."
                                       self)))))
            (list :paragraph
                  (inlines (format nil "~D behaviour~:P ~:*~[are~;is~:;are~] selected for this target, and this page has a result for ~D of them. ~D gave a definite answer and ~D passed, which is the ~A~A on the overview. ~D ~:*~[were~;was~:;were~] never measured for this target, ~D do not apply and ~D could not be decided."
                                   (getf accounting :selected)
                                   (- (getf accounting :selected) (getf accounting :never-run) (getf accounting :withheld))
                                   (getf accounting :definite) (getf accounting :pass)
                                   (score-fraction-text row) *derived-mark*
                                   (getf accounting :never-run) (getf accounting :not-applicable)
                                   (getf accounting :indeterminate))
                           (when (plusp (getf accounting :uncounted))
                             (format nil " ~D of those ~:*~[were~;was~:;were~] measured but not counted: the card shows ~:*~[their~;its~:;their~] results, but ~A."
                                     (getf accounting :uncounted)
                                     (uncounted-reason-clause (mapcar (lambda (entry) (getf entry :uncounted)) entries))))
                           (when (plusp (getf accounting :withheld))
                             (format nil " ~D lent result~:P ~:*~[were~;was~:;were~] withheld because no direct run confirmed ~:*~[them~;it~:;them~]; ~:*~[they are~;it is~:;they are~] listed below and counted as never measured."
                                     (getf accounting :withheld)))))
            (list :paragraph
                  (inlines "This page has no known-gap file, no ratchet and no verification vote, and its results never stand in for a scorecard. See the "
                           '(:link (:coverage) "test coverage") " page for every target counted the same way."))
            (list :heading 2 (inlines "Where each result comes from"))
            (list :table (mapcar #'inlines '("outcome" "behaviour" "from"))
                  (loop for entry in entries
                        for behaviour = (find-behaviour catalog (getf entry :id))
                        collect (list (inlines (list :outcome (or (getf entry :unobservable-state) (getf entry :shown) (getf entry :outcome))))
                                      (inlines (list :link (list :behaviour (getf entry :id))
                                                    (or (behaviour-plain-title behaviour) (getf entry :id))))
                                      (derived-source-inlines cards subject-id entry)))))
      (let ((unmeasured (stable-sort (loop for (id status) in (getf cell :unmeasured)
                                           when (member status (score-set-statuses :provisional)) collect id)
                                     #'reading-order< :key (lambda (id) (catalog-reading-rank catalog id)))))
        (when unmeasured
          (list (list :heading 2 (inlines "Never measured for this target"))
                (list :paragraph (inlines "No direct run of this target recorded these, and no result of the same terminal could be lent for them."))
                (list :list (loop for id in unmeasured
                                  collect (inlines (list :link (list :behaviour id)
                                                         (or (behaviour-plain-title (find-behaviour catalog id)) id))))))))
      (when (getf cell :withheld)
        (list (list :heading 2 (inlines "Lent results withheld"))
              (list :paragraph (inlines "These results were eligible to be lent, but a direct run did not confirm them, so they are not counted."))
              (list :table (mapcar #'inlines '("behaviour" "why"))
                    (loop for item in (getf cell :withheld)
                          for id = (loan-behaviour (first item))
                          collect (list (inlines (list :link (list :behaviour id) (or (behaviour-plain-title (find-behaviour catalog id)) id)))
                                        (derived-withheld-inlines item))))))))))

(defun derived-target-documents (catalog cards root)
  (loop for cell in (persona-cells catalog cards root)
        collect (list (derived-target-relative cell)
                      (target-path (list :target (getf cell :persona) (getf cell :subject)) :html)
                      (list "library" "targets" (getf cell :persona))
                      (derived-target-document catalog cards cell)
                      :terminals)))

(defun scored-run-key (path)
  (namestring (truename path)))

(defun scored-paired-run (scored)
  (getf (run-e2e (getf scored :run)) :paired-run))

(defun scored-acquisition-id (scored)
  (or (scored-paired-run scored) (run-id (getf scored :run)) ""))

(defun newer-scored-p (left right)
  (let ((left-id (scored-acquisition-id left))
        (right-id (scored-acquisition-id right)))
    (cond ((string/= left-id right-id) (string> left-id right-id))
          ((and (scored-paired-run right) (not (scored-paired-run left))) t)
          ((and (scored-paired-run left) (not (scored-paired-run right))) nil)
          (t (newer-run-p (getf left :run) (getf left :path) (getf right :run) (getf right :path))))))

(defun library-row-key (scored)
  (let ((run (getf scored :run)))
    (list (run-subject run) (run-standard-id run) (run-level run))))

(defun library-row< (catalog left right)
  (destructuring-bind (left-subject left-standard left-level) (library-row-key left)
    (destructuring-bind (right-subject right-standard right-level) (library-row-key right)
      (let ((left-rank (standard-rank catalog left-standard))
            (right-rank (standard-rank catalog right-standard)))
        (cond ((string/= left-subject right-subject) (string< left-subject right-subject))
              ((/= left-rank right-rank) (< left-rank right-rank))
              ((string/= left-standard right-standard) (string< left-standard right-standard))
              (t (< (or left-level 0) (or right-level 0))))))))

(defun run-stub (run)
  (let ((paired (getf (run-e2e run) :paired-run))
        (max-level (getf (run-probe run) :max-level)))
    (make-run :id (run-id run) :subject (run-subject run) :standard-id (run-standard-id run)
              :max-level (run-max-level run)
              :probe (and max-level (list :max-level max-level))
              :e2e (and paired (list :paired-run paired)))))

(defun captured-row-notes (run known)
  (when (and known (equal (known-subject known) (run-subject run))
             (equal (known-version known) (run-version run)))
    (loop for result in (run-results run)
          for entry = (find-known-entry known (result-test-id result))
          when (and entry (known-entry-note entry) (equal (known-entry-since entry) (run-id run))
                    (eq (known-entry-outcome entry) (result-conformance-outcome result)))
            collect (cons (result-test-id result) (known-entry-note entry)))))

(defun measured-row-failure (behaviour case run)
  "The measured samples when CASE, pinned at today's case hash, stopped at a delivered step whose measured reply failed."
  (let* ((id (ttest-case-id case))
         (instance (find id (getf (run-e2e run) :instances) :test #'equal :key (lambda (i) (getf i :case))))
         (result (pinned-run-result run (list :id id :behaviour (behaviour-id behaviour)
                                              :source-hash (e2e-case-source-hash (make-resolved :behaviour behaviour) case)))))
    (when (and result (eq :fail (result-conformance-outcome result)) (not (assumption-note-p (result-note result)))
               (or (not (equal (run-subject run) "terminal-simulator-vt100")) (vt100-flow-evidence-p result))
               (not (result-leaked result)) (<= (result-conformance-tier result) 2))
      (let ((events (row-input-events result)) (ordinal 0) (samples nil))
        (loop for step in (row-input-plan case)
              for receipt = (pop events)
              do (if (eq :expect-input (first step))
                     (progn
                       (unless (and receipt
                                    (current-row-check-p step receipt
                                                         :kitty-origin (equal "kitty" (run-subject run))
                                                         :terminfo (getf (getf instance :e2e) :terminfo)))
                         (return nil))
                       (push (getf receipt :actual) samples)
                       (unless (eq :pass (getf receipt :outcome))
                         (return (and (eq :fail (getf receipt :outcome)) (plusp ordinal) (null events)
                                      (nreverse samples)))))
                     (let ((action (input-step-action step)) (ack (getf receipt :ack)))
                       (unless (and (recognized-plist-p receipt '(:action :ack)) (proper-list-p ack) (evenp (length ack))
                                    (equal action (getf receipt :action)) (eq :ok (getf ack :status))
                                    (multiple-value-bind (mapped arrived)
                                        (row-stimulus-evidence (run-backend run) run instance (incf ordinal) action ack)
                                      (and mapped arrived)))
                         (return nil)))))))))

(defun decided-failures (catalog run repeat ids)
  "IDS whose run outcome is a fail and whose primary and repeat both measured the same failure of a required row."
  (when (and repeat (row-replay-pair-p run repeat))
    (loop with outcomes = (behaviour-outcomes run)
          for id in ids
          for behaviour = (gethash id (catalog-behaviours catalog))
          when (and (eq :fail (cdr (assoc id outcomes :test #'equal)))
                    (some (lambda (case)
                            (let ((failure (measured-row-failure behaviour case run)))
                              (and failure (equalp failure (measured-row-failure behaviour case repeat)))))
                          (behaviour-required-rows behaviour)))
            collect id)))

(defparameter *esc-y-pair-completions*
  '(("2026-12-01T054527Z-93f2" "dec-vt100" "10b05defcfd8fd2d7b4487dd7906d7bf4515aaccc811908a00ee0d7d83eb033f")
    ("2026-12-01T055221Z-53f7" "dec-vt102" "2cd26ce1f641e70288e75e94ac36e3f8f54e2212550e42185f5e65a95ce9096e")
    ("2026-12-01T055420Z-8aaf" "dec-vt220" "e92352be60d2680379aa96d07bd2f201cf97072df9a8438364707630b75873c5")
    ("2026-12-01T055909Z-07fa" "dec-vt320" "7fd46f552a8c2f7f84cc6cc37c15d8f4b654f68df22ccb8814c7e97db7a2b644")
    ("2026-12-01T060347Z-aa68" "dec-vt420" "a81e7f5a8826d2d3424c94d10b65ed8b2e427a62bb5b8dafc75a51722e5b7479")
    ("2026-12-01T061116Z-e9e2" "dec-vt52" "78b47d53a3ea44e994f45d7add6b8cfe80223c5b205788c368daca090c3253ce")
    ("2026-12-01T061159Z-6058" "dec-vt520" "41efc7792b052b2eb973a42230af14b3db2789a6c0aad27e6a9f7c89f5b746df")))

(defparameter *esc-y-address-behaviour* "dec-vt52/cursor/esc-y-addresses-line-and-column")

(defparameter *esc-y-source* "libghostty-vt 22d13172, src/terminal/stream.zig:escDispatch has no final Y")

(defparameter *esc-y-address-cases*
  '(("middle" (27 89 36 51) "1;3") ("home-with-spaces" (27 89 32 32) "9;11")
    ("bottom-right" (27 89 55 111) "1;3") ("demo" (27 89 36 51 65 27 89 43 71 66 27 89 49 101) "19;79")))

(defun esc-y-delivery-p (io addresses position)
  (let ((query (append '(27 91 63 50 108) addresses '(27 60 27 91 54 110 27 91 99)))
        (reply (concatenate 'vector #(27 91) (map 'vector #'char-code position) #(82 27 91 63 54 50 59 50 50 99)))
        (sent nil))
    (loop for event in io while (eq nil (getf event :cleanup :missing))
          do (ecase (getf event :direction)
               (:tx (loop for byte across (getf event :octets) do (push byte sent)))
               (:rx (when (and (<= (length query) (length sent))
                               (equal query (reverse (subseq sent 0 (length query))))
                               (equalp reply (getf event :octets)))
                      (return t))
                    (setf sent nil))))))

(defun reviewed-esc-y-cases (run repeat path)
  (let ((receipt (assoc (run-id run) *esc-y-pair-completions* :test #'equal)))
    (when (and receipt repeat
               (equal (run-id run) (getf (run-e2e repeat) :paired-run))
               (every (lambda (role)
                        (and (equal "ghostty-vt" (run-subject role)) (eq :ghostty-vt (run-backend role))
                             (equal (second receipt) (run-standard-id role)) (not (run-level role))
                             (eql 2 (wire-level (run-probe role)))
                             (equal "0.1.0-unstable-2026-08-06" (run-version role))
                             (equal "d5cc6833999746cffdfe0598f7bc801a57b887a9" (run-nixpkgs role))))
                      (list run repeat))
               (equal (third receipt) (media-sha256 (e2e-completion-path path))))
      (loop for (slug address position) in *esc-y-address-cases*
            for id = (format nil "~A#~A" *esc-y-address-behaviour* slug)
            when (every (lambda (role)
                          (let ((result (find id (run-results role) :key #'result-test-id :test #'equal)))
                            (and result (equal *esc-y-address-behaviour* (result-behaviour-id result))
                                 (eq :fail (result-conformance-outcome result))
                                 (esc-y-delivery-p (result-io result) address position))))
                        (list run repeat))
              collect id))))

(defparameter *print-length-pair-completions*
  '(("2026-12-01T074308Z-d9b7" "rxvt-unicode" "00ae4ec0a3b55442eff2a65fd11ce36d860c0b7b404720b42209b3e1f4713c20")))

(defparameter *print-length-source*
  "rxvt-unicode 9.31, src/screen.C: scr_insdel_chars shortens the row's recorded length when it deletes, and scr_printscreen prints only that length")

(defparameter *print-length-cases*
  (list (list :id "dec-vt102/edit/dch-clamps-at-line-end#past-line-end"
              :stimulus (encode-forms '((:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "next row")
                                        (:csi "3;5" #\H) (:csi "99" #\P)))
              :dump (concatenate 'octet-vector #(10 10 10) (utf8-octets "next row") (make-list 21 :initial-element 10))
              :cpr "3;5" :observed '(:grid (:row 3 "") (:row 4 "next row") (:cursor 3 5))
              :expected '(:grid (:row 3 "ABCD") (:row 4 "next row") (:cursor 3 5)))))

(defun print-length-lossy-p (result case)
  (let* ((id (getf case :id))
         (events (loop for e in (result-io result) while (null (getf e :cleanup :missing)) collect e))
         (controls (remove-if-not (lambda (e) (eq :control (getf e :direction))) events))
         (data (getf (first controls) :data))
         (da1 (encode-forms '((:csi "" #\c))))
         (answer (encode-forms '((:csi "?1;2" #\c)))))
    (when (and (equal id (result-test-id result)) (equal (subseq id 0 (position #\# id)) (result-behaviour-id result))
               (eq :fail (result-conformance-outcome result)) (equal (getf case :observed) (result-observed result))
               (equal (getf case :expected) (result-expected result)) (= 1 (length controls))
               (eq :screen-print (first data)) (stringp (second data)) (plusp (length (second data)))
               (typep (getf (cddr data) :offset) '(integer 0 *)))
      (multiple-value-bind (frame begin end) (print-string-frame (second data) #())
        (flet ((burst (direction &rest parts)
                 (let ((chunks (loop while (and events (eq direction (getf (first events) :direction)))
                                     collect (getf (pop events) :octets))))
                   (and chunks (every #'vectorp chunks)
                        (equalp (apply #'concatenate 'vector parts) (apply #'concatenate 'vector chunks))))))
          (and (burst :tx (getf case :stimulus) (encode-forms '((:csi "?6$" #\p))) da1)
               (burst :rx (encode-forms '((:csi "?6;2$" #\y))) answer)
               (burst :tx (encode-forms frame) da1) (burst :rx answer)
               (eq (pop events) (first controls))
               (equalp (concatenate 'vector begin (getf case :dump) end) (getf (cddr data) :bytes))
               (burst :tx (encode-forms '((:csi "6" #\n))) da1)
               (burst :rx (encode-forms `((:csi ,(getf case :cpr) #\R))) answer) (null events)))))))

(defun reviewed-print-length-cases (run repeat path)
  (let ((receipt (assoc (run-id run) *print-length-pair-completions* :test #'equal)))
    (when (and receipt repeat (equal (run-id run) (getf (run-e2e repeat) :paired-run))
               (equal (run-id repeat) (concatenate 'string (run-id run) "-repeat"))
               (every (lambda (role)
                        (and (equal "urxvt" (run-subject role)) (eq :tty (run-backend role))
                             (equal (second receipt) (run-standard-id role)) (not (run-level role))
                             (eql 1 (wire-level (run-probe role))) (equal "9.31" (run-version role))
                             (equal "d5cc6833999746cffdfe0598f7bc801a57b887a9" (run-nixpkgs role))))
                      (list run repeat))
               (equal (third receipt) (media-sha256 (e2e-completion-path path))))
      (loop for case in *print-length-cases* for id = (getf case :id)
            when (every (lambda (role)
                          (let ((result (find id (run-results role) :key #'result-test-id :test #'equal)))
                            (and result (print-length-lossy-p result case))))
                        (list run repeat)) collect id))))

(defun row-instance-policy (run test)
  ;; read-run already checked the completion manifest and semantic records.
  ;; Keep the full environment and terminfo identity for crossing batch boundaries.
  (let* ((instance (find test (getf (run-e2e run) :instances)
                         :key (lambda (item) (getf item :case)) :test #'equal))
         (environment (getf instance :environment))
         (child (getf instance :e2e))
         (terminfo (getf child :terminfo)))
    (when (and (environment-p environment) (equal environment (run-environment run))
               (equal (getf environment :semantic-config-sha256)
                      (getf (getf child :semantic-config) :sha256))
               (or (null terminfo)
                   (and (eq (getf terminfo :adapter) (getf environment :terminal))
                        (member (getf terminfo :schema) (list 1 +keyboard-terminfo-schema+))
                        (or (eq :unavailable (getf terminfo :status))
                            (and (eq :captured (getf terminfo :status))
                                 (sha256-string-p (getf terminfo :sha256)))))))
      (list (run-backend run) (run-nixpkgs run) (environment-fingerprint environment)
            (scope-digest terminfo)))))

(defun paired-row-measurements (target bound primary repeat)
  ;; This proof is for the current scorecard only. References, ratchets and
  ;; loans still require their own complete recording.
  (let* ((entry (first bound)) (behaviour (resolved-behaviour entry))
         (id (behaviour-id behaviour))
         (pins (getf (run-e2e primary) :pins)))
    (when (and repeat (row-replay-pair-p primary repeat)
               (equal (matrix-target-config target) (getf pins :config))
               (equal (run-subject primary) (getf pins :subject))
               (equal (run-standard-id primary) (getf pins :standard))
               (every (lambda (run)
                        (and (not (matrix-run-capped-p run)) (equal (matrix-target-version target) (run-version run))
                             (equal (rest bound) (cdr (assoc id (run-declaration-scopes run) :test #'equal)))))
                      (list primary repeat)))
      (loop for case in (resolved-tests entry)
            for test = (ttest-case-id case)
            for pin = (gethash test (matrix-target-pins target))
            for result = (and pin (pinned-run-result primary pin))
            for peer = (and pin (pinned-run-result repeat pin))
            when (and result peer (eq (result-conformance-outcome result) (result-conformance-outcome peer)))
              append
              (let* ((policy (row-instance-policy primary test))
                     (instances (loop for run in (list primary repeat)
                                      collect (getf (find test (getf (run-e2e run) :instances)
                                                          :key (lambda (i) (getf i :case)) :test #'equal) :id))))
                (when (and policy (equal policy (row-instance-policy repeat test)))
                  (cond ((member case (behaviour-required-rows behaviour))
                         (multiple-value-bind (admitted delivered samples matched)
                             (required-row-evidence behaviour case primary)
                           (when (and samples (equalp samples (nth-value 2 (required-row-evidence behaviour case repeat))))
                             (list (list test policy instances admitted delivered matched)))))
                        ((demo-case-p case) (list (list test policy instances 0 0 nil))))))))))

(defun candidate-case-coverage (run catalog &optional target repeat)
  ;; Keep a compact case roster, not the transcripts or image data, while
  ;; choosing the sources to open for each card.
  (let ((table (make-id-table))
        (e2e (run-e2e run)))
    (when (and target (or (matrix-run-capped-p run) (and repeat (matrix-run-capped-p repeat))))
      (return-from candidate-case-coverage table))
    (dolist (result (run-results run) table)
      (let* ((id (result-behaviour-id result))
             (test (result-test-id result))
             (behaviour (gethash id (catalog-behaviours catalog)))
             (bound (and target (gethash id (matrix-target-scopes target))))
             (pin (and target (gethash test (matrix-target-pins target))))
             (rows (and behaviour (behaviour-required-rows behaviour))))
        (when (and behaviour
                   (or (not target)
                       (and bound pin (equal id (getf pin :behaviour))
                            (not (matrix-obsolete-exclusion-p target (first bound) result))
                            (case (getf e2e :schema)
                              (2 (pinned-run-result run pin))
                              (3 (session-pinned-result run pin))
                              (otherwise t)))))
          (let ((record
                  (or (gethash id table)
                      (setf (gethash id table)
                            (list :scope (list (run-version run) (run-backend run) (run-level run)
                                               (getf (getf e2e :pins) :config)
                                               (assoc id (run-declaration-scopes run) :test #'equal))
                                  :rows (mapcar #'ttest-case-id rows)
                                  :paired (eql 2 (getf e2e :replays))
                                  :measurements (and rows bound (paired-row-measurements target bound run repeat))
                                  :expected (when (and bound (not rows))
                                              (mapcar #'ttest-case-id (resolved-tests (first bound))))
                                  :cases nil)))))
            (push (cons test (cond ((assumption-skip-p result) 0)
                                   ((uncounted-scaled-result-p result) 1)
                                   ((and (member (result-scored-outcome result) '(:pass :fail :deviant :unsupported))
                                         (or (glyph-result-observation result) (glyph-scaled-result-observation result))) 3)
                                   (t 2)))
                  (getf record :cases))))))))

(defun candidate-coverage (candidate id)
  (let ((table (getf candidate :case-coverage)))
    (when table (gethash id table))))

(defun navigation-first-press-p (result case probe actual action check)
  ;; The first input block starts with the runner's DA1 barrier. Bind
  ;; the original mode setup, answer and raw bytes to this one keypress.
  ;; The controller's acknowledgement may arrive during the reply.
  (let* ((steps (case-steps case))
         (events (case-wire-events result))
         (controls (loop for entry in (result-io result) repeat (length events)
                         when (eq :control (getf entry :direction)) collect (getf entry :data)))
         (da (getf probe :da1)))
    (and (equal (first steps) '(:send (:csi "?1" #\l) (:csi "=0" #\u)))
         (loop for step in steps until (eq :input (first step))
               always (and (eq :send (first step))
                           (equalp (apply #'wire-event :tx (rest step)) (pop events))))
         (equalp (pop events) (wire-event :tx *da1-request*))
         (stringp da) (da1-level (first (da1-parameters probe)))
         (equal (if check (list action check) (list action)) controls)
         (every (lambda (event) (member (first event) '(:control :rx))) events)
         (or (not check) (eq :control (caar (last events))))
         (equalp (join-octets (loop for (kind bytes) in events when (eq kind :rx) collect bytes))
                 (concatenate 'vector #(27 91) (map 'vector #'char-code da) actual)))))

(defun navigation-verdict (old new actual complete)
  ;; Rechecking the first comparison cannot say anything about a later
  ;; gesture which the original runner never reached.
  (let* ((match (and new (match-input new actual)))
         (outcome (cond ((null new) :unobservable) ((not match) :fail)
                        (complete :pass) (t :unobservable)))
         (note (cond ((null new) "The original comparison used a cursor movement command. The pinned entry has no key input for this check.")
                     ((not match) "The first key did not match the input bytes from the terminal’s pinned terminfo entry.")
                     (complete "The key matched the input bytes from the terminal’s pinned terminfo entry.")
                     (old "The first key matched its input sequence. The original check used a cursor movement command and stopped before the remaining keys.")
                     (t "The first key matched its input sequence. The recording stopped there because the original check had no normal-mode reference."))))
    (list outcome (list :input :outcome outcome :expected new :actual actual) note
          :expected (list :input new) :tier 1
          :reason (when (eq outcome :unobservable) (list :navigation-reference note)))))

(defun recorded-navigation-verdict (run result case)
  (let* ((id (ttest-case-id case))
         (instances (getf (run-e2e run) :instances))
         (instance (if (session-run-p run) (first instances)
                       (find id instances :test #'equal :key (lambda (i) (getf i :case)))))
         (receipt (getf (getf instance :e2e) :terminfo))
         (reference (reviewed-navigation-terminfo receipt))
         (plan (row-input-plan case))
         (step (second plan))
         (tap (second step)))
    (when (and reference (getf receipt :adapter) (eq (getf receipt :adapter) (getf (run-environment run) :terminal))
               (equal id (result-test-id result)) (equal (run-subject run) (result-subject result))
               (eq :executed (matrix-result-state result))
               (eq :press (caar plan)) (eq :expect-input (first step))
               (equal tap (list :kitty-tap (second (first plan)) 0 nil))
               (equal (input-step-action (first plan))
                      (list :kind :press :key (second tap) :mods nil :event :tap)))
      (let* ((old (resolve-kitty-tap tap nil receipt))
             (new (resolve-kitty-tap tap nil reference))
             (events (row-input-events result))
             (action (first events))
             (check (second events))
             (demo (and (demo-case-p case) (= 2 (length plan)) (not check)
                        (equal id "kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo")))
             (observation (rest (result-observed result)))
             (record (if demo observation check))
             (actual (getf record :actual))
             (before (getf record :outcome)))
        (when (and (not (equal old new))
                   (or demo (not (session-run-p run)))
                   (recognized-plist-p action '(:action :ack))
                   (eq :action (first action)) (equal (second action) (input-step-action (first plan)))
                   (stringp (getf instance :id))
                   (equal (getf instance :id) (getf (getf action :ack) :run))
                   (matrix-action-confirmed-p action (run-subject run))
                   (or (equal (run-subject run) "foot")
                       (nth-value 1 (row-stimulus-evidence :tty run instance 1 (second action) (getf action :ack))))
                   (input-octets-p actual) (plusp (length actual)) (<= (length actual) 65536)
                   (eql 100 (getf record :quiet-ms)) (eql 1000 (getf record :timeout-ms))
                   (or demo
                       (and (recognized-plist-p check '(:row-check :actual :outcome :timeout-ms :quiet-ms :max-bytes))
                            (equal (getf check :row-check) tap) (eql 65536 (getf check :max-bytes))))
                   (eq before (cond ((null old) :unobservable) ((match-input old actual) :pass) (t :fail)))
                   (if (eq before :pass)
                       ;; A later failure or missing reference replaces
                       ;; the result's last observation, not the row log.
                       (and (cddr events) new (not (match-input new actual)))
                       (and (null (cddr events)) (eq before (result-conformance-outcome result))
                            (eq :input (first (result-observed result)))
                            (eq before (getf observation :outcome))
                            (equalp (list action) (getf observation :actions))
                            (equal old (getf observation :expected))
                            (equal (list :input old) (result-expected result))
                            (equalp actual (getf observation :actual))))
                   (navigation-first-press-p result case (if (session-run-p run) (run-probe run) (getf instance :probe))
                                             actual action check))
          (navigation-verdict old new actual demo))))))

(defun reviewed-navigation-verdicts (run repeat target)
  ;; Only the one-press Up demo can be complete in a session. A
  ;; multi-gesture row always needs both independent launch records.
  (when (and target (eq :tty (run-backend run)) (not (equal "kitty" (run-subject run)))
             (getf (run-e2e run) :instances)
             (some (lambda (r) (uiop:string-prefix-p "kitty-keyboard-protocol/" (result-test-id r)))
                   (run-results run))
             (eq (if repeat :pair :session) (matrix-run-kind nil target run repeat nil)))
    (loop for result in (run-results run)
          for id = (result-test-id result)
          for behaviour = (result-behaviour-id result)
          for entry = (and (member behaviour '("kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys"
                                                "kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence"
                                                "kitty-keyboard-protocol/keyboard/keypad-distinct-identity") :test #'equal)
                           (first (gethash behaviour (matrix-target-scopes target))))
          for case = (and entry (find id (resolved-tests entry) :key #'ttest-case-id :test #'equal))
          for pin = (and case (gethash id (matrix-target-pins target)))
          for peer = (and pin repeat (pinned-run-result repeat pin))
          for verdict = (and pin
                             (if repeat
                                 (and peer (eq result (pinned-run-result run pin))
                                      (matrix-replays-agree-p result peer))
                                 (and (demo-case-p case) (eq result (session-pinned-result run pin))))
                             (recorded-navigation-verdict run result case))
          when (and verdict
                    (or (null repeat)
                        (and (let ((policy (row-instance-policy run id)))
                               (and policy (equal policy (row-instance-policy repeat id))))
                             (equalp verdict (recorded-navigation-verdict repeat peer case)))))
            collect (cons id verdict))))

(defun recorded-rectangle-print (result probe)
  ;; The original runner stopped at the first blank. Bind the single
  ;; recorded dump to the rectangle operation, its own printer markers
  ;; and the answer to the delivery check before reading any cells.
  (let* ((events (case-wire-events result))
         (index (position :control events :key #'first))
         (data (and index (getf (nth index (result-io result)) :data)))
         (nonce (second data)) (bytes (getf (cddr data) :bytes))
         (da (getf probe :da1)))
    (when (and index (>= index 4) (= 1 (count :control events :key #'first))
               (eq :screen-print (first data))
               (stringp nonce) (= 16 (length nonce)) (every (lambda (c) (digit-char-p c 16)) nonce)
               (typep (getf (cddr data) :offset) '(integer 0))
               (vectorp bytes) (<= (length bytes) 65536) (every (lambda (b) (typep b 'octet)) bytes)
               (stringp da) (da1-level (first (da1-parameters probe))))
      (multiple-value-bind (forms begin end) (xterm-print-frame nonce)
        (when (equalp (subseq events (- index 4) index)
                      (list (wire-event :tx '(:csi "20;1" #\H) '(:csi "8;34;8;51;7$" #\r))
                            (apply #'wire-event :tx forms)
                            (wire-event :tx *da1-request*)
                            (list :rx (concatenate 'vector #(27 91) (map 'vector #'char-code da)))))
          (let ((dump (print-unwrap bytes begin end)))
            (and dump (parse-print-dump dump 24 :attributed))))))))

(defun reviewed-rectangle-verdict (run result)
  (when (and (eq :unobservable (result-outcome result))
             (eq :unobservable (result-conformance-outcome result))
             (not (result-leaked result)) (null (result-observed result))
             (equal "dec-vt420/rectangles/deccara-changes-attributes#demo" (result-test-id result))
             (eq :xterm (getf (run-environment run) :terminal)) (equal "412" (run-version run))
             (search "screen print cannot show the attributes of the blank cell" (result-note result)))
    (let* ((probe (run-probe run)) (calibration (print-calibration probe))
           (dumps (getf calibration :dumps))
           (expected (result-expected result)))
      (when (and (equal (getf probe :geometry) '(24 80))
                 (eq :attributed (getf calibration :format)) (eql 24 (getf calibration :rows))
                 (member :reverse (getf calibration :attributes))
                 (= 2 (length dumps)) (every #'sha256-string-p dumps) (not (equal (first dumps) (second dumps)))
                 (equal expected '(:grid (:cell 8 33 " " :attrs ()) (:cell 8 34 "T" :attrs (:reverse))
                                         (:cell 8 51 "D" :attrs (:reverse)) (:cell 8 52 "," :attrs ()))))
        (let ((lines (recorded-rectangle-print result probe)))
          (when lines
            (multiple-value-bind (observed problem contradicted) (print-grid-clauses lines (rest expected))
              (when contradicted
                (list :fail (cons :grid observed)
                      (format nil "A readable cell in the recorded print contradicts the expected style. ~A."
                              (string-capitalize problem :end 1))
                      :expected (cons :grid contradicted) :tier 2)))))))))

(defun recorded-verdict (run result)
  (let ((*selected-wezterm-reports*
          (and (eq :tty (run-backend run)) (equal (run-subject run) (result-subject result))
               (equal (run-id run) (result-run-id result))
               (wezterm-report-build-p (run-subject run) (run-max-level run) (run-probe run)
                                       (run-environment run)))))
    (or (and (not (run-max-level run)) (report-verdict result (run-probe run)))
        (reviewed-rectangle-verdict run result))))

(defun skipped-report-name (result)
  ;; A startup probe is not a request made by this test. In particular,
  ;; an answered DA1 in the demo may belong only to its screenshot.
  (let* ((note (result-note result))
         (expected (result-expected result))
         (events (case-wire-events result))
         (writes (loop for (direction bytes) in events when (eq direction :tx) collect bytes)))
    (when (and writes (every (lambda (event) (eq t (getf event :cleanup)))
                             (nthcdr (length events) (result-io result))))
      (let ((sent (join-octets writes)))
        (cond ((and (equal note "DECRQCRA not answered") (consp expected) (eq (first expected) :checksum)
                    (not (search #(42 121) sent))) "screen checksum (DECRQCRA)")
              ((and (equal note "no route: needs one of :decrqpsr") (not (search #(36 119) sent)))
               "presentation state (DECRQPSR)")
              ((and (equal note "no route: needs one of :decrqss") (not (search #(36 113) sent)))
               "setting (DECRQSS)"))))))

(defun resize-mode-delivery-check-p (result probe)
  ;; Input blocks resynchronise in the middle of a case. Those events
  ;; belong to input cleanup. Require the complete subsequent exchange
  ;; in the test itself, independent of either cleanup or a screenshot.
  (when (and (equal (result-expected result) '(:mode (:dec 2048) :set))
             (uiop:string-prefix-p "in-band-resize-2048/" (result-behaviour-id result)))
    (let* ((request '(:csi "?2048$" #\p))
           (query (wire-event :tx request))
           (io (result-io result))
           (tail (member query io :test #'equalp
                         :key (lambda (entry) (list (getf entry :direction) (getf entry :octets))))))
      (when (third tail)
        (let ((exchange (copy-result result)))
          (setf (result-io exchange)
                (list* (first tail) (second tail)
                       (loop for event in (cddr tail) while (eq :rx (getf event :direction)) collect event)))
          (equalp #() (fenced-report-bytes exchange probe request)))))))

(defun recorded-report-request (result)
  ;; CHECK-INTENSITY-REPORT records a reply matcher. Recognise exactly
  ;; the runner's two SGR patterns here, for the delivery note only.
  (let ((expected (result-expected result)) (note (result-note result)))
    (if (and (consp expected) (eq (first expected) :reply) (equal note "DECRQSS not answered")
             (intensity-report-pattern
              (list (list :decrqss '(:send (:dcs "$qm")) (cons :expect-reply (rest expected))))))
        (values '(:dcs "$qm") "graphic rendition report (DECRQSS)")
        (unanswered-report-request expected note))))

(defun recorded-report-reason (run result)
  ;; Reconstruct what was tried, without changing an outcome or the
  ;; explanation stored in the recording.
  (when (and (eq :unobservable (result-outcome result)) (not (result-leaked result))
             (member (first (effective-unobservable-reason result)) '(:reply-silent :no-report-route)))
    (or (reviewed-silence-reason run result)
        (let ((name (skipped-report-name result)))
          (when name
            (list :skipped-report
                  (format nil "The test had no available reader for this report. It did not send a ~A request." name))))
        (multiple-value-bind (request name) (recorded-report-request result)
          (when (and request (or (equalp #() (fenced-report-bytes result (run-probe run) request))
                                 (resize-mode-delivery-check-p result (run-probe run))))
            (list :fenced-silence
                  (format nil "The terminal answered the delivery check. No ~A arrived before that answer." name)))))))

(defun reviewed-report-reasons (run repeat)
  (when (or (and (eq (run-backend run) :ghostty-vt) (not repeat))
            (and (eq (run-backend run) :tty) (getf (run-e2e run) :admitted)
                 (eq :verified (getf (run-e2e run) :cleanup))
                 (if repeat (row-replay-pair-p run repeat) (eql 1 (getf (run-e2e run) :replays)))))
    (loop for result in (run-results run)
          for id = (result-test-id result)
          for reason = (recorded-report-reason run result)
          when (and reason
                    (or (not repeat)
                        (let ((other (find id (run-results repeat) :key #'result-test-id :test #'equal)))
                          (and other (equal reason (recorded-report-reason repeat other))))))
            collect (cons id reason))))

(defun reviewed-report-verdicts (run repeat)
  ;; Re-read old wire evidence only after the caller verifies admission
  ;; and completion. For pairs require the identical verdict, including
  ;; the exact malformed reply, from each independent measurement.
  (let ((e2e (run-e2e run)))
    (when (or (and (eq :ghostty-vt (run-backend run)) (equal "ghostty-vt" (run-subject run))
                   (not repeat) (null e2e))
              (and (eq :tty (run-backend run)) (getf e2e :admitted)
                   (eq :verified (getf e2e :cleanup))
                   (if repeat
                       (and (eql 2 (getf e2e :replays))
                            (equal (run-id run) (getf (run-e2e repeat) :paired-run))
                            (eq :verified (getf (run-e2e repeat) :cleanup)))
                       (eql 1 (getf e2e :replays)))))
      (loop for result in (run-results run)
            for id = (result-test-id result)
            for verdict = (recorded-verdict run result)
            when (and verdict
                      (or (not repeat)
                          (let ((other (find id (run-results repeat) :key #'result-test-id :test #'equal)))
                            (and other (equal verdict (recorded-verdict repeat other))))))
              collect (cons id verdict)))))

(defun unmatched-glyph-frames (result run source)
  ;; Preserve the ordinary atlas decision. Only an executed, fully
  ;; anchored "no match" with every control intact admits a second look.
  (let* ((id (result-test-id result)) (obs (glyph-result-observation result))
         (block (first (getf obs :blocks))) (hashes (getf block :hashes))
         (controls (first (getf (getf obs :plan) :controls)))
         (epochs (getf obs :epochs)) (captures (getf obs :captures)))
    (when (and obs (eq :unobservable (result-outcome result))
               (eq :unobservable (result-conformance-outcome result)) (not (result-leaked result))
               (eq result (pinned-run-result run (list :id id :source-hash source :behaviour (result-behaviour-id result))))
               (eq :glyph (first (result-expected result)))
               (getf obs :executed) (eq :two-level (getf obs :class))
               (equal (getf obs :oracles) '(:in-frame :raster)) (glyph-decision-proof-p obs)
               (eq :unobservable (getf obs :decision)) (null (getf obs :finding))
               (= 1 (length (getf obs :blocks))) (eq :no-match (getf block :finding))
               (notany (lambda (key) (getf block key)) '(:candidate :index :decision-a :decision-b))
               (glyph-controls-proved-p block controls)
               (equal (getf hashes :raster) (getf hashes :controls))
               (not (member (getf hashes :target) (getf hashes :controls) :test #'equal))
               (= 3 (length epochs)) (apply #'= epochs)
               (equal '(:s0 :s1 :s2) (mapcar (lambda (frame) (getf frame :frame)) captures)))
      (loop for frame in captures
            for item = (find (getf frame :path) (result-evidence result) :test #'equal
                             :key (lambda (it) (getf it :path)))
            for capture = (getf item :capture)
            unless (and (eq :png (getf item :kind)) (not (getf item :nondeterministic))
                        (eq :stable (getf capture :settle)) (not (getf capture :stability-excluded))
                        (equal (getf capture :crop) (getf (run-environment run) :crop))
                        (eql (getf capture :geometry-epoch) (first epochs))
                        (equal (getf item :pixels-sha256) (getf frame :rgba-sha256)))
              do (return nil)
            collect item))))

(defun reviewed-glyph-reading (kind result frames env)
  ;; Reconstruct the windows from the original clause. Match each one
  ;; to the recorded reference and raster before identifying the image.
  (destructuring-bind (s0 s1 s2) frames
    (let* ((size (getf env :cell-size)) (geometry (getf env :geometry))
           (obs (glyph-result-observation result)) (block (first (getf obs :blocks)))
           (hashes (getf block :hashes)) (record (getf obs :plan))
           (plan (and (equal geometry '(24 80)) s0 s1 s2
                      (plan-glyph (second (result-expected result)) geometry size s0 '(0 0 0 255) :s1 s1)))
           (window (first (getf record :targets))) (controls (first (getf record :controls))))
      (when (and plan (equal record (glyph-plan-evidence plan))
                 (loop for frame in frames for key in '(:s0 :s1 :target)
                       always (equal (getf hashes key) (pixels-fingerprint (cell-window-pixels frame window size)))))
        (let ((target (cell-window-pixels s2 window size))
              (samples (loop for control in controls collect (cell-window-pixels s2 (getf control :window) size))))
          (when (and (equal (getf hashes :controls) (mapcar #'pixels-fingerprint samples))
                     (glyph-contradiction-p kind target
                                            (if (eq kind :boxed-pound) (first samples) (car (last samples)))
                                            (mapcar (lambda (control) (getf control :label)) controls) size))
            (list :fail (result-observed result)
                  (ecase kind
                    (:boxed-pound "Both launches drew a hollow box in place of each £. The control showed £ correctly and the rest of the line matched.")
                    (:shifted-lines "After the reset, both rows began with an extra horizontal stroke followed by the line-drawing characters ┌──┐. The test expected the letters lqqk. Both launches agreed."))
                  :tier 4)))))))

(defun reviewed-glyph-verdicts (run repeat path)
  (let ((env (run-environment run)))
    (when (and repeat (eq :tty (run-backend run)) (glyph-scoring-subject-p (run-subject run))
               (eq :m4-glyph (getf env :render-profile)) (equal env (run-environment repeat))
               (some (lambda (result) (and (eq :unobservable (result-outcome result))
                                           (glyph-contradiction-kind result env))) (run-results run))
               (row-replay-pair-p run repeat))
      (loop for result in (run-results run)
            for id = (result-test-id result) for kind = (glyph-contradiction-kind result env)
            for peer = (and kind (find id (run-results repeat) :test #'equal :key #'result-test-id))
            for instance = (and peer (find id (getf (run-e2e run) :instances)
                                           :key (lambda (i) (getf i :case)) :test #'equal))
            for source = (getf (getf instance :e2e) :source-hash)
            for a = (and (sha256-string-p source) (unmatched-glyph-frames result run source))
            for b = (and a (unmatched-glyph-frames peer repeat source))
            for verdict = (and b (equal (result-expected result) (result-expected peer))
                               (equal (getf (glyph-result-observation result) :plan)
                                      (getf (glyph-result-observation peer) :plan))
                               (not (nth-value 1 (glyph-cold-agreement (glyph-result-observation result)
                                                                     (glyph-result-observation peer))))
                               (reviewed-glyph-reading kind result
                                                       (mapcar (lambda (x y) (matching-appearance-image x y env path)) a b)
                                                       env))
            when verdict collect (cons id verdict)))))

(defun result-candidate (root run path &key indexed catalog repeat target)
  (refuse-dev-run run path)
  (when repeat (refuse-dev-run repeat (sibling-pathname path ".repeat.lisp")))
  (let* ((card (sibling-pathname path ".card.md"))
         (card (and (probe-file card) (root-relative card root)))
         (incomplete
           (when catalog
             (loop for id in (remove-duplicates (mapcar #'result-behaviour-id (run-results run)) :test #'equal)
                   for behaviour = (gethash id (catalog-behaviours catalog))
                   when (and behaviour (behaviour-required-rows behaviour)
                             (not (and (or repeat (setf repeat (read-reference-run (sibling-pathname path ".repeat.lisp"))))
                                       (row-family-pair-p behaviour run repeat :require-match nil)))) collect id))))
    (list* :case-coverage (and catalog (candidate-case-coverage run catalog target repeat))
           :reviewed-reports (when indexed
                               (append (reviewed-report-verdicts run repeat)
                                       (reviewed-navigation-verdicts run repeat target)
                                       (reviewed-glyph-verdicts run repeat path)
                                       (reviewed-appearance-verdicts run repeat path)))
           :reviewed-report-reasons (when indexed (reviewed-report-reasons run repeat))
           :reviewed-esc-y (and indexed (reviewed-esc-y-cases run repeat path))
           :reviewed-print-length (and indexed (reviewed-print-length-cases run repeat path))
           :incomplete-families incomplete
           :decided-failures (and incomplete (decided-failures catalog run repeat incomplete))
           :row-notes
           (when (and catalog (some (lambda (r)
                                     (let ((b (gethash (result-behaviour-id r) (catalog-behaviours catalog))))
                                       (and b (behaviour-required-rows b)))) (run-results run)))
             (let ((path (probe-file (known-pathname-for root (run-subject run) (run-standard-id run)))))
               (when path (captured-row-notes run (read-known path)))))
           :run (run-stub run) :path path :key (scored-run-key path)
           :directory (root-relative (uiop:pathname-directory-pathname path) root)
           :card card
           :observational-only (set-difference (mapcar #'result-behaviour-id (remove-if-not #'uncounted-scaled-result-p (run-results run)))
                                               (mapcar #'result-behaviour-id (scored-results (run-results run))) :test #'equal)
           :behaviours (remove-duplicates (mapcar #'result-behaviour-id (run-results run)) :test #'equal)
           (when indexed
             (list :generation (list :generation (or card (root-relative path root))
                                     (run-subject run) (run-id run)))))))

(defun result-candidates (root &optional catalog visitor matrix on-acquisition)
  (let ((candidates '()))
    (flet ((record (path run &optional repeat indexed)
             (let* ((target (and matrix (matrix-target-for matrix (run-subject run) (run-standard-id run))))
                    (item (result-candidate root run path :indexed indexed :catalog catalog :repeat repeat
                                           :target target)))
               ;; A historical whole run can still have a labelled direct
               ;; scorecard. Its level limit excludes it from case merging
               ;; and the survey, and a capped E2E stand-in is never used.
               (when (and target (or (run-e2e run) (not (run-level run))))
                 (setf (getf item :behaviours)
                       (remove-if-not (lambda (id) (candidate-coverage item id)) (getf item :behaviours))))
               (when visitor (funcall visitor item run repeat))
               (push item candidates))))
      (dolist (path (run-pathnames root))
        (let ((run (read-loose-report-run path root)))
          (unless (getf (run-e2e run) :paired-run) (record path run))))
      ;; All indexed sources still reach the matrix, even if every case
      ;; in the pair has a newer entry on its acquisition page.
      (map-acquisitions root (lambda (path run repeat purpose)
                               (record path run repeat t)
                               (when on-acquisition (funcall on-acquisition path run repeat purpose)))
                        :newest-first t))
    (nreverse candidates)))

(defun superseded-results (catalog root)
  (let ((superseded (make-hash-table :test 'equal)))
    (dolist (record (catalog-verifications catalog) superseded)
      (let* ((id (verification-record-behaviour record)) (behaviour (gethash id (catalog-behaviours catalog)))
             (entries (verification-record-reference record)))
        (dolist (entry entries)
          (let ((path (and (getf entry :superseded-by) (run-file-for root entry))))
            (when (and path
                       (or (not (and behaviour (behaviour-required-rows behaviour)))
                           (call-with-reference-readers root
                             (lambda (read-reference hash-file)
                               (let ((file (gethash id (catalog-locations catalog))))
                                 (and file (not (reference-replacement-problem root file id entry entries
                                                                               read-reference hash-file behaviour)))))
                             catalog)))
              (setf (gethash (list id (scored-run-key path)) superseded) t))))))))

(defun current-result-groups (catalog root &optional matrix on-acquisition)
  (let ((superseded (superseded-results catalog root))
        (groups (make-hash-table :test 'equal)))
    (dolist (candidate
             (if matrix
                 (call-with-reference-readers
                  root
                  (lambda (read-reference hash-file)
                    (declare (ignore read-reference))
                    (result-candidates root catalog
                                       (lambda (candidate run repeat)
                                         (matrix-record-run matrix run repeat candidate superseded hash-file))
                                       matrix on-acquisition))
                  catalog)
                 (result-candidates root catalog nil (make-matrix-index :catalog catalog :root root)))
             groups)
      (let* ((run (getf candidate :run))
             (key (list (run-subject run) (run-standard-id run)))
             (behaviours (or (gethash key groups)
                             (setf (gethash key groups) (make-hash-table :test 'equal)))))
        (dolist (id (getf candidate :behaviours))
          (when (gethash id (catalog-behaviours catalog))
            (push (cons candidate (gethash (list id (getf candidate :key)) superseded))
                  (gethash id behaviours))))))))

(defun audit-matrices (catalog root &optional visit-case)
  (with-read-memo
    ;; The survey retains only the observations from each recording.
    (let ((index (make-matrix-index :catalog catalog :root root))
          (*retain-run-snapshots* nil))
      (current-result-groups catalog root index)
      (matrix-survey index visit-case))))

(defun current-candidate (id eligible)
  (let ((preferred
          (remove-if (lambda (pair)
                       (or (member id (getf (car pair) :observational-only) :test #'equal)
                           (and (member id (getf (car pair) :incomplete-families) :test #'equal)
                                (not (member id (getf (car pair) :decided-failures) :test #'equal)))))
                     eligible)))
    (caar (or preferred eligible))))

(defun select-case-sources (id current eligible)
  ;; The first actual execution wins for each case in newest-first order.
  ;; A skipped assertion or an uncalibrated glyph observation cannot hide a
  ;; calibrated result. A new failure and a new correction are both retained.
  (let ((coverage (candidate-coverage current id)))
    (when (and coverage (not (getf coverage :rows)))
      (let ((picked (make-id-table)) (order nil))
        (loop for (candidate) in eligible
              for record = (candidate-coverage candidate id)
              when (and record (equal (getf coverage :scope) (getf record :scope)))
                do (loop for (test . rank) in (reverse (getf record :cases))
                         for old = (gethash test picked)
                         when (or (not old) (> rank (car old)))
                           do (unless old (push test order))
                              (setf (gethash test picked) (cons rank candidate))))
        (loop for test in (nreverse order) collect (cons test (cdr (gethash test picked))))))))

(defun select-row-sources (id eligible)
  ;; Inspect only the most recent cold pair for each row. A newer unproved
  ;; row cannot be silently replaced by a convenient old measurement.
  (let ((rows nil) (picked (make-id-table)) (policy nil) (instances nil)
        (extras nil) (seen (make-id-table))
        (admitted 0) (delivered 0) (matched 0))
    (loop for (candidate) in eligible
          for record = (candidate-coverage candidate id)
          when (and (getf record :rows) (getf record :paired))
            do (unless rows (setf rows (getf record :rows)))
               (loop for (test) in (getf record :cases)
                     unless (gethash test seen)
                       do (setf (gethash test seen) t)
                          (destructuring-bind (&optional name scope ids a d pass)
                              (assoc test (getf record :measurements) :test #'equal)
                            (if (member test rows :test #'equal)
                                (progn
                                  (unless (and name (or (null policy) (equal scope policy))
                                               (not (intersection ids instances :test #'equal)))
                                    (return-from select-row-sources nil))
                                  (setf policy scope instances (append ids instances) (gethash test picked) candidate)
                                  (incf admitted a) (incf delivered d) (when pass (incf matched)))
                                (when name (push (list test scope candidate) extras))))))
    (when (and rows (= (length rows) (hash-table-count picked)))
      (let ((cases (append (loop for test in rows collect (cons test (gethash test picked)))
                           (loop for (test scope source) in extras
                                 when (equal scope policy) collect (cons test source)))))
        (when (rest (remove-duplicates (mapcar #'cdr cases)))
          (values cases (list :expected (length rows) :admitted admitted
                              :delivered delivered :matched matched)))))))

(defun current-selections (behaviours)
  (loop for id in (sort (loop for id being the hash-keys of behaviours collect id) #'string<)
        for ordered = (sort (copy-list (gethash id behaviours)) #'newer-scored-p :key #'car)
        for active = (remove-if #'cdr ordered)
        ;; Prefer the actual configuration even if the limited run is newer.
        ;; Keep the latter in the history of this behaviour.
        for eligible = (or (remove-if (lambda (pair) (run-level (getf (car pair) :run))) active)
                           active)
        for current = (current-candidate id eligible)
        for (rows proof) = (when (getf (candidate-coverage current id) :rows)
                             (multiple-value-list (select-row-sources id eligible)))
        for cases = (or rows (select-case-sources id current eligible))
        for sources = (remove-duplicates (mapcar #'cdr cases))
        for primary = (if (and cases (not (member current sources))) (cdar cases) current)
        when primary
          collect (list id primary (remove-if (lambda (item) (or (eq item primary) (member item sources)))
                                             (mapcar #'car ordered))
                        cases proof)))

(defun reviewed-scorecard-result (result candidate)
  ;; The review receipts cover both halves of a pair. Use the same
  ;; projection for direct rows, loans and their cold checks, leaving
  ;; the sealed results available to other readers.
  (let* ((test (result-test-id result))
         (verdict (cdr (assoc test (getf candidate :reviewed-reports) :test #'equal)))
         (reason (cdr (assoc test (getf candidate :reviewed-report-reasons) :test #'equal))))
    (cond ((member test (getf candidate :reviewed-print-length) :test #'equal)
           (let ((view (copy-result result)))
             (setf (result-conformance view) (list :outcome :unobservable :tier (result-conformance-tier result))
                   (result-unobservable-reason view)
                   '(:no-screen-readback "screen print cannot read row 3: the delete request shortened the recorded length below the remaining text; the stored print-route verdict is fail")
                   (result-observed view) (list :print-row-lossy :source *print-length-source* :measured (result-observed result)))
             (project-result view)))
          ((member test (getf candidate :reviewed-esc-y) :test #'equal)
           (let ((view (copy-result result)))
             (setf (result-conformance view) (list :outcome :unsupported :tier (result-conformance-tier result))
                   (result-observed view) (list :esc-y-delivered :source *esc-y-source* :measured (result-observed result)))
             (project-result view)))
          (verdict (apply-report-verdict result verdict))
          (reason (let ((view (copy-result result)))
                    (setf (result-unobservable-reason view) reason)
                    view))
          (t result))))

(defun load-selected-runs (selected)
  (let ((loaded (make-hash-table :test 'eq)))
    (loop for (id current nil cases) in selected
          do (push id (gethash current loaded))
             (loop for (nil . source) in cases do (pushnew id (gethash source loaded) :test #'equal)))
    (loop for candidate being the hash-keys of loaded using (hash-value ids)
          do (let ((run (scorecard-run-view (read-run (getf candidate :path)) candidate)))
               (setf (run-results run)
                     (remove-if-not (lambda (result) (member (result-behaviour-id result) ids :test #'equal))
                                    (run-results run))
                     (gethash candidate loaded)
                     (list* :run run (remove-plist-key candidate :run)))))
    (loop for (id current earlier cases proof) in selected
          for base = (gethash current loaded)
          for missing = (set-difference (getf (candidate-coverage current id) :expected)
                                        (mapcar #'car cases) :test #'equal)
          for partial = (or missing
                            (some (lambda (case) (not (eq current (cdr case)))) cases)
                            (and cases (/= (length cases) (length (behaviour-results (getf base :run) id)))))
          collect
          (list id (if partial
                       (list* :case-sources (loop for (test . item) in cases
                                                  collect (cons test (gethash item loaded)))
                              :row-coverage proof :missing-cases missing base)
                       base)
                earlier))))

(defun behaviour-source-results (id source)
  (if (getf source :case-sources)
      (loop for (test . item) in (getf source :case-sources)
            collect (or (find test (run-results (getf item :run)) :key #'result-test-id :test #'equal)
                        (error "Missing selected case ~A in ~A" test (getf item :path))))
      (behaviour-results (getf source :run) id)))

(defun refuse-unpublishable-sources (catalog root selected)
  (loop for (nil current) in selected
        do (loop for source in (selected-behaviour-sources current)
                 for run = (getf source :run)
                 do (check-run-backend run catalog)
                    (refuse-stale-engine-run run (getf source :path) root)))
  selected)

(defun current-card-path (key)
  (format nil "results/~A/~A.card.md" (first key) (second key)))

(defun agreed-value (values)
  (let ((distinct (remove-duplicates values :test #'equal)))
    (and (= 1 (length distinct)) (first distinct))))

(defun current-score (catalog sources &optional matrix)
  (let* ((runs (sort (remove-duplicates (loop for (nil . source) in sources append (selected-behaviour-sources source)))
                     #'newer-scored-p))
         (base (first runs))
         (run (copy-structure (getf base :run))))
    (setf (run-results run)
          (loop for (id . source) in sources
                append (behaviour-source-results id source))
          (run-version run)
          (agreed-value (loop for source in runs collect (run-version (getf source :run)))))
    (let ((score (score-run run catalog :sources sources)))
      (list* :source base :sources runs :composite-run run
             (loop for (key value) on score by #'cddr
                   append (list key (if (eq key :behaviours)
                                        (loop for entry in value
                                              for source = (cdr (assoc (getf entry :id) sources :test #'equal))
                                              for other = (matrix-other-row-records matrix run entry)
                                              collect (append (when source (list :source source))
                                                              (when other (list :other-row-records other))
                                                              entry))
                                        value)))))))

(defun card-standard-target (catalog standard-id sections)
  (cond ((or (own-behaviours catalog standard-id) (gethash standard-id (catalog-overrides catalog)))
         (list :library standard-id))
        ((member standard-id sections :test #'string=) (list :made-of standard-id))
        (t (list :standards (standard-row-anchor standard-id)))))

(defparameter *route-gap-mark* "‡")

(defvar *route-gap-catalogs* (make-hash-table :test #'eq :weakness :key :synchronized t))

(defun read-route-gaps (path catalog)
  (let ((seen (make-hash-table :test #'equal)))
    (loop for row in (read-data-file path)
          do (check-plist row '(:subject :behaviour :reason :ruling) path row)
             (dolist (key '(:subject :behaviour :reason :ruling))
               (unless (and (stringp (getf row key)) (plusp (length (getf row key))))
                 (data-fail path row "expected a nonempty string for ~S" key)))
             (let* ((subject (getf row :subject)) (id (getf row :behaviour))
                    (pair (cons subject id)))
               (unless (and (gethash subject (catalog-subjects catalog))
                            (gethash id (catalog-behaviours catalog)))
                 (data-fail path row "unknown route-gap subject or behaviour"))
               (when (gethash pair seen)
                 (data-fail path row "duplicate route gap for ~A on ~A" id subject))
               (setf (gethash pair seen) t))
          collect row)))

(defun route-gap-declarations (catalog)
  (when (catalog-root catalog)
    (multiple-value-bind (rows cached) (gethash catalog *route-gap-catalogs*)
      (if cached rows
          (let ((path (merge-pathnames "library/route-gaps.lisp" (catalog-root catalog))))
            (setf (gethash catalog *route-gap-catalogs*)
                  (when (probe-file path) (read-route-gaps path catalog))))))))

(defun selected-route-gaps (catalog scored projection &optional (set :provisional))
  (let* ((run (getf scored :run))
         (subject-id (run-subject run))
         (rows (remove subject-id (route-gap-declarations catalog)
                       :key (lambda (row) (getf row :subject)) :test-not #'equal)))
    (when rows
      (let ((selected (target-selection catalog (or (gethash subject-id (catalog-subjects catalog)) (make-subject))
                                        (run-standard-id run) projection (score-set-statuses set)))
            (entries (getf (getf scored :score) :behaviours)))
        (loop for row in rows
              for id = (getf row :behaviour)
              when (and (find id selected :key #'behaviour-id :test #'equal)
                        (not (find id entries :key (lambda (entry) (getf entry :id)) :test #'equal)))
                collect row)))))

(defun route-gap-name (catalog row)
  (let* ((id (getf row :behaviour))
         (behaviour (find-behaviour catalog id)))
    (list :link (list :behaviour id) (or (getf (plain-fields behaviour nil) :plain-title) id))))

(defun route-gap-disclosure (catalog rows)
  (when rows
    (let ((reasons (remove-duplicates (mapcar (lambda (row) (getf row :reason)) rows)
                                      :test #'equal :from-end t)))
      (inlines (format nil "~D cannot be run on this route: " (length rows))
               (join-inlines
                (loop for reason in reasons
                      collect (inlines
                               (join-inlines (loop for row in rows
                                                   when (equal reason (getf row :reason))
                                                     collect (route-gap-name catalog row)) ", ")
                               " (" reason ")"))
                "; ")
               ". Excluded from passed/total."))))

(defun card-coverage-blocks (catalog scored cells sections)
  (let* ((run (getf scored :run))
         (subject-id (run-subject run))
         (standard-id (run-standard-id run))
         (subject (or (gethash subject-id (catalog-subjects catalog)) (make-subject)))
         (entries (getf (getf scored :score) :behaviours))
         (own (eq :own (nth-value 1 (standard-role catalog standard-id))))
         (target (target-coverage catalog subject standard-id entries))
         (coverage (if own (target-coverage catalog subject standard-id entries :closure) target))
         (selected (getf coverage :selected))
         (covered (getf coverage :covered))
         (uncounted (getf coverage :uncounted))
         (route-gaps (selected-route-gaps catalog scored (if own :closure :direct)))
         (never-run (- (getf coverage :never-run) (length route-gaps)))
         (outside (getf coverage :outside))
         (unscored (- (length (effective-behaviours catalog standard-id
                                                    :bindings (subject-claim-bindings subject standard-id)))
                      selected))
         (name (standard-display-name catalog standard-id))
         (cell (find-persona-cell cells subject-id standard-id))
         (lent (if cell (getf (getf (getf cell :accounting) :provisional) :lent) 0)))
    (when (plusp selected)
      (list (list :paragraph
                  (inlines
                   (if (= covered selected)
                       (format nil "This card covers ~[~;the only behaviour~:;all ~:*~D behaviours~] in " selected)
                       (format nil "This card covers ~D of the ~D behaviour~:P in " covered selected))
                   (list :link (card-standard-target catalog standard-id sections) name)
                   (if (plusp unscored)
                       (format nil " that can be scored. ~[~;One more behaviour there has~:;~:*~D more behaviours there have~] a disputed or unsettled rule and ~:*~[~;is~:;are~] never scored."
                               unscored)
                       ".")
                   (when (plusp uncounted)
                     (format nil " ~A" (uncounted-sentence (getf coverage :uncounted-reasons))))
                   (when (plusp never-run)
                     (format nil " The ~:[other~;remaining~] ~[~;one has~:;~:*~D have~] not been run on ~A for this card."
                             (plusp uncounted) never-run (subject-plain-name catalog subject-id)))
                   (when route-gaps (inlines " " (route-gap-disclosure catalog route-gaps)))
                   (when (and own (plusp (getf target :selected)))
                     (format nil " The overview compares only this standard's own rules; this card covers ~A."
                             (cond ((/= (getf target :covered) (getf target :selected))
                                    (format nil "~D of those ~D" (getf target :covered) (getf target :selected)))
                                   ((= 1 (getf target :selected)) "the only one")
                                   (t (format nil "all ~D of them" (getf target :selected))))))
                   (when (plusp lent)
                     (inlines (format nil " For ~D of those, the overview's score for this column~A uses results this terminal recorded for other targets; see "
                                      lent *derived-mark*)
                              (list :link (list :target standard-id subject-id) "how that score is put together")
                              "."))
                   (when (plusp outside)
                     (format nil " The card has ~D recorded outcome~:P in all, including ~D for behaviours outside this standard."
                             (getf coverage :counted) outside))))))))

(defun add-card-coverage (catalog root cards &optional groups)
  (let ((cells (persona-cells catalog cards root groups))
        (sections (made-of-sections catalog (remove-duplicates
                                             (mapcar (lambda (card) (run-standard-id (getf card :run))) cards)
                                             :test #'string=))))
    (dolist (card cards cards)
      (nconc (getf card :score) (list :coverage-blocks (card-coverage-blocks catalog card cells sections))))))

(defun scorecards-from-groups (catalog root groups history &optional matrix)
  (add-card-coverage
   catalog root
   (sort (loop for key being the hash-keys of groups using (hash-value behaviours)
               for selected = (refuse-unpublishable-sources
                               catalog root (load-selected-runs (current-selections behaviours)))
               for score = (and selected
                                (current-score catalog (loop for (id current) in selected
                                                             collect (cons id current))
                                               matrix))
               for path = (current-card-path key)
               when selected
                 collect (list :run (getf (getf score :source) :run) :path (getf (getf score :source) :path)
                               :directory (getf (getf score :source) :directory)
                               :score score :card path
                               :rows (loop for (id current earlier) in selected
                                           collect (cons id (list :run (getf current :run) :path (getf current :path)
                                                                  :directory (getf current :directory)
                                                                  :score score :card path
                                                                  :earlier (and history earlier))))))
         (lambda (left right)
           (let ((left-run (getf left :run)) (right-run (getf right :run)))
             (if (string= (run-subject left-run) (run-subject right-run))
                 (< (standard-rank catalog (run-standard-id left-run))
                    (standard-rank catalog (run-standard-id right-run)))
                 (string< (run-subject left-run) (run-subject right-run))))))
   groups))

(defun matrix-result-detail (result candidate)
  ;; Use the same reviewed readings and explanations as the source card.
  (result-problem-inlines (reviewed-scorecard-result result candidate)))

(defun current-scorecards (catalog root &key history on-acquisition)
  (with-read-memo
    ;; Scores hold their own projections of the selected sources.
    (let* ((*retain-run-snapshots* nil)
           (index (make-matrix-index :catalog catalog :root root :describe-result #'matrix-result-detail))
           (groups (current-result-groups catalog root index on-acquisition))
           (cards (scorecards-from-groups catalog root groups history index))
           (survey (matrix-survey index)))
      ;; The overview, comparison and test pages share one selection.
      (when survey
        (dolist (card cards) (nconc card (list :matrix-survey survey))))
      cards)))

(defun unobservable-entry-reasons (entry subject)
  (let ((coverage (getf entry :row-coverage)))
    (or (loop for result in (getf entry :results)
              when (unobservable-result-p result)
                collect (cons (result-test-id result)
                              (or (effective-unobservable-reason result subject)
                                  (list nil (or (result-note result) "No reason recorded.")))))
        (list (cons nil (if (and coverage (< (getf coverage :matched) (getf coverage :expected)))
                            (list :rows-incomplete
                                  (format nil "~D of ~D required rows observed."
                                          (getf coverage :matched) (getf coverage :expected)))
                            '(nil "No unobservable case or incomplete family found.")))))))

(defun unobservable-class (reason)
  (if (and (eq (first reason) :no-report-route)
           (or (equal (second reason) "printer byte observation is unavailable")
               (printer-form-detail-p (second reason))))
      :printer
      (cdr (assoc (first reason) *unobservable-classes*))))

(defun census-field (value)
  (substitute-if #\Space (lambda (char) (member char '(#\Tab #\Newline #\Return)))
                 (if value (princ-to-string value) "")))

(defun write-unobservable-census (cards root stream diagnostics)
  (let ((pairs (make-hash-table :test #'equal)) (unclassified 0) (scopes 0))
    (format stream "~{~A~^~C~}~%" (list "subject" #\Tab "behaviour" #\Tab "standard" #\Tab
                                         "effective_level" #\Tab "run" #\Tab "case" #\Tab
                                         "class" #\Tab "reason" #\Tab "detail"))
    (dolist (card cards)
      (dolist (entry (getf (getf card :score) :behaviours))
        (when (eq (getf entry :outcome) :unobservable)
          (let* ((source (getf entry :source)) (run (getf source :run))
                 (subject (run-subject run)) (id (getf entry :id)))
            (incf scopes)
            (setf (gethash (cons subject id) pairs) t)
            (dolist (case-reason (unobservable-entry-reasons entry subject))
              (let* ((reason (cdr case-reason)) (class (unobservable-class reason))
                     (detail (second reason)))
                (unless class (incf unclassified))
                (format stream "~{~A~^~C~}~%"
                        (loop for field in (list subject id (run-standard-id run)
                                                (or (run-level run) (wire-level (run-probe run)))
                                                (root-relative (getf source :path) root) (car case-reason)
                                                (string-upcase (symbol-name (or class :unclassified)))
                                                (and (first reason) (string-downcase (symbol-name (first reason))))
                                                (if (consp detail)
                                                    (format nil "~A=~(~A~)" (car detail) (cdr detail))
                                                    detail))
                              for separator = nil then #\Tab
                              when separator collect separator
                              collect (census-field field)))))))))
    (format diagnostics "~D current pairs; ~D card scopes; ~D unclassified rows~%"
            (hash-table-count pairs) scopes unclassified)
    (if (zerop unclassified) 0 1)))

(defun library-documents (catalog root library-directory
                          &key site acquisition-links (cards (current-scorecards catalog root :history (not site))))
  (refuse-compare-directory-clashes catalog)
  (let* ((groups (cond (site (make-id-table)) (acquisition-links) (t (behaviour-acquisition-groups root))))
         (compared (compare-standard-ids catalog cards))
         (documents
           (loop for behaviour in (all-behaviours catalog)
                 for id = (behaviour-id behaviour)
                 for runs = (sort (loop for card in cards
                                        for row = (cdr (assoc id (getf card :rows) :test #'equal))
                                        when row collect row)
                                  (lambda (left right) (library-row< catalog left right)))
                 collect (list (format nil "~A/README.md" id)
                               (format nil "library/~A/index.html" id)
                               (behaviour-location id)
                               (behaviour-document catalog behaviour runs library-directory (gethash id groups) root)
                               :library))))
    (sort (append (list (list "README.md" "library/index.html" '("library")
                              (library-index-document catalog library-directory root compared)
                              :library)
                        (list "standards.md" "library/standards.html" '("library")
                              (standards-document catalog root) :standards)
                        (list "made-of.md" "library/made-of.html" '("library")
                          (made-of-document catalog cards) :terminals)
                        (list "coverage.md" "library/coverage.html" '("library")
                              (coverage-document catalog cards root) :coverage)
                        (list "gaps.md" "library/gaps.html" '("library")
                              (gaps-document catalog cards) :gaps))
                  (derived-target-documents catalog cards root)
                  (compare-documents catalog cards compared :library-directory library-directory)
                  documents)
          #'string< :key #'first)))

(defun library-pages (catalog root library-directory &key (encode #'identity) acquisition-links
                                                       (cards (current-scorecards catalog root :history t)))
  (merge 'list
         (loop for (relative nil location document) in (library-documents catalog root library-directory :cards cards
                                                                          :acquisition-links acquisition-links)
               collect (cons relative (funcall encode (render-markdown document location))))
         (sort (map-test-results cards
                                 (lambda (target location document)
                                   (cons (subseq (target-path target :markdown) (length "library/"))
                                         (funcall encode (render-markdown document location)))))
               #'string< :key #'car)
         #'string< :key #'car))

(defun existing-markdown-pages (library-directory)
  (mapcar (lambda (path) (root-relative path library-directory))
          (directory (merge-pathnames "**/*.md" library-directory))))

(defun missing-file-paths (directory items)
  (loop for item in items
        append (loop for path in (evidence-paths item)
                     unless (handler-case
                                (checked-media-path directory path
                                                    (and (equal path (getf item :path)) (getf item :sha256)))
                              (error () nil))
                       collect path)))

(defun reference-run-pathnames (catalog root)
  (remove-duplicates (loop for record in (catalog-verifications catalog)
                           append (loop for entry in (verification-record-reference record)
                                        for path = (run-file-for root entry)
                                        when path collect path))
                     :test #'equal :key #'scored-run-key))

(defun missing-run-evidence (root &optional catalog)
  (loop for path in (remove-duplicates (append (run-pathnames root)
                                               (and catalog (reference-run-pathnames catalog root)))
                                       :test #'equal :key #'scored-run-key)
        for directory = (uiop:pathname-directory-pathname path)
        append (loop for result in (run-results (refuse-dev-run (read-run path) path))
                     append (mapcar (lambda (missing) (root-relative (merge-pathnames missing directory) root))
                                    (missing-file-paths directory (result-evidence result))))))

(defun missing-exemplar-evidence (catalog library-directory)
  (loop for (id override-in) in (append (mapcar (lambda (behaviour) (list (behaviour-id behaviour) nil))
                                                (all-behaviours catalog))
                                        (mapcar (lambda (override)
                                                  (list (override-of override) (override-in override)))
                                                (all-overrides catalog)))
        for provenance = (read-exemplar-provenance library-directory id override-in)
        for directory = (merge-pathnames (uiop:parse-unix-namestring (exemplar-subdirectory id override-in))
                                         library-directory)
        append (mapcar (lambda (missing) (format nil "library/~A~A" (exemplar-subdirectory id override-in) missing))
                       (missing-file-paths directory (getf provenance :evidence)))))

(defun missing-media (catalog root library-directory)
  (append (missing-run-evidence root catalog) (missing-exemplar-evidence catalog library-directory)))

(defun write-rendered-pages (directory pages)
  (loop for (relative . bytes) in pages
        for target = (merge-pathnames (uiop:parse-unix-namestring relative) directory)
        do (ensure-directories-exist target)
           (with-open-file (stream target :direction :output :if-exists :supersede :element-type 'octet)
             (write-sequence bytes stream))))

(defun write-library (catalog root library-directory &key acquisition-links (cards (current-scorecards catalog root :history t)))
  ;; Finish rendering before replacing any files. Keep only the UTF-8
  ;; bytes of each completed page while the rest of the matrix is built.
  (let ((pages (library-pages catalog root library-directory :cards cards :encode #'utf8-octets
                              :acquisition-links acquisition-links)))
    (write-rendered-pages library-directory pages)
    (values (mapcar #'car pages)
            (sort (set-difference (existing-markdown-pages library-directory) (mapcar #'car pages)
                                  :test #'string=)
                  #'string<))))

(defun capture-time (run-id)
  (if (and (stringp run-id)
           (>= (length run-id) 18)
           (char= (char run-id 10) #\T)
           (char= (char run-id 17) #\Z))
      (format nil "~A:~A:~AZ" (subseq run-id 0 13) (subseq run-id 13 15) (subseq run-id 15 17))
      run-id))

(defun demo-result (results)
  (let ((captured (remove-if-not #'presentation-evidence results)))
    (or (find "demo" captured :key (lambda (result) (test-slug-text (result-test-id result)))
                              :test #'string=)
        (first captured))))

(defun evidence-extension (item)
  (string-downcase (symbol-name (getf item :kind))))

(defun exemplar-file-names (items)
  (let ((seen (make-hash-table :test 'equal)))
    (mapcar (lambda (item)
              (let* ((extension (evidence-extension item))
                     (count (incf (gethash extension seen 0))))
                (format nil "exemplar~:[-~D~;~*~].~A" (= count 1) count extension)))
            items)))

(defun clear-exemplar-files (directory)
  (dolist (file (directory (merge-pathnames "exemplar*.*" directory)))
    (delete-file file)))

(defparameter *simulator-crt-sentences*
  '("The picture comes through the simulator's CRT effect, so it is slightly curved and glows."
    "Its CRT effect curves and glows slightly."))

(defparameter *flat-simulator-caveat*
  "The picture comes from the simulator's flat build, which copies each dot of the emulated screen straight into the picture instead of using its CRT effect, so it is not curved and does not glow.")

(defun exemplar-render-route (run)
  (let ((environment (run-environment run)))
    (when (consp environment)
      (let ((package (getf environment :version))
            (store (getf environment :package-store)))
        (when (and (eq :vt100 (getf environment :terminal))
                   (eq :m4-glyph (getf environment :render-profile))
                   (stringp package) (uiop:string-prefix-p "terminal-simulator-flat-" package)
                   (store-path-p store) (eql 43 (position #\- store :start 11))
                   (string= package store :start2 44))
          :flat-simulator)))))

(defun render-route-caveat (route caveat)
  (when (eq route :flat-simulator)
    (let ((crt (and caveat (find-if (lambda (sentence) (search sentence caveat)) *simulator-crt-sentences*))))
      (cond (crt
             (let ((start (search crt caveat)))
               (concatenate 'string (subseq caveat 0 start) *flat-simulator-caveat*
                            (subseq caveat (+ start (length crt))))))
            (caveat (format nil "~A ~A" caveat *flat-simulator-caveat*))
            (t *flat-simulator-caveat*)))))

(defun import-exemplar (run run-directory behaviour-id override-in exemplar result library-directory)
  (let* ((route (exemplar-render-route run))
         (directory (merge-pathnames (uiop:parse-unix-namestring
                                      (exemplar-subdirectory behaviour-id override-in))
                                     library-directory))
         (items (presentation-evidence result))
         (sources (mapcar (lambda (item)
                            (probe-file (merge-pathnames (uiop:parse-unix-namestring (getf item :path))
                                                         run-directory)))
                          items))
         (present (loop for item in items
                        for source in sources
                        when source collect (cons item source)))
         (copied (mapcar (lambda (pair name)
                          (let ((item (copy-list (car pair))))
                            (setf (getf item :path) name)
                            (when (getf item :poster)
                              (setf (getf item :poster) (concatenate 'string (pathname-name (pathname name)) "-poster.png")))
                            item))
                         present (exemplar-file-names (mapcar #'car present)))))
    (when (missing-file-paths run-directory items)
      (return-from import-exemplar
        (list :behaviour behaviour-id :override-in override-in :files nil
              :missing (missing-file-paths run-directory items)
              :problem "missing capture or poster; existing exemplar retained")))
    (dolist (pair present)
      (check-media-budget (cdr pair) (getf (car pair) :kind))
      (when (getf (car pair) :poster)
        (check-media-budget (checked-media-path run-directory (getf (car pair) :poster)) :png)))
    (when present
      (ensure-directories-exist directory)
      (clear-exemplar-files directory)
      (loop for pair in present
            for source = (cdr pair)
            for item in copied
            do (uiop:copy-file source (merge-pathnames (getf item :path) directory))
               (when (getf item :poster)
                 (uiop:copy-file (merge-pathnames (getf (car pair) :poster) run-directory)
                                 (merge-pathnames (getf item :poster) directory))))
      (write-data-forms
       (list `(exemplar :behaviour ,behaviour-id
                        :override-in ,(data-keyword override-in)
                        :system ,(data-keyword (run-subject run))
                        :subject-version ,(run-version run)
                        :standard ,(data-keyword (run-standard-id run))
                        :run ,(run-id run)
                        :test ,(result-test-id result)
                        :outcome ,(result-outcome result)
                        :captured-at ,(capture-time (run-id run))
                        :caveat ,(getf exemplar :caveat)
                        ,@(when route
                            (list :render-route route
                                  :render-route-caveat (render-route-caveat route (getf exemplar :caveat))))
                        :capture-command ,(run-capture-command run)
                        :environment ,(run-environment run)
                        :evidence ,copied))
       (merge-pathnames "exemplar.lisp" directory)))
    (list :behaviour behaviour-id :override-in override-in :directory directory :files copied
          :missing (loop for item in items
                         for source in sources
                         unless source collect (getf item :path)))))

(defun refused-import (id override-in problem)
  (list :behaviour id :override-in override-in :files '() :missing '() :problem problem))

(defun animated-demo-test (behaviour override)
  (find-if (lambda (test)
             (and (demo-test-p test)
                  (some (lambda (step) (and (snapshot-step-p step)
                                           (getf (rest step) :animation)))
                        (case-steps test))))
           (or (and override (override-tests override)) (behaviour-tests behaviour))))

(defun refuse-engine-exemplars (run run-path)
  (refuse-dev-run run run-path)
  (when (eq :common-term-engine (run-backend run))
    (error 'ttest-error
           :message (format nil "~A is a common-term engine run; engine captures are never exemplars of a terminal's behaviour"
                            run-path)))
  run)

(defun import-exemplars (catalog run-path library-directory &key storage-admission selection)
  (let* ((run (refuse-engine-exemplars (read-run run-path) run-path))
         (run-directory (uiop:pathname-directory-pathname run-path))
         (overridden (overriding-standards catalog (run-standard-id run))))
    (loop for (id) in (behaviour-outcomes run)
          for behaviour = (gethash id (catalog-behaviours catalog))
          for override-in = (cdr (assoc id overridden :test #'string=))
          for exemplar = (getf (plain-fields behaviour (find-override catalog id override-in)) :exemplar)
          for animated = (and behaviour (animated-demo-test behaviour (find-override catalog id override-in)))
          for result = (if animated
                           (find (ttest-case-id animated) (behaviour-results run id)
                                 :key #'result-test-id :test #'equal)
                           (demo-result (behaviour-results run id)))
          when (and behaviour (equal (exemplar-system-id exemplar) (run-subject run))
                    (or (not selection) (funcall selection behaviour override-in result)))
            collect (cond ((emulation-only-evidence-p catalog (run-subject run) behaviour)
                           (refused-import id override-in
                                           (format nil "~A only emulates ~A; an emulation is never an exemplar of the behaviour it emulates"
                                                   (run-subject run) (emulated-standard catalog (run-subject run)))))
                          ((getf (standard-reference-impl (find-standard catalog (behaviour-home behaviour)))
                                  :unavailable-reference)
                           (refused-import id override-in "origin reference is unavailable; cross-check evidence is not an original exemplar"))
                          ((and (run-environment run) (not (environment-p (run-environment run))))
                           (refused-import id override-in "capture environment is incomplete or invalid"))
                          ((and (run-environment run) (not storage-admission))
                           (refused-import id override-in "storage admission is required before importing pinned E2E evidence"))
                          ((and storage-admission
                                (not (check-storage-admission (getf storage-admission :new-unique-bytes)
                                                              (getf storage-admission :site-bytes))))
                           (refused-import id override-in "storage admission failed"))
                          ((null result)
                           (refused-import id override-in "this run captured nothing for it"))
                          ((some (lambda (item) (getf item :nondeterministic)) (result-evidence result))
                           (refused-import id override-in "nondeterministic capture cannot establish an exemplar"))
                          ((not (eq :pass (result-conformance-outcome result)))
                           (refused-import id override-in
                                           (format nil "not imported: its capture came from test ~A, which came out ~(~A~), so it would not show the behaviour working"
                                                   (result-test-id result) (result-outcome result))))
                          ((and animated (not (some #'verified-animation-p (result-evidence result))))
                           (refused-import id override-in "animated demo needs a verified GIF with target-region change and poster"))
                          (t (import-exemplar run run-directory id override-in exemplar result
                                              library-directory))))))

(defun import-problem-p (import)
  (or (getf import :problem) (getf import :missing)))


(defparameter *standard-short-names*
  '(("ecma-48" . "ECMA-48") ("ecma-35" . "ECMA-35") ("dec-vt52" . "VT52") ("dec-vt100" . "VT100")
    ("dec-vt102" . "VT102") ("dec-vt220" . "VT220") ("dec-vt320" . "VT320") ("dec-vt420" . "VT420")
    ("dec-vt520" . "VT520") ("xterm" . "xterm own") ("xterm-mouse" . "xterm mouse")
    ("xterm-modified-keys" . "xterm keys") ("bracketed-paste" . "bracketed paste")
    ("osc-52-clipboard" . "OSC 52 clipboard") ("xterm-color-control" . "xterm colours")
    ("xterm-extended-sgr-color" . "256/true colour") ("xterm-alt-screen" . "alt screen")
    ("xterm-title" . "titles") ("xterm-queries" . "xterm queries") ("xterm-winops" . "window ops")
    ("rxvt-unicode" . "urxvt") ("st" . "st") ("kitty" . "kitty own")
    ("xterm-terminal" . "xterm, the terminal") ("kitty-terminal" . "kitty, the terminal")
    ("linux-console" . "Linux console") ("dumb" . "dumb terminal") ("plan9-rio-text" . "rio text window")
    ("plan9port-rio-text" . "9term") ("plan9port-win-text" . "acme win")
    ("kitty-keyboard-protocol" . "kitty keyboard") ("kitty-graphics-protocol" . "kitty graphics")
    ("synchronized-output-2026" . "sync output") ("in-band-resize-2048" . "in-band resize")
    ("osc8-hyperlinks" . "hyperlinks") ("wcwidth-spec" . "wcwidth")
    ("terminal-unicode-core" . "Unicode core")))

(defun known-short-name (standard-id)
  (cdr (assoc standard-id *standard-short-names* :test #'string=)))

(defun standard-short-name (standard-id)
  (or (known-short-name standard-id) standard-id))

(defparameter *subject-short-names*
  '(("alacritty" . "Alacritty") ("ghostty" . "Ghostty") ("ghostty-vt" . "libghostty-vt")
    ("terminal-simulator-vt100" . "VT100 (emulated)") ("tmux-in-xterm" . "tmux in xterm")
    ("urxvt" . "rxvt-unicode") ("wezterm" . "WezTerm") ("xterm-102" . "xterm VT102")
    ("xterm-220" . "xterm VT220") ("xterm-220-8bit" . "xterm VT220 (8-bit)")
    ("xterm-220-nrcs" . "xterm VT220 (German)") ("xterm-220-udk" . "xterm VT220 (UDK)")
    ("xterm-320" . "xterm VT320") ("xterm-420" . "xterm VT420") ("xterm-520" . "xterm VT520")
    ("xterm-525" . "xterm VT525")))

(defun subject-short-name (subject-id)
  (or (cdr (assoc subject-id *subject-short-names* :test #'string=)) subject-id))

(defun score-fraction-text (row)
  (if (plusp (getf row :determinable))
      (format nil "~D/~D" (getf row :pass) (getf row :determinable))
      "—"))

(defun score-tooltip (row)
  (let ((determinable (getf row :determinable)))
    (cond ((zerop determinable) "Not measured yet: no definite result counts toward this score")
          ((getf row :reliable) (format nil "~A passed" (format-percent (getf row :det-score))))
          (t (format nil "Only ~D behaviour~:P gave a definite answer, too few for a meaningful percentage"
                     determinable)))))

(defun score-band (row)
  (let ((score (getf row :det-score)))
    (cond ((zerop (getf row :determinable)) "none")
          ((not (getf row :reliable)) "small")
          ((= score 1) "all")
          ((>= score 9/10) "most")
          ((>= score 1/2) "some")
          (t "low"))))

(defparameter *own-row-anchor* "measured-own")

(defun projected-card-target (scored projection)
  (if (and (eq projection :own) (getf scored :card))
      (list :flavoured (card-target scored "measured-set") (card-target scored *own-row-anchor*))
      (card-target scored)))

(defun cross-check-counts (row)
  (format nil "~D pass, ~D fail~{, ~A~}" (getf row :pass) (getf row :fail)
          (loop for key in '(:deviant :unsupported :refused-by-policy :unobservable :needs-interaction :error)
                for count = (getf row key) when (plusp count) collect (format nil "~D ~(~A~)" count key))))

(defun incomplete-coverage-p (accounting)
  (and accounting (< (getf accounting :definite)
                     (- (getf accounting :selected) (getf accounting :not-applicable)))))

(defparameter *incomplete-mark* "·")

(defun thin-coverage-p (row accounting)
  (and (not (getf row :hide-ratios))
       (plusp (getf row :determinable))
       (incomplete-coverage-p accounting)
       (zerop (floor (* 10 (target-measured-share accounting))))))

(defun thin-coverage-text (row accounting &optional (mark ""))
  (format nil "~A~A ~A ~D of ~D" (score-fraction-text row) mark *incomplete-mark* (getf accounting :definite)
          (- (getf accounting :selected) (getf accounting :not-applicable))))

(defun incomplete-coverage-class (accounting)
  (format nil " part part-~D" (floor (* 10 (target-measured-share accounting)))))

(defun matrix-cell (scored &optional (projection :direct) accounting)
  (let* ((row (projected-score-row (getf scored :score) :provisional projection))
         (hidden (getf row :hide-ratios))
         (scored-p (plusp (getf row :determinable)))
         (partial (and (not hidden) (incomplete-coverage-p accounting)))
         (share (and partial (derived-share-text accounting)))
         (gaps (getf accounting :route-gaps))
         (route-note (when gaps (format nil "~D cannot be run on this route" (length gaps)))))
    (inlines (list :span (list :class (format nil "score score-~A~@[~A~]" (if hidden "none" (score-band row))
                                              (and partial scored-p (incomplete-coverage-class accounting)))
                               :title (format nil "~A~@[; ~A~]"
                                              (cond (hidden "Cross-check only; no score is shown")
                                                    (partial (format nil "~A; ~A" (score-tooltip row) share))
                                                    (t (score-tooltip row)))
                                              route-note)
                               :label (when (or partial route-note)
                                        (format nil "~A~@[; ~A~]~@[; ~A~]"
                                                (if scored-p (format nil "~A passed" (score-fraction-text row)) "No score yet")
                                                share route-note)))
                   (list :link (projected-card-target scored projection)
                         (format nil "~A~A"
                                 (cond ((and hidden scored-p) (cross-check-counts row))
                                       ((thin-coverage-p row accounting) (thin-coverage-text row accounting))
                                       ((and partial scored-p) (concatenate 'string (score-fraction-text row) *incomplete-mark*))
                                       (t (score-fraction-text row)))
                                 (if gaps *route-gap-mark* "")))))))

(defun subject-anchor (subject-id)
  (format nil "terminal-~A" subject-id))

(defun run-subjects (runs)
  (sort (remove-duplicates (mapcar (lambda (scored) (run-subject (getf scored :run))) runs)
                           :test #'string=)
        #'string<))

(defun transport-validation-subject-p (runs subject)
  (some (lambda (scored)
          (let ((run (getf scored :run)))
            (and (string= (run-subject run) subject) (transport-validation-run-p run))))
        runs))

(defun firmware-evidence-subject-label (runs subject)
  (some (lambda (scored)
          (let ((run (getf scored :run)))
            (and (string= (run-subject run) subject) (firmware-evidence-label run))))
        runs))

(defun overview-subject-suffix (catalog runs subject)
  (cond ((and (equal subject "common-term")
              (null (subject-declared-claims (find-subject catalog subject))))
         " · cross-checks only")
        ((transport-validation-subject-p runs subject) " · transport validation only")
        ((firmware-evidence-subject-label runs subject)
         (format nil " · ~A, not original hardware" (firmware-evidence-subject-label runs subject)))))

(defun overview-subject-paragraph (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (list :paragraph
          (inlines (list :strong (subject-plain-name catalog subject-id))
                   " " (list :sub (list :code (subject-display-name catalog subject-id)))
                   (and subject (subject-explain subject)
                        (inlines " — " (subject-explain subject))))
          :id (subject-anchor subject-id))))

(defun overview-subject-blocks (catalog runs)
  (let* ((subjects (run-subjects runs))
         (engines (remove-if-not (lambda (id) (engine-only-subject-p catalog id)) subjects))
         (terminals (set-difference subjects engines :test #'string=)))
    (append
     (when terminals
       (cons (list :heading 2 (inlines "The terminals"))
             (mapcar (lambda (id) (overview-subject-paragraph catalog id))
                     (sort (copy-list terminals) #'string<))))
     (when engines
       (list* (list :heading 2 (inlines "Engine-only development subjects"))
              (list :paragraph
                    (inlines "These are terminal engines run by ttest without their application's window, keyboard handling, font or renderer. They are development aids, not terminals, and their results never stand in for, upgrade or vote for any terminal's results. "
                             *common-term-maintainer-disclosure*))
              (mapcar (lambda (id) (overview-subject-paragraph catalog id)) engines))))))

(defun run-standards (catalog runs)
  (sort (remove-duplicates (mapcar (lambda (scored) (run-standard-id (getf scored :run))) runs)
                           :test #'string=)
        #'< :key (lambda (id) (standard-rank catalog id))))

(defun find-scored (runs subject standard)
  (find-if (lambda (scored)
             (let ((run (getf scored :run)))
               (and (string= (run-subject run) subject)
                    (string= (run-standard-id run) standard))))
           runs))

(defun role-runs (catalog runs role)
  (remove-if-not (lambda (scored) (eq role (standard-role catalog (run-standard-id (getf scored :run))))) runs))

(defun derived-measured-share (accounting)
  (ratio-or-nil (getf accounting :definite) (- (getf accounting :selected) (getf accounting :not-applicable))))

(defun derived-share-text (accounting)
  (let ((share (derived-measured-share accounting)))
    (format nil "~D of ~D behaviours that apply gave a definite answer~@[ (~A)~]"
            (getf accounting :definite) (- (getf accounting :selected) (getf accounting :not-applicable))
            (and share (format-percent share)))))

(defun derived-matrix-cell (cell)
  (let* ((accounting (getf (getf cell :accounting) :provisional))
         (row (getf accounting :row))
         (partial (and (plusp (getf row :determinable)) (incomplete-coverage-p accounting))))
    (inlines (list :span (list :class (format nil "score score-~A~@[~A~]" (score-band row)
                                              (and partial (incomplete-coverage-class accounting)))
                               :title (format nil "~A. Put together from several runs; ~A."
                                              (score-tooltip row) (derived-share-text accounting))
                               :label (format nil "~A~A, put together from several runs; ~A"
                                              (score-fraction-text row) *derived-mark* (derived-share-text accounting)))
                   (list :link (list :target (getf cell :persona) (getf cell :subject))
                         (if (thin-coverage-p row accounting)
                             (thin-coverage-text row accounting *derived-mark*)
                             (concatenate 'string (score-fraction-text row) *derived-mark*
                                          (if partial *incomplete-mark* ""))))))))

(defun derived-caption ()
  (inlines *derived-mark* " Put together from this terminal's run of that target and from results it recorded for other targets whose tests are exactly the same, each checked against a direct run of the same test; part of the target may have no result. Open the cell for the count."))

(defun matrix-section-id (standard)
  (concatenate 'string "cases-" standard))

(defun matrix-cell-id (cell)
  (format nil "~A--~A" (matrix-section-id (getf cell :standard)) (getf cell :subject)))

(defun comparison-survey (cards)
  ;; Historical and standalone cards can predate the case inventory. Never
  ;; present a fraction of behaviours as a fraction of individual tests.
  (let ((survey (getf (first cards) :matrix-survey)))
    (when (some (lambda (row) (and (getf row :tests)
                                   (> (matrix-applicable row) (getf row :missing)))) survey)
      survey)))

(defun test-page-target (row &optional anchor)
  (list :tests (getf row :standard) (getf row :subject) anchor))

(defun comparison-test-key (test)
  (list (matrix-test-id test) (matrix-test-group test)))

(defun comparison-test-suffix (key)
  (subseq (scope-digest key) 0 12))

(defun comparison-subject-name (id)
  (cond ((equal id "wezterm-kitty-keyboard") "WezTerm (kitty keys)")
        ((equal id "ghostty-vt") "libghostty-vt (engine)")
        ((equal id "common-term") "common-term (cross-check)")
        ((equal id "inetutils-telnet") "GNU Telnet")
        ((equal id "plink-telnet") "Plink")
        (t (subject-short-name id))))

(defun comparison-target-name (id)
  (cond ((equal id "xterm-terminal") "xterm (VT420)")
        ((equal id "kitty-terminal") "kitty protocols")
        ((equal id "xterm") "xterm extensions")
        ((equal id "kitty") "kitty extensions")
        ((equal id "telnet-nvt") "Telnet NVT")
        (t (standard-short-name id))))

(defun matrix-undecided (row)
  (+ (getf row :unobservable) (getf row :visual) (getf row :refused)))

(defun test-fraction (row)
  (let ((n (matrix-applicable row)))
    (if (plusp n) (format nil "~D/~D" (getf row :passed) n) "n/a")))

(defun test-comparison-cell (row)
  (let* ((n (matrix-applicable row))
         (passed (getf row :passed))
         (band (cond ((zerop n) "none")
                     ((= passed n) "all")
                     ((>= passed (* 9/10 n)) "most")
                     ((>= passed (* 1/2 n)) "some")
                     ((plusp (getf row :failed)) "low")
                     (t "small")))
         (title (if (zerop n) "No applicable tests"
                    (format nil "~D of ~D tests passed. ~D failed, ~D unsupported, ~D inconclusive, ~D blocked."
                            passed n (getf row :failed) (getf row :unsupported)
                            (matrix-undecided row) (matrix-open-count row)))))
    (inlines (list :span (list :class (format nil "score score-~A" band) :title title :label title)
                   (list :link (test-page-target row) (test-fraction row))))))

(defun overview-matrix-block (catalog runs &optional cells survey)
  (let ((subjects (sort (union (run-subjects runs)
                               (remove-duplicates (loop for cell in (append cells survey) collect (getf cell :subject))
                                                  :test #'string=) :test #'string=)
                        #'string<))
        (standards (sort (union (run-standards catalog runs)
                                (remove-duplicates
                                 (append (loop for cell in cells collect (getf cell :persona))
                                         (loop for row in survey collect (getf row :standard)))
                                 :test #'string=) :test #'string=)
                         #'< :key (lambda (id) (standard-rank catalog id))))
        (compared (compare-standard-ids catalog runs)))
    (list :table
          (cons (inlines "terminal")
                (mapcar (lambda (id)
                          (inlines (list :span (list :class "col-label" :title (standard-display-name catalog id))
                                         (if (member id compared :test #'string=)
                                             (list :link (list :compare id) (standard-short-name id))
                                             (standard-short-name id)))))
                        standards))
          (loop for subject in subjects
                collect (cons (inlines (list :span (list :title (subject-display-name catalog subject))
                                             (if (member subject (run-subjects runs) :test #'string=)
                                                 (list :link (format nil "#~A" (subject-anchor subject))
                                                       (subject-short-name subject))
                                                 (subject-short-name subject)))
                                       (overview-subject-suffix catalog runs subject))
                              (mapcar (lambda (standard)
                                        (let* ((scored (find-scored runs subject standard))
                                               (cell (find-persona-cell cells subject standard))
                                               (counts (matrix-survey-for survey subject standard))
                                               (score (cond (cell (derived-matrix-cell cell))
                                                            (scored
                                                             (let ((projection (nth-value 1 (standard-role catalog standard))))
                                                               (matrix-cell scored projection
                                                                            (coverage-accounting catalog scored projection :provisional)))))))
                                          (cond (score score)
                                                (counts (inlines "—")))))
                                      standards)))
          :class "matrix" :row-headers t)))

(defun overview-table-blocks (catalog runs heading intro legend &optional cells survey)
  (when (or runs cells survey)
    (append (list (list :heading 3 (inlines heading))
                  (list :paragraph intro)
                  (overview-matrix-block catalog runs cells survey)
                  (list :paragraph (inlines legend)))
            (when cells (list (list :paragraph (derived-caption)))))))

(defun persona-columns-text (catalog runs cells)
  (let ((personas (remove-if-not (lambda (id) (persona-subjects id))
                                 (union (run-standards catalog (role-runs catalog runs :compatibility))
                                        (mapcar (lambda (cell) (getf cell :persona)) cells)
                                        :test #'string=))))
    (if personas
        " “xterm, the terminal” is xterm as it ships, in its default VT420 personality with its own extensions; “kitty, the terminal” is kitty's own protocols, since what kitty does as an ordinary VT-style terminal is not yet described."
        " xterm and kitty have no column here yet. For xterm, see VT420 in this table and “xterm own” below.")))

(defparameter *comparison-sections*
  '(("DEC terminals" "dec-vt52" "dec-vt100" "dec-vt102" "dec-vt220" "dec-vt320" "dec-vt420" "dec-vt520")
    ("Terminal emulators" "xterm-terminal" "rxvt-unicode" "st" "kitty-terminal")
    ("Text and character width" "ecma-48" "ecma-35" "wcwidth-spec" "terminal-unicode-core")
    ("Keyboard, mouse and clipboard" "kitty-keyboard-protocol" "xterm-modified-keys" "xterm-mouse"
     "bracketed-paste" "osc-52-clipboard")
    ("Colour, graphics and links" "xterm-color-control" "xterm-extended-sgr-color"
     "kitty-graphics-protocol" "osc8-hyperlinks")
    ("Screen and window controls" "xterm-alt-screen" "xterm-title" "xterm-winops"
     "synchronized-output-2026" "in-band-resize-2048")
    ("Terminal extensions and queries" "xterm" "xterm-queries" "kitty")
    ("Telnet clients" "telnet-nvt")))

(defun test-overview-table (catalog cards survey standards)
  (let ((subjects (run-subjects cards)))
    (list :table
          (cons (inlines (string-capitalize (comparison-subject-noun (first standards))))
                (loop for id in standards
                      for name = (comparison-target-name id)
                      collect (inlines (list :span (list :title (standard-display-name catalog id))
                                             (list :link (list :compare id) name)))))
          (loop for subject in (sort (remove-duplicates (mapcar (lambda (row) (getf row :subject)) survey)
                                                       :test #'equal) #'string<)
                for name = (comparison-subject-name subject)
                collect (cons (inlines (list :span (list :title (subject-display-name catalog subject))
                                             (if (member subject subjects :test #'equal)
                                                 (list :link (format nil "#~A" (subject-anchor subject)) name)
                                                 name)))
                              (loop for standard in standards
                                    for row = (matrix-survey-for survey subject standard)
                                    collect (if row (test-comparison-cell row) (inlines "—")))))
          :class "matrix" :row-headers t)))

(defun test-overview-blocks (catalog cards survey)
  ;; Section names are presentation only. A newly added target must appear
  ;; even before it has been assigned a section.
  (let ((remaining (copy-list survey))
        (blocks nil) (links nil))
    (loop for (title . group) in (append *comparison-sections* '(("Other targets")))
          for rows = (if group (loop for row in remaining when (member (getf row :standard) group :test #'equal)
                                     collect row)
                         remaining)
          when rows
            do (let* ((ids (remove-duplicates (mapcar (lambda (row) (getf row :standard)) rows) :test #'equal))
                      (standards (if group (loop for id in group when (member id ids :test #'equal) collect id)
                                     (sort ids #'string<)))
                      (anchor (concatenate 'string "compare-" (first standards))))
                 (setf remaining (set-difference remaining rows))
                 (push (list :link (format nil "#~A" anchor) title) links)
                 (push (list :heading 3 (inlines title) :id anchor) blocks)
                 (when (member "xterm-terminal" standards :test #'equal)
                   (push (list :paragraph (inlines "The xterm target includes its VT420 behaviour and extensions. The kitty target covers kitty’s own protocols.")) blocks))
                 (when (member "telnet-nvt" standards :test #'equal)
                   (push (list :paragraph (inlines "These tests check the connection between a client and a server. They do not exercise a terminal display.")) blocks))
                 (push (test-overview-table catalog cards rows standards) blocks)))
    (append
     (list (list :paragraph
                 (inlines '(:strong "Tests passed / applicable tests") ". Select a score to see individual tests. Select a column heading for an illustrated guide and a comparison table. "
                          '(:link "#test-counts" "How to read the scores") "."))
           (list :paragraph (join-inlines (nreverse links) " · ")))
     (nreverse blocks)
     (list (list :heading 3 (inlines "How to read the results") :id "test-counts")
           (list :paragraph
                 (inlines "Each score counts individual tests, including drafts and demos. Unsupported, blocked and inconclusive tests stay in the total and appear separately from failures. "
                          '(:em "n/a") " means no tests apply. A test can count for several targets when the terminal, test, setup and prerequisites match. "
                          "A cross-check does not imply a claim of compatibility."))
           (list :paragraph
                 (inlines '(:link (:coverage "case-coverage") "Check test coverage")
                          (when (some (lambda (row) (plusp (+ (matrix-undecided row) (matrix-open-count row)))) survey)
                            (inlines " " '(:link (:coverage "case-gaps") "Why cases have no verdict"))))
                 :id "coverage-links")
           (list :paragraph
                 (inlines "Unsupported applies to the feature or report the test requested. For example, a terminal can draw underlined text even if it cannot report the text style."))))))

(defun overview-matrix-blocks (catalog runs repository)
  (when (null runs)
    (return-from overview-matrix-blocks (list (list :paragraph (inlines "No runs have been recorded yet.")))))
  (let ((survey (comparison-survey runs)))
    (when survey
      (return-from overview-matrix-blocks (test-overview-blocks catalog runs survey))))
  (let ((cells (persona-cells catalog runs))
        (survey (getf (first runs) :matrix-survey)))
    (append
     (list (list :paragraph
                 (inlines "Scores are "
                          '(:strong "passed/total")
                          " for behaviours with a definite result, including drafts and rules awaiting re-verification. A dot (·) after a score means part of that target has no definite result yet"
                          (if repository
                              "."
                              "; the line under the score shows how much of the target does.")
                          " Where less than a tenth of the target has a definite result, the dot is followed by how many behaviours that apply gave one, out of how many apply."
                          (when (some (lambda (run)
                                        (selected-route-gaps catalog run
                                                             (or (nth-value 1 (standard-role catalog (run-standard-id (getf run :run))))
                                                                 :direct)))
                                      runs)
                            " A double dagger (‡) means some behaviours cannot be run on this route and count in neither part of passed/total; the scorecard names them.")
                          " The first table asks whether a terminal can stand in for another, whole terminal; the second asks which standards and protocols it follows."
                          (unless repository
                            " Hover a score for details or a column for the full name."))))
     (overview-table-blocks
      catalog (role-runs catalog runs :compatibility)
      "Can it stand in for these terminals?"
      (inlines "Each column is a whole terminal: its own behaviour and what it takes from older terminals and standards. A score counts the behaviours measured for that target that gave a definite answer; the "
               '(:link (:coverage) "test coverage")
               " page says how much of each target that is."
               (persona-columns-text catalog runs cells))
      "A dash (—) means no result counts toward a score yet."
      cells (loop for row in survey when (eq :compatibility (standard-role catalog (getf row :standard))) collect row))
     (overview-table-blocks
      catalog (role-runs catalog runs :standards)
      "Which standards does it follow?"
      (inlines "Each column is one document or protocol, and counts only what that document defines. “xterm own” and “kitty own” are the control functions, modes and protocols xterm and kitty define themselves.")
      "A dash (—) means no result counts toward a score yet."
      nil (loop for row in survey when (eq :standards (standard-role catalog (getf row :standard))) collect row))
     (list (list :paragraph
                 (inlines "Click a score for the full scorecard, with a picture of every demo. How much of each target ttest can measure yet is on the "
                          '(:link (:coverage) "test coverage")
                          " page."))))))

(defun overview-document (catalog runs &key repository)
  (make-document
   :title "ttest"
   :blocks
   (append
    (list (list :heading 1 (inlines "ttest"))
          (list :paragraph
                (inlines "ttest is a terminal conformance suite. It checks how terminals handle text, cursor movement, graphics and input."))
          (list :heading 2 (inlines (if (comparison-survey runs) "Compare terminals" "Latest scorecards"))))
    (overview-matrix-blocks catalog runs repository)
    (when (and repository (catalog-root catalog)
               (probe-file (merge-pathnames "results/acquisitions.lisp" (catalog-root catalog))))
      (list (list :paragraph (inlines '(:link (:acquisition "index") "Cold-run matrix")
                                      " shows repeated runs of selected tests, their captures and any unmet prerequisites."))))
    (overview-subject-blocks catalog runs)
    (list (list :heading 2 (inlines "Find your way"))
          (list :list (append
                       (list (inlines '(:link (:library) "Behaviour library")
                                      " — every behaviour in plain language, with its original exemplar.")
                             (inlines '(:link (:standards) "Standards")
                                      " — every standard, terminal and protocol in the catalog.")
                             (inlines '(:link (:gaps) "Where terminals disagree")
                                      " — for people writing programs that run in a terminal: the behaviours on which terminals as they ship give different results.")
                             (inlines '(:link (:coverage) "Test coverage")
                                      " — for people working on ttest: how much of each scorecard has been measured so far."))
                       (when repository
                         (list (inlines '(:link "docs/getting-started.md" "Getting started")
                                        " — for people working on ttest: preparing the development shell, the "
                                        '(:code "dev") " and " '(:code "check")
                                        " loops, exit codes, where runs are written, and what ttest cannot do yet."))))))
    (when repository
      (list (list :heading 2 (inlines "Regenerating these pages"))
            (list :paragraph
                  (inlines "After a run or a change to the catalog or known results, regenerate the library, overview and scorecards together. "
                           "This command selects the recordings once for all three. Commit the generated pages with the change."))
            (list :code-block (format nil "bin/ttest report --with-library~%"))
            (list :paragraph
                  (inlines "Use " '(:code "bin/ttest verify --stale")
                           " to list unresolved references separately from historical runs with valid replacements."))
            (list :paragraph
                  (inlines "Preview obsolete runs with " '(:code "bin/ttest prune-runs")
                           "; add " '(:code "--delete")
                           " to remove them and their sidecars. Verification references, exemplar provenance and the latest run per terminal and standard are kept."))
            (list :paragraph
                  (inlines '(:code "nix flake check") " (check " '(:code "report")
                           ") fails while they are out of date."))
            (list :paragraph
                  (inlines "For tests and iteration, " '(:code "scripts/dev-env -- COMMAND")
                           " runs a command in the development shell's environment without copying the repository into the Nix store. The environment is cached under "
                           '(:code "${XDG_CACHE_HOME:-~/.cache}/ttest-dev-env")
                           " and rebuilt only when flake.nix, flake.lock or a file the shell reads changes; "
                           '(:code "--refresh") " rebuilds it and " '(:code "--print-key")
                           " prints the current key."))
            (list :heading 3 (inlines "Exit status"))
            (list :paragraph
                  (inlines '(:code "bin/ttest run") " exits 0 once it has written the run and its scorecards, whatever "
                           '(:code "--known") " finds. The gate is " '(:code "bin/ttest score RUN --known FILE")
                           ": it exits 1 on any mismatch, improvements included (update the known file with "
                           '(:code "bin/ttest known RUN --out FILE") "), and 2 on a usage or known-file error. "
                           '(:code "bin/ttest e2e") " exits the same way as " '(:code "score")
                           ". The run scripts call " '(:code "score") " like this when a known file exists."))
            (list :heading 3 (inlines "Where runs go"))
            (list :paragraph
                  (inlines "The run scripts (" '(:code "scripts/run-xterm.sh") ", " '(:code "run-tmux.sh") ", "
                           '(:code "run-ghostty-vt.sh") " and " '(:code "reference-runs.sh")
                           ") write each run to scratch, in " '(:code "$TTEST_RUN_DIR/SUBJECT/") " or by default "
                           '(:code "${XDG_STATE_HOME:-~/.local/state}/ttest-runs/SUBJECT/") ", never under "
                           '(:code "results/") ". Without " '(:code "--out") ", " '(:code "bin/ttest run")
                           " prints its destination to standard error and writes to " '(:code "$TTEST_RUN_DIR/SUBJECT/RUN-ID.lisp")
                           " or by default " '(:code "${XDG_STATE_HOME:-~/.local/state}/ttest/runs/SUBJECT/RUN-ID.lisp")
                           ", outside the checkout's " '(:code "results/") ". "
                           '(:code "results/") " holds bundles, and every reader (" '(:code "score") ", "
                           '(:code "report") ", " '(:code "library") " and the rest) refuses the whole checkout while a loose run sits there, until it is moved out or packed."))
            (list :paragraph
                  (inlines "A run reaches the repository in one of three separate ways. Run the commands from the checkout root; "
                           '(:code "scripts/evidence.py") " needs Python 3.14 or later, which the development shell has."))
            (list :heading 4 (inlines "Exemplar pictures from a run"))
            (list :paragraph
                  (inlines '(:code "bin/ttest library --import-exemplars RUN --site DIR")
                           " reads RUN where the run script left it, in scratch, and copies the pictures the library uses into "
                           '(:code "library/") ". DIR is a built site (" '(:code "bin/ttest site") " writes "
                           '(:code "_site/") "), used to check the storage budget. Nothing is copied into "
                           '(:code "results/") "; regenerate and commit the pages as above."))
            (list :heading 4 (inlines "Storing a loose run on purpose"))
            (list :paragraph
                  (inlines "Run with " '(:code "--out results/SUBJECT/RUN.lisp") " or move an existing run file and its "
                           '(:code ".lisp.evidence/") " directory into " '(:code "results/SUBJECT/")
                           ". Pack it, write its plain files back, stage the new bundle and pictures, and check that everything the checkout needs is tracked:"))
            (list :code-block (format nil "python3 -IB scripts/evidence.py pack results/SUBJECT/RUN.lisp~%python3 -IB scripts/evidence.py materialize~%git add results/SUBJECT/RUN.lisp.tar.zst results/media~%python3 -IB scripts/evidence.py check --materialized --git~%"))
            (list :paragraph
                  (inlines "The plain run file stays out of git; only the bundle and the pictures are committed."))
            (list :heading 4 (inlines "Pairs and references"))
            (list :paragraph
                  (inlines "The e2e routes write pairs and references straight into "
                           '(:code "results/SUBJECT/pairs/ID/") " and " '(:code "results/SUBJECT/references/ID/")
                           ". Pack the unit first:"))
            (list :code-block (format nil "python3 -IB scripts/evidence.py pack results/SUBJECT/pairs/ID~%"))
            (list :paragraph
                  (inlines "Then add its line to " '(:code "results/acquisitions.lisp") ", for example "
                           '(:code "(\"SUBJECT/pairs/ID/run.lisp\" :pair :cross-check)")
                           "; the existing lines show the other kinds. " '(:code "materialize")
                           " refuses a unit that has no line there. Then write the plain files back, stage the bundle, the pictures and the index, and check:"))
            (list :code-block (format nil "python3 -IB scripts/evidence.py materialize~%git add results/SUBJECT/pairs/ID.tar.zst results/media results/acquisitions.lisp~%python3 -IB scripts/evidence.py check --materialized --git~%"))
            (list :paragraph
                  (inlines "A reference is the same with " '(:code "references") " in place of " '(:code "pairs")
                           ", except that its line in " '(:code "results/acquisitions.lisp")
                           " has only the kind, for example " '(:code "(\"SUBJECT/references/ID/run.lisp\" :single)") "."))
            (list :heading 2 (inlines "License"))
            (list :paragraph
                  (inlines "Copyright (C) 2026 ttest contributors. ttest is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; see "
                           '(:code "LICENSE") " for details. Third-party data under " '(:code "third_party/")
                           " keeps its own licence.")))))))

(defun coverage-passed-text (row)
  (let ((determinable (getf row :determinable)) (pass (getf row :pass)))
    (cond ((zerop determinable) "none passed or failed yet")
          ((getf row :hide-ratios) (format nil "~D of ~D passed" pass determinable))
          ((getf row :reliable)
           (format nil "~D of ~D passed (~A)" pass determinable (format-percent (getf row :det-score))))
          (t (format nil "~D of ~D passed (too few for a percentage)" pass determinable)))))

(defun coverage-measured-text (accounting row)
  (let ((share (target-measured-share accounting))
        (definite (getf accounting :definite))
        (applicable (- (getf accounting :selected) (getf accounting :not-applicable))))
    (cond ((null share) (if (zerop (getf accounting :selected)) "nothing selected" "none apply"))
          ((getf row :hide-ratios) (format nil "~D of ~D" definite applicable))
          (t (format nil "~D of ~D (~A)" definite applicable (format-percent share))))))

(defun coverage-outside-text (accounting)
  (let ((outside (getf accounting :outside-target)))
    (when (plusp outside)
      (format nil "The score also counts ~D result~:P for behaviour~:P this target no longer selects; ~[~;it is~:;they are~] not in the other columns."
              outside outside))))

(defun coverage-outside-disclosure (accounting verified)
  (let ((sentence (coverage-outside-text verified))
        (ids (getf accounting :outside-ids)))
    (inlines (when sentence (inlines '(:br) sentence))
             (when ids
               (inlines '(:br) "Behaviours this target no longer selects: "
                        (join-inlines (mapcar (lambda (id) (list :link (list :behaviour id) (list :code id))) ids)
                                      ", ")
                        ".")))))

(defun coverage-accounting (catalog scored projection set)
  (let ((score (getf scored :score))
        (subject-id (run-subject (getf scored :run))))
    (multiple-value-bind (accounting reasons states)
        (target-accounting catalog (or (gethash subject-id (catalog-subjects catalog)) (make-subject))
                           (run-standard-id (getf scored :run)) projection (score-set-statuses set)
                           (getf score :behaviours))
      (let ((gaps (selected-route-gaps catalog scored projection set)))
        (when gaps
          (decf (getf accounting :never-run) (length gaps))
          (setf (getf accounting :route-gaps) gaps)))
      (values accounting reasons states))))

(defun undecided-inlines (undecided states)
  (let* ((parts (loop for (state count) on states by #'cddr
                      when (plusp count) collect (format nil "~D ~A" count (outcome-label state))))
         (other (- undecided (loop for (nil count) on states by #'cddr sum count))))
    (inlines (verbatim "~D" undecided)
             (when parts
               (inlines '(:br)
                        (list :sub (format nil "~{~A~^, ~}~:[~;, ~D for other reasons~]"
                                           parts (plusp other) other)))))))

(defun coverage-row (catalog scored projection)
  (let* ((run (getf scored :run))
         (score (getf scored :score))
         (row (projected-score-row score :provisional projection))
         (counts (multiple-value-list (coverage-accounting catalog scored projection :provisional)))
         (accounting (first counts))
         (states (third counts))
         (verified-row (projected-score-row score :headline projection))
         (verified (coverage-accounting catalog scored projection :headline))
         (outside (coverage-outside-text accounting))
         (scaled (unless (eq projection :own)
                   (find :scaled-glyph (getf score :provisional) :key (lambda (row) (getf row :class))))))
    (list (inlines (subject-plain-name catalog (run-subject run)))
          (inlines (list :link (projected-card-target scored projection)
                         (standard-short-name (run-standard-id run))))
          (verbatim "~D" (getf accounting :selected))
          (verbatim "~D" (getf accounting :not-applicable))
          (verbatim "~D" (getf accounting :never-run))
          (undecided-inlines (getf accounting :indeterminate) states)
          (inlines (coverage-measured-text accounting row))
          (inlines (coverage-passed-text row)
                   (when (getf accounting :route-gaps)
                     (inlines '(:br) (route-gap-disclosure catalog (getf accounting :route-gaps))))
                   (when outside (inlines '(:br) outside))
                   (when scaled
                     (inlines '(:br) (verbatim "~A: ~D pass, ~D fail" *scaled-class-row-label*
                                               (getf scaled :pass) (getf scaled :fail)))))
          (inlines (if (and (zerop (getf verified :selected)) (zerop (getf verified :outside-target)))
                       "no verified behaviours yet"
                       (format nil "measured ~A; ~A" (coverage-measured-text verified verified-row)
                               (coverage-passed-text verified-row)))
                   (coverage-outside-disclosure accounting verified)))))

(defparameter *coverage-groups*
  '((:compatibility "Compatibility targets"
     "Whole terminals. Each row counts everything the target includes.")
    (:standards "Standards"
     "Documents, protocols and extension sets. Each row counts only what that standard defines. For xterm and kitty this corresponds to their own row on the scorecard.")
    (:unclassified "Not yet classified"
     "Targets with a scorecard but no table on the overview. Each row counts everything the target includes.")))

(defun derived-coverage-row (catalog cell)
  (let* ((accounting (getf (getf cell :accounting) :provisional))
         (verified (getf (getf cell :accounting) :headline))
         (row (getf accounting :row)) (verified-row (getf verified :row)))
    (list (inlines (subject-plain-name catalog (getf cell :subject)))
          (inlines (list :link (list :target (getf cell :persona) (getf cell :subject))
                         (concatenate 'string (standard-short-name (getf cell :persona)) *derived-mark*)))
          (verbatim "~D" (getf accounting :selected))
          (verbatim "~D" (getf accounting :not-applicable))
          (verbatim "~D" (+ (getf accounting :never-run) (getf accounting :withheld)))
          (undecided-inlines (getf accounting :indeterminate)
                             (unobservable-state-counts
                              (loop for entry in (getf cell :entries)
                                    when (and (member (getf entry :status) (score-set-statuses :provisional))
                                              (not (getf entry :uncounted)))
                                      collect (getf entry :unobservable-state))))
          (inlines (coverage-measured-text accounting row))
          (inlines (coverage-passed-text row)
                   (when (plusp (getf accounting :withheld))
                     (inlines '(:br) (format nil "~D lent result~:P withheld: not confirmed by a direct run" (getf accounting :withheld)))))
          (inlines (if (zerop (getf verified :selected))
                       "no verified behaviours yet"
                       (format nil "measured ~A; ~A" (coverage-measured-text verified verified-row)
                               (coverage-passed-text verified-row)))))))

(defun coverage-group-blocks (catalog runs)
  (loop with cells = (persona-cells catalog runs)
        for (role heading explanation) in *coverage-groups*
        for group = (role-runs catalog runs role)
        for derived = (when (eq role :compatibility) cells)
        when (or group derived)
          append (list* (list :heading 2 (inlines heading))
                        (list :paragraph (inlines explanation))
                        (list :table
                              (mapcar #'inlines '("terminal" "scorecard" "selected" "do not apply" "no scorecard result"
                                                  "could not be decided" "measured" "passed" "verified only"))
                              (append
                               (loop for scored in group
                                     for run = (getf scored :run)
                                     unless (find-persona-cell derived (run-subject run) (run-standard-id run))
                                       collect (coverage-row catalog scored
                                                             (or (nth-value 1 (standard-role catalog (run-standard-id run)))
                                                                 :direct)))
                               (mapcar (lambda (cell) (derived-coverage-row catalog cell)) derived))
                              :align '(:left :left :right :right :right :right :left :left :left))
                        (when derived (list (list :paragraph (derived-caption)))))))

(defun basis-findings-blocks (catalog root)
  (let ((rows (loop for (id . standard-id) in (catalogue-assertions catalog)
                    for (state record) = (multiple-value-list (effective-basis catalog root id standard-id))
                    when (member state '(:unsupported :disputed :evidence-not-current))
                      collect (list (inlines (list :link (list :behaviour id (and standard-id (override-anchor standard-id)))
                                                   (list :code id)))
                                    (if standard-id (inlines (list :code standard-id)) (inlines "home"))
                                    (inlines (basis-label state))
                                    (inlines (or (and record (basis-record-owner record)) "—"))
                                    (inlines (or (and record (basis-record-ref record)) "—"))))))
    (when rows
      (list (list :heading 2 (inlines "Basis findings"))
            (list :paragraph
                  (inlines "Rules reviewed without support, rules whose sources disagree, and recorded bases whose evidence no longer holds. The owner is the work lane that decides what happens to the rule; a finding changes no status and no score."))
            (list :table (mapcar #'inlines '("behaviour" "in" "finding" "owner" "reference")) rows)))))

(defparameter *basis-audit-rule-labels*
  '((:r0 . "R0: no citation") (:r1 . "R1: no manual for this DEC model")
    (:r2 . "R2: cites xterm for a DEC model") (:r3 . "R3: cites implementation code")
    (:r4 . "R4: adverse source audit") (:r5 . "R5: suite agreement without clear documentary support")
    (:r6 . "R6: text mentions missing documentation or a suite/capability")
    (:r7 . "R7: active pass recorded on the planned original")))

(defun basis-audit-blocks (catalog root)
  (let ((rows
          (loop for row in (basis-audit-rows catalog)
                for id = (getf row :of)
                for in = (getf row :in)
                for record = (gethash (cons id in) (car (basis-catalog catalog)))
                for state = (if record
                                (basis-record-state catalog root (find-behaviour catalog id) record)
                                :unaudited)
                collect (list (inlines (list :link (list :behaviour id (and in (override-anchor in)))
                                             (list :code id)))
                              (if in (inlines (list :code in)) (inlines "home"))
                              (join-inlines (mapcar (lambda (rule) (inlines (cdr (assoc rule *basis-audit-rule-labels*))))
                                                    (getf row :rules)) "; ")
                              (inlines (basis-label state))))))
    (when rows
      (list (list :heading 2 (inlines "Basis audit worklist"))
            (list :paragraph (inlines "These checks flag assertions to read, not verdicts. A recorded pass is a lead; only a current witness covering the assertion can support an observation. A row stays on the list after review so the reason it was checked remains visible."))
            (list :table (mapcar #'inlines '("behaviour" "in" "why flagged" "review state")) rows)))))

(defun matrix-open-id (row state)
  (format nil "~A--~(~A~)" (matrix-cell-id row) state))

(defun matrix-open-link (row state)
  (let ((n (getf row state)))
    (if (plusp n)
        (inlines (list :link (list :coverage (matrix-open-id row state)) (princ-to-string n)))
        (verbatim "0"))))

(defun matrix-open-items (row)
  (let ((items nil))
    (dolist (state *matrix-open-states* (nreverse items))
      (let ((groups nil) (n 0))
        (loop for (kind test reason) in (getf row :open-cases) when (eq kind state)
              do (incf n)
                 (let* ((text (census-field reason))
                        (group (assoc text groups :test #'equal)))
                   (if group (push test (cdr group)) (push (list text test) groups))))
        (unless (= n (getf row state))
          (error "Open case list does not match ~A" (matrix-open-id row state)))
        (when groups
          (push
           (inlines
            (list :anchor (matrix-open-id row state))
            (list :link (list :coverage (matrix-cell-id row)) (subject-short-name (getf row :subject)))
            " · "
            (list :strong (ecase state
                            (:prerequisite "Unmet prerequisite") (:unobserved "Unconfirmed stimulus")
                            (:missing "No current record") (:error "Harness error")))
            (format nil " (~D)" n)
            (loop for (reason . tests) in (nreverse groups)
                  append (inlines '(:br)
                                  (unless (equal reason "") (inlines reason '(:br)))
                                  (join-inlines (loop for test in (reverse tests) collect (list :code test)) ", "))))
           items))))))

(defun matrix-count-fraction (n total)
  (if (zerop total) (inlines "n/a") (verbatim "~D/~D" n total)))

(defun matrix-summary-table (catalog survey)
  (flet ((summary (name rows)
           (multiple-value-bind (applicable complete recorded excluded) (matrix-comparison-counts rows)
             (list* (inlines name)
                    (matrix-count-fraction (loop for row in rows sum (getf row :executed))
                                           (loop for row in rows sum (matrix-applicable row)))
                    (matrix-count-fraction complete applicable)
                    (matrix-count-fraction recorded applicable)
                    (verbatim "~D" excluded)
                    (loop for key in '(:shared :prerequisite :unobserved :missing :error)
                          collect (verbatim "~D" (loop for row in rows sum (getf row key))))))))
    (let ((groups (loop for (role name) in *coverage-groups*
                        for rows = (loop for row in survey
                                         when (eq role (standard-role catalog (getf row :standard)))
                                           collect row)
                        when rows collect (summary name rows))))
      (list :table
            (mapcar #'inlines '("Matrix" "Cases run / applicable" "Comparisons fully run"
                                "Comparisons fully recorded" "Comparisons with no applicable cases" "Shared" "Prerequisite"
                                "Unconfirmed" "Missing" "Errors"))
            (if (rest groups) (append groups (list (summary "Both matrices" survey))) groups)
            :align '(:left :right :right :right :right :right :right :right :right :right)
            :row-headers t))))

(defun matrix-verdict-summary (survey)
  (loop for row in survey
        sum (matrix-applicable row) into applicable
        sum (+ (getf row :passed) (getf row :failed) (getf row :unsupported)) into decided
        sum (matrix-undecided row) into inconclusive
        sum (matrix-open-count row) into blocked
        finally
           (return
             (list :paragraph
                   (inlines
                    (list :strong (format nil "The suite reached a verdict on ~:D of ~:D applicable case~:P."
                                          decided applicable))
                    " Each verdict records a pass, a failure or an unsupported feature."
                    (when (plusp (+ inconclusive blocked))
                      (format nil " The remaining cases were inconclusive (~:D) or blocked (~:D)." inconclusive blocked)))))))

(defun matrix-gap-reason (test &optional subject)
  ;; Only subdivide an inconclusive observation when the recorded reason
  ;; identifies the missing measurement. Never infer support from silence.
  (let* ((state (matrix-test-state test)) (record (matrix-test-observation test)))
    (cond ((member state *matrix-open-states*) state)
          ((eq :executed state)
           (case (matrix-execution-category (matrix-observation-outcome record))
             (:refused :refused)
             (:visual (if (equal (matrix-observation-reason record) (second *library-display-reason*))
                          :no-display :visual))
             (:unobservable
              (let ((reason (matrix-observation-reason record))
                    (limit (matrix-observation-limit record)))
                (cond ((equal reason "printer byte observation is unavailable") :printer)
                      ((or (eq limit :no-terminfo)
                           (equal reason "No pinned terminfo bytes for this key chord")) :terminfo)
                      ((eq limit :incomplete-keys) :incomplete-keys)
                      ((eq limit :no-attribute-readback) :attributes)
                      ((eq limit :no-screen-readback) :screen)
                      ((eq limit :incomplete-timing) :timing)
                      ((equal reason "the sentinel was not answered") :sentinel)
                      ((or (equal reason (second *library-display-reason*))
                           (and (equal subject "ghostty-vt")
                                (equal reason "no route: :glyph-scaled needs controller screenshots, not a grid")))
                       :no-display)
                      ((equal reason "Graphics query did not return the expected identified reply") :graphics)
                      ((and (stringp reason)
                            (member (first (note-parts reason)) '("DECRQM not answered" "DECRQSS not answered")
                                    :test #'equal)) :report)
                      ((member limit '(:no-report-route :skipped-report)) :no-report)
                      ((and (stringp reason) (uiop:string-prefix-p "no route: :glyph-scaled " reason)) :scaled)
                      (t :other)))))))))

(defun matrix-example-link (row test)
  (list :link (test-page-target row (concatenate 'string "t-" (comparison-test-suffix (comparison-test-key test))))
        (comparison-subject-name (getf row :subject)) " · " (comparison-target-name (getf row :standard))))

(defun matrix-gap-table (catalog survey)
  (let ((counts (make-id-table)) (examples (make-id-table))
        (roles (loop for (role name) in *coverage-groups*
                     when (some (lambda (row) (eq role (standard-role catalog (getf row :standard)))) survey)
                       collect (list role name))))
    (dolist (row survey)
      (let ((role (standard-role catalog (getf row :standard)))
            (expected (+ (matrix-undecided row) (matrix-open-count row))))
        (when (plusp expected)
          (let ((n 0))
            (dolist (test (getf row :tests))
              (let ((reason (matrix-gap-reason test (getf row :subject))))
                (when reason
                  (incf n)
                  (incf (gethash (list reason role) counts 0))
                  (unless (gethash reason examples)
                    (setf (gethash reason examples) (matrix-example-link row test))))))
            (unless (= expected n)
              (error "Open case breakdown disagrees with ~A / ~A" (getf row :subject) (getf row :standard)))))))
    (when (plusp (hash-table-count examples))
      (list :table
            (mapcar #'inlines (append '("Result" "Reason") (mapcar #'second roles) '("Total" "Example result")))
            (loop for (key section text) in
                  '((:prerequisite "Blocked" "Prerequisite did not pass")
                    (:unobserved "Blocked" "Input could not be confirmed")
                    (:missing "Blocked" "No recording")
                    (:error "Blocked" "Harness error")
                    (:printer "Inconclusive" "Printer bytes unavailable")
                    (:terminfo "Inconclusive" "No terminfo reference for a key combination")
                    (:incomplete-keys "Inconclusive" "Keyboard recording ended early")
                    (:report "Inconclusive" "Mode or status query unanswered")
                    (:no-report "Inconclusive" "Required report unavailable")
                    (:sentinel "Inconclusive" "No reply to confirm the end of the test")
                    (:timing "Inconclusive" "Missing replies during reset timing check")
                    (:screen "Inconclusive" "Screen text could not be read")
                    (:attributes "Inconclusive" "Cell attributes could not be read")
                    (:graphics "Inconclusive" "Graphics reply could not be verified")
                    (:no-display "Inconclusive" "Library has no display")
                    (:scaled "Inconclusive" "Scaled glyphs could not be measured")
                    (:visual "Inconclusive" "Picture test without a conformance verdict")
                    (:refused "Inconclusive" "Terminal policy refused the request")
                    (:other "Inconclusive" "Other observation limits"))
                  for example = (gethash key examples)
                  when example
                    collect (let ((values (loop for (role) in roles collect (gethash (list key role) counts 0))))
                              (append (list (inlines section) (inlines text))
                                      (loop for n in values collect (verbatim "~D" n))
                                      (list (verbatim "~D" (reduce #'+ values)) (inlines example)))))
            :align (append '(:left :left) (make-list (length roles) :initial-element :right) '(:right :left))
            :row-headers t))))

(defun matrix-prerequisite-table (catalog survey)
  ;; Count only the immediate blocker recorded for the selected test. A
  ;; later attempt or the current state of a dependency can be different.
  (let ((counts (make-id-table)) (subjects (make-id-table)) (examples (make-id-table)))
    (dolist (row survey)
      (when (plusp (getf row :prerequisite 0))
        (let ((n 0))
          (dolist (test (getf row :tests))
            (when (eq :prerequisite (matrix-test-state test))
              (let* ((record (matrix-test-observation test))
                     (note (and record (matrix-observation-reason record)))
                     (id (and (stringp note) (caar (note-assumptions note))))
                     (key (if (and id (gethash id (catalog-behaviours catalog))) id "")))
                (incf n)
                (incf (gethash key counts 0))
                (pushnew (getf row :subject) (gethash key subjects) :test #'equal)
                (unless (gethash key examples)
                  (setf (gethash key examples) (matrix-example-link row test))))))
          (unless (= n (getf row :prerequisite))
            (error "Prerequisite count disagrees with ~A / ~A" (getf row :subject) (getf row :standard))))))
    (when (plusp (hash-table-count counts))
      (let ((ids (sort (loop for id being the hash-keys of counts collect id) #'string<)))
        (list :table
              (mapcar #'inlines '("Required check" "Terminals" "Blocked cases" "Example result"))
              (loop for id in (stable-sort ids #'> :key (lambda (key) (gethash key counts)))
                    collect (list (inlines (if (equal id "") "Other prerequisites" (made-of-behaviour-link catalog id)))
                                  (verbatim "~D" (length (gethash id subjects)))
                                  (verbatim "~D" (gethash id counts))
                                  (inlines (gethash id examples))))
              :align '(:left :right :right :left) :row-headers t)))))

(defun matrix-coverage-blocks (catalog survey &optional comparisons)
  (when survey
    (let ((targets (sort (remove-duplicates (mapcar (lambda (cell) (getf cell :standard)) survey)
                                           :test #'equal)
                         #'< :key (lambda (id) (standard-rank catalog id)))))
      (append
       (list
        (list :heading 2 (inlines "Case coverage across both matrices") :id "case-coverage")
        (matrix-verdict-summary survey)
        (list :paragraph
              (inlines "A comparison covers one terminal and one target. "
                       '(:em "Fully run") " means every applicable case ran. "
                       '(:em "Fully recorded") " also includes comparisons where the only open cases have a recorded prerequisite or input blocker. Both fractions exclude comparisons with no applicable cases."))
        (matrix-summary-table catalog survey))
       (let ((table (and comparisons (matrix-gap-table catalog survey))))
         (when table
           (let ((prerequisites (matrix-prerequisite-table catalog survey)))
             (append
              (list (list :heading 3 (inlines "Why cases have no verdict") :id "case-gaps")
                    (list :paragraph
                          (inlines "Each case counts once per terminal and target. A blocked case could not run. "
                                   "An inconclusive case ran without enough evidence. Select an example to see the recorded result."
                                   (when prerequisites
                                     (inlines " " '(:link "#case-prerequisites" "See which checks blocked other tests") "."))))
                    table)
              (when prerequisites
                (list (list :heading 4 (inlines "Which checks blocked other tests?") :id "case-prerequisites")
                      (list :paragraph
                            (inlines "The cases in “Prerequisite did not pass” are grouped below by the first unmet check in each recording. "
                                     "A terminal can appear under several checks. Select a check to read what it tests or an example to see why a case stopped."))
                      prerequisites))
              (list (list :heading 3 (inlines "Coverage by target") :id "coverage-by-target"))))))
       (list
        (list :paragraph
              (inlines "Each row includes drafts and disputed tests. The run count includes a shared case only when the same terminal configuration ran identical steps with the same setup, overrides and prerequisites. A level limit or a change in the test prevents reuse. Shared cases add no reference votes."))
        (list :paragraph
              (inlines "The columns from Passed through Visual add up to the run count. Failed includes deviations. Unobservable means the test ran but could not decide conformance. Refused means a policy prevented the operation. Visual covers image comparisons and pictures awaiting review."))
        (list :paragraph
              (inlines (when comparisons "Select a terminal below to see its results, including the reason for each inconclusive test. ")
                       "The last four counts before N/A link to cases blocked by a prerequisite, unconfirmed input, a missing record or an error. N/A includes both configuration exclusions and inapplicability detected at run time."))
        (list :paragraph
              (join-inlines
               (loop for id in targets
                     collect (list :link (list :coverage (matrix-section-id id)) (standard-short-name id)))
               " · ")))
       (loop for id in targets
             for rows = (loop for row in survey when (equal id (getf row :standard)) collect row)
             for items = (loop for row in rows append (matrix-open-items row))
             append
             (list*
              (list :heading 3 (inlines (standard-display-name catalog id)) :id (matrix-section-id id))
              (list :table
                    (cons (inlines "Terminal (" (standard-short-name id) ")")
                          (mapcar #'inlines '("Run / applicable" "Shared" "Passed" "Failed"
                                             "Unsupported" "Unobservable" "Refused" "Visual"
                                             "Prerequisite" "Unconfirmed" "Missing" "Errors" "N/A")))
                    (loop for row in rows
                          collect
                          (list (inlines (list :anchor (matrix-cell-id row))
                                         (let ((name (subject-short-name (getf row :subject))))
                                           (if (and comparisons (getf row :tests))
                                               (list :link (test-page-target row) name)
                                               name)))
                                (matrix-count-fraction (getf row :executed) (matrix-applicable row))
                                (verbatim "~D" (getf row :shared))
                                (verbatim "~D" (getf row :passed))
                                (verbatim "~D" (getf row :failed))
                                (verbatim "~D" (getf row :unsupported))
                                (verbatim "~D" (getf row :unobservable))
                                (verbatim "~D" (getf row :refused))
                                (verbatim "~D" (getf row :visual))
                                (matrix-open-link row :prerequisite)
                                (matrix-open-link row :unobserved)
                                (matrix-open-link row :missing)
                                (matrix-open-link row :error)
                                (verbatim "~D" (+ (getf row :not-applicable) (getf row :inapplicable)))))
                    :class "case-coverage" :row-headers t)
              (when items
                (list (list :about (inlines "Open cases for " (standard-short-name id)) items)))))))))

(defun coverage-document (catalog runs &optional (root (catalog-root catalog)))
  (make-document
   :title "Test coverage"
   :blocks
   (append
    (list (list :heading 1 (inlines "Test coverage"))
          (list :paragraph
                (inlines "For people working on ttest. A behaviour is "
                         '(:em "measured")
                         " when it passes, fails, deviates in a documented way, or shows that a required feature is missing. The "
                         '(:link (:overview) "overview")
                         (if (comparison-survey runs)
                             " compares individual tests. One behaviour can have several tests."
                             " compares behaviours that gave a definite result.")))
          (list :paragraph (inlines "See also: " '(:link (:overview) "overview") " · "
                                    '(:link (:library) "behaviour library") " · "
                                    '(:link (:standards) "all standards")))
          (list :paragraph (inlines "Catalogue behaviours (each counted once): "
                                    (status-summary catalog (all-behaviours catalog)) "."))
          (list :paragraph
                (inlines "How we know (each behaviour as its home states it, and each change a standard makes to a behaviour's tests or description, counted once): "
                         (basis-counts-text (basis-counts catalog root (catalogue-assertions catalog)))
                         ". “Not yet audited” means nobody has checked whether a document, the original or a test suite supports the rule; it is not a finding against it."))
          (verification-freshness-block)
          (list :paragraph
                (inlines "Each scorecard uses current case results. A partial rerun replaces only the cases it covers."
                         (when (getf (first runs) :matrix-survey)
                           (inlines " See " '(:link (:coverage "case-coverage") "case coverage across both matrices") "."))))
          (list :paragraph
                (inlines "Each scorecard row counts behaviours for one terminal and target. "
                         '(:em "Selected") " includes every behaviour the catalogue assigns to that comparison, including drafts. "
                         '(:em "Do not apply") " counts exclusions from the denominator. "
                         '(:em "No scorecard result") " counts behaviours without an eligible result on this card. Cases may already have run under another target or lack the independent captures needed for a score. "
                         '(:em "Could not be decided") " covers inconclusive results, including observations that need human review and errors. "
                         '(:em "Measured") " counts the behaviours that gave a definite answer, out of those that apply. "
                         '(:em "Passed") " counts how many of those behaviours passed. "
                         '(:em "Verified only") " repeats the measured and passed counts for verified behaviours alone."))
          (list :paragraph
                (inlines "Under " '(:em "could not be decided") ", behaviours that ran but could not be observed are split three ways. "
                         '(:outcome :by-design) ": the terminal has no way to show or report this at all, for example a library with no screen or no printer. "
                         '(:outcome :blocked) ": the behaviour relies on another one that failed, is not supported or cannot be checked on this terminal; its scorecard lists such behaviours once, next to the one they rely on. "
                         '(:outcome :not-checked-yet) ": ttest cannot observe this on that terminal yet. "
                         "All three stay in " '(:em "selected") " and in " '(:em "could not be decided") ", so they lower the " '(:em "measured") " share; none of them changes " '(:em "passed") ". Anything else in that column needed a person, hit an error, was refused by the terminal's policy, or was not counted.")))
    (if (null runs)
        (list (list :paragraph (inlines "No runs have been recorded yet.")))
        (coverage-group-blocks catalog runs))
    (matrix-coverage-blocks catalog (getf (first runs) :matrix-survey) (comparison-survey runs))
    (basis-audit-blocks catalog root)
    (basis-findings-blocks catalog root))))

(defun gap-area-title (catalog area)
  (case area
    (:core "Core VT: the formal standards and the DEC terminals")
    (:unicode "Unicode character width")
    (otherwise (standard-display-name catalog area))))

(defun gap-area-rank (catalog area)
  (loop for id in (catalog-standard-order catalog)
        for rank from 0
        when (equal area (gap-area catalog id)) minimize rank))

(defun gap-behaviour-inlines (catalog gap)
  (let* ((id (getf gap :id))
         (in (getf gap :overridden-in))
         (override (and in (find id (gethash in (catalog-overrides catalog)) :key #'override-of :test #'string=))))
    (inlines (list :link (list :behaviour id (and in (override-anchor in)))
                   (getf (plain-fields (getf gap :behaviour) override) :plain-title))
             '(:br)
             (list* :sub (inlines (list :code id)
                                  (when in (inlines " · as " (standard-display-name catalog in) " changes it")))))))

(defun gap-terminal-inlines (id items)
  (join-inlines (loop for ((subject . outcome) . card) in items
                      collect (inlines (list :span '(:class "terminal")
                                             (list :link (card-target card (behaviour-anchor id)) (subject-short-name subject))
                                             (if (eq outcome :unsupported) " (not supported)" ""))))
                ", "))

(defparameter *gap-left-out-reasons*
  '((:configured "Set up to act as another terminal, or with a feature switched on")
    (:engine "Terminal engines run without a window")
    (:emulated "Emulators of hardware terminals")
    (:transport "Connection clients with no screen of their own, checked only for what they send over the connection")))

(defun gap-subjects-blocks (catalog cards)
  (let* ((subjects (run-subjects cards))
         (compared (sort (remove-if-not (lambda (id) (default-terminal-subject-p catalog id)) subjects)
                         #'string-lessp :key #'subject-short-name))
         (left-out (loop for (reason text) in *gap-left-out-reasons*
                         for ids = (remove reason subjects :key (lambda (id) (subject-left-out-reason catalog id))
                                                           :test-not #'eq)
                         when ids
                           collect (inlines text ": "
                                            (and-inlines (mapcar (lambda (id) (inlines (subject-plain-name catalog id))) ids))
                                            "."))))
    (append
     (list (list :paragraph
                 (inlines "Compared: "
                          (and-inlines (mapcar (lambda (id) (inlines (subject-short-name id))) compared))
                          ". These are the terminals as they ship, in their default settings."
                          (when left-out " Left out, because they do not show a terminal as it ships:"))))
     (when left-out (list (list :list left-out))))))

(defun route-gap-resolved-p (row cards)
  (some (lambda (card)
          (and (equal (getf row :subject) (run-subject (getf card :run)))
               (find (getf row :behaviour) (getf (getf card :score) :behaviours)
                     :key (lambda (entry) (getf entry :id)) :test #'equal)))
        cards))

(defun route-gap-blocks (catalog cards)
  (let ((rows (remove-if (lambda (row) (route-gap-resolved-p row cards)) (route-gap-declarations catalog))))
    (when rows
      (list (list :heading 2 (inlines "Cannot be run on this route"))
            (list :paragraph (inlines "These behaviours are selected, but the test route cannot check them. They are not terminal failures and count in neither part of passed/total."))
            (list :table (mapcar #'inlines '("terminal" "behaviour" "why"))
                  (loop for row in rows
                        collect (list (inlines (subject-plain-name catalog (getf row :subject)))
                                      (inlines (route-gap-name catalog row) " " (list :sub (list :code (getf row :behaviour))))
                                      (inlines (getf row :reason)))))))))

(defun gaps-document (catalog cards)
  (multiple-value-bind (gaps measured) (compatibility-gaps catalog cards)
    (let ((areas (sort (remove-duplicates (append (mapcar (lambda (gap) (getf gap :area)) gaps) measured)
                                          :test #'equal)
                       #'< :key (lambda (area) (gap-area-rank catalog area)))))
      (make-document
       :title "Where terminals disagree"
       :blocks
       (append
        (list (list :heading 1 (inlines "Where terminals disagree"))
              (list :paragraph
                    (inlines "For people writing programs that run in a terminal. Each row is one behaviour on which the terminals below do not agree: at least one of them passed it and at least one other failed it or does not support the feature it needs, so a program that relies on it will not work the same everywhere. Each terminal's name opens its scorecard at that behaviour; the behaviour's name opens its page in the "
                             '(:link (:library) "behaviour library")
                             ", which explains it and shows how every terminal did."))
              (list :paragraph
                    (inlines "Only results that count toward the scores on the "
                             '(:link (:overview) "overview")
                             " are used. A partly measured behaviour can count as a failure if a measured step already proves it fails. It cannot count as a pass. Undecided results and disputed rules are left out. When a standard changes a behaviour for itself, only results for the same version of the behaviour are compared."))
              (list :paragraph
                    (inlines "Behaviours are grouped by the feature they belong to. Each protocol and each terminal's own set of extensions is a group of its own; the formal standards and the DEC terminals built on them form one group, core VT, and the rules for how wide a character is on screen form another.")))
        (when cards (gap-subjects-blocks catalog cards))
        (route-gap-blocks catalog cards)
        (if (null gaps)
            (list (list :paragraph (inlines "No two compared terminals disagree on any counted behaviour yet.")))
            (list (list :paragraph
                        (inlines (format nil "Disagreements: ~D behaviour~:P in ~D group~:P."
                                         (length gaps)
                                         (length (remove-duplicates (mapcar (lambda (gap) (getf gap :area)) gaps)
                                                                    :test #'equal)))))))
        (loop for area in areas
              for rows = (remove area gaps :key (lambda (gap) (getf gap :area)) :test-not #'equal)
              when rows
                append (list (list :heading 2 (inlines (gap-area-title catalog area) " "
                                                       (list :sub (format nil "~D behaviour~:P" (length rows)))))
                             (list :table (mapcar #'inlines '("behaviour" "passes" "fails or lacks it"))
                                   (loop for gap in rows
                                         collect (list (gap-behaviour-inlines catalog gap)
                                                       (gap-terminal-inlines (getf gap :id) (getf gap :passes))
                                                       (gap-terminal-inlines (getf gap :id) (getf gap :failures))))
                                   :class "gaps")))
        (let ((agreed (remove-if (lambda (area) (find area gaps :key (lambda (gap) (getf gap :area)) :test #'equal))
                                 areas)))
          (when agreed
            (list (list :heading 2 (inlines "No disagreement yet"))
                  (list :paragraph
                        (inlines "In these groups at least two compared terminals have a counted result, and none of them disagree:"))
                  (list :list (mapcar (lambda (area) (inlines (gap-area-title catalog area))) agreed)))))
        (list (list :paragraph (inlines "See also: " '(:link (:overview) "overview") " · "
                                        '(:link (:library) "behaviour library") " · "
                                        '(:link (:coverage) "test coverage")))))))))

(defun compare-standard-ids (catalog cards)
  (let ((subjects (make-hash-table :test 'equal)))
    (dolist (card cards)
      (let* ((run (getf card :run))
             (standard (run-standard-id run)))
        (when (and (getf card :card) (nth-value 1 (standard-role catalog standard)))
          (pushnew (run-subject run) (gethash standard subjects) :test #'string=))))
    (sort (union (loop for standard being the hash-keys of subjects using (hash-value ids)
                       when (rest ids) collect standard)
                 (remove-duplicates (mapcar (lambda (row) (getf row :standard)) (comparison-survey cards))
                                    :test #'equal)
                 :test #'equal)
          #'string<)))

(defun refuse-compare-directory-clashes (catalog)
  (let ((clashes (append (and (gethash "compare" (catalog-standards catalog)) (list "compare"))
                         (loop for behaviour in (all-behaviours catalog)
                               for id = (behaviour-id behaviour)
                               when (string= "compare" (first (split-path id)))
                                 collect id))))
    (when clashes
      (error 'ttest-error
             :message (format nil "The library keeps library/compare/ for the pages that compare terminals; rename ~{~A~^, ~}"
                              clashes)))))

(defun compare-cell-class (entry)
  (let ((outcome (counted-entry-outcome entry)))
    (case outcome
      (:pass :pass)
      ((:fail :deviant) :fail)
      (:unsupported :unsupported)
      (:not-applicable :not-applicable)
      (t (values :undecided (or (entry-uncounted-reason entry)
                                (and (eq outcome :unobservable) (getf entry :unobservable-state))
                                outcome))))))

(defun compare-cell-text (class &optional reason)
  (let ((mark (cdr (assoc class *compare-marks*))))
    (if (eq class :undecided)
        (format nil "~A ~A" mark (or (cdr (assoc reason *compare-reasons*))
                                     (error "No compare page text for the reason ~S" reason)))
        mark)))

(defun compare-columns (cards standard-id)
  (sort (remove-if-not (lambda (card)
                         (and (getf card :card) (string= standard-id (run-standard-id (getf card :run)))))
                       cards)
        #'string< :key (lambda (card) (run-subject (getf card :run)))))

(defun compare-selection (catalog card projection)
  (let ((run (getf card :run)))
    (resolved-target-selection catalog (or (gethash (run-subject run) (catalog-subjects catalog)) (make-subject))
                               (run-standard-id run) projection (score-set-statuses :provisional))))

(defun compare-rows (selections)
  (let ((seen (make-hash-table :test 'equal)) (rows '()))
    (dolist (selection selections (nreverse rows))
      (dolist (resolved selection)
        (let ((id (behaviour-id (resolved-behaviour resolved))))
          (unless (gethash id seen)
            (setf (gethash id seen) t)
            (push resolved rows)))))))

(defun compare-row-title (resolved)
  (let ((behaviour (resolved-behaviour resolved)))
    (or (resolved-plain-title resolved) (behaviour-title behaviour) (behaviour-id behaviour))))

;; The same cases feed the overview fraction, the comparison across
;; terminals and the results for a single terminal. Only links back to an
;; exact source recording can lead to a behaviour scorecard.
(defparameter *test-sections*
  '((:failed "Failed") (:unsupported "Unsupported") (:inconclusive "Inconclusive")
    (:blocked "Blocked") (:passed "Passed") (:excluded "Not applicable")))

(defun test-section-count (row section)
  (case section
    (:excluded (+ (getf row :inapplicable) (getf row :not-applicable)))
    (:inconclusive (matrix-undecided row))
    (:blocked (matrix-open-count row))
    (t (getf row section))))

(defun test-section (test)
  (case (matrix-test-state test)
    ((:inapplicable :not-applicable) :excluded)
    (:executed
     (let ((category (matrix-execution-category (matrix-observation-outcome (matrix-test-observation test)))))
       (if (member category '(:refused :visual :unobservable)) :inconclusive category)))
    (otherwise :blocked)))

(defun test-section-anchor (key)
  (format nil "tests-~(~A~)" key))

(defun comparison-count-link (row key)
  (let ((count (test-section-count row key)))
    (if (plusp count)
        (inlines (list :link (test-page-target row (test-section-anchor key)) (princ-to-string count)))
        (inlines "0"))))

(defun compare-test-blocks (rows)
  (when rows
    (let* ((standard (getf (first rows) :standard))
           (noun (comparison-subject-noun standard)))
      (list
       (list :paragraph
             (inlines (when (some (lambda (row) (getf row :tests)) rows)
                        (inlines (list :strong (list :link (list :by-test standard 1)
                                                     "Compare individual tests"))
                                 " · "))
                      '(:link (:overview) "All targets")
                      ". Select a " noun " for its results or a count to see those tests."))
       (list :table (mapcar #'inlines (list (string-capitalize noun) "Passed / applicable" "Failed" "Unsupported"
                                         "Inconclusive" "Blocked"))
             (loop for row in rows
                   collect (list* (inlines (list :link (test-page-target row)
                                                 (comparison-subject-name (getf row :subject))))
                                  (inlines (list :link (test-page-target row) (test-fraction row)))
                                  (loop for key in '(:failed :unsupported :inconclusive :blocked)
                                        collect (comparison-count-link row key))))
             :align '(:left :right :right :right :right :right)
             :class "test-totals" :row-headers t)
       (list :paragraph
             (inlines "The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. "
                      "A blocked test lacked a prerequisite, confirmed input or a usable run. "
                      "An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded."))))))

;; Compare only identical tests. The group also covers setup, overrides and
;; prerequisite definitions. A different definition gets its own row.
(defstruct compared-test sample result-anchor chart-anchor page (by-subject (make-id-table)))

(defparameter *tests-per-comparison* 280) ; keep linked tables readable on GitHub

(defun align-comparison-tests (rows)
  (let ((index (make-id-table)) (anchors (make-id-table)) (ordered nil))
    (dolist (row rows)
      (let ((subject (getf row :subject)))
        (dolist (test (getf row :tests))
          (let* ((key (comparison-test-key test))
                 (line (gethash key index)))
            (unless line
              ;; GitHub can leave a new Markdown file scrolled to the top
              ;; when the fragment is unchanged across the navigation.
              (let ((id (comparison-test-suffix key)))
                (when (gethash id anchors)
                  (error "Duplicate test anchor ~A" id))
                (setf line (make-compared-test :sample test
                                               :result-anchor (concatenate 'string "t-" id)
                                               :chart-anchor (concatenate 'string "c-" id)
                                               :page (1+ (floor (hash-table-count index) *tests-per-comparison*)))
                      (gethash id anchors) t
                      (gethash key index) line)
                (push line ordered)))
            (let ((cells (compared-test-by-subject line)))
              (when (gethash subject cells)
                (error "Duplicate test ~A on ~A" key subject))
              (setf (gethash subject cells) test))))))
    (values (nreverse ordered) index)))

(defparameter *test-marks*
  '((:passed "✓" "Passed") (:failed "×" "Failed") (:unsupported "U" "Unsupported")
    (:inconclusive "?" "Inconclusive") (:blocked "B" "Blocked") (:excluded "–" "Not applicable")))

(defun test-behaviour-link (test)
  (let ((entry (matrix-test-entry test)))
    (list :link (list :behaviour (behaviour-id (resolved-behaviour entry))
                      (when (resolved-overridden-in entry) (override-anchor (resolved-overridden-in entry))))
          (compare-row-title entry))))

(defun compared-test-cell (row line)
  (let* ((subject (getf row :subject))
         (test (gethash subject (compared-test-by-subject line))))
    (when test
      (destructuring-bind (key mark label) (assoc (test-section test) *test-marks*)
        (let ((title (format nil "~A · ~A" (comparison-subject-name subject) label)))
          (inlines (list :link (test-page-target row (compared-test-result-anchor line))
                         (list :span (list :class (format nil "test-~(~A~)" key) :title title :label title) mark))))))))

(defun test-chart-document (standard rows lines page total)
  (let* ((title (format nil "~A · Test by test" (comparison-target-name standard)))
         (pages (ceiling total *tests-per-comparison*)))
    (make-document
     :title title
     :blocks
     (append
      (list (list :heading 1 (inlines title))
            (list :paragraph
                  (inlines (list :link (list :compare standard "results") "Compare totals") " · "
                           '(:link (:overview) "All targets")
                           ". Select a mark to open the exact result on that " (comparison-subject-noun standard) "."))
            (list :paragraph
                  (inlines (join-inlines
                            (loop for (nil mark word) in *test-marks* collect (inlines (list :strong mark) " " word))
                            " · ")
                           (when (some (lambda (line) (< (hash-table-count (compared-test-by-subject line))
                                                         (length rows))) lines)
                             ". A blank means this test definition was not selected."))))
      (when (> pages 1)
        (list (list :paragraph
                    (inlines "Tests "
                             (join-inlines
                              (loop for n from 1 to pages
                                    for end = (* n *tests-per-comparison*)
                                    for range = (format nil "~D–~D" (1+ (- end *tests-per-comparison*)) (min end total))
                                    collect (if (= n page) (list :strong range) (list :link (list :by-test standard n) range)))
                              " · ")))))
      (list
       (list :table
             (cons (inlines "Test · " (comparison-target-name standard))
                   (loop for row in rows
                         collect (inlines (list :span '(:class "col-label")
                                                (list :link (test-page-target row) (comparison-subject-name (getf row :subject)))))))
             (loop for line in lines
                   for test = (compared-test-sample line)
                   collect (cons (inlines (list :anchor (compared-test-chart-anchor line))
                                          ;; Keep previously published links to this chart working.
                                          (list :anchor (compared-test-result-anchor line))
                                          (test-behaviour-link test)
                                          " " (list :code (test-slug-text (matrix-test-id test))))
                                 (loop for row in rows collect (compared-test-cell row line))))
             :class "test-chart" :row-headers t :repeat-header 12))
      (when (< page pages)
        (list (list :paragraph (inlines (list :link (list :by-test standard (1+ page)) "Next tests →")))))))))

(defun test-source-cards (cards)
  ;; A current card might display another batch or a later run of this
  ;; behaviour. Never send readers there as proof of an earlier result.
  (let ((links (make-id-table)))
    (dolist (card cards links)
      (when (getf card :card)
        (dolist (entry (getf (getf card :score) :behaviours))
          (let ((target (card-target card (behaviour-anchor (getf entry :id)))))
            (dolist (result (getf entry :results))
              (let* ((source (or (case-source entry result) (getf entry :source)))
                     (run (getf source :run)))
                (when run
                  (setf (gethash (list (run-subject run) (run-standard-id run) (run-id run)
                                       (result-test-id result)) links)
                        target))))))))))

(defun test-source-inlines (row test links)
  (let ((record (matrix-test-observation test)))
    (when record
      (let* ((id (matrix-observation-run record))
             (standard (matrix-observation-standard record))
             (card (gethash (list (getf row :subject) standard id (matrix-test-id test)) links)))
        (if card
            (inlines (list :link card (comparison-target-name standard)))
            (inlines (comparison-target-name standard) " " (list :code id)))))))

(defun same-matrix-recording-p (record other)
  (and record other (matrix-observation-run record)
       (equal (matrix-observation-run record) (matrix-observation-run other))
       (equal (matrix-observation-standard record) (matrix-observation-standard other))))

(defun prerequisite-test (row id outcome blocked)
  ;; Each assumption names a behaviour, which may have both passing
  ;; and failing cases. Prefer an actual witness on this recording.
  (let (matching adverse any)
    (dolist (test (getf row :tests) (or matching adverse any))
      (when (equal id (behaviour-id (resolved-behaviour (matrix-test-entry test))))
        (let ((record (matrix-test-observation test)))
          (unless any (setf any test))
          (when (and record (not (member (test-section test) '(:passed :excluded))))
            (unless adverse (setf adverse test))
            (when (eq outcome (matrix-observation-outcome record))
              (when (same-matrix-recording-p record blocked) (return test))
              (when (or (null matching)
                        (and (eq :executed (matrix-test-state test))
                             (not (eq :executed (matrix-test-state matching)))))
                (setf matching test)))))))))

(defun prerequisite-link (row id outcome blocked index)
  (let* ((test (prerequisite-test row id outcome blocked))
         (line (when test (gethash (comparison-test-key test) index)))
         (record (and test (matrix-test-observation test))))
    (inlines "Required check"
             (case outcome
               (:fail " failed")
               (:unsupported " was unsupported")
               (:unobservable " was inconclusive")
               (:refused-by-policy " was refused by policy")
               (otherwise " did not pass"))
             ;; A newer observation or a reviewed correction may have
             ;; changed the result. Keep the original reason for the skip.
             (when line
               (cond ((not (and record (eq outcome (matrix-observation-outcome record))))
                      (format nil " at the time. The linked test now shows “~A”"
                              (second (assoc (test-section test) *test-sections*))))
                     ((and blocked (not (same-matrix-recording-p record blocked)))
                      ". The linked result is from a different run")))
             ". "
             (cond (line (list :link (format nil "#~A" (compared-test-result-anchor line))
                               (compare-row-title (matrix-test-entry test))))
                   (test (test-behaviour-link test))
                   (t (list :code id))))))

(defun test-prerequisite-inlines (row reason record index)
  (let ((dependencies (and (stringp reason) (note-assumptions reason))))
    (if dependencies
        (join-inlines
         (loop for (id . outcome) in dependencies
               collect (prerequisite-link row id outcome record index))
         ". ")
        (inlines "Prerequisite not met" (when reason (inlines ". " (census-field reason)))))))

(defun unconfirmed-input-text (subject reason)
  ;; Keep the original controller diagnostic in the recording and the
  ;; inventory. Explain the affected action in the comparison.
  (cond ((equal reason "no admitted stimulus on this adapter for media-reverse: no X11 key designation")
         "The X11 key map has no key for reverse playback. Rewind sends a different code.")
        ((equal reason "No physical Foot key mapping for :MEDIA-REVERSE with NIL")
         "The keyboard used by Foot has no key for reverse playback. Rewind sends a different code.")
        ((equal reason "Controller action capability :PASTE-PRIMARY is unavailable")
         "The controller cannot paste the primary selection into this terminal.")
        ((equal reason "Controller action capability :RESIZE is unavailable")
         "The controller cannot resize this terminal during the test.")
        ((equal reason "Controller action capability :ESCAPE-HOLD is unavailable")
         (if (member subject '("foot" "terminal-simulator-vt100") :test #'equal)
             "The controller cannot independently count the repeats generated while Escape is held down."
             "The controller cannot verify a held Escape key on this terminal."))
        ((equal reason "The owned window does not select core KeyRelease events")
         "This window does not request key release events from X11, so the test cannot confirm delivery of the release.")
        ((equal reason "No corresponding key on the admitted VT100 simulator keyboard")
         "The VT100 simulator’s tested keyboard map has no corresponding key.")
        ((equal reason "The VT100 simulator admits taps without keyboard locks")
         "The controller can tap keys in the VT100 simulator but cannot set the required keyboard lock.")
        ((equal reason "The VT100 simulator has no admitted route for this action")
         "The VT100 simulator has no verified input method for this action.")
        ((equal reason "The pinned libghostty-vt key API (22d13172) takes layout, keymap and repeat from its caller; no hyper-meta fixture is defined on the library route")
         "The libghostty-vt input API (22d13172) relies on the caller’s keyboard layout. This test has no Hyper or Meta layout for that API.")
        (reason (sentence-text (census-field reason)))
        (t "Input not confirmed.")))

(defun later-attempt-inlines (row record index)
  (let* ((skip (matrix-observation-prerequisite-skip record))
         (reason (when skip (matrix-observation-reason skip)))
         (dependency (when (stringp reason) (first (note-assumptions reason))))
         (earlier (and dependency (run-timestamp (matrix-observation-run record))))
         (later (and earlier (run-timestamp (matrix-observation-run skip)))))
    (when (and later (string> later earlier))
      (let* ((test (prerequisite-test row (car dependency) (cdr dependency) skip))
             (line (and test (gethash (comparison-test-key test) index))))
        (when line
          (inlines "The " (run-name-time (matrix-observation-run skip)) " stopped at the prerequisite "
                   (list :link (format nil "#~A" (compared-test-result-anchor line))
                         (compare-row-title (matrix-test-entry test))) "."
                   (when (eq :passed (test-section test))
                     " That check passed in a different run.")))))))

(defun test-detail-inlines (row test index)
  (let* ((record (matrix-test-observation test))
         (reason (or (matrix-test-reason test) (when record (matrix-observation-reason record)))))
    (case (matrix-test-state test)
      (:executed
       (let ((detail (or (matrix-observation-detail record)
                         (when reason
                           (inlines
                            (cond ((and (eq :pass (matrix-observation-outcome record)) (stringp reason)
                                        (uiop:string-prefix-p "grid assertions skipped: no route:" reason))
                                   "The available checks passed. The screen contents could not be checked.")
                                  ((equal reason "grid reader unavailable: screen print cannot show attributes on this terminal")
                                   "The printed screen could not show text attributes.")
                                  (t (census-field reason)))))))
             (later (and (eq (test-section test) :inconclusive) (later-attempt-inlines row record index))))
         (if later (inlines detail (when detail " · ") later) detail)))
      (:prerequisite (test-prerequisite-inlines row reason record index))
      (:unobserved (inlines (unconfirmed-input-text (getf row :subject) reason)))
      (:not-applicable
       (inlines (or (negative-detection-text reason)
                    (when (equal reason "DECRQSS cannot report this setting")
                      "The terminal reported that it cannot provide this optional setting (DECRQSS status 0).")
                    (if reason (census-field reason) "Excluded by the terminal configuration"))))
      (:missing (inlines "No current recording"))
      (:error (inlines "Harness error" (when reason (inlines ". " (census-field reason)))))
      (otherwise (inlines (if reason (census-field reason) "Excluded by the terminal configuration"))))))

(defun test-section-blocks (row section title tests links index)
  (let ((n (test-section-count row section)))
    (unless (= n (length tests))
      (error "Test list disagrees with ~A for ~A / ~A" section (getf row :subject) (getf row :standard)))
    (when tests
      (let ((label (list :span (list :class (format nil "test-~(~A~)" section)) title)))
        (list
         (list :heading 2 (inlines (format nil "~A (~D)" title n)) :id (test-section-anchor section))
         (list :table
               (mapcar #'inlines '("Behaviour" "Test" "Result" "Recorded for"))
               (loop for test in tests
                     for line = (gethash (comparison-test-key test) index)
                     for detail = (test-detail-inlines row test index)
                     collect (list (inlines (list :anchor (compared-test-result-anchor line)) (test-behaviour-link test))
                                   (inlines (list :link (list :by-test (getf row :standard) (compared-test-page line)
                                                             (compared-test-chart-anchor line))
                                                  (list :code (test-slug-text (matrix-test-id test)))))
                                   (inlines label (when detail " · ") detail)
                                   (test-source-inlines row test links)))
               :class "test-results" :row-headers t))))))

(defun test-results-document (row cards links index)
  (let* ((subject (getf row :subject)) (standard (getf row :standard))
         (noun (comparison-subject-noun standard))
         (name (comparison-target-name standard))
         (title (format nil "~A · ~A" (comparison-subject-name subject) name))
         (applicable (matrix-applicable row))
         (card (find-scored cards subject standard))
         (sections (make-id-table)))
    (dolist (test (getf row :tests))
      (push test (gethash (test-section test) sections)))
    (make-document
     :title title
     :blocks
     (append
      (list
       (list :heading 1 (inlines title))
       (list :paragraph
             (inlines (list :strong (if (zerop applicable) "No applicable tests."
                                        (format nil "~D of ~D applicable tests passed." (getf row :passed) applicable)))
                      " " (list :link (list :compare standard "results") (format nil "Compare ~As on ~A" noun name))
                      " · " '(:link (:overview) "All targets")
                      (when (and card (getf card :card))
                        (inlines " · " (list :link (card-target card) "Behaviour scorecard")))))
       (list :paragraph
             (join-inlines (loop for (key label) in *test-sections*
                                 for count = (test-section-count row key)
                                 when (plusp count)
                                   collect (list :link (format nil "#~A" (test-section-anchor key))
                                                 (format nil "~D ~A" count (string-downcase label))))
                           " · "))
       (list :paragraph
             (inlines "Select a test to compare it across " noun "s. "
                      '(:em "Recorded for") " links to the source scorecard when it includes that run.")))
      (loop for (key label) in *test-sections*
            append (test-section-blocks row key label (nreverse (gethash key sections)) links index))
      (list (list :paragraph
                  (inlines (when (plusp (getf row :shared))
                             (format nil "~D test~:P used identical checks recorded for another target on this ~A with the same setup. "
                                     (getf row :shared) noun))
                           "Behaviour scorecards group tests and apply separate rules for a conformance verdict. "
                           (list :link (list :overview "test-counts") "How to read the results") ".")))))))

(defun map-test-results (cards render)
  ;; Render one comparison at a time. Keeping a document tree for all tests
  ;; until the last page would defeat the compact projection in the survey.
  (let ((survey (comparison-survey cards)))
    (when survey
      (let ((links (test-source-cards cards))
            (pages nil))
        (dolist (standard (remove-duplicates (mapcar (lambda (row) (getf row :standard)) survey) :test #'equal))
          (let ((location (list "library" "compare" standard))
                (rows (loop for row in survey when (equal standard (getf row :standard)) collect row)))
            (multiple-value-bind (lines index) (align-comparison-tests rows)
              (loop with total = (length lines)
                    for page from 1
                    for start from 0 below total by *tests-per-comparison*
                    for block = (subseq lines start (min total (+ start *tests-per-comparison*)))
                    do (push (funcall render (list :by-test standard page) location
                                      (test-chart-document standard rows block page total))
                             pages))
              (dolist (row rows)
                (push (funcall render (test-page-target row) location
                               (test-results-document row cards links index)) pages)))))
        (nreverse pages)))))

(defun compare-cell (card selected entry id gaps)
  (cond ((not selected) (inlines *compare-unselected-text*))
        ((find id gaps :key (lambda (row) (getf row :behaviour)) :test #'equal)
         (inlines (list :link (card-target card) *route-gap-mark*)))
        ((null entry) (inlines))
        (t (multiple-value-bind (class reason) (compare-cell-class entry)
             (inlines (list :link (card-target card (behaviour-anchor id)) (compare-cell-text class reason)))))))

(defun compare-legend-inlines (route-gaps noun)
  (inlines (format nil "~{~A~^ · ~}."
                   (loop for (class text) in '((:pass "passed") (:fail "failed") (:unsupported "not supported")
                                               (:not-applicable "does not apply")
                                               (:undecided "no definite result, followed by the reason"))
                         collect (format nil "~A ~A" (cdr (assoc class *compare-marks*)) text)))
           (when (some #'identity route-gaps)
             (inlines " " *route-gap-mark* " cannot be run on this route; opens the scorecard, which names the route gaps. These are not failures and count in neither part of passed/total."))
           " A blank cell has no result on that behaviour scorecard. The last row, “" *compare-footer-label*
           "”, shows how many applicable behaviours gave a definite result for each " noun "."))

(defun compare-scorecard-blocks (catalog cards standard-id)
  (multiple-value-bind (role projection) (standard-role catalog standard-id)
    (let* ((columns (compare-columns cards standard-id))
           (runs (role-runs catalog cards role))
           (selections (mapcar (lambda (card) (compare-selection catalog card projection)) columns))
           (selected (mapcar (lambda (selection)
                               (let ((table (make-hash-table :test 'equal)))
                                 (dolist (resolved selection table)
                                   (setf (gethash (behaviour-id (resolved-behaviour resolved)) table) t))))
                             selections))
           (entries (mapcar (lambda (card)
                              (let ((table (make-hash-table :test 'equal)))
                                (dolist (entry (getf (getf card :score) :behaviours) table)
                                  (setf (gethash (getf entry :id) table) entry))))
                            columns))
           (route-gaps (mapcar (lambda (card) (selected-route-gaps catalog card projection)) columns))
           (noun (comparison-subject-noun standard-id))
           (name (standard-display-name catalog standard-id)))
      (when columns
        (list
         (list :paragraph
               (inlines "Each row covers one behaviour in " name
                        ". The columns follow the order of the "
                        '(:link (:overview) "overview")
                        ". Select a mark to open the " noun "’s scorecard at that behaviour, or the behaviour’s name to open its page in the "
                        '(:link (:library) "behaviour library")
                        ". Each result comes from that " noun "’s own scorecard for this standard."))
         (list :paragraph (compare-legend-inlines route-gaps noun))
         (list :table
               (cons (inlines "behaviour")
                     (loop for card in columns
                           for subject = (run-subject (getf card :run))
                           collect (inlines (list :span (list :class "col-label" :title (subject-display-name catalog subject))
                                                  (list :link (card-target card)
                                                        (format nil "~A~@[~A~]" (subject-short-name subject)
                                                                (overview-subject-suffix catalog runs subject)))))))
               (append
                (loop for resolved in (compare-rows selections)
                      for id = (behaviour-id (resolved-behaviour resolved))
                      collect (cons (inlines (list :link (list :behaviour id) (compare-row-title resolved))
                                             " " (list :sub (list :code id)))
                                    (loop for card in columns
                                          for chosen in selected
                                          for by-id in entries
                                          for gaps in route-gaps
                                          collect (compare-cell card (gethash id chosen) (gethash id by-id) id gaps))))
                (list (cons (inlines *compare-footer-label*)
                            (loop for card in columns
                                  for accounting = (coverage-accounting catalog card projection :provisional)
                                  collect (inlines (format nil "~D of ~D" (getf accounting :definite)
                                                           (- (getf accounting :selected)
                                                              (getf accounting :not-applicable))))))))
               :class "compare" :row-headers t)
         (list :paragraph
               (inlines "See also: "
                        (when (or (own-behaviours catalog standard-id)
                                  (gethash standard-id (catalog-overrides catalog)))
                          (inlines (list :link (list :library standard-id) (format nil "the behaviours of ~A" name))
                                   " · "))
                        '(:link (:overview) "overview") " · "
                        '(:link (:coverage) "test coverage"))))))))

(defun compare-document (catalog cards standard-id &key library-directory (pictures (make-hash-table :test 'equal)))
  (multiple-value-bind (behaviours excluded) (guide-behaviours catalog cards standard-id)
    (let* ((tests (loop for row in (comparison-survey cards) when (equal standard-id (getf row :standard)) collect row))
           (scorecards (compare-scorecard-blocks catalog cards standard-id))
           (name (standard-display-name catalog standard-id))
           (guide (gethash standard-id (guide-data-guides (catalog-guide-data catalog)))))
      (make-document
       :title (format nil "~A · Compare ~As" (comparison-target-name standard-id) (comparison-subject-noun standard-id))
       :blocks
       (append
        (list (list :heading 1 (inlines name))
              (guide-navigation-block guide behaviours standard-id tests))
        (guide-about-blocks guide)
        (guide-behaviours-blocks catalog cards standard-id behaviours library-directory pictures tests)
        (guide-excluded-blocks guide excluded)
        (list (list :heading 2 (inlines "Results") :id "results"))
        (compare-test-blocks tests)
        (cond ((not tests) scorecards)
              (scorecards
               (list (list :disclosure (inlines "Compare whole behaviours from direct runs")
                           (cons (list :paragraph
                                       (inlines "A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same "
                                                (comparison-subject-noun standard-id) " ran for other standards."))
                                 scorecards))))))))))

(defun compare-documents (catalog cards compared &key library-directory)
  (let ((pictures (make-hash-table :test 'equal)))
    (loop for standard-id in compared
          collect (list (format nil "compare/~A.md" standard-id)
                        (target-path (list :compare standard-id) :html)
                        (list "library" "compare")
                        (compare-document catalog cards standard-id :library-directory library-directory
                                                                    :pictures pictures)
                        :library))))

(defun readme-text (catalog root &optional (cards (current-scorecards catalog root)))
  (render-markdown (overview-document catalog cards :repository t) '()))

(defparameter *golden-review-fields* '(:source-citation :reviewer :observation :date :defects))

(defun golden-review-p (review)
  (and (recognized-plist-p review *golden-review-fields*)
       (loop for key in '(:source-citation :reviewer :observation :date)
             always (let ((value (getf review key))) (and (stringp value) (plusp (length value)))))
       (or (not (member :defects review)) (stringp (getf review :defects)))))

(defun golden-record-p (record)
  (and (recognized-plist-p record '(:schema :subject :environment-id :behaviour :test :snapshot :method
                                    :region :file :sha256 :pixels-sha256 :source-hash :source-runs :review :purpose))
       (eql 1 (getf record :schema)) (eq :regression (getf record :purpose))
       (every (lambda (key) (let ((value (getf record key))) (and (stringp value) (plusp (length value)))))
              '(:subject :behaviour :test :snapshot))
       (portable-media-path-p (getf record :file))
       (loop for key in '(:environment-id :sha256 :pixels-sha256 :source-hash)
             always (sha256-string-p (getf record key)))
       (member (getf record :method) '(:rgba-exact :palette-cells))
       (let ((runs (getf record :source-runs)))
         (and (proper-list-p runs) (= 2 (length runs)) (every #'stringp runs)
              (not (equal (first runs) (second runs)))))
       (handler-case (progn (cell-region-pixels (getf record :region) '(1 1)) t) (error () nil))
       (golden-review-p (getf record :review))))

(defun read-golden (path)
  (let* ((forms (read-data-file path)) (form (first forms)) (record (rest form)))
    (unless (and (= 1 (length forms)) (symbolp (first form))
                 (string= "GOLDEN" (symbol-name (first form))) (golden-record-p record))
      (error "Invalid regression baseline"))
    (checked-media-path (uiop:pathname-directory-pathname path) (getf record :file) (getf record :sha256))
    record))

(defun paired-static-evidence (run test-id snapshot)
  (let ((result (find test-id (run-results run) :key #'result-test-id :test #'equal)))
    (and result
         (find-if (lambda (item)
                    (and (eq :png (getf item :kind)) (eq :static (getf item :comparison))
                         (not (getf item :nondeterministic))
                         (equal snapshot (getf (getf item :repeat) :snapshot))
                         (eq t (getf (getf item :repeat) :cold-start))
                         (sha256-string-p (getf item :sha256))
                         (sha256-string-p (getf item :pixels-sha256))
                         (sha256-string-p (getf (getf item :repeat) :source-hash))))
                  (result-evidence result)))))

(defun import-regression-baseline (run-path repeat-path review-path directory
                                   &key test-id snapshot (method :rgba-exact) region storage-admission)
  (unless (and storage-admission
               (check-storage-admission (getf storage-admission :new-unique-bytes)
                                        (getf storage-admission :site-bytes)))
    (error "Measured storage admission is required before baseline import"))
  (let* ((run (refuse-dev-run (read-run run-path) run-path))
         (repeat (refuse-dev-run (read-run repeat-path) repeat-path))
         (environment-id (environment-fingerprint (run-environment run)))
         (item (paired-static-evidence run test-id snapshot))
         (other (paired-static-evidence repeat test-id snapshot))
         (review-forms (read-data-file review-path))
         (review (rest (first review-forms))))
    (unless (and (= 1 (length review-forms)) (consp (first review-forms))
                 (symbolp (first (first review-forms)))
                 (string= "REVIEW" (symbol-name (first (first review-forms)))) (golden-review-p review))
      (error "Baseline approval requires a complete review record"))
    (unless (and item other (not (equal (run-id run) (run-id repeat)))
                 (equal (run-subject run) (run-subject repeat))
                 (equal environment-id (environment-fingerprint (run-environment repeat)))
                 (equal (getf (getf item :repeat) :run) (run-id repeat))
                 (equal (getf (getf other :repeat) :run) (run-id run))
                 (equal (getf (getf item :repeat) :test) test-id)
                 (equal (getf (getf other :repeat) :test) test-id)
                 (equal (getf (getf item :repeat) :hash) (getf other :pixels-sha256))
                 (equal (getf (getf other :repeat) :hash) (getf item :pixels-sha256))
                 (equal (getf (getf item :repeat) :source-hash) (getf (getf other :repeat) :source-hash))
                 (member method '(:rgba-exact :palette-cells)))
      (error "Baseline requires compatible independently replayed static captures"))
    (let* ((source (checked-media-path (uiop:pathname-directory-pathname run-path)
                                       (getf item :path) (getf item :sha256)))
           (second-source (checked-media-path (uiop:pathname-directory-pathname repeat-path)
                                              (getf other :path) (getf other :sha256)))
           (image (load-pixel-image source)) (second-image (load-pixel-image second-source))
           (result (find test-id (run-results run) :key #'result-test-id :test #'equal))
           (relative (format nil "~A/~A/~A/~A/~A/" (file-name-safe (run-subject run)) environment-id
                             (result-behaviour-id result) (file-name-safe test-id) (file-name-safe snapshot)))
           (target (merge-pathnames (uiop:parse-unix-namestring relative) directory))
           (record (list :schema 1 :subject (run-subject run) :environment-id environment-id
                         :behaviour (result-behaviour-id result) :test test-id :snapshot snapshot
                         :method method :region region :file "baseline.png" :sha256 (media-sha256 source)
                         :pixels-sha256 (pixels-fingerprint image)
                         :source-hash (getf (getf item :repeat) :source-hash)
                         :source-runs (list (run-id run) (run-id repeat)) :review review :purpose :regression)))
      (unless (and (equal (pixels-fingerprint image) (getf item :pixels-sha256))
                   (equal (pixels-fingerprint second-image) (getf other :pixels-sha256))
                   (eq :visual-match (compare-pixel-images image second-image :rgba-exact))
                   (golden-record-p record))
        (error "Baseline captures differ or metadata is invalid"))
      (unless (and (portable-media-path-p (result-behaviour-id result))
                   (equal snapshot (file-name-safe snapshot)) (plusp (length snapshot)))
        (error "Unsafe baseline identity"))
      (pixel-region image (cell-region-pixels region (getf (run-environment run) :cell-size)))
      (check-media-budget source :png)
      (when (probe-file target) (error "Regression baseline already exists; migration requires explicit review"))
      (ensure-directories-exist target)
      (uiop:copy-file source (merge-pathnames "baseline.png" target))
      (write-data-forms (list (cons 'golden record)) (merge-pathnames "baseline.lisp" target) :if-exists :error)
      (merge-pathnames "baseline.lisp" target))))

(defvar *golden-observation-context* nil)

(defun golden-observation-baseline (context case name environment-id)
  (or (getf context :baseline)
      (let* ((test (ttest-case-id case))
             (behaviour (subseq test 0 (position #\# test))))
        (unless (and (portable-media-path-p behaviour) (stringp name)
                     (equal name (file-name-safe name)))
          (error "Unsafe baseline identity"))
        (merge-pathnames
         (uiop:parse-unix-namestring
          (format nil "~A/~A/~A/~A/~A/baseline.lisp"
                  (file-name-safe (getf context :subject)) environment-id behaviour (file-name-safe test) name))
         (getf context :goldens-directory)))))

(defgeneric acquire-golden-evidence (session case arguments))

(defmethod acquire-golden-evidence ((session session) case arguments)
  (take-snapshot session (ttest-case-id case) :name (getf arguments :name)))

(defmethod observe-golden ((session session) case arguments)
  (let* ((name (getf arguments :name))
         (context *golden-observation-context*)
         (observation (list :snapshot name :outcome :visual-unconfirmed :tier 4
                            :method (getf arguments :method))))
    (handler-case
        (let* ((environment (getf context :environment))
               (environment-id (environment-fingerprint environment))
               (baseline-path (golden-observation-baseline context case name environment-id))
               (baseline (read-golden baseline-path))
               (baseline-image (load-pixel-image
                                (checked-media-path (uiop:pathname-directory-pathname baseline-path)
                                                    (getf baseline :file) (getf baseline :sha256)))))
          (unless (equal (pixels-fingerprint baseline-image) (getf baseline :pixels-sha256))
            (error "Baseline normalized pixels do not match provenance"))
          (unless (and (equal environment-id (getf baseline :environment-id))
                       (equal (getf context :subject) (getf baseline :subject))
                       (equal (ttest-case-id case) (getf baseline :test))
                       (equal name (getf baseline :snapshot))
                       (equal (getf context :source-hash) (getf baseline :source-hash))
                       (equal (getf arguments :region) (getf baseline :region))
                       (eq (getf arguments :method) (getf baseline :method)))
            (error "baseline environment, source or observation identity is incompatible"))
          (multiple-value-bind (evidence note)
              (acquire-golden-evidence session case arguments)
            (let* ((item (find :png evidence :key (lambda (item) (getf item :kind))))
                   (actual (and item (not (getf item :nondeterministic))
                                (checked-media-path (getf context :run-directory)
                                                    (getf item :path) (getf item :sha256))))
                   (region (cell-region-pixels (getf arguments :region) (getf environment :cell-size))))
              (unless actual (error "capture unavailable or unstable~@[: ~A~]" note))
              (multiple-value-bind (outcome differences)
                  (compare-pixel-images
                   (pixel-region baseline-image region)
                   (pixel-region (load-pixel-image actual) region)
                   (getf arguments :method)
                   :cell-size (getf environment :cell-size)
                   :palette (mapcar (lambda (color)
                                      (loop for start from 0 below 6 by 2
                                            collect (parse-integer color :start start :end (+ start 2) :radix 16)))
                                    (getf environment :palette)))
                (setf (getf observation :outcome) outcome
                      (getf observation :baseline) (list :environment-id environment-id :sha256 (getf baseline :sha256))
                      (getf observation :actual) (list :path (getf item :path) :differences differences
                                                       :unit (if (eq :rgba-exact (getf arguments :method)) :pixel :cell))
                      (getf observation :reason) (format nil "~D differing ~A; regression only"
                                                          (length differences)
                                                          (if (eq :rgba-exact (getf arguments :method)) "pixels" "cells")))
                (values observation evidence)))))
      (error (condition)
        (declare (ignore condition))
        (setf (getf observation :reason) "Baseline or capture unavailable, incompatible or invalid; no visual verdict.")
        (values observation nil)))))

(defun unicode-width-result-expectation (result catalog samples)
  (if (eq :width (first (result-expected result)))
      (result-expected result)
      (let* ((id (result-test-id result))
             (behaviour (gethash (subseq id 0 (position #\# id)) (catalog-behaviours catalog)))
             (case (and behaviour (find id (behaviour-tests behaviour) :key #'ttest-case-id :test #'equal)))
             (step (and case (find :expect-width (ttest-case-steps case) :key #'first))))
        (when step
          (let ((sample (width-profile-sample (unicode-width-sample (getf (rest step) :sample) samples)
                                              (getf (rest step) :profile :wcwidth-spec))))
            (list :width :sample (getf sample :id) :advance (getf sample :expected)
                  :profile (getf sample :profile)))))))

(defun unicode-width-summary (results &optional (catalog (load-catalog)))
  (multiple-value-bind (samples header)
      (load-unicode-width-samples (merge-pathnames "standards/wcwidth-spec/samples.lisp" (system-root)))
    (let ((selected (make-hash-table :test #'equal)) (categories (make-hash-table :test #'equal)))
      (dolist (result (stable-sort (copy-list results) #'string< :key #'result-test-id))
        (let ((expected (unicode-width-result-expectation result catalog samples)))
          (when expected
            (let* ((standard (subseq (result-test-id result) 0 (position #\/ (result-test-id result))))
                   (key (list standard (getf (rest expected) :sample)))
                   (outcome (or (result-conformance-outcome result) :unobservable))
                   (previous (gethash key selected)))
              (when (or (null previous)
                        (not (eq (third previous) (combined-outcome (list (third previous) outcome)))))
                (setf (gethash key selected) (list result expected outcome)))))))
      (let ((measurements
              (loop for (standard id) being the hash-keys of selected using (hash-value entry)
                    for (result expected outcome) = entry
                    for sample = (unicode-width-sample id samples)
                    for observation = (and (eq :width (first (result-observed result))) (rest (result-observed result)))
                    for observed = (integerp (getf observation :advance))
                    for advance = (getf (rest expected) :advance)
                    for agreed = (and observed (= advance (getf observation :advance)))
                    do (dolist (category (getf sample :categories))
                         (let* ((key (list standard category))
                                (counts (or (gethash key categories)
                                            (setf (gethash key categories) (list 0 0 0)))))
                           (incf (third counts))
                           (when observed (incf (second counts)))
                           (when agreed (incf (first counts)))))
                    collect (list :standard standard :sample id :expected advance
                                  :profile (getf (rest expected) :profile :wcwidth-spec)
                                  :outcome outcome :observation observation))))
        (list :schema 1 :unicode +unicode-width-version+ :terminal-unicode :unknown
              :spec +unicode-width-spec-revision+ :ucd-files (getf header :ucd-files)
              :candidate-budget 512 :candidates (length samples)
              :eligible (count :cell-advance samples :key (lambda (sample) (getf sample :emission)))
              :oracle-only (count :oracle-only samples :key (lambda (sample) (getf sample :emission)))
              :selected (hash-table-count selected)
              :categories (loop for (standard name) in
                                  (sort (loop for key being the hash-keys of categories collect key)
                                        #'string< :key (lambda (key) (format nil "~A/~A" (first key) (second key))))
                                for (agreed observed total) = (gethash (list standard name) categories)
                                collect (list :standard standard :category name :agreement agreed
                                              :observed observed :selected total))
              :measurements (sort measurements #'string<
                                  :key (lambda (item) (format nil "~A/~A" (getf item :standard) (getf item :sample)))))))))

(defun write-unicode-width-summary (results path &optional (catalog (load-catalog)))
  (write-text-file path (with-output-to-string (stream)
                          (let ((*print-pretty* nil) (*print-readably* t))
                            (prin1 (unicode-width-summary results catalog) stream)
                            (terpri stream)))))

(defun glyph-plan-evidence (plan)
  (when plan
    (list :targets (mapcar #'glyph-block-window (glyph-plan-blocks plan))
          :controls (loop for block in (glyph-plan-blocks plan)
                          collect (loop for (window . candidate) in (glyph-block-controls block)
                                        collect (list :window window :label (glyph-candidate-label candidate)
                                                      :writes (mapcan #'glyph-write-cells (glyph-candidate-writes candidate)))))
          :fiducial (glyph-plan-fiducial plan) :park (glyph-plan-park plan))))

(defun glyph-strip-color (rgba offset)
  (format nil "#~2,'0X~2,'0X~2,'0X" (aref rgba offset) (aref rgba (+ offset 1)) (aref rgba (+ offset 2))))

(defvar *glyph-strip-scale* 6)

(defun glyph-strip-panel (stream image label x y &optional compare)
  (let ((width (pixel-image-width image)) (height (pixel-image-height image)) (rgba (pixel-image-rgba image)))
    (format stream "<text x='~D' y='~D' font-family='monospace' font-size='13'>~A</text>~%" x (+ y 15) (html-escape label))
    (loop for row below height do
      (loop for col below width for offset = (* 4 (+ col (* row width))) do
        (format stream "<rect x='~D' y='~D' width='~D' height='~D' fill='~A'~A/>~%"
                (+ x (* *glyph-strip-scale* col)) (+ y 23 (* *glyph-strip-scale* row))
                *glyph-strip-scale* *glyph-strip-scale* (glyph-strip-color rgba offset)
                (if (and compare (not (rgba-at-equal-p rgba (pixel-image-rgba compare) offset)))
                    " stroke='#ff4545' stroke-width='1'" ""))))))

(defun glyph-strip-layout (groups)
  (let ((y 0) (width 0) (panels nil))
    (loop for (outline group) in groups do
      (let ((x 8) (line-height 0))
        (loop for (image label) in group for i from 0
              for panel-width = (+ 10 (max (* 10 (length label)) (* *glyph-strip-scale* (pixel-image-width image))))
              for panel-height = (+ 32 (* *glyph-strip-scale* (pixel-image-height image)))
              do (when (and (> x 8) (> (+ x panel-width) 8192))
                   (incf y line-height)
                   (setf x 8 line-height 0))
                 (push (list image label x y (and outline (plusp i) (caar group))) panels)
                 (incf x panel-width)
                 (setf width (max width x) line-height (max line-height panel-height)))
        (incf y line-height)))
    (values (nreverse panels) width y)))

(defun glyph-write-strip (session case plan image rasters blocks)
  (let* ((file (capture-run-file (session-capture session)))
         (relative (format nil "captures/~A.png" (file-name-safe (evidence-stem (ttest-case-id case) "glyph"))))
         (path (evidence-absolute-path file relative))
         (size (glyph-plan-cell-size plan))
         (groups (loop for block in (glyph-plan-blocks plan) for raster-group in rasters for verdict in blocks
                       for target = (cell-window-pixels image (glyph-block-window block) size)
                       collect (list (not (eq :pass (getf verdict :decision)))
                                     (cons (list target "Target")
                                           (append (loop for (window . candidate) in (glyph-block-controls block)
                                                         collect (list (cell-window-pixels image window size)
                                                                       (format nil "This terminal's ~A" (glyph-candidate-name (glyph-candidate-label candidate)))))
                                                   (when (first raster-group)
                                                     (list (list (first raster-group)
                                                                 (if (glyph-vt100-p) "DEC chart: expected" "Pinned font: expected"))))))))))
    (glyph-strip-file path groups)
    relative))

(defun glyph-strip-file (path groups)
  (ensure-directories-exist path)
  (when (probe-file path) (error "Glyph strip already exists"))
  (multiple-value-bind (panels width height) (glyph-strip-layout groups)
    (let ((svg (with-output-to-string (out)
                 (format out "<svg xmlns='http://www.w3.org/2000/svg' width='~D' height='~D' shape-rendering='crispEdges'>~%" width height)
                 (dolist (panel panels) (apply #'glyph-strip-panel out panel))
                 (write-line "</svg>" out))))
      (with-input-from-string (input svg)
        ;; The sealed file is published byte for byte. Suppress the encoder's
        ;; clock and text chunks before computing the evidence digest.
        (uiop:run-program (list "magick" "svg:-" "-strip" (namestring path)) :input input :output nil :error-output nil)))))

(defun observe-glyph (session case clauses s0 epoch0 item0)
  (let* ((calibration (glyph-calibration)) (geometry (first *glyph-case-state*))
         (size (glyph-ready-cell-size calibration)) (fg (glyph-ready-foreground calibration))
         (bg (glyph-ready-background calibration)) (oracles (glyph-ready-oracles calibration))
         (id (ttest-case-id case)) (plan nil) (park-cprs nil) (epochs (when epoch0 (list epoch0)))
         (captures (when item0 (list (list :frame :s0 :path (getf item0 :path) :rgba-sha256 (getf item0 :pixels-sha256)))))
         (strip nil) (items (when item0 (list item0))) (executed nil) (failure-note nil))
    (labels ((frame (key name)
               (multiple-value-bind (image epoch item companions)
                   (if (glyph-ready-blink calibration)
                       (glyph-capture-blink-frame session id name (glyph-plan-park plan) :lit)
                       (glyph-capture-frame session id name))
                 (push epoch epochs)
                 (dolist (other companions) (unless (eq other item) (push other items)))
                 (push item items)
                 (push (list :frame key :path (getf item :path) :rgba-sha256 (getf item :pixels-sha256)) captures)
                 image))
             (failure (key) (list :decision :unobservable :gate key :executed executed)))
      (let* ((evaluation
               (handler-case
                   (block observe
                     (unless (and s0 (eql epoch0 (glyph-ready-epoch calibration)))
                       (return-from observe (failure :s0)))
                     (multiple-value-bind (initial reason) (plan-glyph clauses geometry size s0 bg)
                       (setf plan initial)
                       (unless plan (return-from observe (failure reason))))
                     (setf executed t)
                     (push (glyph-park session (glyph-plan-park plan)) park-cprs)
                     (unless (equal (first park-cprs) (glyph-plan-park plan))
                       (return-from observe (failure :parked)))
                     (let ((s1 (frame :s1 "glyph-s1")))
                       (unless (eql (first epochs) epoch0) (return-from observe (failure :geometry-epoch)))
                       (multiple-value-bind (refined reason) (plan-glyph clauses geometry size s0 bg :s1 s1)
                         (unless refined (return-from observe (failure reason)))
                         (setf plan refined))
                       (let ((neutral (glyph-neutral-bytes (glyph-text-encoding))))
                         (when (and neutral (not (equal (glyph-neutralize session neutral) (glyph-plan-park plan))))
                           (return-from observe (failure :parked))))
                       (let* ((cprs (loop for block in (glyph-plan-blocks plan)
                                          collect (loop for (nil . candidate) in (glyph-block-controls block)
                                                        collect (mapcar (lambda (write) (glyph-draw-write session write))
                                                                        (glyph-candidate-writes candidate)))))
                              (fiducial-cpr (glyph-draw-fiducial session (glyph-plan-fiducial plan)))
                              (rasters (loop for block in (glyph-plan-blocks plan)
                                             collect (when (member :raster oracles)
                                                       (loop for candidate in (glyph-block-candidates block)
                                                             collect (glyph-atlas-window (glyph-block-window block) candidate size
                                                                                         (glyph-ready-lookup calibration) fg bg))))))
                         (push (glyph-park session (glyph-plan-park plan)) park-cprs)
                         (let* ((s2 (frame :s2 "glyph-s2"))
                                (value (evaluate-glyph plan s0 s1 s2 :foreground fg :background bg
                                                       :tofu (glyph-ready-tofu calibration)
                                                       :references (glyph-ready-references calibration) :cprs cprs :rasters rasters
                                                       :oracles oracles :allow-multilevel-p (equal '(:in-frame) oracles)
                                                       :park-picture (glyph-ready-park calibration) :fiducial-picture (glyph-ready-fiducial calibration)
                                                       :fiducial-cpr fiducial-cpr :park-cprs (reverse park-cprs) :epochs (reverse epochs))))
                           (when (getf value :blocks)
                             (setf (getf value :blocks)
                                   (mapcar (lambda (block group) (list* :cprs group block))
                                           (getf value :blocks) cprs))
                             (handler-case
                                 (progn
                                   (setf strip (glyph-write-strip session case plan s2 rasters (getf value :blocks)))
                                   (push (list :kind :png :path strip :sha256
                                               (media-sha256 (evidence-absolute-path
                                                              (capture-run-file (session-capture session)) strip))) items))
                               (error (condition)
                                 (setf failure-note (format nil "glyph strip unavailable: ~A" condition) strip nil
                                       (getf value :decision) :unobservable (getf value :tier) nil (getf value :gate) :strip))))
                           value))))
                 (glyph-evidence-error (condition) (error condition))
                 (error (condition)
                   (setf failure-note (format nil "glyph observation failed: ~A" condition))
                   (failure :capture))))
             (record (list* :profile :m4-glyph :calibration-id (glyph-ready-id calibration)
                            :references (glyph-ready-path calibration) :plan (glyph-plan-evidence plan)
                            :park-cpr (reverse park-cprs) :epochs (reverse epochs) :captures (reverse captures)
                            :strip strip (if (getf evaluation :oracles) evaluation (list* :oracles oracles evaluation)))))
        (values record (reverse items) failure-note)))))

(defun observe-glyph-scaled (session clause)
  (let* ((calibration (glyph-scaled-calibration)) (state *glyph-scaled-case-state*)
         (geometry (getf state :geometry)) (id (getf state :case-id))
         (size (glyph-ready-cell-size calibration)) (fg (glyph-ready-foreground calibration))
         (bg (glyph-ready-background calibration)) (lookup (glyph-ready-lookup calibration))
         (witness (glyph-scaled-ready-witness calibration))
         (s0 (getf state :s0)) (k1 (getf state :k1)) (epoch0 (getf state :s0-epoch))
         (plan nil) (park-cprs nil) (strip nil) (note nil) (epochs nil)
         (items (remove nil (list (getf state :s0-item) (and witness (getf state :k1-item)))))
         (captures (append (when (getf state :s0-item)
                             (list (list :frame :s0 :path (getf (getf state :s0-item) :path)
                                         :rgba-sha256 (getf (getf state :s0-item) :pixels-sha256))))
                           (when (and witness (getf state :k1-item))
                             (list (list :frame :k1 :path (getf (getf state :k1-item) :path)
                                         :rgba-sha256 (getf (getf state :k1-item) :pixels-sha256)))))))
    (labels ((frame (key name)
               (multiple-value-bind (image epoch item) (glyph-capture-frame session id name)
                 (setf epochs (append epochs (list epoch)) items (append items (list item))
                       captures (append captures (list (list :frame key :path (getf item :path)
                                                             :rgba-sha256 (getf item :pixels-sha256)))))
                 image))
             (failure (gate &optional (executed t))
               (if executed
                   (glyph-scaled-plan-failure gate)
                   (list :route :glyph-scaled :executed nil :report-class :gate-failed :decision :unobservable
                         :gate gate))))
      (let* ((evaluation
               (handler-case
                   (block observe
                     (unless (and s0 (eql epoch0 (glyph-ready-epoch calibration)))
                       (return-from observe (failure :s0 nil)))
                     (when (and witness (not k1)) (return-from observe (failure :witness)))
                     (multiple-value-bind (initial reason) (plan-glyph-scaled clause geometry size s0 bg :witness witness)
                       (unless initial (return-from observe (failure reason)))
                       (setf plan initial))
                     (push (glyph-park session (glyph-scaled-plan-park plan)) park-cprs)
                     (unless (equal (first park-cprs) (glyph-scaled-plan-park plan)) (return-from observe (failure :parked)))
                     (let ((s1 (frame :s1 "glyph-s1")))
                       (unless (eql epoch0 (first epochs)) (return-from observe (failure :geometry-epoch)))
                       (multiple-value-bind (refined reason)
                           (plan-glyph-scaled clause geometry size s0 bg :s1 s1 :witness witness)
                         (unless refined (return-from observe (failure reason)))
                         (setf plan refined))
                       (when (eq *delivery-mutation* :control-row-double-width)
                         (session-send session (glyph-cup-form (list (cdr (first (glyph-scaled-control-band
                                                                                   (first (glyph-scaled-plan-controls plan)))))
                                                                     1))
                                       '(:esc "#6")))
                       (let* ((cprs (loop for control in (glyph-scaled-plan-controls plan) collect
                                          (loop for (row mode spans) in (glyph-scaled-control-rows plan control)
                                                collect (progn (apply #'session-send session (glyph-scaled-row-forms row mode spans))
                                                               (multiple-value-list (session-cpr session))))))
                              (fiducial-cpr (glyph-draw-fiducial session (glyph-scaled-plan-fiducial plan))))
                         (push (glyph-park session (glyph-scaled-plan-park plan)) park-cprs)
                         (let* ((s2 (frame :s2 "glyph-s2"))
                                (value (evaluate-glyph-scaled
                                        plan s0 s1 s2 :k1 k1 :foreground fg :background bg
                                        :tofu (glyph-ready-tofu calibration)
                                        :ascii-references (glyph-scaled-ready-ascii-references calibration)
                                        :references (glyph-ready-references calibration) :cprs cprs :lookup lookup
                                        :park-picture (glyph-ready-park calibration)
                                        :fiducial-picture (glyph-ready-fiducial calibration)
                                        :fiducial-cpr fiducial-cpr
                                        :park-cprs (append (reverse park-cprs) (when witness (list (getf state :k1-cpr))))
                                        :epochs (append (list epoch0) epochs (when witness (list (getf state :k1-epoch)))))))
                           (when (getf value :executed)
                             (handler-case
                                 (let* ((file (capture-run-file (session-capture session)))
                                        (relative (format nil "captures/~A.png" (file-name-safe (evidence-stem id "glyph")))))
                                   (let ((*glyph-strip-scale* 2))
                                     (glyph-strip-file (evidence-absolute-path file relative)
                                                       (list (list (not (eq :pass (getf value :decision)))
                                                                   (glyph-scaled-strip-panels plan s2 k1 lookup fg bg)))))
                                   (setf strip relative)
                                   (setf items (append items (list (list :kind :png :path strip :sha256
                                                                         (media-sha256 (evidence-absolute-path file strip)))))))
                               (error (condition)
                                 (setf note (format nil "glyph strip unavailable: ~A" condition) strip nil))))
                           value))))
                 (glyph-evidence-error (condition) (error condition))
                 (error (condition)
                   (setf note (format nil "glyph observation failed: ~A" condition))
                   (failure :capture))))
             (record (glyph-scaled-fixture-mark
                      (append (list :profile :m4-glyph :calibration-id (glyph-ready-id calibration)
                                    :references (glyph-ready-path calibration)
                                    :park-cpr (append (reverse park-cprs) (when witness (list (getf state :k1-cpr))))
                                    :epochs (append (when epoch0 (list epoch0)) epochs
                                                    (when (and witness (getf state :k1-epoch)) (list (getf state :k1-epoch))))
                                    :captures captures :strip strip
                                    :double-size-hypothesis
                                    (cdr (assoc (getf *glyph-environment* :terminal) *glyph-scaled-double-size-hypotheses*)))
                              evaluation))))
        (values record items (join-notes (list (getf state :s0-note) (getf state :k1-note) note)))))))

(defun glyph-result-counts (results &optional scored)
  (let ((observations (remove nil (mapcar #'glyph-result-observation results))))
    (append (list :admitted (length observations)
                  :decided (count-if (lambda (o) (member (getf o :decision) '(:pass :fail))) observations)
                  :no-match (count-if (lambda (o)
                                        (find :no-match (getf o :blocks) :key (lambda (b) (getf b :finding)))) observations)
                  :unavailable (count-if (lambda (r)
                                           (and (not (glyph-result-observation r))
                                                (search "needs one of" (or (result-note r) ""))
                                                (search ":glyph" (or (result-note r) "")))) results))
            (when scored
              (list :scored-pass (count-if (lambda (r) (and (glyph-result-observation r) (eq :pass (result-conformance-outcome r)))) results)
                    :scored-fail (count-if (lambda (r) (and (glyph-result-observation r) (eq :fail (result-conformance-outcome r)))) results))))))

(defun scaled-class-counts (results)
  (let ((outcomes (mapcar #'scaled-class-outcome results)))
    (list :pass (count :pass outcomes) :fail (count :fail outcomes))))

(defun add-counts (totals counts)
  (loop for (key n) on counts by #'cddr do (incf (getf totals key 0) n))
  totals)

(defun glyph-routed-behaviour-p (behaviour)
  (some (lambda (test) (glyph-case-group (case-steps test))) (behaviour-tests behaviour)))

(defun glyph-counts (catalog &optional (root (catalog-root catalog)))
  (let ((runs (scored-runs catalog root))
        (totals (list :admitted 0 :decided 0 :no-match 0 :unavailable 0))
        (current-totals (list :admitted 0 :decided 0 :no-match 0 :unavailable 0 :scored-pass 0 :scored-fail 0)))
    (append
     (list :runs
          (loop for entry in runs
                for run = (getf entry :run) for score = (getf entry :score)
                collect
                (let* ((results (reduction-results (run-results run)))
                       (counts (glyph-result-counts results)))
                  (add-counts totals counts)
                  (list :subject (run-subject run) :standard (run-standard-id run)
                        :headline (getf score :headline) :provisional (getf score :provisional)
                        :outcomes (loop for outcome in (cons :not-applicable *outcome-severity*)
                                        collect (list outcome (count outcome results :key #'result-conformance-outcome)))
                        :tiers (loop for tier from 1 to 4 collect (count tier results :key #'result-conformance-tier))
                        :prerequisites (count-if #'assumption-skip-p results)
                        :known (length (known-entries (known-from-run run))) :glyph counts
                        :scaled-class (scaled-class-counts (run-results run)))))
          :verification
          (loop for status in '(:draft :disputed :verified-provisional :verified)
                collect (list status (count status (catalog-verifications catalog)
                                            :key (lambda (record) (record-supported-status catalog record)))))
          :glyph totals
          :current
          (loop for card in (current-scorecards catalog root)
                for score = (getf card :score) for run = (getf score :composite-run)
                for results = (reduction-results (run-results run))
                for counts = (glyph-result-counts results t)
                do (add-counts current-totals counts)
                collect (list :subject (run-subject run) :standard (run-standard-id run)
                              :headline (getf score :headline) :provisional (getf score :provisional)
                              :outcomes (loop for outcome in (cons :not-applicable *outcome-severity*)
                                              collect (list outcome (count outcome results :key #'result-conformance-outcome)))
                              :tiers (loop for tier from 1 to 4 collect (count tier results :key #'result-conformance-tier))
                              :glyph counts :scaled-class (scaled-class-counts (run-results run))))
          :current-glyph current-totals
          :effective
          (loop for status in '(:draft :disputed :verified-provisional :awaiting-reverification :verified)
                collect (list status (count status (all-behaviours catalog)
                                            :key (lambda (behaviour) (effective-status catalog behaviour)))))
          :glyph-behaviours
          (loop for behaviour in (all-behaviours catalog)
                when (glyph-routed-behaviour-p behaviour)
                  collect (multiple-value-bind (effective recorded) (effective-status catalog behaviour)
                            (list (behaviour-id behaviour) :recorded recorded :effective effective
                                  :supported (current-ceiling catalog (behaviour-id behaviour) (behaviour-home behaviour))))))
     (let ((observations (loop for entry in runs
                               append (remove nil (mapcar #'glyph-scaled-result-observation
                                                          (run-results (getf entry :run)))))))
       (when observations (list :glyph-scaled (glyph-scaled-counts observations)))))))
