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
  (remove-if #'known-file-name-p (sorted-files root "results/*/*.lisp") :key #'pathname-name))

(defun newer-run-p (run path than-run than-path)
  (let ((id (or (run-id run) ""))
        (than-id (or (run-id than-run) "")))
    (or (string> id than-id)
        (and (string= id than-id)
             (string> (namestring path) (namestring than-path))))))

(defun standard-rank (catalog standard-id)
  (or (position standard-id (catalog-standard-order catalog) :test #'string=)
      (length (catalog-standard-order catalog))))

(defun latest-runs (catalog root)
  (let ((latest (make-hash-table :test 'equal)))
    (dolist (path (run-pathnames root))
      (let* ((run (read-run path))
             (key (cons (run-subject run) (run-standard-id run)))
             (current (gethash key latest)))
        (when (or (null current) (newer-run-p run path (car current) (cdr current)))
          (setf (gethash key latest) (cons run path)))))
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
        (runs (mapcar (lambda (path) (cons path (read-run path))) (run-pathnames root))))
    (labels ((retain (path)
               (when path
                 (setf (gethash (root-relative path root) keep) t))))
      (dolist (entry (latest-runs catalog root))
        (retain (getf entry :path)))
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
  (multiple-value-bind (kept removed groups) (run-prune-plan catalog root)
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

(defun score-outcome (score)
  (combined-outcome (mapcar (lambda (entry) (getf entry :outcome)) (getf score :behaviours))))

(defun numbers-text (row)
  (format nil "det ~A · cov ~A" (format-det-score row) (format-coverage row)))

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

(defun exemplar-media-blocks (provenance alt behaviour-id override-in)
  (loop for item in (getf provenance :evidence)
        for target = (list :exemplar behaviour-id override-in (getf item :path))
        collect (case (getf item :kind)
                  (:gif (list :image target alt :caption (inlines (animation-caption item))
                              :poster (and (getf item :poster)
                                           (list :exemplar behaviour-id override-in (getf item :poster)))))
                  ((:png :svg) (list :image target alt))
                  (t (list :paragraph
                           (inlines (list :link target
                                          (format nil "The ~A"
                                                  (or (cdr (assoc (getf item :kind) *evidence-labels*))
                                                      "capture")))))))))

(defun exemplar-blocks (catalog spec provenance alt behaviour-id override-in)
  (let ((wanted (exemplar-system-id spec))
        (captured (exemplar-system-id provenance))
        (caveat (or (getf spec :caveat) (getf provenance :caveat)))
        (outcome (getf provenance :outcome)))
    (when (and provenance
               (animated-demo-test (find-behaviour catalog behaviour-id)
                                   (find-override catalog behaviour-id override-in))
               (not (some #'verified-animation-p (getf provenance :evidence))))
      (return-from exemplar-blocks
        (list (list :paragraph (inlines "Stale exemplar: this demo requires verified animation; pending recapture. A still cannot establish blinking.")))))
    (append
     (cond (provenance
            (append
             (exemplar-media-blocks provenance alt behaviour-id override-in)
             (list (list :paragraph
                         (inlines "Captured on "
                                  (list :strong (format nil "~A~:[~; (stand-in)~]"
                                                        (subject-plain-name catalog captured)
                                                        (exemplar-stand-in spec)))
                                  " "
                                  (list* :sub (inlines (list :code (subject-display-name catalog captured))
                                                       " · run " (list :code (getf provenance :run))
                                                       ", " (or (getf provenance :captured-at) "time not recorded")
                                                       ", test " (list :code (getf provenance :test)))))))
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

(defun override-section-blocks (catalog behaviour override library-directory)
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
                              " replaces this behaviour's tests for this standard."))))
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
                      (behaviour-id behaviour) in)
     (sources-blocks catalog (override-sources override) 3))))

(defun behaviour-run-rows (behaviour-id runs)
  (loop for scored in runs
        for entry = (find behaviour-id (getf (getf scored :score) :behaviours)
                          :key (lambda (entry) (getf entry :id)) :test #'string=)
        when entry
          collect (cons scored entry)))

(defun evidence-links (scored entry)
  (loop for (result . item) in (evidence-items (getf entry :results))
        for target = (evidence-target (getf scored :score) (getf scored :directory) item)
        collect (if (and (eq :gif (getf item :kind)) (getf item :poster))
                    (inlines (list :thumbnail target
                                   (evidence-target (getf scored :score) (getf scored :directory)
                                                    (list :path (getf item :poster)))
                                   "Animation — open GIF"))
                    (inlines (list :link target
                                   (or (cdr (assoc (getf item :kind) *evidence-labels*)) "capture")
                                   " " (test-slug-text (result-test-id result)))))))

(defun card-target (scored &optional anchor)
  (let ((run (getf scored :run)))
    (list :card (run-subject run) (run-standard-id run) (getf scored :card) anchor)))

(defun run-rows-blocks (catalog behaviour-id runs)
  (let ((rows (behaviour-run-rows behaviour-id runs)))
    (list (list :heading 2 (inlines "How scored terminals did"))
          (if (null rows)
              (list :paragraph (inlines "No scored run includes this behaviour yet."))
              (list :table (mapcar #'inlines '("terminal" "scored against" "outcome" "evidence"))
                    (loop for (scored . entry) in rows
                          for run = (getf scored :run)
                          for overridden-in = (getf entry :overridden-in)
                          collect (list
                                   (inlines (list :link (card-target scored (behaviour-anchor behaviour-id))
                                                  (subject-plain-name catalog (run-subject run))))
                                   (inlines (standard-display-name catalog (run-standard-id run))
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
                                   (inlines (list :outcome (getf entry :outcome)))
                                   (join-inlines (evidence-links scored entry) " · "))))))))

(defun origin-text (origin)
  (cond ((eq origin :unverified) "unverified")
        ((and (consp origin) (eq (first origin) :disputed))
         (format nil "disputed between ~{~A~^, ~}" (rest origin)))
        (t (princ-to-string origin))))

(defun behaviour-document (catalog behaviour runs library-directory)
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
                                          "This behaviour has no demo description yet.")))
            (list :heading 2 (inlines "The original")))
      (exemplar-blocks catalog (getf fields :exemplar)
                       (read-exemplar-provenance library-directory id)
                       (format nil "~A as the original showed it" title) id nil)
      (loop for override in (overrides-of catalog id)
            append (override-section-blocks catalog behaviour override library-directory))
      (run-rows-blocks catalog id runs)
      (sources-blocks catalog (behaviour-sources behaviour) 2)
      (list (list :paragraph (inlines '(:link (:library) "All behaviours") " · "
                                      '(:link (:standards) "all standards")))
            (list :paragraph
                  (inlines (list* :sub
                                  (inlines (list :code id)
                                           (verbatim " · status ~(~A~)" (behaviour-status behaviour))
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

(defun index-row (catalog title target small-print explain exemplar captured)
  (let ((system (exemplar-system-id exemplar)))
    (list (inlines (list :link target title) " " (list* :sub (inlines small-print)))
          (inlines (first-sentence (or explain "")))
          (inlines (if (null system)
                       "—"
                       (format nil "~A~:[~; (stand-in)~]~:[ (not captured yet)~;~]"
                               (subject-plain-name catalog system)
                               (exemplar-stand-in exemplar) captured))))))

(defun standard-index-rows (catalog standard-id library-directory)
  (append
   (loop for behaviour in (own-behaviours catalog standard-id)
         for id = (behaviour-id behaviour)
         for fields = (plain-fields behaviour nil)
         collect (index-row catalog (getf fields :plain-title)
                            (list :behaviour id)
                            (inlines (list :code id))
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
                                     " for this standard · " (list :code of))
                            (getf fields :explain)
                            (getf fields :exemplar)
                            (read-exemplar-provenance library-directory of standard-id)))))

(defun library-index-document (catalog library-directory)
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
          for rows = (standard-index-rows catalog standard-id library-directory)
          when rows
            append (list (list :heading 2 (inlines (standard-display-name catalog standard-id) " "
                                                   (list :sub (list :code standard-id)))
                               :id standard-id)
                         (list :table (mapcar #'inlines '("behaviour" "what it is" "exemplar")) rows))))))

(defun effective-count (catalog standard-id)
  (handler-case (length (effective-behaviours catalog standard-id))
    (ttest-error () nil)))

(defun tier-order (catalog)
  (let ((order (catalog-standard-order catalog)))
    (stable-sort (copy-list order) #'<
                 :key (lambda (id)
                        (let ((tier (standard-tier (gethash id (catalog-standards catalog)))))
                          (if (realp tier) tier most-positive-fixnum))))))

(defun standards-document (catalog)
  (make-document
   :title "Standards"
   :blocks
   (list
    (list :heading 1 (inlines "Standards"))
    (list :paragraph
          (inlines "Every standard in the catalog: written specifications, hardware terminals, emulators and protocols, sorted by tier. "
                   '(:em "Kind") " says which of those it is; " '(:em "tier")
                   " groups standards by family, from the formal standards and the DEC terminals built on them through to emulator families and protocols; "
                   '(:em "status")
                   " is how far its description has got (a stub is named but has no behaviours of its own yet). "
                   '(:em "Own")
                   " counts the behaviours that live in the standard plus those it changes for itself (overrides), as the scorecards' "
                   '(:em "(own)") " rows do; " '(:em "effective")
                   " counts every behaviour it ends up with, including those it takes from the standards it includes."))
    (list :paragraph (inlines "See also: " '(:link (:library) "behaviour library") " · "
                              '(:link (:overview) "overview")))
    (list :table
          (mapcar #'inlines '("standard" "id" "kind" "tier" "status" "own" "effective" "summary"))
          (loop for standard-id in (tier-order catalog)
                for standard = (gethash standard-id (catalog-standards catalog))
                for overrides = (gethash standard-id (catalog-overrides catalog))
                for own = (+ (length (own-behaviours catalog standard-id)) (length overrides))
                collect (list (inlines (or (standard-name standard) standard-id))
                              (inlines (list :code standard-id))
                              (verbatim "~(~A~)" (or (standard-kind standard) "—"))
                              (verbatim "~@[~A~]" (standard-tier standard))
                              (verbatim "~(~A~)" (or (standard-status standard) "—"))
                              (if (or (plusp own) overrides)
                                  (inlines (list :link (list :library standard-id) (list :verbatim (format nil "~D" own))))
                                  (inlines "0"))
                              (verbatim "~:[—~;~:*~D~]" (effective-count catalog standard-id))
                              (inlines (or (standard-summary standard) ""))))
          :align '(:left :left :left :right :left :right :right :left)))))

(defun library-documents (catalog root library-directory)
  (let ((runs (scored-runs catalog root)))
    (sort (append (list (list "README.md" "library/index.html" '("library")
                              (library-index-document catalog library-directory) :library)
                        (list "standards.md" "library/standards.html" '("library")
                              (standards-document catalog) :standards))
                  (loop for behaviour in (all-behaviours catalog)
                        for id = (behaviour-id behaviour)
                        collect (list (format nil "~A/README.md" id)
                                      (format nil "library/~A/index.html" id)
                                      (behaviour-location id)
                                      (behaviour-document catalog behaviour runs library-directory)
                                      :library)))
          #'string< :key #'first)))

(defun library-pages (catalog root library-directory)
  (loop for (relative nil location document) in (library-documents catalog root library-directory)
        collect (cons relative (render-markdown document location))))

(defun existing-markdown-pages (library-directory)
  (mapcar (lambda (path) (root-relative path library-directory))
          (directory (merge-pathnames "**/*.md" library-directory))))

(defun missing-file-paths (directory items)
  (loop for item in items
        append (loop for path in (evidence-paths item)
                     unless (probe-file (merge-pathnames (uiop:parse-unix-namestring path) directory))
                       collect path)))

(defun missing-run-evidence (root)
  (loop for path in (run-pathnames root)
        for directory = (uiop:pathname-directory-pathname path)
        append (loop for result in (run-results (read-run path))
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
  (append (missing-run-evidence root) (missing-exemplar-evidence catalog library-directory)))

(defun write-library (catalog root library-directory)
  (let ((pages (library-pages catalog root library-directory)))
    (loop for (relative . text) in pages
          do (write-text-file (merge-pathnames (uiop:parse-unix-namestring relative) library-directory)
                              text))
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
  (let ((captured (remove-if-not #'result-evidence results)))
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

(defun import-exemplar (run run-directory behaviour-id override-in exemplar result library-directory)
  (let* ((directory (merge-pathnames (uiop:parse-unix-namestring
                                      (exemplar-subdirectory behaviour-id override-in))
                                     library-directory))
         (items (result-evidence result))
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
                        :capture-command ,(run-capture-command run)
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

(defun import-exemplars (catalog run-path library-directory)
  (let* ((run (read-run run-path))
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
          when (and behaviour (equal (exemplar-system-id exemplar) (run-subject run)))
            collect (cond ((null result)
                           (refused-import id override-in "this run captured nothing for it"))
                          ((not (eq :pass (result-outcome result)))
                           (refused-import id override-in
                                           (format nil "not imported: its capture came from test ~A, which came out ~(~A~), so it would not show the behaviour working"
                                                   (result-test-id result) (result-outcome result))))
                          ((and animated (not (some #'verified-animation-p (result-evidence result))))
                           (refused-import id override-in "animated demo needs a verified GIF with target-region change and poster"))
                          (t (import-exemplar run run-directory id override-in exemplar result
                                              library-directory))))))

(defun import-problem-p (import)
  (or (getf import :problem) (getf import :missing)))


(defun matrix-cell (scored)
  (let* ((score (getf scored :score))
         (headline (headline-row score))
         (text (inlines (list :marker (score-outcome score)) " "
                        (verbatim "~A" (numbers-text (provisional-row score)))
                        (when (plusp (getf headline :n))
                          (inlines '(:br) (verbatim "headline: ~A" (numbers-text headline)))))))
    (inlines (list* :link (card-target scored) text))))

(defun subject-anchor (subject-id)
  (format nil "terminal-~A" subject-id))

(defun run-subjects (runs)
  (sort (remove-duplicates (mapcar (lambda (scored) (run-subject (getf scored :run))) runs)
                           :test #'string=)
        #'string<))

(defun overview-subject-blocks (catalog runs)
  (let ((subjects (run-subjects runs)))
    (when subjects
      (cons (list :heading 2 (inlines "The terminals"))
            (loop for subject-id in subjects
                  for subject = (gethash subject-id (catalog-subjects catalog))
                  collect (list :paragraph
                                (inlines (list :strong (subject-plain-name catalog subject-id))
                                         " " (list :sub (list :code (subject-display-name catalog subject-id)))
                                         (and subject (subject-explain subject)
                                              (inlines " — " (subject-explain subject))))
                                :id (subject-anchor subject-id)))))))

(defun overview-matrix-block (catalog runs)
  (let ((subjects (run-subjects runs))
        (standards (sort (remove-duplicates (mapcar (lambda (scored) (run-standard-id (getf scored :run))) runs)
                                            :test #'string=)
                         #'< :key (lambda (id) (standard-rank catalog id)))))
    (if (null runs)
        (list :paragraph (inlines "No runs have been recorded yet."))
        (list :table
              (cons (inlines "terminal")
                    (mapcar (lambda (id)
                              (inlines (standard-display-name catalog id) " " (list :code id)))
                            standards))
              (loop for subject in subjects
                    collect (cons (inlines (list :link (format nil "#~A" (subject-anchor subject))
                                                 (subject-plain-name catalog subject))
                                           " " (list :sub (list :code (subject-display-name catalog subject))))
                                  (mapcar (lambda (standard)
                                            (let ((scored (find-if (lambda (scored)
                                                                     (let ((run (getf scored :run)))
                                                                       (and (string= (run-subject run) subject)
                                                                            (string= (run-standard-id run) standard))))
                                                                   runs)))
                                              (if scored (matrix-cell scored) (inlines "·"))))
                                          standards)))))))

(defun overview-document (catalog runs &key repository)
  (make-document
   :title "ttest"
   :blocks
   (append
    (list (list :heading 1 (inlines "ttest"))
          (list :paragraph
                (inlines "ttest is a terminal conformance suite. It sends a terminal the control sequences programs rely on — moving the cursor, asking the terminal what it is, wrapping at the end of a line — checks what the terminal does, and scores it against the standards and hardware terminals it claims to follow. Every behaviour is explained in plain language in the "
                         '(:link (:library) "behaviour library")
                         ", next to a capture of how it looked on the system it comes from."))
          (list :heading 2 (inlines "Latest scorecards"))
          (overview-matrix-block catalog runs)
          (list :paragraph
                (inlines "Each cell is the latest run of that terminal against that standard: the marker is its worst behaviour outcome, "
                         '(:em "det") " (det-score) is the share of behaviours with a definite answer that passed, and "
                         '(:em "cov") " (coverage) is the share of applicable behaviours whose outcome could be determined, both over the provisional set (verified plus still-being-verified behaviours); a "
                         '(:em "headline")
                         " line appears once verified behaviours exist. "
                         '(:verbatim "A det-score shows as — with the raw count, such as — (6/9, n<10), while fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.")
                         " Click a cell for the full scorecard, with a picture of every demo: a screenshot for terminals with a window, a drawing of the screen contents for libraries without one.")))
    (overview-subject-blocks catalog runs)
    (list (list :heading 2 (inlines "Find your way"))
          (list :list (list (inlines '(:link (:library) "Behaviour library")
                                     " — every behaviour in plain language, with its original exemplar.")
                            (inlines '(:link (:standards) "Standards")
                                     " — every standard, terminal and protocol in the catalog."))))
    (when repository
      (list (list :heading 2 (inlines "Regenerating these pages"))
            (list :paragraph
                  (inlines "After a run, or after changing the catalog or a known file, refresh the generated pages and commit them ("
                           '(:code "bin/ttest report") " also rewrites every scorecard):"))
            (list :code-block (format nil "bin/ttest library~%bin/ttest report~%"))
            (list :paragraph
                  (inlines "Preview obsolete runs with " '(:code "bin/ttest prune-runs")
                           "; add " '(:code "--delete")
                           " to remove them and their sidecars. Verification references, exemplar provenance and the latest run per terminal and standard are kept."))
            (list :paragraph
                  (inlines '(:code "nix flake check") " (check " '(:code "report")
                           ") fails while they are out of date.")))))))

(defun readme-text (catalog root)
  (render-markdown (overview-document catalog (scored-runs catalog root) :repository t) '()))
