(in-package #:ttest)

(defparameter *library-page-depth* 4)

(defparameter *evidence-labels*
  '((:png . "screenshot") (:svg . "screen render") (:mp4 . "video") (:txt . "screen as text")))

(defun root-relative (pathname root)
  (let ((relative (uiop:subpathp pathname root)))
    (unless relative
      (error 'ttest-error :message (format nil "~A is outside ~A" pathname root)))
    (uiop:unix-namestring relative)))

(defun run-pathnames (root)
  (remove "known" (sorted-files root "results/*/*.lisp") :key #'pathname-name :test #'string=))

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

(defun scored-run (catalog root entry)
  (let* ((run (getf entry :run))
         (path (getf entry :path))
         (card (sibling-pathname path ".card.md")))
    (list :run run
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

(defun subject-name-markdown (catalog subject-id &key stand-in)
  (format nil "~A~:[~; (stand-in)~] <sub>~A</sub>"
          (markdown-text (subject-plain-name catalog subject-id)) stand-in
          (markdown-code (subject-display-name catalog subject-id))))

(defun print-exemplar-media (provenance alt prefix stream)
  (dolist (item (getf provenance :evidence))
    (let ((path (url-path (concatenate 'string prefix (getf item :path)))))
      (case (getf item :kind)
        ((:png :svg) (format stream "![~A](~A)~%~%" alt path))
        (t (format stream "[The ~A](~A)~%~%"
                   (or (cdr (assoc (getf item :kind) *evidence-labels*)) "capture") path))))))

(defun print-exemplar (catalog spec provenance alt prefix stream)
  (let ((wanted (exemplar-system-id spec))
        (captured (exemplar-system-id provenance))
        (caveat (or (getf spec :caveat) (getf provenance :caveat)))
        (outcome (getf provenance :outcome)))
    (cond (provenance
           (print-exemplar-media provenance alt prefix stream)
           (format stream "Captured on **~A** <sub>~A · run ~A, ~A, test ~A</sub>~%~%"
                   (format nil "~A~:[~; (stand-in)~]"
                           (markdown-text (subject-plain-name catalog captured))
                           (exemplar-stand-in spec))
                   (markdown-code (subject-display-name catalog captured))
                   (markdown-code (getf provenance :run))
                   (markdown-text (or (getf provenance :captured-at) "time not recorded"))
                   (markdown-code (getf provenance :test)))
           (when (and outcome (not (eq outcome :pass)))
             (format stream "**Warning:** this capture's test came out ~(~A~) on the original, so the picture may not show the behaviour working; it needs redoing.~%~%"
                     outcome))
           (when (and wanted (string/= wanted captured))
             (format stream "The catalog now names **~A** as the exemplar system; this capture needs redoing.~%~%"
                     (markdown-text (subject-plain-name catalog wanted)))))
          (wanted
           (format stream "No exemplar has been captured yet; it will come from **~A**.~%~%"
                   (markdown-text (subject-plain-name catalog wanted))))
          (t
           (format stream "No exemplar system has been chosen for this behaviour yet.~%~%")))
    (when caveat
      (format stream "*Caveat:* ~A~%~%" (markdown-text caveat)))))

(defun print-override-section (catalog behaviour override library-directory stream)
  (let* ((in (override-in override))
         (fields (plain-fields behaviour override))
         (title (markdown-text (getf fields :plain-title))))
    (format stream "<a id=\"~A\"></a>~%~%## In ~A <sub>~A</sub>~%~%"
            (override-anchor in) (markdown-text (standard-display-name catalog in)) (markdown-code in))
    (format stream "~A replaces this behaviour's tests~:[~; and description~] for this standard.~%~%"
            (markdown-code in)
            (or (override-plain-title override) (override-explain override)
                (override-description override)))
    (when (override-plain-title override)
      (format stream "**~A**~%~%" title))
    (let ((explain (or (override-explain override) (override-description override))))
      (when explain
        (format stream "~A~%~%" (markdown-text explain))))
    (when (override-you-should-see override)
      (format stream "**What you should see:** ~A~%~%" (markdown-text (override-you-should-see override))))
    (print-exemplar catalog (getf fields :exemplar)
                    (read-exemplar-provenance library-directory (behaviour-id behaviour) in)
                    (format nil "~A as the original showed it" title)
                    (format nil "~A/" (override-anchor in))
                    stream)
    (print-sources catalog (override-sources override) "###" stream)))

(defun print-sources (catalog sources heading stream)
  (when (and sources (proper-list-p sources))
    (format stream "~A Sources~%~%~{- ~A~%~}~%" heading
            (mapcar (lambda (citation) (citation-text catalog citation)) sources))))

(defun behaviour-run-rows (behaviour-id runs)
  (loop for scored in runs
        for entry = (find behaviour-id (getf (getf scored :score) :behaviours)
                          :key (lambda (entry) (getf entry :id)) :test #'string=)
        when entry
          collect (cons scored entry)))

(defun evidence-links (entry run-directory prefix)
  (loop for (result . item) in (evidence-items (getf entry :results))
        collect (format nil "[~A ~A](~A)"
                        (or (cdr (assoc (getf item :kind) *evidence-labels*)) "capture")
                        (markdown-text (test-slug-text (result-test-id result)))
                        (url-path (format nil "~A~A~A" prefix run-directory (getf item :path))))))

(defun print-run-rows (catalog behaviour-id runs stream)
  (let ((rows (behaviour-run-rows behaviour-id runs))
        (prefix (parent-steps *library-page-depth*)))
    (format stream "## How scored terminals did~%~%")
    (if (null rows)
        (format stream "No scored run includes this behaviour yet.~%~%")
        (progn
          (format stream "| terminal | scored against | outcome | evidence |~%|---|---|---|---|~%")
          (loop for (scored . entry) in rows
                for run = (getf scored :run)
                for name = (markdown-cell (markdown-text (subject-plain-name catalog (run-subject run))))
                for overridden-in = (getf entry :overridden-in)
                do (format stream "| ~A | ~A | ~A | ~A |~%"
                           (if (getf scored :card)
                               (format nil "[~A](~A)" name
                                       (page-link (concatenate 'string prefix (getf scored :card))
                                                  (behaviour-anchor behaviour-id)))
                               name)
                           (markdown-cell
                            (format nil "~A~@[ ~A~]"
                                    (markdown-text (standard-display-name catalog (run-standard-id run)))
                                    (and overridden-in
                                         (if (string= overridden-in (run-standard-id run))
                                             (format nil "(scored by [its own version](#~A) above)"
                                                     (override-anchor overridden-in))
                                             (format nil "(scored by the [~A version](#~A) above)"
                                                     (markdown-text (standard-display-name catalog overridden-in))
                                                     (override-anchor overridden-in))))))
                           (markdown-outcome (getf entry :outcome))
                           (format nil "~{~A~^ · ~}"
                                   (evidence-links entry (getf scored :directory) prefix))))
          (terpri stream)))))

(defun citation-text (catalog citation)
  (if (and (consp citation) (eq (first citation) :doc))
      (let* ((id (and (second citation) (catalog-id (second citation))))
             (source (and id (gethash id (catalog-sources catalog))))
             (where (getf (cddr citation) :where)))
        (format nil "~A~@[, ~A~]~@[ — ~A~]"
                (if source
                    (format nil "[~A](~A)" (markdown-text (source-title source)) (source-url source))
                    (markdown-code id))
                (and source (source-edition source) (markdown-text (source-edition source)))
                (and where (markdown-text where))))
      (markdown-code (prin1-to-string citation))))

(defun origin-text (origin)
  (cond ((eq origin :unverified) "unverified")
        ((and (consp origin) (eq (first origin) :disputed))
         (format nil "disputed between ~{~A~^, ~}" (rest origin)))
        (t (princ-to-string origin))))

(defun behaviour-page (catalog behaviour runs library-directory)
  (with-output-to-string (stream)
    (let* ((id (behaviour-id behaviour))
           (fields (plain-fields behaviour nil))
           (title (markdown-text (getf fields :plain-title))))
      (format stream "# ~A~%~%" title)
      (when (getf fields :explain)
        (format stream "~A~%~%" (markdown-text (getf fields :explain))))
      (format stream "## What you should see~%~%~A~%~%"
              (if (behaviour-you-should-see behaviour)
                  (markdown-text (behaviour-you-should-see behaviour))
                  "This behaviour has no demo description yet."))
      (format stream "## The original~%~%")
      (print-exemplar catalog (getf fields :exemplar)
                      (read-exemplar-provenance library-directory id)
                      (format nil "~A as the original showed it" title) "" stream)
      (dolist (override (overrides-of catalog id))
        (print-override-section catalog behaviour override library-directory stream))
      (print-run-rows catalog id runs stream)
      (print-sources catalog (behaviour-sources behaviour) "##" stream)
      (format stream "[All behaviours](~AREADME.md) · [all standards](~Astandards.md)~%~%"
              (parent-steps 3) (parent-steps 3))
      (format stream "<sub>~A · status ~(~A~) · origin ~A · home ~A~@[ · sequences ~{~A~^, ~}~]</sub>~%"
              (markdown-code id) (behaviour-status behaviour)
              (markdown-text (origin-text (behaviour-origin behaviour)))
              (markdown-code (behaviour-home behaviour))
              (mapcar (lambda (form) (markdown-code (sequence-text form)))
                      (behaviour-sequences behaviour))))))

(defun index-row (catalog title link small-print explain exemplar captured)
  (let ((system (exemplar-system-id exemplar)))
    (format nil "| [~A](~A) <sub>~A</sub> | ~A | ~A |"
            (markdown-cell title) link (markdown-cell small-print)
            (markdown-cell (markdown-text (first-sentence (or explain ""))))
            (if (null system)
                "—"
                (markdown-cell
                 (format nil "~A~:[~; (stand-in)~]~:[ (not captured yet)~;~]"
                         (markdown-text (subject-plain-name catalog system))
                         (exemplar-stand-in exemplar) captured))))))

(defun standard-index-rows (catalog standard-id library-directory)
  (append
   (loop for behaviour in (own-behaviours catalog standard-id)
         for id = (behaviour-id behaviour)
         for fields = (plain-fields behaviour nil)
         collect (index-row catalog (markdown-text (getf fields :plain-title))
                            (page-link (format nil "~A/README.md" id))
                            (markdown-code id)
                            (getf fields :explain)
                            (getf fields :exemplar)
                            (read-exemplar-provenance library-directory id)))
   (loop for override in (gethash standard-id (catalog-overrides catalog))
         for of = (override-of override)
         for behaviour = (gethash of (catalog-behaviours catalog))
         for fields = (plain-fields behaviour override)
         collect (index-row catalog (markdown-text (getf fields :plain-title))
                            (page-link (format nil "~A/README.md" of) (override-anchor standard-id))
                            (format nil "replaces ~A from ~A for this standard · ~A"
                                    (quoted-text (getf (plain-fields behaviour nil) :plain-title))
                                    (markdown-text (standard-display-name catalog (behaviour-home behaviour)))
                                    (markdown-code of))
                            (getf fields :explain)
                            (getf fields :exemplar)
                            (read-exemplar-provenance library-directory of standard-id)))))

(defun library-index (catalog library-directory)
  (with-output-to-string (stream)
    (format stream "# Behaviour library~%~%")
    (format stream "Every behaviour ttest checks, explained in plain language. Each page shows what you should see when a terminal gets it right, a capture of how it looked on the system it comes from (its *exemplar*), and how every scored terminal did, so you can compare the original with each one.~%~%")
    (format stream "See also: [all standards](standards.md) · [overview](../README.md)~%~%")
    (dolist (standard-id (catalog-standard-order catalog))
      (let ((rows (standard-index-rows catalog standard-id library-directory)))
        (when rows
          (format stream "<a id=\"~A\"></a>~%~%## ~A <sub>~A</sub>~%~%| behaviour | what it is | exemplar |~%|---|---|---|~%~{~A~%~}~%"
                  standard-id (markdown-text (standard-display-name catalog standard-id))
                  (markdown-code standard-id) rows))))))

(defun effective-count (catalog standard-id)
  (handler-case (length (effective-behaviours catalog standard-id))
    (ttest-error () nil)))

(defun tier-order (catalog)
  (let ((order (catalog-standard-order catalog)))
    (stable-sort (copy-list order) #'<
                 :key (lambda (id)
                        (let ((tier (standard-tier (gethash id (catalog-standards catalog)))))
                          (if (realp tier) tier most-positive-fixnum))))))

(defun standards-page (catalog)
  (with-output-to-string (stream)
    (format stream "# Standards~%~%")
    (format stream "Every standard in the catalog: written specifications, hardware terminals, emulators and protocols, sorted by tier. *Kind* says which of those it is; *tier* groups standards by family, from the formal standards and the DEC terminals built on them through to emulator families and protocols; *status* is how far its description has got (a stub is named but has no behaviours of its own yet). *Own* counts the behaviours that live in the standard plus those it changes for itself (overrides), as the scorecards' *(own)* rows do; *effective* counts every behaviour it ends up with, including those it takes from the standards it includes.~%~%")
    (format stream "See also: [behaviour library](README.md) · [overview](../README.md)~%~%")
    (format stream "| standard | id | kind | tier | status | own | effective | summary |~%|---|---|---|--:|---|--:|--:|---|~%")
    (dolist (standard-id (tier-order catalog))
      (let* ((standard (gethash standard-id (catalog-standards catalog)))
             (overrides (gethash standard-id (catalog-overrides catalog)))
             (own (+ (length (own-behaviours catalog standard-id)) (length overrides))))
        (format stream "| ~A | ~A | ~(~A~) | ~@[~A~] | ~(~A~) | ~A | ~:[—~;~:*~D~] | ~A |~%"
                (markdown-cell (markdown-text (or (standard-name standard) standard-id)))
                (markdown-code standard-id)
                (or (standard-kind standard) "—")
                (standard-tier standard)
                (or (standard-status standard) "—")
                (if (or (plusp own) overrides)
                    (format nil "[~D](README.md#~A)" own standard-id)
                    "0")
                (effective-count catalog standard-id)
                (markdown-cell (markdown-text (or (standard-summary standard) ""))))))))

(defun library-pages (catalog root library-directory)
  (let ((runs (scored-runs catalog root)))
    (sort (append (list (cons "README.md" (library-index catalog library-directory))
                        (cons "standards.md" (standards-page catalog)))
                  (loop for behaviour in (all-behaviours catalog)
                        collect (cons (format nil "~A/README.md" (behaviour-id behaviour))
                                      (behaviour-page catalog behaviour runs library-directory))))
          #'string< :key #'car)))

(defun existing-markdown-pages (library-directory)
  (mapcar (lambda (path) (root-relative path library-directory))
          (directory (merge-pathnames "**/*.md" library-directory))))

(defun missing-file-paths (directory items)
  (loop for item in items
        for path = (getf item :path)
        unless (probe-file (merge-pathnames (uiop:parse-unix-namestring path) directory))
          collect path))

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
         (copied (mapcar (lambda (pair name) (list :kind (getf (car pair) :kind) :path name))
                         present (exemplar-file-names (mapcar #'car present)))))
    (when present
      (ensure-directories-exist directory)
      (clear-exemplar-files directory)
      (loop for (nil . source) in present
            for item in copied
            do (uiop:copy-file source (merge-pathnames (getf item :path) directory)))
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

(defun import-exemplars (catalog run-path library-directory)
  (let* ((run (read-run run-path))
         (run-directory (uiop:pathname-directory-pathname run-path))
         (overridden (overriding-standards catalog (run-standard-id run))))
    (loop for (id) in (behaviour-outcomes run)
          for behaviour = (gethash id (catalog-behaviours catalog))
          for override-in = (cdr (assoc id overridden :test #'string=))
          for exemplar = (getf (plain-fields behaviour (find-override catalog id override-in)) :exemplar)
          for result = (demo-result (behaviour-results run id))
          when (and behaviour (equal (exemplar-system-id exemplar) (run-subject run)))
            collect (cond ((null result)
                           (refused-import id override-in "this run captured nothing for it"))
                          ((not (eq :pass (result-outcome result)))
                           (refused-import id override-in
                                           (format nil "not imported: its capture came from test ~A, which came out ~(~A~), so it would not show the behaviour working"
                                                   (result-test-id result) (result-outcome result))))
                          (t (import-exemplar run run-directory id override-in exemplar result
                                              library-directory))))))

(defun import-problem-p (import)
  (or (getf import :problem) (getf import :missing)))

(defun matrix-cell (scored prefix)
  (let* ((score (getf scored :score))
         (headline (headline-row score))
         (text (format nil "~A ~A~:[~;<br>headline: ~A~]"
                       (outcome-marker (score-outcome score))
                       (numbers-text (provisional-row score))
                       (plusp (getf headline :n))
                       (numbers-text headline))))
    (if (getf scored :card)
        (format nil "[~A](~A)" (markdown-cell text)
                (url-path (concatenate 'string prefix (getf scored :card))))
        (markdown-cell text))))

(defun subject-anchor (subject-id)
  (format nil "terminal-~A" subject-id))

(defun readme-subjects (catalog runs stream)
  (let ((subjects (sort (remove-duplicates (mapcar (lambda (scored) (run-subject (getf scored :run))) runs)
                                           :test #'string=)
                        #'string<)))
    (when subjects
      (format stream "## The terminals~%~%")
      (dolist (subject-id subjects)
        (let ((subject (gethash subject-id (catalog-subjects catalog))))
          (format stream "<a id=\"~A\"></a>~%~%**~A** <sub>~A</sub>~@[ — ~A~]~%~%"
                  (subject-anchor subject-id)
                  (markdown-text (subject-plain-name catalog subject-id))
                  (markdown-code (subject-display-name catalog subject-id))
                  (and subject (subject-explain subject) (markdown-text (subject-explain subject)))))))))

(defun readme-matrix (catalog runs stream)
  (let ((subjects (sort (remove-duplicates (mapcar (lambda (scored) (run-subject (getf scored :run))) runs)
                                           :test #'string=)
                        #'string<))
        (standards (sort (remove-duplicates (mapcar (lambda (scored) (run-standard-id (getf scored :run))) runs)
                                            :test #'string=)
                         #'< :key (lambda (id) (standard-rank catalog id)))))
    (if (null runs)
        (format stream "No runs have been recorded yet.~%~%")
        (progn
          (format stream "| terminal |~{ ~A |~}~%|---|~{~*---|~}~%"
                  (mapcar (lambda (id)
                            (format nil "~A ~A" (markdown-cell (markdown-text (standard-display-name catalog id)))
                                    (markdown-code id)))
                          standards)
                  standards)
          (dolist (subject subjects)
            (format stream "| ~A |~{ ~A |~}~%"
                    (markdown-cell (format nil "[~A](#~A) <sub>~A</sub>"
                                           (markdown-text (subject-plain-name catalog subject))
                                           (subject-anchor subject)
                                           (markdown-code (subject-display-name catalog subject))))
                    (mapcar (lambda (standard)
                              (let ((scored (find-if (lambda (scored)
                                                       (let ((run (getf scored :run)))
                                                         (and (string= (run-subject run) subject)
                                                              (string= (run-standard-id run) standard))))
                                                     runs)))
                                (if scored (matrix-cell scored "") "·")))
                            standards)))
          (terpri stream)))))

(defun readme-text (catalog root)
  (with-output-to-string (stream)
    (format stream "# ttest~%~%")
    (format stream "ttest is a terminal conformance suite. It sends a terminal the control sequences programs rely on — moving the cursor, asking the terminal what it is, wrapping at the end of a line — checks what the terminal does, and scores it against the standards and hardware terminals it claims to follow. Every behaviour is explained in plain language in the [behaviour library](library/README.md), next to a capture of how it looked on the system it comes from.~%~%")
    (format stream "## Latest scorecards~%~%")
    (let ((runs (scored-runs catalog root)))
      (readme-matrix catalog runs stream)
      (format stream "Each cell is the latest run of that terminal against that standard: the marker is its worst behaviour outcome, *det* (det-score) is the share of behaviours with a definite answer that passed, and *cov* (coverage) is the share of applicable behaviours whose outcome could be determined, both over the provisional set (verified plus still-being-verified behaviours); a *headline* line appears once verified behaviours exist. A det-score shows as — with the raw count, such as — (6/9, n<10), while fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead. Click a cell for the full scorecard, with a picture of every demo: a screenshot for terminals with a window, a drawing of the screen contents for libraries without one.~%~%")
      (readme-subjects catalog runs stream))
    (format stream "## Find your way~%~%")
    (format stream "- [Behaviour library](library/README.md) — every behaviour in plain language, with its original exemplar.~%")
    (format stream "- [Standards](library/standards.md) — every standard, terminal and protocol in the catalog.~%~%")
    (format stream "## Regenerating these pages~%~%")
    (format stream "After a run, or after changing the catalog or a known file, refresh the generated pages and commit them (`bin/ttest report` also rewrites every scorecard):~%~%```~%bin/ttest library~%bin/ttest report~%```~%~%")
    (format stream "`nix flake check` (check `report`) fails while they are out of date.~%")))
