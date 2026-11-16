(in-package #:ttest/tests)

(define-test "report")

(defun report-catalog ()
  (let ((catalog (scorecard-fixture-text (fixture-catalog))))
    (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
          '(:system :xterm-102 :caveat "Fixture caveat.")
          (t::override-exemplar (t::find-override catalog "dec-vt100/reports/da1-vt100-parameters"
                                                  "dec-vt102"))
          '(:system :xterm-102 :caveat "Fixture stand-in."))
    catalog))

(defun report-run (catalog subject run-id &rest fake-initargs)
  (let ((run (apply #'runner-run catalog fake-initargs)))
    (setf (t::run-id run) run-id
          (t::run-subject run) subject)
    run))

(defun report-run-path (root subject name)
  (merge-pathnames (format nil "results/~A/~A.lisp" subject name) root))

(defun report-save-run (root run name &key card)
  (let ((path (report-run-path root (t::run-subject run) name)))
    (t::write-run run path)
    (when card
      (t::write-text-file (t::sibling-pathname path ".card.md") "card"))
    path))

(defun report-find-result (run test-id)
  (find test-id (t::run-results run) :key #'t::result-test-id :test #'string=))

(defun report-fixture-root (root catalog)
  (let ((older (report-run catalog "xterm-102" "2026-11-15T100000Z-aaaa"))
        (newer (report-run catalog "xterm-102" "2026-11-15T120000Z-bbbb"))
        (tmux (report-run catalog "tmux-in-xterm" "2026-11-15T110000Z-cccc"
                          :tmux-like t :da1 "?1;2;4c")))
    (setf (t::result-evidence (report-find-result newer "ecma-48/cursor/cup#positions"))
          (list (list :kind :png :path "run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")))
    (setf (t::result-conformance (report-find-result older "ecma-48/cursor/cup#positions")) :legacy
          (t::result-outcome (report-find-result older "ecma-48/cursor/cup#positions")) :fail)
    (report-save-run root older "run-z" :card t)
    (report-save-run root newer "run-b" :card t)
    (report-save-run root tmux "run-c")
    (t::write-known (t::make-known :subject "xterm-102") (report-run-path root "xterm-102" "known"))
    root))

(defun report-page (pages path)
  (cdr (assoc path pages :test #'string=)))

(define-test latest-runs
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (latest (t::latest-runs catalog (report-fixture-root root catalog))))
      (is equal '(("tmux-in-xterm" "2026-11-15T110000Z-cccc" "run-c")
                  ("xterm-102" "2026-11-15T120000Z-bbbb" "run-b"))
          (mapcar (lambda (entry)
                    (list (t::run-subject (getf entry :run)) (t::run-id (getf entry :run))
                          (pathname-name (getf entry :path))))
                  latest))
      (let ((scored (t::scored-runs catalog root)))
        (is equal '(nil "results/xterm-102/run-b.lisp.card.md")
            (mapcar (lambda (entry) (getf entry :card)) scored))
        (is equal "results/xterm-102/" (getf (second scored) :directory))))))

(define-test readme-matrix
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (readme (t::readme-text catalog (report-fixture-root root catalog))))
      (true (search "# ttest" readme))
      (true (search "ttest is a terminal conformance suite" readme))
      (true (search "| terminal | DEC VT102 (DEC Level 1) `dec-vt102` |" readme))
      (true (search (format nil "| [xterm acting as a VT102](#terminal-xterm-102) <sub>`~A`</sub> | [✅ det 100% (10/10) · cov 100% (10/10)](results/xterm-102/run-b.lisp.card.md) |"
                            (t::subject-display-name catalog "xterm-102"))
                    readme))
      (true (search (format nil "| [tmux inside xterm](#terminal-tmux-in-xterm) <sub>`~A`</sub> | ❌ det — (6/9, n<10) · cov 90% (9/10) |"
                            (t::subject-display-name catalog "tmux-in-xterm"))
                    readme))
      (true (scorecard-before-p readme "| [tmux inside xterm]" "| [xterm acting as a VT102]"))
      (true (search "such as — (6/9, n<10), while fewer than 10 behaviours had a definite answer" readme))
      (true (search "## The terminals" readme))
      (true (search (format nil "<a id=\"terminal-xterm-102\"></a>~%~%**xterm acting as a VT102** <sub>`~A`</sub> — xterm, the long-standing"
                            (t::subject-display-name catalog "xterm-102"))
                    readme))
      (false (search "headline:" readme))
      (true (search "*det* (det-score) is the share" readme))
      (true (search "[Behaviour library](library/README.md)" readme))
      (true (search "[Standards](library/standards.md)" readme))
      (true (search "bin/ttest report" readme))
      (is string= readme (t::readme-text catalog root))
      (setf (t::behaviour-status (t::find-behaviour catalog "ecma-48/cursor/cup")) :verified)
      (true (search "<br>headline: det — (1/1, n<10) · cov 100% (1/1)" (t::readme-text catalog root)))))
  (with-results-directory (root)
    (true (search "No runs have been recorded yet." (t::readme-text (report-catalog) root)))))

(define-test library-pages
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root))
           (pages (t::library-pages catalog (report-fixture-root root catalog) library))
           (index (report-page pages "README.md"))
           (cup (report-page pages "ecma-48/cursor/cup/README.md"))
           (da1 (report-page pages "dec-vt100/reports/da1-vt100-parameters/README.md"))
           (standards (report-page pages "standards.md")))
      (is equal (sort (mapcar #'car pages) #'string<) (mapcar #'car pages))
      (is = (+ 2 (length (t::all-behaviours catalog))) (length pages))
      (true (search "## ECMA-48 Control Functions" index))
      (true (search "<a id=\"ecma-48\"></a>" index))
      (true (search "| [Fixture cursor jump](ecma-48/cursor/cup/README.md) <sub>`ecma-48/cursor/cup`</sub> | Moves the cursor. | xterm acting as a VT102 (not captured yet) |"
                    index))
      (true (search "| [Fixture VT102 identity](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102) <sub>replaces “Identifying as a VT100” from "
                    index))
      (true (search "for this standard · `dec-vt100/reports/da1-vt100-parameters`</sub> | Answers as a VT102. | xterm acting as a VT102 (not captured yet) |"
                    index))
      (true (search "[all standards](standards.md)" index))
      (true (search (format nil "# Fixture cursor jump~%~%Moves the cursor. Second sentence.") cup))
      (true (search (format nil "## What you should see~%~%A box with \\[brackets\\].") cup))
      (true (search "## The original" cup))
      (true (search "No exemplar has been captured yet; it will come from **xterm acting as a VT102**." cup))
      (true (search "*Caveat:* Fixture caveat." cup))
      (true (search "## How scored terminals did" cup))
      (true (search "| [xterm acting as a VT102](../../../../results/xterm-102/run-b.lisp.card.md#ecma-48-cursor-cup) | DEC VT102 (DEC Level 1) | ✅ pass | <a href=\"../../../../results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png\"><img src=\"../../../../results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png\" alt=\"screenshot positions\" width=\"240\"></a> |"
                    cup))
      (true (search "| tmux inside xterm | DEC VT102 (DEC Level 1) | ✅ pass |  |" cup))
      (true (search "| tmux inside xterm | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ❌ fail |"
                    da1))
      (true (search (format nil "### Sources~%~%- [VT102 Video Terminal User Guide") da1))
      (true (search "## Sources" cup))
      (true (search "[ECMA-48 Control Functions for Coded Character Sets](https://" cup))
      (true (search "[All behaviours](../../../README.md) · [all standards](../../../standards.md)" cup))
      (true (search "<sub>`ecma-48/cursor/cup` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `CUP: CSI Pl;Pc H`</sub>"
                    cup))
      (true (search (format nil "<a id=\"in-dec-vt102\"></a>~%~%## In DEC VT102 (DEC Level 1) <sub>`dec-vt102`</sub>") da1))
      (true (search "**Fixture VT102 identity**" da1))
      (true (search "*Caveat:* Fixture stand-in." da1))
      (true (search "| standard | id | kind | tier | status | own | effective | summary |" standards))
      (true (search (format nil "| `ecma-48` | spec | 0 | draft | [~D](README.md#ecma-48) |"
                            (length (t::own-behaviours catalog "ecma-48")))
                    standards))
      (true (search "| `dec-vt102` |" standards))
      (true (search (format nil "| [~D](README.md#dec-vt102) |"
                            (+ (length (t::own-behaviours catalog "dec-vt102"))
                               (length (gethash "dec-vt102" (t::catalog-overrides catalog)))))
                    standards))
      (true (scorecard-before-p standards "| `ecma-48` |" "| `dec-vt102` |"))
      (let ((tiers (loop for id in (t::tier-order catalog)
                         collect (or (t::standard-tier (t::find-standard catalog id)) most-positive-fixnum))))
        (is equal (sort (copy-list tiers) #'<) tiers))
      (is equal pages (t::library-pages catalog root library)))))

(define-test write-library-reports-stale-pages
  :parent "report"
  (with-results-directory (root)
    (let ((catalog (report-catalog))
          (library (merge-pathnames "library/" root)))
      (t::write-text-file (merge-pathnames "gone/old/page/README.md" library) "old")
      (multiple-value-bind (written stale) (t::write-library catalog root library)
        (true (member "ecma-48/cursor/cup/README.md" written :test #'string=))
        (is equal '("gone/old/page/README.md") stale)
        (true (probe-file (merge-pathnames "standards.md" library)))
        (true (search "# Fixture cursor jump"
                      (uiop:read-file-string (merge-pathnames "ecma-48/cursor/cup/README.md" library))))))))

(defun report-octets (&rest octets)
  (coerce octets '(vector (unsigned-byte 8))))

(defun report-write-octets (path octets)
  (ensure-directories-exist path)
  (with-open-file (stream path :direction :output :element-type '(unsigned-byte 8)
                               :if-exists :supersede)
    (write-sequence octets stream)))

(defun report-read-octets (path)
  (with-open-file (stream path :element-type '(unsigned-byte 8))
    (let ((octets (make-array (file-length stream) :element-type '(unsigned-byte 8))))
      (read-sequence octets stream)
      octets)))

(define-test import-exemplars
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-bbbb"))
           (cup-directory (merge-pathnames "ecma-48/cursor/cup/" library))
           (da1-directory (merge-pathnames "dec-vt100/reports/da1-vt100-parameters/in-dec-vt102/" library)))
      (setf (t::result-evidence (report-find-result run "ecma-48/cursor/cup#positions"))
            (list (list :kind :png :path "run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")
                  (list :kind :txt :path "run-b.lisp.evidence/ecma-48/cursor/cup--positions.txt"))
            (t::result-evidence (report-find-result run "dec-vt100/reports/da1-vt100-parameters#da1"))
            (list (list :kind :png :path "run-b.lisp.evidence/da1-missing.png"))
            (t::result-evidence (report-find-result run "ecma-48/reports/cpr-reply#answered"))
            (list (list :kind :png :path "run-b.lisp.evidence/cpr.png")))
      (setf (t::run-capture-command run) "fixture-capture")
      (let ((run-path (report-save-run root run "run-b")))
        (report-write-octets (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png" root)
                             (report-octets 137 80 78 71))
        (t::write-text-file (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.txt" root)
                            "grid")
        (report-write-octets (merge-pathnames "exemplar.mp4" cup-directory) (report-octets 1))
        (let ((imports (t::import-exemplars catalog run-path library)))
          (is = 1 (t::import-exit-code imports))
          (is equal '(("dec-vt100/reports/da1-vt100-parameters" "dec-vt102" ()
                       ("run-b.lisp.evidence/da1-missing.png"))
                      ("ecma-48/cursor/cup" nil ("exemplar.png" "exemplar.txt") ()))
              (mapcar (lambda (import)
                        (list (getf import :behaviour) (getf import :override-in)
                              (mapcar (lambda (item) (getf item :path)) (getf import :files))
                              (getf import :missing)))
                      imports)))
        (is equalp (report-octets 137 80 78 71)
            (report-read-octets (merge-pathnames "exemplar.png" cup-directory)))
        (false (probe-file (merge-pathnames "exemplar.mp4" cup-directory)))
        (false (probe-file (merge-pathnames "ecma-48/reports/cpr-reply/exemplar.lisp" library)))
        (false (probe-file (merge-pathnames "exemplar.lisp" da1-directory)))
        (let ((provenance (t::read-exemplar-provenance library "ecma-48/cursor/cup")))
          (is eq :xterm-102 (getf provenance :system))
          (is equal "2026-11-15T120000Z-bbbb" (getf provenance :run))
          (is equal "2026-11-15T12:00:00Z" (getf provenance :captured-at))
          (is equal "ecma-48/cursor/cup#positions" (getf provenance :test))
          (is eq :pass (getf provenance :outcome))
          (is eq :dec-vt102 (getf provenance :standard))
          (is equal "Fixture caveat." (getf provenance :caveat))
          (is equal "fixture-capture" (getf provenance :capture-command))
          (is equal (t::run-version run) (getf provenance :subject-version))
          (is equal '((:kind :png :path "exemplar.png") (:kind :txt :path "exemplar.txt"))
              (getf provenance :evidence)))
        (let* ((pages (t::library-pages catalog root library))
               (cup (report-page pages "ecma-48/cursor/cup/README.md")))
          (true (search "![Fixture cursor jump as the original showed it](exemplar.png)" cup))
          (true (search "[The screen as text](exemplar.txt)" cup))
          (true (search (format nil "Captured on **xterm acting as a VT102** <sub>`~A` · run `2026-11-15T120000Z-bbbb`, 2026-11-15T12:00:00Z, test `ecma-48/cursor/cup#positions`</sub>"
                                (t::subject-display-name catalog "xterm-102"))
                        cup))
          (false (search "**Warning:**" cup))
          (true (search "| xterm acting as a VT102 |" (report-page pages "README.md")))
          (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
                '(:system :ghostty-vt))
          (true (search "The catalog now names **libghostty-vt, Ghostty's terminal library (no window)** as the exemplar system"
                        (report-page (t::library-pages catalog root library)
                                     "ecma-48/cursor/cup/README.md")))
          (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
                '(:system :xterm-102 :caveat "Fixture caveat.")))
        (setf (t::result-conformance (report-find-result run "ecma-48/cursor/cup#positions")) :legacy
              (t::result-outcome (report-find-result run "ecma-48/cursor/cup#positions")) :fail)
        (let* ((failed-path (report-save-run root run "run-f"))
               (imports (t::import-exemplars catalog failed-path library))
               (cup-import (find "ecma-48/cursor/cup" imports
                                 :key (lambda (import) (getf import :behaviour)) :test #'string=)))
          (is equal '() (getf cup-import :files))
          (true (search "came out fail" (getf cup-import :problem)))
          (is = 1 (t::import-exit-code imports))
          (is eq :pass (getf (t::read-exemplar-provenance library "ecma-48/cursor/cup") :outcome)))
        (let ((page (t::render-markdown
                    (t::make-document
                     :blocks (t::exemplar-blocks catalog '(:system "xterm-102" :stand-in t)
                                                 '(:system :xterm-102 :run "r" :test "a#b" :outcome :fail
                                                   :evidence ())
                                                 "alt" "ecma-48/cursor/cup" nil))
                    '("library" "ecma-48" "cursor" "cup"))))
          (true (search "Captured on **xterm acting as a VT102 (stand-in)**" page))
          (true (search "**Warning:** this capture's test came out fail on the original" page)))))))

(define-test missing-media
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (library (merge-pathnames "library/" root)))
      (report-fixture-root root catalog)
      (is equal '("results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")
          (t::missing-run-evidence root))
      (report-write-octets (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png" root)
                           (report-octets 1))
      (is equal '() (t::missing-run-evidence root))
      (t::write-data-forms '((t::exemplar :behaviour "ecma-48/cursor/cup"
                              :evidence ((:kind :png :path "exemplar.png"))))
                           (merge-pathnames "ecma-48/cursor/cup/exemplar.lisp" library))
      (is equal '("library/ecma-48/cursor/cup/exemplar.png")
          (t::missing-exemplar-evidence catalog library))
      (report-write-octets (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library) (report-octets 1))
      (is equal '() (t::missing-exemplar-evidence catalog library)))))

(define-test report-cli
  :parent "report"
  (with-results-directory (directory)
    (let ((library (merge-pathnames "out/library/" directory))
          (readme (merge-pathnames "out/README.md" directory)))
      (multiple-value-bind (code output) (scorecard-main "library" "--out" (namestring library))
        (is = 0 code)
        (true (search "pages written" output))
        (true (probe-file (merge-pathnames "README.md" library)))
        (true (probe-file (merge-pathnames "standards.md" library)))
        (true (probe-file (merge-pathnames "ecma-48/cursor/cup/README.md" library))))
      (multiple-value-bind (code output) (scorecard-main "report" "--out" (namestring readme))
        (is = 0 code)
        (true (search "written" output))
        (true (search "rewritten" output))
        (true (search "## Latest scorecards" (uiop:read-file-string readme))))
      (let ((real (merge-pathnames "real/" directory))
            (link (merge-pathnames "link" directory)))
        (ensure-directories-exist real)
        (sb-posix:symlink (uiop:native-namestring real) (uiop:native-namestring link))
        (multiple-value-bind (code output) (scorecard-main "library" "--out" (uiop:native-namestring link))
          (is = 0 code)
          (true (search "pages written" output))
          (true (probe-file (merge-pathnames "README.md" real)))))
      (dolist (argv '(("library" "extra") ("library" "--colour") ("report" "--out")
                      ("library" "--import-exemplars" "/nonexistent/run.lisp")))
        (multiple-value-bind (code output error-text) (apply #'scorecard-main argv)
          (declare (ignore output))
          (is = 2 code "exit code for ~S" argv)
          (true (search "ttest: " error-text)))))))

(define-test prune-runs
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (latest (report-save-run root (report-run catalog "xterm-102" "9") "latest"))
           (reference (report-save-run root (report-run catalog "xterm-102" "1") "reference"))
           (exemplar (report-save-run root (report-run catalog "xterm-102" "2") "exemplar"))
           (obsolete (report-save-run root (report-run catalog "xterm-102" "0") "obsolete"))
           (failed (report-run-path root "xterm-102" "failed"))
           (known (report-run-path root "xterm-102" "known"))
           (known-standard (report-run-path root "xterm-102" "known-ecma-48"))
           (snapshot (merge-pathnames "results/index-snapshot.lisp" root)))
      (setf (t::catalog-verifications catalog)
            (list (t::make-verification-record
                   :reference '((:subject "xterm-102" :run "reference")))))
      (t::write-text-file (merge-pathnames "library/fixture/exemplar.lisp" root)
                          "(exemplar :system :xterm-102 :run \"2\")")
      (t::write-text-file known "protected")
      (t::write-text-file known-standard "protected")
      (t::write-text-file snapshot "protected")
      (dolist (path (list obsolete failed))
        (dolist (suffix '(".card.md" ".card.txt" ".stderr" ".evidence/nested/picture.png"))
          (t::write-text-file (t::sibling-pathname path suffix) "sidecar")))
      (let ((output (make-broadcast-stream)))
        (multiple-value-bind (kept removed) (t::prune-runs catalog root :stream output)
          (is = 3 (length kept))
          (is = 2 (length removed)))
        (true (probe-file obsolete))
        (true (probe-file (t::sibling-pathname failed ".stderr")))
        (t::prune-runs catalog root :delete t :stream output)
        (true (notany (lambda (path) (search "known" (namestring path))) (t::run-pathnames root)))
        (dolist (path (list latest reference exemplar known known-standard snapshot))
          (true (probe-file path)))
        (dolist (path (list obsolete failed))
          (false (probe-file path))
          (dolist (suffix '(".card.md" ".card.txt" ".stderr" ".evidence/"))
            (false (probe-file (t::sibling-pathname path suffix)))))
        (multiple-value-bind (kept removed) (t::prune-runs catalog root :stream output)
          (is = 3 (length kept))
          (false removed))))))

(define-test animated-import-preserves-metadata-and-old-files
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-anim"))
           (library (merge-pathnames "library/" root))
           (directory (merge-pathnames "ecma-48/cursor/cup/" library))
           (result (first (t::behaviour-results run "ecma-48/cursor/cup")))
           (item (list :kind :gif :path "blink.gif" :poster "poster.png"
                       :animation (animation-sample-analysis))))
      (setf (t::result-evidence result) (list item))
      (report-write-octets (merge-pathnames "exemplar.png" directory) (report-octets 42))
      (report-write-octets (merge-pathnames "blink.gif" root) (report-octets 1 2))
      (true (getf (t::import-exemplar run root "ecma-48/cursor/cup" nil nil result library) :problem))
      (true (probe-file (merge-pathnames "exemplar.png" directory)))
      (report-write-octets (merge-pathnames "poster.png" root) (report-octets 3 4))
      (let* ((import (t::import-exemplar run root "ecma-48/cursor/cup" nil nil result library))
             (copied (first (getf import :files))))
        (is equal "exemplar.gif" (getf copied :path))
        (is equal "exemplar-poster.png" (getf copied :poster))
        (is equal (getf item :animation) (getf copied :animation))
        (true (probe-file (merge-pathnames "exemplar-poster.png" directory)))
        (is equal (list copied) (getf (t::read-exemplar-provenance library "ecma-48/cursor/cup" nil) :evidence))))))

(define-test animated-demo-refuses-still-and-no-change
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (behaviour (t::find-behaviour catalog "ecma-48/cursor/cup"))
           (demo (find :demo (t::behaviour-tests behaviour) :key #'t::ttest-case-slug))
           (run (report-run catalog "xterm-102" "animated-demo"))
           (result (report-find-result run "ecma-48/cursor/cup#demo"))
           (library (merge-pathnames "library/" root))
           (old (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library)))
      (setf (t::ttest-case-slug demo) :blink-demo
            (t::ttest-case-id demo) "ecma-48/cursor/cup#blink-demo"
            (t::result-test-id result) "ecma-48/cursor/cup#blink-demo"
            (t::ttest-case-setup demo)
            '((:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (20 30 80 16))))
            (t::ttest-case-steps demo) nil)
      (true (t::demo-test-p demo))
      (is eq demo (t::animated-demo-test behaviour nil))
      (report-write-octets old (report-octets 42))
      (dolist (evidence (list '((:kind :png :path "still.png"))
                             (list (list :kind :gif :path "blink.gif" :poster "poster.png"
                                         :animation (animation-sample-analysis :no-change)))))
        (setf (t::result-evidence result) evidence)
        (let* ((path (report-save-run root run "run-anim"))
               (import (find "ecma-48/cursor/cup" (t::import-exemplars catalog path library)
                             :key (lambda (item) (getf item :behaviour)) :test #'equal)))
          (true (search "verified GIF" (getf import :problem)))
          (true (probe-file old))))
      (true (search "Stale exemplar"
                    (t::render-markdown
                     (t::make-document :blocks
                                       (t::exemplar-blocks catalog '(:system :xterm-102)
                                                           '(:system :xterm-102 :evidence ((:kind :png :path "old.png")))
                                                           "Blink" "ecma-48/cursor/cup" nil)) nil))))))

(define-test evidence-retention)

(define-test baseline-replay-retention
  :parent evidence-retention
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (first (report-run catalog "xterm-102" "2026-11-15T090000Z-first"))
           (second (report-run catalog "xterm-102" "2026-11-15T100000Z-second"))
           (latest (report-run catalog "xterm-102" "2026-11-15T120000Z-latest"))
           (hash (make-string 64 :initial-element #\a))
           (baseline-dir (merge-pathnames "goldens/xterm/fixture/" root))
           (media (merge-pathnames "baseline.png" baseline-dir)))
      (setf (t::result-evidence (first (t::run-results first)))
            (list (list :kind :png :path "first.png"
                        :repeat (list :run (t::run-id second) :test "fixture" :hash hash))))
      (report-save-run root first "first")
      (report-save-run root second "second")
      (report-save-run root latest "latest")
      (report-write-octets media (report-octets 1 2 3))
      (t::write-data-forms
       (list (list 't::golden :schema 1 :subject "xterm-102" :environment-id hash
                   :behaviour "ecma-48/cursor/cup" :test "fixture" :snapshot "demo"
                   :method :rgba-exact :region '(:cells 1 1 1 1) :file "baseline.png"
                   :sha256 (t::media-sha256 media) :pixels-sha256 hash :source-hash hash
                   :source-runs (list (t::run-id first) (t::run-id second))
                   :review '(:source-citation "fixture" :reviewer "fixture" :observation "stable" :date "2026-11-16")
                   :purpose :regression))
       (merge-pathnames "baseline.lisp" baseline-dir))
      (t::write-data-forms '((t::e2e-complete :schema 1))
                           (merge-pathnames "results/xterm-102/first.lisp.complete.lisp" root))
      (is = 3 (length (t::run-pathnames root)))
      (multiple-value-bind (kept removed) (t::run-prune-plan catalog root)
        (is = 3 (length kept))
        (is equal nil removed))
      (delete-file (merge-pathnames "baseline.lisp" baseline-dir))
      (setf (t::result-evidence (first (t::run-results latest)))
            (list (list :kind :png :path "latest.png"
                        :repeat (list :run (t::run-id first) :test "fixture" :hash hash))))
      (t::write-run latest (report-run-path root "xterm-102" "latest"))
      (multiple-value-bind (kept removed) (t::run-prune-plan catalog root)
        (is = 3 (length kept))
        (is equal nil removed))
      (delete-file (report-run-path root "xterm-102" "second"))
      (fail (t::run-prune-plan catalog root)))))

(define-test evidence-storage-admission
  :parent evidence-retention
  (true (t::check-storage-admission (* 100 1024 1024) (* 128 1024 1024)))
  (fail (t::check-storage-admission (1+ (* 100 1024 1024)) 0))
  (fail (t::check-storage-admission 0 (1+ (* 128 1024 1024))))
  (fail (t::check-storage-admission nil 0))
  (with-results-directory (root)
    (let ((file (merge-pathnames "too-large.png" root)))
      (ensure-directories-exist file)
      (with-open-file (stream file :direction :output :element-type '(unsigned-byte 8))
        (file-position stream 262144)
        (write-byte 0 stream))
      (fail (t::check-media-budget file :png)))))

(define-test cross-check-cannot-import-original
  :parent "report"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-fixture"))
           (library (merge-pathnames "library/" root))
           (old (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library)))
      (setf (t::standard-reference-impl (t::find-standard catalog "ecma-48"))
            '(:subjects () :unavailable-reference "Origin adapter unavailable" :cross-check ("xterm-102")))
      (report-write-octets old (report-octets 1 2 3))
      (let* ((path (report-save-run root run "run"))
             (imports (t::import-exemplars catalog path library))
             (refused (find "ecma-48/cursor/cup" imports :key (lambda (item) (getf item :behaviour)) :test #'equal)))
        (true (search "origin reference is unavailable" (getf refused :problem)))
        (is equalp (report-octets 1 2 3) (report-read-octets old))))))

(define-test unicode-width-summary-export
  :parent "report"
  (let* ((pass (t::make-result :test-id "wcwidth-spec/width/narrow#one"
                             :expected '(:width :sample :u000041 :advance 1)
                             :observed '(:width :sample :u000041 :advance 1 :mode-2027 3)
                             :outcome :pass))
         (missing (t::make-result :test-id "wcwidth-spec/width/narrow#two"
                                :expected '(:width :sample :u000042 :advance 1)
                                :observed '(:width :sample :u000042 :advance nil :mode-2027 :unknown)
                                :outcome :unobservable))
         (summary (t::unicode-width-summary (list pass pass missing))))
    (is = 2 (getf summary :selected))
    (is = 2 (length (getf summary :measurements)))
    (is eq :unknown (getf summary :terminal-unicode))
    (is = 286 (getf summary :eligible))
    (is = 44 (getf summary :oracle-only))
    (true (getf summary :ucd-files))
    (let ((ascii (find "ASCII" (getf summary :categories) :test #'equal
                       :key (lambda (item) (getf item :category)))))
      (is = 1 (getf ascii :agreement))
      (is = 1 (getf ascii :observed))
      (is = 2 (getf ascii :selected)))
    (uiop:with-temporary-file (:pathname path)
      (t::write-unicode-width-summary (list pass missing) path)
      (with-open-file (stream path)
        (let ((*read-eval* nil))
          (is equal summary (read stream))
          (is eq :eof (read stream nil :eof)))))))

(define-test unicode-width-summary-keeps-expectation-profiles
  :parent "report"
  (let* ((wcwidth (t::make-result :test-id "wcwidth-spec/width/marks#u000061-000301-000308"
                                 :expected '(:width :sample :u000061-000301-000308 :advance 1)
                                 :observed '(:width :advance 1 :mode-2027 2) :outcome :pass))
         (core (t::make-result :test-id "terminal-unicode-core/width/clusters#scored"
                              :expected '(:width :sample :u000061-000301-000308 :advance 1)
                              :observed '(:width :advance 2 :mode-2027 1) :outcome :fail))
         (summary (t::unicode-width-summary (list wcwidth core wcwidth))))
    (is = 2 (getf summary :selected))
    (is = 2 (length (getf summary :measurements)))
    (is equal '("terminal-unicode-core" "wcwidth-spec")
        (mapcar (lambda (item) (getf item :standard)) (getf summary :measurements)))
    (is equal '(:fail :pass)
        (mapcar (lambda (item) (getf item :outcome)) (getf summary :measurements)))
    (true (every (lambda (item) (= 1 (getf item :selected))) (getf summary :categories)))
    (is equal summary (t::unicode-width-summary (list core wcwidth)))))

(define-test unicode-width-summary-keeps-precondition-failures
  :parent "report"
  (let* ((catalog (t::load-catalog))
         (case (first (t::behaviour-tests
                        (t::find-behaviour catalog "terminal-unicode-core/width/clusters"))))
         (result (t::run-case (make-fake-session) case '(:geometry (24 80))))
         (summary (t::unicode-width-summary (list result))))
    (is eq :unobservable (t::result-outcome result))
    (false (eq :width (first (t::result-expected result))))
    (is = 1 (getf summary :selected))
    (is = 1 (length (getf summary :measurements)))
    (true (every (lambda (item) (and (= 1 (getf item :selected))
                                    (zerop (getf item :observed))
                                    (zerop (getf item :agreement))))
                 (getf summary :categories)))))

(define-test unicode-width-summary-numerical-agreement-and-duplicate-order
  :parent "report"
  (let* ((pass (t::make-result :test-id "wcwidth-spec/width/narrow#scored"
                              :expected '(:width :sample :u000041 :advance 1)
                              :observed '(:width :advance 1 :mode-2027 2) :outcome :pass))
         (failed (copy-structure pass)))
    (setf (t::result-test-id failed) "wcwidth-spec/width/narrow#demo"
          (t::result-outcome failed) :error)
    (let* ((summary (t::unicode-width-summary (list pass failed)))
           (ascii (find "ASCII" (getf summary :categories) :test #'equal
                        :key (lambda (item) (getf item :category)))))
      (is = 1 (getf summary :selected))
      (is = 1 (getf ascii :agreement))
      (is = 1 (getf ascii :observed))
      (is eq :error (getf (first (getf summary :measurements)) :outcome))
      (is equal summary (t::unicode-width-summary (list failed pass))))
    (setf (t::result-outcome failed) :pass
          (t::result-observed failed) '(:width :advance 1 :mode-2027 :unknown))
    (is equal (t::unicode-width-summary (list pass failed))
              (t::unicode-width-summary (list failed pass)))))
