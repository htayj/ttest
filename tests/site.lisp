(in-package #:ttest/tests)

(define-test "site")

(defun site-html (blocks &optional (location '()))
  (t::render-html-body (t::make-document :blocks blocks) location))

(defun site-page-text (pages path)
  (cdr (assoc path pages :test #'string=)))

(define-test html-escaping
  :parent "site"
  (is string= "&lt;a href=&quot;x&quot;&gt;&amp;&#39;" (t::html-escape "<a href=\"x\">&'"))
  (is string= "a*b_c [d] `e` &lt;f&gt;"
      (t::render-html-inlines (t::inlines "a*b_c [d] `e` <f>") (constantly nil)))
  (is string= "<strong>x&amp;y</strong> <em>z</em> <code>&lt;CSI&gt;</code> <small><code>id</code></small>"
      (t::render-html-inlines (t::inlines '(:strong "x&y") " " '(:em "z") " " '(:code "<CSI>")
                                          " " '(:sub (:code "id")))
                              (constantly nil)))
  (is string= "n&lt;10" (t::render-html-inlines (t::inlines '(:verbatim "n<10")) (constantly nil)))
  (is string= "—" (t::render-html-inlines (t::inlines '(:code nil)) (constantly nil)))
  (is string= "<a href=\"a?b=1&amp;c=&quot;2&quot;\">go</a>"
      (t::render-html-inlines (t::inlines '(:link "a?b=1&c=\"2\"" "go")) (t::make-resolver :html '())))
  (is string= "plain" (t::render-html-inlines (t::inlines '(:link (:card "s" "d" nil) "plain"))
                                              (t::make-resolver :markdown '())))
  (true (search "<span class=\"outcome outcome-fail\">❌ fail</span>"
                (t::render-html-inlines (t::inlines '(:marker :fail)) (constantly nil))))
  (let ((html (site-html (list (list :paragraph (t::inlines "<script>alert(1)</script>"))
                               (list :image "x.png" "a \"quoted\" <alt>"
                                     :caption (t::inlines "cap & tion"))
                               (list :details (t::inlines "grid <1>") (format nil "<b>~%&"))))))
    (false (search "<script>" html))
    (true (search "&lt;script&gt;alert(1)&lt;/script&gt;" html))
    (true (search "alt=\"a &quot;quoted&quot; &lt;alt&gt;\"" html))
    (true (search "<figure><a href=\"x.png\"><img src=\"x.png\"" html))
    (true (search "<figcaption>cap &amp; tion · <a href=\"x.png\">Open full size</a></figcaption>" html))
    (true (search (format nil "<details><summary>grid &lt;1&gt;</summary><pre class=\"screen\">&lt;b&gt;~%&amp;</pre></details>")
                  html))))

(defun count-matches (needle haystack)
  (loop for start = 0 then (1+ found)
        for found = (search needle haystack :start2 start)
        while found
        count t))

(define-test html-anchors-and-tables
  :parent "site"
  (let ((html (site-html (list (list :heading 2 (t::inlines "Title") :id "ecma-48-cursor-cup")
                               (list :heading 1 (t::inlines "Top"))
                               (list :paragraph (t::inlines "Para") :id "terminal-x")
                               (list :table (list (t::inlines "a") (t::inlines "n"))
                                     (list (list (t::inlines "x|y") (t::inlines '(:verbatim "3"))))
                                     :align '(:left :right))
                               (list :table nil (list (list (t::inlines "k") (t::inlines "v"))))
                               (list :list (list (t::inlines "one") (t::inlines "two")))))))
    (true (search "<h2 id=\"ecma-48-cursor-cup\">Title</h2>" html))
    (true (search "<h1>Top</h1>" html))
    (true (search "<p id=\"terminal-x\">Para</p>" html))
    (true (search "<div class=\"table-wrap\" tabindex=\"0\"><table>" html))
    (true (search "<thead><tr><th scope=\"col\">a</th><th class=\"num\" scope=\"col\">n</th></tr></thead>" html))
    (true (search "<tr><td>x|y</td><td class=\"num\">3</td></tr>" html))
    (is = 1 (count-matches "<thead>" html))
    (true (search "<ul>" html))
    (true (search "<li>two</li>" html))))

(define-test relative-links
  :parent "site"
  (is string= "cards/a/b.html" (t::relative-href '() "cards/a/b.html"))
  (is string= "standards.html" (t::relative-href '("library") "library/standards.html"))
  (is string= "../index.html" (t::relative-href '("library") "index.html"))
  (is string= "../../../../style.css" (t::relative-href '("library" "a" "b" "c") "style.css"))
  (is string= "../../library/ecma-48/cursor/cup/index.html#in-dec-vt102"
      (t::relative-href '("cards" "xterm-102") "library/ecma-48/cursor/cup/index.html" "in-dec-vt102"))
  (is string= "../c/x%20y.png" (t::relative-href '("a" "b") "a/c/x y.png"))
  (let ((html (t::make-resolver :html '("library" "ecma-48" "cursor" "cup")))
        (card (t::make-resolver :html '("cards" "ghostty-vt")))
        (top (t::make-resolver :html '()))
        (markdown (t::make-resolver :markdown '("library" "ecma-48" "cursor" "cup"))))
    (is string= "../../../../cards/xterm-102/dec-vt102.html#ecma-48-cursor-cup"
        (funcall html '(:card "xterm-102" "dec-vt102" "results/xterm-102/run.lisp.card.md" "ecma-48-cursor-cup")))
    (is string= "../../../../results/xterm-102/run.lisp.card.md#ecma-48-cursor-cup"
        (funcall markdown '(:card "xterm-102" "dec-vt102" "results/xterm-102/run.lisp.card.md" "ecma-48-cursor-cup")))
    (fail (funcall html '(:evidence "results/xterm-102/" "run-1.lisp.evidence/ecma-48/cursor/cup--demo.png")))
    (fail (funcall card '(:acquisition-file "goldens/x/baseline.png")))
    (is string= "../../../../cards/media/ab.png" (funcall html '(:media "ab.png")))
    (is string= "../media/ab.png" (funcall card '(:media "ab.png")))
    (is string= "../../../../results/xterm-102/run-1.lisp.evidence/ecma-48/cursor/cup--demo.png"
        (funcall markdown '(:evidence "results/xterm-102/" "run-1.lisp.evidence/ecma-48/cursor/cup--demo.png")))
    (is string= "in-dec-vt102/exemplar.png" (funcall html '(:exemplar "ecma-48/cursor/cup" "dec-vt102" "exemplar.png")))
    (is string= "../../index.html" (funcall card '(:overview)))
    (is string= "../../../index.html" (funcall html '(:library)))
    (is string= "../../../standards.html" (funcall html '(:standards)))
    (is string= "library/ecma-48/cursor/cup/index.html#in-x" (funcall top '(:behaviour "ecma-48/cursor/cup" "in-x")))
    (is string= "#terminal-x" (funcall top "#terminal-x"))
    (is string= "https://example.org/a b" (funcall top "https://example.org/a b"))))

(define-test site-page-shell
  :parent "site"
  (let ((page (t::site-page (t::make-document :title "A <b> page"
                                              :blocks (list (list :heading 1 (t::inlines "A <b> page"))))
                            '("library" "x" "y" "z") "abc1234" :current :library)))
    (true (eql 0 (search (format nil "<!doctype html>~%<html lang=\"en\">") page)))
    (true (search "<meta charset=\"utf-8\">" page))
    (true (search "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">" page))
    (true (search "<title>A &lt;b&gt; page · ttest scorecard</title>" page))
    (true (search "<link rel=\"stylesheet\" href=\"../../../../style.css\">" page))
    (true (search "<a href=\"../../../../index.html\">Overview</a>" page))
    (true (search "<a href=\"../../../index.html\" aria-current=\"page\">Library</a>" page))
    (true (search "<a href=\"../../../standards.html\">Standards</a>" page))
    (true (search "Generated by ttest from commit <code>abc1234</code>" page))
    (false (search "<script" page))
    (false (search "http" page)))
  (true (search "<title>ttest scorecard</title>"
                (t::site-page (t::make-document :title "ttest") '() "x"))))

(defun site-media-path (root relative)
  (format nil "cards/media/~A.png" (t::media-sha256 (merge-pathnames relative root))))

(defun site-render-html (document location root)
  (let* ((t::*site-root* root)
         (t::*site-files* (make-hash-table :test 'equal))
         (t::*site-media-names* (make-hash-table :test 'equal))
         (resolver (t::site-resolver location)))
    (format nil "~{~A~}" (mapcar (lambda (block) (t::render-html-block block resolver))
                                 (t::document-blocks document)))))

(defun site-fixture (root catalog)
  (report-fixture-root root catalog)
  (report-write-octets (merge-pathnames "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png" root)
                       (report-octets 137 80 78 71))
  (t::write-data-forms '((t::exemplar :behaviour "ecma-48/cursor/cup" :system :xterm-102
                          :run "r" :test "ecma-48/cursor/cup#demo" :outcome :pass
                          :capture-command "scripts/secret.sh"
                          :evidence ((:kind :png :path "exemplar.png"))))
                       (merge-pathnames "library/ecma-48/cursor/cup/exemplar.lisp" root))
  (report-write-octets (merge-pathnames "library/ecma-48/cursor/cup/exemplar.png" root) (report-octets 1 2))
  root)

(define-test site-contents
  :parent "site"
  (with-results-directory (root)
    (let ((catalog (report-catalog)))
      (site-fixture root catalog)
      (multiple-value-bind (pages files) (t::site-contents catalog root "abc1234")
        (is equal (sort (mapcar #'car pages) #'string<) (mapcar #'car pages))
        (dolist (path '("index.html" "style.css" "cards/xterm-102/dec-vt102.html"
                        "cards/tmux-in-xterm/dec-vt102.html" "library/index.html"
                        "library/standards.html" "library/ecma-48/cursor/cup/index.html"
                        "library/dec-vt100/reports/da1-vt100-parameters/index.html"))
          (true (site-page-text pages path) "~A is generated" path))
        (is = (+ 4 2 (length (t::all-behaviours catalog))) (length pages))
        (is equal (list (site-media-path root "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png")
                        "library/ecma-48/cursor/cup/exemplar.png")
            (mapcar #'car files))
        (let ((media (site-media-path root "results/xterm-102/run-b.lisp.evidence/ecma-48/cursor/cup--positions.png"))
              (index (site-page-text pages "index.html"))
              (card (site-page-text pages "cards/xterm-102/dec-vt102.html"))
              (cup (site-page-text pages "library/ecma-48/cursor/cup/index.html"))
              (library (site-page-text pages "library/index.html")))
          (dolist (projection (list index (t::readme-text catalog root)))
            (true (search "Catalogue behaviours (each counted once): verified-provisional: 9; draft: 1." projection)))
          (true (search "<a href=\"cards/xterm-102/dec-vt102.html\"><span class=\"outcome outcome-pass\">✅ pass</span> det 100% (10/10) · cov 100% (10/10)</a>" index))
          (true (search "<a href=\"cards/tmux-in-xterm/dec-vt102.html\">" index))
          (true (search "<p id=\"terminal-xterm-102\"><strong>xterm acting as a VT102</strong>" index))
          (true (search "<a href=\"#terminal-xterm-102\">" index))
          (false (search "Regenerating these pages" index))
          (false (search "bin/ttest" index))
          (true (search "<h2 id=\"ecma-48-cursor-cup\">" card))
          (true (search "<a href=\"#ecma-48-cursor-cup\">Fixture cursor jump</a>" card))
          (true (search "<p>Moves the cursor. Second sentence.</p>" card))
          (true (search "<strong>What you should see:</strong> A box with [brackets].</p>" card))
          (true (search (format nil "<img src=\"~A\" alt=\"Fixture cursor jump on xterm acting as a VT102 (test positions)\""
                                (concatenate 'string "../" (subseq media (length "cards/"))))
                        card))
          (true (search "<a href=\"../../library/ecma-48/cursor/cup/index.html\">Compare with the original</a>" card))
          (true (search "<a href=\"../../library/dec-vt100/reports/da1-vt100-parameters/index.html#in-dec-vt102\">Compare with the original</a>" card))
          (true (search "<link rel=\"stylesheet\" href=\"../../style.css\">" card))
          (true (search "<img src=\"exemplar.png\" alt=\"Fixture cursor jump as the original showed it\"" cup))
          (true (search "<a href=\"../../../../cards/xterm-102/dec-vt102.html#ecma-48-cursor-cup\">xterm acting as a VT102</a>" cup))
          (true (search "<a href=\"../../../../cards/tmux-in-xterm/dec-vt102.html#ecma-48-cursor-cup\">tmux inside xterm</a>" cup))
          (true (search (format nil "<a class=\"thumbnail\" href=\"../../../../~A\"><img src=\"../../../../~A\" alt=\"screenshot positions\" width=\"240\" loading=\"lazy\"></a>"
                                media media)
                        cup))
          (true (search "<a href=\"ecma-48/cursor/cup/index.html\">Fixture cursor jump</a>" library))
          (true (search "<h2 id=\"ecma-48\">" library))
          (loop for (path . text) in pages
                do (false (search (namestring root) text) "~A leaks the build directory" path)
                   (false (search "secret.sh" text) "~A leaks the capture command" path)
                   (false (search ".md\"" text) "~A links to a Markdown page" path)))
        (is equal pages (t::site-contents catalog root "abc1234"))))))

(define-test site-matches-markdown-text
  :parent "site"
  (with-results-directory (root)
    (let ((catalog (report-catalog)))
      (site-fixture root catalog)
      (let* ((latest (first (t::latest-runs catalog root)))
             (score (t::score-run (getf latest :run) catalog))
             (document (t::scorecard-document
                        score :directory (t::root-relative (uiop:pathname-directory-pathname (getf latest :path)) root)))
             (markdown (t::render-markdown document '("results" "card")))
             (html (site-render-html document '("cards" "s") root)))
        (dolist (entry (getf score :behaviours))
          (let ((title (t::entry-title entry)))
            (true (search (t::markdown-text title) markdown))
            (true (search (t::html-escape title) html))))))))

(define-test site-cli
  :parent "site"
  (with-results-directory (directory)
    (let ((site (merge-pathnames "out/site/" directory))
          (foreign (merge-pathnames "foreign/" directory)))
      (multiple-value-bind (code output) (scorecard-main "site" "--out" (namestring site))
        (is = 0 code)
        (true (search "written from commit" output))
        (dolist (path '("index.html" "style.css" "library/index.html" "library/standards.html"))
          (true (probe-file (merge-pathnames path site)) "~A exists" path)))
      (t::write-text-file (merge-pathnames "cards/stale.html" site) "old")
      (multiple-value-bind (code output) (scorecard-main "site" "--out" (namestring site))
        (is = 0 code)
        (true (search " pages and " output))
        (false (probe-file (merge-pathnames "cards/stale.html" site))))
      (t::write-text-file (merge-pathnames ".git/HEAD" site) "ref: refs/heads/pages")
      (t::write-text-file (merge-pathnames "NOTES.txt" site) "mine")
      (multiple-value-bind (code output error-text) (scorecard-main "site" "--out" (namestring site))
        (declare (ignore output))
        (is = 2 code)
        (true (search ".git/" error-text))
        (true (search "NOTES.txt" error-text))
        (true (probe-file (merge-pathnames ".git/HEAD" site)))
        (true (probe-file (merge-pathnames "NOTES.txt" site)))
        (true (probe-file (merge-pathnames "index.html" site))))
      (t::write-text-file (merge-pathnames "keep.txt" foreign) "mine")
      (multiple-value-bind (code output error-text) (scorecard-main "site" "--out" (namestring foreign))
        (declare (ignore output))
        (is = 2 code)
        (true (search "refusing" error-text))
        (true (probe-file (merge-pathnames "keep.txt" foreign))))
      (multiple-value-bind (code output error-text) (scorecard-main "site" "extra")
        (declare (ignore output))
        (is = 2 code)
        (true (search "ttest: " error-text))))))

(define-test site-replaces-only-what-it-wrote
  :parent "site"
  (with-results-directory (directory)
    (let ((site (merge-pathnames "site/" directory))
          (elsewhere (merge-pathnames "elsewhere/" directory)))
      (t::write-text-file (merge-pathnames "index.html" site) t::*site-generator-meta*)
      (t::write-text-file (merge-pathnames "library/old.html" site) "old")
      (t::prepare-site-directory site)
      (false (probe-file (merge-pathnames "library/old.html" site)))
      (false (probe-file (merge-pathnames "index.html" site)))
      (t::write-text-file (merge-pathnames "index.html" site) t::*site-generator-meta*)
      (t::write-text-file (merge-pathnames "keep.txt" elsewhere) "mine")
      (sb-posix:symlink (uiop:native-namestring elsewhere)
                        (uiop:native-namestring (merge-pathnames "cards" site)))
      (fail (t::prepare-site-directory site) 't::ttest-error)
      (true (probe-file (merge-pathnames "keep.txt" elsewhere))))))

(defun png-chunk (type &rest data)
  (append (list 0 0 0 (length data)) (map 'list #'char-code type) data (list 1 2 3 4)))

(define-test png-metadata-rejected
  :parent "site"
  (let* ((signature (coerce t::*png-signature* 'list))
         (header (png-chunk "IHDR" 0 0 0 1 0 0 0 1 8 2 0 0 0))
         (text (apply #'png-chunk "tEXt" (map 'list #'char-code "Comment/home/x")))
         (time (png-chunk "tIME" 7 234 1 1 0 0 0))
         (data (png-chunk "IDAT" 9 9))
         (end (png-chunk "IEND"))
         (png (apply #'report-octets (append signature header text time data end))))
    (is equalp (apply #'report-octets (append signature header data end)) (t::png-without-metadata png))
    (let ((clean (apply #'report-octets (append signature header data end))))
      (is equalp clean (t::png-without-metadata clean)))
    (false (t::png-without-metadata (report-octets 137 80 78 71)))
    (false (t::png-without-metadata (apply #'report-octets (append signature (list 0 0 1 0 73 68 65 84)))))
    (with-results-directory (directory)
      (let ((tagged (merge-pathnames "tagged.png" directory))
            (clean (merge-pathnames "clean.png" directory)))
        (report-write-octets tagged png)
        (report-write-octets clean (apply #'report-octets (append signature header data end)))
        (fail (t::site-file-size tagged))
        (is = (length (report-read-octets clean)) (t::site-file-size clean))))))

(define-test animated-image-rendering
  :parent "site"
  (let* ((block '(:image "blink.gif" "Blinking text" :poster "poster.png"
                 :caption ("Change seen during 4.0 seconds (target region).")))
         (document (t::make-document :title "Animation" :blocks (list block)))
         (markdown (t::render-markdown-block block (t::make-resolver :markdown nil)))
         (html (t::render-html-body document nil)))
    (true (search "![Blinking text](blink.gif)" markdown))
    (false (search "poster.png" markdown))
    (true (search "src=\"blink.gif\"" html))
    (true (search "src=\"poster.png\"" html))
    (true (search "prefers-reduced-motion:reduce" html))
    (true (search "Animation — open GIF" html))
    (true (search "Change seen during 4.0 seconds" html))))

(define-test animated-thumbnail-rendering
  :parent "site"
  (let* ((nodes '((:thumbnail "blink.gif" "animation sgr-five-selects-blink")))
         (html (t::render-html-inlines nodes (t::make-resolver :html nil)))
         (markdown (t::render-markdown-inlines nodes (t::make-resolver :markdown nil))))
    (true (search "<a class=\"thumbnail\" href=\"blink.gif\"><img src=\"blink.gif\"" html))
    (true (search "alt=\"animation sgr-five-selects-blink\"" html))
    (true (search "<a href=\"blink.gif\"><img src=\"blink.gif\"" markdown))))


(defun site-row-text (page label)
  (let* ((label-start (search (format nil ">~A</a>" label) page))
         (start (and label-start (search "<tr>" page :from-end t :end2 label-start))))
    (and start (subseq page start (search "</tr>" page :start2 start)))))

(defun site-media-name-of (octets type)
  (format nil "cards/media/~A.~A" (t::sha256-octets octets) type))

(define-test site-library-rows-publish-their-own-bytes
  :parent "site"
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (id "ecma-48/cursor/cup")
           (reference "references/2026-11-20T000000Z-dddd/run")
           (shared (report-octets 137 80 78 71 1 2 3))
           (current-bytes (report-octets 137 80 78 71 4 5 6))
           (runs (list (list "xterm-102" "2026-11-15T100000Z-aaaa" "run-old" "run-old.lisp.evidence/cup.png" shared)
                       (list "xterm-102" "2026-11-20T000000Z-dddd" reference "run.lisp.evidence/cup.png" current-bytes)
                       (list "tmux-in-xterm" "2026-11-15T110000Z-cccc" "run-t" "run-t.lisp.evidence/cup.png" shared))))
      (loop for (subject run-id name file bytes) in runs
            for run = (report-run catalog subject run-id)
            for path = (report-run-path root subject name)
            do (setf (t::result-evidence (report-find-result run "ecma-48/cursor/cup#positions"))
                     (list (list :kind :png :path file)))
               (report-save-run root run name :card t)
               (report-write-octets (merge-pathnames file (uiop:pathname-directory-pathname path)) bytes))
      (t::write-data-forms (list (list (format nil "xterm-102/~A.lisp" reference) :legacy))
                           (merge-pathnames "results/acquisitions.lisp" root))
      (push (t::make-verification-record
             :behaviour id :standard "ecma-48" :status :draft
             :reference (list (list :subject "xterm-102" :run "run-old" :outcome :pass :tier 1 :superseded-by reference)
                              (list :subject "xterm-102" :run reference :outcome :pass :tier 1)
                              (list :subject "tmux-in-xterm" :run "run-t" :outcome :pass :tier 1)))
            (t::catalog-verifications catalog))
      (let ((current (site-media-name-of current-bytes "png"))
            (other (site-media-name-of shared "png")))
        (multiple-value-bind (pages files) (t::site-contents catalog root "fixture")
          (let* ((page (site-page-text pages "library/ecma-48/cursor/cup/index.html"))
                 (xterm (site-row-text page "xterm acting as a VT102"))
                 (tmux (site-row-text page "tmux inside xterm")))
            (is = 2 (count-matches "class=\"thumbnail\"" page))
            (true (search (format nil "src=\"../../../../~A\"" current) xterm))
            (true (search (format nil "src=\"../../../../~A\"" other) tmux))
            (false (search other xterm))
            (true (search "href=\"../../../../cards/generations/xterm-102/2026-11-20T000000Z-dddd.txt\">xterm acting as a VT102</a>" xterm))
            (true (search "Earlier runs: <a href=\"../../../../cards/xterm-102/dec-vt102.html#ecma-48-cursor-cup\">2026-11-15T100000Z-aaaa</a>" xterm))
            (false (search "Earlier runs" tmux))
            (is equal (sort (list current other) #'string<)
                (remove-if-not (lambda (path) (uiop:string-prefix-p "cards/media/" path)) (mapcar #'car files)))))
        (let ((site (merge-pathnames "site/" root)))
          (multiple-value-bind (pages written) (t::write-site catalog root site)
            (let ((media (remove-if-not (lambda (path) (uiop:string-prefix-p "cards/media/" path)) written))
                  (expanded 0))
              (is = 2 (length media))
              (is equalp current-bytes (report-read-octets (merge-pathnames current site)))
              (is equalp shared (report-read-octets (merge-pathnames other site)))
              (dolist (path (append pages written))
                (let ((stat (sb-posix:stat (namestring (merge-pathnames path site)))))
                  (is = 1 (sb-posix:stat-nlink stat) "~A is a separate file" path)
                  (incf expanded (sb-posix:stat-size stat))))
              (is = expanded
                  (+ (loop for path in pages
                           sum (length (report-read-octets (merge-pathnames path site))))
                     (loop for path in written
                           sum (length (report-read-octets (merge-pathnames path site)))))))))))))

(define-test site-files-collide-only-with-equal-bytes
  :parent "site"
  (with-results-directory (root)
    (let ((files (make-hash-table :test 'equal))
          (a (merge-pathnames "results/a/run.png" root))
          (b (merge-pathnames "results/b/run.png" root))
          (c (merge-pathnames "results/c/run.png" root)))
      (report-write-octets a (report-octets 1 2 3))
      (report-write-octets b (report-octets 1 2 3))
      (report-write-octets c (report-octets 9))
      (t::register-site-file files "cards/media/x.png" a)
      (t::register-site-file files "cards/media/x.png" a)
      (t::register-site-file files "cards/media/x.png" b)
      (fail (t::register-site-file files "cards/media/x.png" c))
      (is equal a (gethash "cards/media/x.png" files)))))

(define-test acquisition-media-addresses-content
  :parent "site"
  (with-results-directory (root)
    (let ((result (t::make-result :evidence '((:kind :png :path "run.lisp.evidence/demo.png"))))
          (t::*site-root* root)
          (t::*site-files* (make-hash-table :test 'equal))
          (t::*site-media-names* (make-hash-table :test 'equal))
          (resolver (t::site-resolver '("cards" "matrix")))
          (seen '()))
      (loop for subject in '("xterm" "xterm-520" "xterm-102")
            for bytes in (list (report-octets 1 2 3) (report-octets 4 5 6) (report-octets 1 2 3))
            for dir = (format nil "results/~A/pairs/r/" subject)
            do (report-write-octets (merge-pathnames (concatenate 'string dir "run.lisp.evidence/demo.png") root) bytes)
               (let ((target (second (first (t::acquisition-media result (merge-pathnames (concatenate 'string dir "run.lisp") root)
                                                                  root)))))
                 (is equal (list :evidence dir "run.lisp.evidence/demo.png") target)
                 (is string= (format nil "../media/~A.png" (t::sha256-octets bytes)) (funcall resolver target))
                 (push (funcall resolver target) seen)))
      (is = 2 (length (remove-duplicates seen :test #'string=)))
      (is = 2 (hash-table-count t::*site-files*)))))

(define-test library-rows-prefer-primary-replay
  :parent "site"
  (flet ((scored (id path &optional paired)
           (list :run (t::make-run :id id :subject "xterm" :standard-id "dec-vt100"
                                   :e2e (and paired (list :paired-run paired)))
                 :path (pathname path)
                 :score (list :behaviours (list (list :id "ecma-48/cursor/cup"))))))
    (let* ((primary (scored "2026-11-21T091504Z-a134" "/r/xterm/pairs/a134/run.lisp"))
           (repeat (scored "2026-11-21T091504Z-a134-repeat" "/r/xterm/pairs/a134/run.lisp.repeat.lisp"
                           "2026-11-21T091504Z-a134"))
           (older (scored "2026-11-18T000000Z-0001" "/r/xterm/pairs/0001/run.lisp"))
           (orphan (scored "2026-11-19T000000Z-0002-repeat" "/r/xterm/pairs/0002/run.lisp.repeat.lisp"
                           "2026-11-19T000000Z-0002"))
           (rows (t::library-behaviour-runs (report-catalog) "ecma-48/cursor/cup" '()
                                            (list (list repeat nil) (list primary nil) (list older nil)))))
      (is = 1 (length rows))
      (is eq (getf primary :run) (getf (first rows) :run))
      (is equal (list (getf older :run)) (mapcar (lambda (old) (getf old :run)) (getf (first rows) :earlier)))
      (true (t::newer-scored-p primary repeat))
      (false (t::newer-scored-p repeat primary))
      (true (t::newer-scored-p primary orphan))
      (true (t::newer-scored-p orphan older))
      (is eq (getf repeat :run)
          (getf (first (t::library-behaviour-runs (report-catalog) "ecma-48/cursor/cup" '()
                                                  (list (list repeat nil) (list older nil))))
                :run)))))
