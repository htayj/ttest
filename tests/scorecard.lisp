(in-package #:ttest/tests)

(define-test scorecard)

(define-test negative-reports-and-unanswered-requests
  :parent scorecard
  (flet ((explain (observed expected note)
           (let ((result (t::make-result :outcome :unsupported :observed observed :expected expected :note note)))
             (t::render-markdown-inlines (t::result-problem-inlines result) (constantly nil)))))
    (let ((mode (explain nil nil (t::absent-mode-note 2027 0)))
          (setting (explain '(:status "m" "" (:validity 0)) '(:status "m" :params (7))
                            "DECRQSS cannot report this setting"))
          (request (explain '(:no-reply) '(:reply (:csi :final #\c))
                            "no reply before the sentinel; reprobed after DECSCL: level 2"))
          (flags (explain '(:ordered-replies :bytes #(27 91 63 54 99) :window-ms 100)
                          '(:flags-before-da1 :window-ms 100 :deadline-ms 1000)
                          "no flags reply within the 100 ms post-DA1 window")))
      (true (search "?2027" mode))
      (true (search "DECRQM status 0" mode))
      (true (search "current text style" setting))
      (true (search "DECRQSS status 0" setting))
      (true (search "answered the delivery check" request))
      (true (search "next 100 ms" flags))
      (dolist (text (list mode setting request flags))
        (false (search "did not answer at all" text))))
    (false (search "DECRQSS status 0" (explain '(:status "m" "" (:validity 1)) '(:status "m") nil)))
    (true (search "the conformance level" (explain '(:status "\"p" "" (:validity 0)) '(:status "\"p") nil)))
    (true (search "soft reset prerequisite"
                  (explain '(:status "\"p" "" (:validity 0)) '(:status "\"p")
                           t::*rejected-level-report-note*)))
    (false (search "DECRQSS status 0" (explain '(:status "m" "" (:validity 0)) '(:status "r") nil)))
    (true (search "character protection" (explain '(:status "\"q" "" (:validity 0)) '(:status "\"q") nil)))
    (true (search "cursor style" (explain '(:status " q" "" (:validity 0)) '(:status " q") nil)))
    (false (search "delivery check" (explain '(:no-reply) nil nil))))
  (true (search "permanently off" (t::negative-detection-text (t::absent-mode-note 64 4))))
  (true (search "colour support" (t::negative-detection-text "detection: DA1 does not list feature 22")))
  (false (t::negative-detection-text "detection: DECRQM says ?95 is set (1)"))
  (false (t::negative-detection-text "detection: DECRQM says ?")))

(define-test unobservable-detail-evidence
  :parent scorecard
  (let ((result (t::make-result :subject "xterm-220" :outcome :unobservable)))
    (flet ((explain (type note) (t::unobservable-reason-text result (list type note))))
      (let ((text (explain :no-attribute-readback
                           "(:route :print); screen print cannot show the attributes of the blank cell at row 3, column 3; (:route :print)")))
        (true (search "blank cell at row 3, column 3" text))
        (false (search ":route" text)))
      (true (search "DECRQSS" (explain :no-attribute-readback "no route: needs one of :decrqss, :checksum")))
      (true (search "stored text style" (explain :no-attribute-readback "no route: needs one of :checksum, :grid-attributes")))
      (setf (t::result-note result)
            "(:route :grid-attributes); The style chart cannot show all attributes of a blank cell.")
      (is eq :no-attribute-readback (first (t::effective-unobservable-reason result)))
      (true (search "blank cell" (t::unobservable-reason-text result)))
      (false (search ":route" (t::unobservable-reason-text result)))
      (setf (t::result-note result)
            "(:route :grid-attributes) unavailable: The style chart cannot show all attributes of a blank cell.; no route: needs one of :checksum, :grid-attributes")
      (is eq :no-attribute-readback (first (t::effective-unobservable-reason result)))
      (true (search "blank cell" (t::unobservable-reason-text result)))
      (false (search "No screen checksum" (t::unobservable-reason-text result)))
      (setf (t::result-note result) nil)
      (true (search "printer output" (explain :no-report-route "printer byte observation is unavailable")))
      (true (search "link target" (explain :no-link-readback "cell hyperlink metadata is unavailable")))
      (setf (t::result-behaviour-id result) "dec-vt220/erase/decsel-skips-protected-cells")
      (true (search "protected against erasure" (explain :no-attribute-readback "screen print cannot show attributes on this terminal")))
      (setf (t::result-behaviour-id result) "terminal-unicode-core/width/overwrite")
      (true (search "accent" (explain :no-screen-readback "no route: needs one of :grid")))
      (setf (t::result-behaviour-id result) "dec-vt102/printer/mc-four-resumes-display")
      (true (search "EARLIER" (explain :no-screen-readback "no route: needs one of :grid, :checksum")))
      (setf (t::result-outcome result) :visual-unconfirmed
            (t::result-conformance result) nil
            (t::result-behaviour-id result) "dec-vt220/rendering/dectcem-hides-cursor"
            (t::result-test-id result) "dec-vt220/rendering/dectcem-hides-cursor#demo")
      (true (search "before the hide request" (explain :no-approved-comparison nil)))
      (setf (t::result-test-id result) "dec-vt100/rendering/erase-draws-single-width-again#demo")
      (true (search "whether the row was double width" (explain :no-approved-comparison nil)))))
  (loop for (note detail) in '((":glyph-scaled needs one of the eight UTF-8 xterm subjects" "eight UTF-8")
                                (":glyph-scaled needs an integral UTF-8 m4-glyph capture profile" "pixels per cell")
                                (":glyph-scaled needs controller screenshots, not a grid" "rendered display"))
        for result = (t::make-result :outcome :unobservable :observed (cons :glyph-scaled (t::glyph-scaled-absent note)))
        for text = (t::glyph-scaled-result-text result)
        do (true (search detail text)) (false (search ":glyph-scaled" text))
           (is eq :unobservable (t::result-outcome result))))

(define-test escaped-input-observation-inlines
  :parent scorecard
  (dolist (observed '((:input :actual #(27 91 57 55 117))
                      (:input :actual #())
                      (:input :actual #(13) :outcome :fail :reason "mismatch")
                      (:input :outcome :unobservable :reason "unsupported")
                      (:input :actual nil)
                      (:input)))
    (let ((text (t::render-markdown-inlines (t::observation-inlines observed) (constantly nil))))
      (true (search (t::human-input-observation observed) text))
      (false (position #\Esc text))
      (false (search "PASS" text))))
  (let ((text (t::render-markdown-inlines
                (t::observation-inlines '(:input :actual #(13) :input-source :library-api))
                (constantly nil))))
    (true (search "0x0D" text))
    (true (search "hex: 0D" text))
    (true (search "library-api" text))))

(define-test public-renderer-paths
  :parent scorecard
  (is equal "X11 Xft" (t::public-renderer-name "X11 Xft; mapped /nix/store/package/lib/libXft.so; sha256 abc"))
  (is equal "CPU pixman" (t::public-renderer-name "CPU pixman; mapped /nix/store/package/lib/libpixman.so; sha256 abc"))
  (is equal "OpenGL renderer string: llvmpipe (LLVM 21)"
      (t::public-renderer-name "OpenGL renderer string: llvmpipe (LLVM 21); OpenGL version string: 4.5"))
  (is equal "recorded renderer" (t::public-renderer-name "/private/renderer")))

(defun scorecard-run (&rest fake-initargs)
  (let ((catalog (fixture-catalog)))
    (values (apply #'runner-run catalog fake-initargs) catalog)))

(defun scorecard-row (score set label)
  (find label (getf score set) :key (lambda (row) (getf row :label)) :test #'string=))

(defun scorecard-row-summary (row)
  (list (getf row :n) (getf row :determinable) (getf row :not-applicable)
        (getf row :pass) (getf row :fail) (getf row :unobservable)
        (getf row :det-score) (getf row :coverage) (getf row :reliable)))

(defun scorecard-text-of (score)
  (with-output-to-string (stream)
    (t::print-scorecard score stream)))

(define-test score-row
  :parent scorecard
  (let ((row (t::score-row "x" '((:pass t) (:pass t) (:fail t) (:deviant t)
                                 (:unsupported t) (:unsupported nil) (:unobservable t)
                                 (:not-applicable t) (:error t) (:refused-by-policy t)))))
    (is equal "x" (getf row :label))
    (is = 10 (getf row :n))
    (is = 5 (getf row :determinable))
    (is = 2 (getf row :not-applicable))
    (is = 2 (getf row :unsupported))
    (is = 1 (getf row :refused-by-policy))
    (is = 2/5 (getf row :det-score))
    (is = 5/8 (getf row :coverage))
    (false (getf row :reliable)))
  (let ((empty (t::score-row "empty" '())))
    (is eq nil (getf empty :det-score))
    (is eq nil (getf empty :coverage))
    (is equal "—" (t::format-det-score empty))
    (is equal "—" (t::format-coverage empty)))
  (let ((large (t::score-row "large" (append (make-list 9 :initial-element '(:pass t))
                                             (list '(:fail t) '(:not-applicable t))))))
    (true (getf large :reliable))
    (is equal "90% (9/10)" (t::format-det-score large))
    (is equal "100% (10/10)" (t::format-coverage large)))
  (is equal "62.5%" (t::format-percent 5/8)))

(define-test xterm-like-score
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (let ((score (t::score-run run catalog)))
      (is equal "xterm-102" (getf score :subject))
      (is equal "dec-vt102" (getf score :standard))
      (is equal '(10 10 0 10 0 0 1 1 t)
          (scorecard-row-summary (scorecard-row score :provisional "dec-vt102")))
      (is equal '(0 0 0 0 0 0 nil nil nil)
          (scorecard-row-summary (scorecard-row score :headline "dec-vt102")))
      (is equal '(1 1 0 1 0 0 1 1 nil)
          (scorecard-row-summary (scorecard-row score :provisional "dec-vt102 (own)")))
      (is = 5 (getf (scorecard-row score :provisional "dec-vt100 (own)") :n))
      (is equal "dec-vt102"
          (getf (find "dec-vt100/reports/da1-vt100-parameters" (getf score :behaviours)
                      :key (lambda (entry) (getf entry :id)) :test #'string=)
                :overridden-in))
      (is = 4 (getf (scorecard-row score :provisional "ecma-48 (own)") :n))
      (false (scorecard-row score :provisional "dec-vt52 (own)"))
      (is = 10 (length (getf score :behaviours)))
      (let ((text (scorecard-text-of score)))
        (true (search "ttest scorecard: xterm-102" text))
        (true (search "against dec-vt102" text))
        (true (search "100% (10/10)" text))
        (true (search "100% (10/10)" text))
        (true (search "DA1 ?6c" text))
        (true (search "geometry 24×80 (18t)" text))
        (false (search "known-gap" text))))))

(define-test tmux-like-score
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run :tmux-like t :da1 "?1;2;4c")
    (let* ((score (t::score-run run catalog))
           (row (scorecard-row score :provisional "dec-vt102")))
      (is equal '(10 9 0 6 3 1 2/3 9/10 nil) (scorecard-row-summary row))
      (is equal "— (6/9, n<10)" (t::format-det-score row))
      (is equal "90% (9/10)" (t::format-coverage row))
      (let ((text (scorecard-text-of
                   (append score (list :known-mismatches
                                       '(("a#b" :pass :fail)))))))
        (true (search "known-gap ratchet: 1 mismatch" text))
        (true (search "a#b expected pass, got fail" text))
        (true (search "unobservable" text)))
      (true (search "known-gap ratchet: no mismatches"
                    (scorecard-text-of (append score (list :known-mismatches '()))))))))

(defun scorecard-markdown-of (score)
  (with-output-to-string (stream)
    (t::print-markdown-scorecard score stream)))

(defun scorecard-fixture-text (catalog)
  (let ((cup (t::find-behaviour catalog "ecma-48/cursor/cup"))
        (wrap (t::find-behaviour catalog "dec-vt100/wrap/decawm-pending-wrap"))
        (cpr (t::find-behaviour catalog "ecma-48/reports/cpr-reply")))
    (setf (t::behaviour-plain-title cup) "Fixture cursor jump"
          (t::behaviour-explain cup) "Moves the cursor. Second sentence."
          (t::behaviour-you-should-see cup) "A box with [brackets]."
          (t::behaviour-plain-title wrap) "Fixture wrap"
          (t::behaviour-plain-title cpr) nil
          (t::behaviour-explain cpr) nil
          (t::behaviour-you-should-see cpr) nil)
    catalog))

(defun scorecard-fixture-score (&rest fake-initargs)
  (let ((catalog (scorecard-fixture-text (fixture-catalog))))
    (values (t::score-run (apply #'runner-run catalog fake-initargs) catalog) catalog)))

(defun scorecard-result (score test-id)
  (loop for entry in (getf score :behaviours)
        thereis (find test-id (getf entry :results) :key #'t::result-test-id :test #'string=)))

(defun scorecard-before-p (text earlier later)
  (let ((first (search earlier text))
        (second (search later text)))
    (and first second (< first second))))

(define-test markdown-scorecard
  :parent scorecard
  (let* ((score (scorecard-fixture-score :tmux-like t :da1 "?1;2;4c"))
         (markdown (scorecard-markdown-of score)))
    (true (search "# How xterm acting as a VT102 did against DEC VT102" markdown))
    (true (search "set to identify itself as a DEC VT102" markdown))
    (true (search "<sub>ttest scorecard · terminal `xterm-102`" markdown))
    (true (search "This run recorded outcomes for 10 behaviours: 6 pass, 3 fail, 1 unobservable." markdown))
    (true (scorecard-before-p markdown "## Summary" "<a id=\"ecma-48-cursor-cup\"></a>"))
    (true (scorecard-before-p markdown "<a id=\"ecma-48-cursor-cup\"></a>" "## The numbers"))
    (true (search "| ✅ pass | [Fixture cursor jump](#ecma-48-cursor-cup) | Moves the cursor. |" markdown))
    (true (search "| ❌ fail | [Fixture wrap](#dec-vt100-wrap-decawm-pending-wrap) |" markdown))
    (true (search (format nil "<a id=\"ecma-48-cursor-cup\"></a>~%~%## ✅ Fixture cursor jump~%~%Moves the cursor. Second sentence.~%~%**What you should see:** A box with \\[brackets\\].")
                  markdown))
    (true (search "*No screenshot was captured for this behaviour in this run.*" markdown))
    (true (search "- Test *advance*: expected the terminal to report the cursor at row 1, column 80; it reported row 1, column 81" markdown))
    (true (search "## ❌ Fixture VT102 identity" markdown))
    (true (search "Answers as a VT102." markdown))
    (true (search "- Test *da1*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 2 ; 4 c`" markdown))
    (true (search "[Compare with the original](../../library/ecma-48/cursor/cup/README.md)" markdown))
    (true (search "[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102)"
                  markdown))
    (true (search "<sub>`ecma-48/cursor/cup` · status verified-provisional · tests `ecma-48/cursor/cup#positions` ✅"
                  markdown))
    (true (search "overridden in dec-vt102 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌" markdown))
    (true (search "## ⏸️ " markdown))
    (true (search (format nil "## ⏸️ Cursor jumps inside a scrolling region (origin mode)") markdown))
    (true (search (format nil "**Why this could not be scored**~%~%It depends on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal, so its own checks could not be trusted and were not scored.")
                  markdown))
    (false (search "assumes dec-vt100/reports/cpr-honours-origin-mode" markdown))
    (true (scorecard-before-p markdown "(#ecma-48-reports-cpr-reply)" "(#dec-vt100-cursor-cup-clamps-to-screen)"))
    (true (scorecard-before-p markdown "(#ecma-48-reports-da-request-answered)" "(#dec-vt100-cursor-cup-clamps-to-screen)"))
    (true (search "**Det-score** is" markdown))
    (true (search "**Coverage** is" markdown))
    (true (search "The **measured set**" markdown))
    (true (search "The **probe**" markdown))
    (true (search "### Verified-only set" markdown))
    (true (search "### Measured set" markdown))
    (true (search "| row | det-score | coverage |" markdown))
    (true (search "| dec-vt102 | — (6/9, n<10) | 90% (9/10) | 10 | 6 | 3 |" markdown))
    (true (search "| device attributes (DA1) | `?1;2;4c` |" markdown))
    (true (search "| screen size | 24 rows × 80 columns" markdown))
    (true (search "*(own)* marks" markdown))
    (false (search "Known-gap ratchet" markdown))
    (let ((ratchet (scorecard-markdown-of (append score (list :known-mismatches
                                                              '(("a#b" :pass :fail)))))))
      (true (search "### Known-gap ratchet" ratchet))
      (true (search "| `a#b` | pass | fail |" ratchet)))
    (true (search "No mismatches."
                  (scorecard-markdown-of (append score (list :known-mismatches '())))))))

(define-test markdown-scorecard-falls-back-to-technical-text
  :parent scorecard
  (let* ((score (scorecard-fixture-score))
         (markdown (scorecard-markdown-of score))
         (catalog (fixture-catalog))
         (cpr (t::find-behaviour catalog "ecma-48/reports/cpr-reply")))
    (true (search (format nil "## ✅ ~A~%~%~A" (t::markdown-text (t::behaviour-title cpr))
                          (t::markdown-text (t::behaviour-description cpr)))
                  markdown))
    (let ((bare (copy-list (find "ecma-48/cursor/cup" (getf score :behaviours)
                                 :key (lambda (entry) (getf entry :id)) :test #'string=))))
      (dolist (key '(:plain-title :explain :you-should-see :exemplar))
        (setf (getf bare key) nil))
      (let ((section (t::render-markdown
                      (t::make-document :blocks (t::behaviour-section-blocks
                                                 (list :subject "s" :standard "d" :subject-title "x")
                                                 bare nil "results/card/"))
                      '("results" "card"))))
        (true (search "## ✅ ecma-48/cursor/cup" section))
        (false (search "What you should see" section))))))

(define-test markdown-scorecard-evidence
  :parent scorecard
  (with-results-directory (directory)
    (let* ((score (scorecard-fixture-score))
           (cup (scorecard-result score "ecma-48/cursor/cup#positions"))
           (grid-path "run.lisp.evidence/ecma-48/cursor/cup--positions.txt"))
      (t::write-text-file (merge-pathnames grid-path directory)
                          (format nil "+----+~%|ab  |~%+----+~%cursor at row 1, column 3~%"))
      (setf (t::result-evidence cup)
            (list (list :kind :svg :path "run.lisp.evidence/ecma-48/cursor/cup--positions.svg")
                  (list :kind :txt :path grid-path)
                  (list :kind :png :path "run.lisp.evidence/ecma-48/cursor/cup--positions name.png")
                  (list :kind :mp4 :path "run.lisp.evidence/ecma-48/cursor/cup--positions.mp4")))
      (let ((with-directory (with-output-to-string (stream)
                              (t::print-markdown-scorecard score stream :card-directory directory)))
            (without-directory (scorecard-markdown-of score)))
        (true (search (format nil "![Fixture cursor jump on xterm acting as a VT102 (test positions)](run.lisp.evidence/ecma-48/cursor/cup--positions.svg)~%~%*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*")
                      with-directory))
        (true (search (format nil "<details><summary>The screen as text (test positions)</summary>~%~%```~%+----+~%|ab  |~%+----+~%cursor at row 1, column 3~%```~%~%</details>")
                      with-directory))
        (true (search "(run.lisp.evidence/ecma-48/cursor/cup--positions%20name.png)" with-directory))
        (true (search "[Video of test positions](run.lisp.evidence/ecma-48/cursor/cup--positions.mp4)"
                      with-directory))
        (true (search "[The screen as text (test positions)](run.lisp.evidence/ecma-48/cursor/cup--positions.txt)"
                      without-directory))
        (true (scorecard-before-p with-directory "cup--positions%20name.png)" "cup--positions.svg)"))
        (true (scorecard-before-p with-directory "cup--positions.svg)" "[Video of test positions]"))
        (true (scorecard-before-p with-directory "[Video of test positions]" "<details>"))))))

(defun scorecard-failure-words (expected observed)
  (t::render-markdown-inlines (t::failure-inlines expected observed) (constantly nil)))

(define-test markdown-plain-words
  :parent scorecard
  (is string= "expected the terminal to report the cursor at row 3, column 7; it reported row 1, column 1"
      (scorecard-failure-words '(:cursor 3 7) '(:cursor 1 1)))
  (is string= "expected an answer like `ESC [ ? 6 c`; it gave no answer"
      (scorecard-failure-words '(:reply (:csi :private "?" :params (6) :final #\c)) '(:no-reply)))
  (is string= "expected no answer; it answered `ESC [ 1 ; 1 R`"
      (scorecard-failure-words '(:no-reply) '(:reply "CSI 1;1R")))
  (is string= "expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 c`"
      (scorecard-failure-words '(:reply (:csi :private "?" :params (1 (:one-of 0 2)) :final #\c))
                       '(:reply "CSI ?6c")))
  (is string= "ESC [ ? 1 ; n ; x ; … ; (0 or 2) c"
      (t::human-pattern '(:csi :private "?" :params (1 :int :any :* (:one-of 0 2)) :final #\c)))
  (is string= "ESC [ … R" (t::human-pattern '(:csi :final #\R)))
  (is string= "ESC [ 1 2 ; 4 0 R" (t::human-pattern '(:csi :params (12 40) :final #\R)))
  (is string= "ESC P > | … ESC \\" (t::human-pattern '(:dcs :payload (:prefix ">|"))))
  (is string= "expected row 2 to read “ab”; row 2 read “a”; expected the cell at row 1, column 80 to hold an empty cell; the cell at row 1, column 80 held nothing (it is outside the screen)"
      (scorecard-failure-words '(:grid (:row 2 "ab") (:cursor 1 1) (:cell 1 80 " "))
                       '(:grid (:row 2 "a") (:cursor 1 1) (:cell 1 80 nil))))
  (is string= "expected the cursor at row 5, column 1; the cursor was at row 1, column 1"
      (scorecard-failure-words '(:grid (:cursor 5 1)) '(:grid (:cursor 1 1))))
  (is string= "CSI ?1;n;x;…;0|2c"
      (t::pattern-text '(:csi :private "?" :params (1 :int :any :* (:one-of 0 2)) :final #\c)))
  (is string= "CSI …R" (t::pattern-text '(:csi :final #\R)))
  (is string= "DCS >|…" (t::pattern-text '(:dcs :payload (:prefix ">|"))))
  (is string= "CUP: CSI Pl;Pc H" (t::sequence-text '(:csi "Pl;Pc" #\H :name "CUP")))
  (is string= "DA: CSI c" (t::sequence-text '(:csi "" #\c :name "DA")))
  (is string= "ESC 7" (t::sequence-text '(:esc "7")))
  (is string= "CR LF" (t::sequence-text '(:c0 :cr :lf)))
  (is string= "3 × (\"x\")" (t::sequence-text '(:repeat 3 (:text "x"))))
  (is string= "ecma-48-cursor-cup" (t::behaviour-anchor "ecma-48/cursor/cup"))
  (is string= "a%20b%23c/d.png" (t::url-path "a b#c/d.png"))
  (is string= "x/README.md#in-y" (t::page-link "x/README.md" "in-y"))
  (is equal '("results" "card") (t::card-location nil))
  (is equal '("results" "xterm-102") (t::card-location (merge-pathnames "results/xterm-102/" (t::system-root))))
  (is equal '("results" "a" "b") (t::card-location (merge-pathnames "results/a/b/" (t::system-root))))
  (is equal '("results" "alacritty" "pairs" "p1")
      (t::card-location #p"/elsewhere/checkout/results/alacritty/pairs/p1/"))
  (is equal '("results" "card") (t::card-location #p"/elsewhere/scratch/out/"))
  (is string= "One." (t::first-sentence "One. Two."))
  (is string= "This run recorded outcomes for 1 behaviour: 1 pass."
      (t::outcome-count-sentence '((:outcome :pass))))
  (is string= "This run recorded outcomes for 0 behaviours." (t::outcome-count-sentence '())))

(define-test markdown-escaping
  :parent scorecard
  (is string= "a\\|b c" (t::markdown-cell (format nil "a|b~%c")))
  (is string= "`x`" (t::markdown-code "x"))
  (is string= "``a`b``" (t::markdown-code "a`b"))
  (is string= "`>|XTerm`" (t::markdown-code ">|XTerm"))
  (is string= "`>\\|XTerm`" (t::markdown-cell (t::markdown-code ">|XTerm")))
  (is string= "—" (t::markdown-code nil))
  (is string= "✅ pass" (t::markdown-outcome :pass))
  (is string= "missing" (t::markdown-outcome :missing))
  (is string= "ESC \\[ 6 n &lt;b&gt; a\\_b \\*x\\* &amp;" (t::markdown-text "ESC [ 6 n <b> a_b *x* &")))

(defun scorecard-main (&rest argv)
  (let ((t::*catalog-root* (fixture-root))
        (code nil)
        (error-text nil))
    (let ((output (with-output-to-string (*standard-output*)
                    (setf error-text (with-output-to-string (*error-output*)
                                       (setf code (t:main argv)))))))
      (values code output error-text))))

(define-test cli-commands
  :parent scorecard
  (multiple-value-bind (code output) (scorecard-main "validate")
    (is = 0 code)
    (true (search "catalog: 0 errors" output)))
  (multiple-value-bind (code output) (scorecard-main "index" "dec-vt102")
    (is = 0 code)
    (true (search "eff(dec-vt102): 10 behaviours" output))
    (true (search "linearisation: dec-vt102 dec-vt100 ecma-48 ecma-35 dec-vt52" output))
    (true (search "overridden in dec-vt102" output))
    (true (search "via dec-vt102 > dec-vt100 > ecma-48" output)))
  (multiple-value-bind (code output) (scorecard-main "help")
    (is = 0 code)
    (true (search "usage: ttest run" output)))
  (dolist (argv '(("frobnicate") ("run" "--subject" "xterm-102") ("run" "--standard")
                  ("index") ("index" "no-such-standard") ("score" "/nonexistent/run.lisp")
                  ("run" "--standard" "dec-vt102" "--subject" "xterm-102" "--colour")))
    (multiple-value-bind (code output error-text) (apply #'scorecard-main argv)
      (is = 2 code "exit code for ~S" argv)
      (is string= "" output)
      (true (search "ttest: " error-text)))))

(define-test cli-score-and-known
  :parent scorecard
  (with-results-directory (directory)
    (let ((run-path (merge-pathnames "run.lisp" directory))
          (known-path (merge-pathnames "known.lisp" directory)))
      (let ((gaps (length (t::known-entries
                           (t::known-from-run (scorecard-run :tmux-like t :da1 "?1;2;4c"))))))
      (t::write-run (scorecard-run :tmux-like t :da1 "?1;2;4c") run-path)
      (multiple-value-bind (code output) (scorecard-main "score" (namestring run-path))
        (is = 0 code)
        (true (search "— (6/9, n<10)" output)))
      (multiple-value-bind (code output)
          (scorecard-main "score" (namestring run-path) "--format" "markdown")
        (is = 0 code)
        (true (search "# How " output))
        (true (search "| dec-vt102 | — (6/9, n<10) |" output)))
      (multiple-value-bind (code output error-text)
          (scorecard-main "score" (namestring run-path) "--format" "html")
        (is = 2 code)
        (is string= "" output)
        (true (search "--format must be text or markdown" error-text)))
      (multiple-value-bind (code output)
          (scorecard-main "known" (namestring run-path) "--out" (namestring known-path))
        (is = 0 code)
        (true (search (format nil "~D known gaps" gaps) output)))
      (multiple-value-bind (code output)
          (scorecard-main "score" (namestring run-path) "--known" (namestring known-path))
        (is = 0 code)
        (true (search "no mismatches" output)))
      (t::write-known (t::make-known :subject "tmux-in-xterm") known-path)
      (multiple-value-bind (code output error-text)
          (scorecard-main "score" (namestring run-path) "--known" (namestring known-path))
        (declare (ignore output))
        (is = 2 code)
        (true (search "known file is for tmux-in-xterm" error-text)))
      (t::write-known (t::make-known :subject "xterm-102") known-path)
      (multiple-value-bind (code output)
          (scorecard-main "score" (namestring run-path) "--known" (namestring known-path))
        (is = 1 code)
        (true (search (format nil "~D mismatches" gaps) output)))))))

(defun scorecard-serve-fake (master fake stop)
  (loop until (car stop)
        do (let ((octets (read-available master 0.02)))
             (when (plusp (length octets))
               (let ((reply (fake-respond fake octets)))
                 (when (plusp (length reply))
                   (sb-unix:unix-write master reply 0 (length reply))))))))

(define-test cli-run-on-a-pty
  :parent scorecard
  (with-results-directory (directory)
    (with-pty (master slave-path observer)
      (let* ((fake (make-fake-terminal :xtversion "XTerm(412)"))
             (stop (list nil))
             (server (sb-thread:make-thread #'scorecard-serve-fake
                                            :arguments (list master fake stop)))
             (out (merge-pathnames "xterm/run.lisp" directory))
             (known (merge-pathnames "known.lisp" directory)))
        (t::write-known (t::make-known
                         :subject "xterm-102"
                         :entries (list (t::make-known-entry :test-id "ecma-48/cursor/cup#positions"
                                                             :outcome :fail)))
                        known)
        (unwind-protect
             (multiple-value-bind (code output)
                 (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102"
                                 "--include-draft" "--tty" slave-path
                                 "--out" (namestring out) "--known" (namestring known)
                                 "--timeout" "0.5")
               (is = 0 code)
               (true (search "100% (10/10)" output))
               (true (search "ecma-48/cursor/cup#positions expected fail, got pass" output))
               (let ((run (t::read-run out))
                     (catalog (fixture-catalog)))
                 (is = (loop for entry in (t::effective-behaviours catalog "dec-vt102")
                             sum (length (t::resolved-tests entry)))
                     (length (t::run-results run)))
                 (true (every (lambda (result) (eq :pass (t::result-outcome result)))
                              (t::run-results run)))
                 (is equal '(24 80) (getf (t::run-probe run) :geometry)))
               (is string= output (uiop:read-file-string
                                   (t::sibling-pathname out ".card.txt")))
               (true (search "<sub>ttest scorecard · terminal `xterm-102`"
                             (uiop:read-file-string (t::sibling-pathname out ".card.md"))))
               (false (probe-file (t::sibling-pathname out ".error.txt"))))
          (setf (car stop) t)
          (sb-thread:join-thread server))))))

(define-test cli-run-errors-leave-an-error-file
  :parent scorecard
  (with-results-directory (directory)
    (let ((out (merge-pathnames "nosuch/run.lisp" directory)))
      (multiple-value-bind (code output error-text)
          (scorecard-main "run" "--standard" "dec-vt102" "--subject" "nosuch"
                          "--out" (namestring out))
        (is = 2 code)
        (is string= "" output)
        (true (search "unknown subject nosuch" error-text))
        (true (search "unknown subject nosuch"
                      (uiop:read-file-string (t::sibling-pathname out ".error.txt"))))))
    (let ((out (merge-pathnames "missing-known/run.lisp" directory)))
      (is = 2 (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102"
                              "--out" (namestring out)
                              "--known" (namestring (merge-pathnames "absent.lisp" directory))))
      (true (probe-file (t::sibling-pathname out ".error.txt")))))
  (dolist (timeout '("abc" "0" "-1" "#.(error \"x\")"))
    (multiple-value-bind (code output error-text)
        (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102"
                        "--timeout" timeout)
      (is = 2 code)
      (is string= "" output)
      (true (search "--timeout" error-text)))))

(define-test cli-run-backend-must-match-the-subject
  :parent scorecard
  (with-results-directory (directory)
    (loop for (argv fragment) in '((("--subject" "xterm-102" "--backend" "ghostty-vt")
                                    "subject xterm-102 runs on the tty backend")
                                   (("--subject" "ghostty-vt" "--backend" "tty")
                                    "subject ghostty-vt runs on the ghostty-vt backend")
                                   (("--subject" "ghostty-vt" "--tty" "/dev/null")
                                    "--tty goes with the tty backend")
                                   (("--subject" "xterm-102" "--backend" "frob")
                                    "--backend must be tty or ghostty-vt"))
          for index from 0
          for out = (merge-pathnames (format nil "case-~D/run.lisp" index) directory)
          do (multiple-value-bind (code output error-text)
                 (apply #'scorecard-main "run" "--standard" "dec-vt102" "--out" (namestring out)
                        argv)
               (is = 2 code "exit code for ~S" argv)
               (is string= "" output)
               (true (search fragment error-text) "~S in ~S" fragment error-text)
               (false (probe-file out))))))

(define-test scorecard-header-names-the-backend
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (setf (t::run-backend run) :ghostty-vt)
    (let ((score (t::score-run run catalog)))
      (is eq :ghostty-vt (getf score :backend))
      (true (search "backend ghostty-vt" (scorecard-text-of score)))
      (true (search "<details><summary>About this capture</summary>" (scorecard-markdown-of score)))
      (true (search " · backend `ghostty-vt` · " (scorecard-markdown-of score))))))

(defun level-entry (level outcome &optional (status :draft))
  (list :level level :outcome outcome :required t :status status))

(define-test dec-level-rows
  :parent scorecard
  (is eql 1 (t::da1-pp-level 6))
  (is eql 2 (t::da1-pp-level 62))
  (is eql 5 (t::da1-pp-level 65))
  (is eq nil (t::da1-pp-level 4))
  (is eql 3 (t::wire-level '(:level 3 :da1-pp 62)))
  (is eql 2 (t::wire-level '(:da1-pp 62)))
  (let ((rows (t::level-rows (list (level-entry 1 :pass) (level-entry 1 :fail) (level-entry 2 :pass)
                                   (level-entry nil :pass) (level-entry 2 :pass :stub))
                             '(:draft) 2 1)))
    (is equal '("L1 dec-vt102" "L2 dec-vt220 (not claimed on the wire)" "cumulative L1–L2")
        (mapcar (lambda (row) (getf row :label)) rows))
    (is equal '(2 1 3) (mapcar (lambda (row) (getf row :n)) rows))
    (is equal '(t nil) (mapcar (lambda (row) (getf row :claimed)) (butlast rows))))
  (let ((rows (t::level-rows (list (level-entry 2 :pass)) '(:draft) 2 nil)))
    (is equal "L2 dec-vt220" (getf (second rows) :label))
    (is = 0 (getf (first rows) :n))
    (is equal "—" (t::format-det-score (first rows))))
  (multiple-value-bind (run catalog) (scorecard-run)
    (is eql 1 (gethash "ecma-48/cursor/cup" (t::delta-levels catalog)))
    (let* ((score (t::score-run run catalog))
           (rows (getf (getf score :levels) :provisional)))
      (is eql 1 (getf score :wire-level))
      (is equal '("L1 dec-vt102" "cumulative L1") (mapcar (lambda (row) (getf row :label)) rows))
      (is equal '(10 10) (mapcar (lambda (row) (getf row :n)) rows))
      (true (search "by DEC level (DA1 claims Level 1)" (scorecard-text-of score)))
      (let ((markdown (scorecard-markdown-of score)))
        (true (scorecard-before-p markdown "### Measured set" "**Measured set by DEC level**"))
        (true (search "| L1 dec-vt102 | 100% (10/10) |" markdown))
        (true (search "| cumulative L1 |" markdown))
        (true (search "| DEC level claimed on the wire | Level 1 |" markdown))
        (true (search "claim Level 1; a row above that is marked *not claimed on the wire*" markdown))))))

(define-test dec-level-rows-only-on-the-spine
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (setf (t::run-standard-id run) "ecma-48")
    (let ((score (t::score-run run catalog)))
      (is eq nil (getf score :levels))
      (false (search "by DEC level" (scorecard-markdown-of score))))))

(define-test route-sentences
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (setf (t::run-backend run) :tty
          (t::run-probe run) (loop for (key value) on (t::run-probe run) by #'cddr
                                   unless (member key t::*route-probe-keys*)
                                     append (list key value)))
    (flet ((markdown-with (&rest keys)
             (setf (t::run-probe run) (append keys (t::run-probe run)))
             (prog1 (scorecard-markdown-of (t::score-run run catalog))
               (setf (t::run-probe run) (nthcdr (length keys) (t::run-probe run))))))
      (let ((plain (markdown-with)))
        (true (search "**How ttest looked at the terminal**" plain))
        (true (search "- The terminal answers cursor position reports (CPR), so cursor checks were read back directly." plain))
        (false (search "DECRQM" plain))
        (false (search "prints its screen" plain))
        (false (search "private print file" plain))
        (false (search "cannot read characters above code 255" plain)))
      (let ((controls (markdown-with :origin-reports :reset :reset-margins :relative :reset-origin :decrqm
                                     :print-spaces :el :scroll-region :invalid :tty-columns 80
                                     :cursor-placement :screen :vt52-addressing :cursor)))
        (dolist (label '("both origin mode" "Mode reports and jumps" "previously printed cell"
                         "invalid region" "same column count" "Markers in the test window" "Three VT52 cursor jumps"))
          (true (search label controls))))
      (let ((marked (markdown-with :kitty-erase-rows '(3 4))))
        (true (search "rows checked for erased spaces in Kitty" marked))
        (true (search "Only spaces actually returned" marked))
        (false (search "Only spaces actually returned" (markdown-with))))
      (let ((printed (markdown-with :decrqcra :unanswered
                                    :print '(:calibrated :format :attributed
                                             :attributes (:bold :underline :blink :reverse :invisible)
                                             :rows 24 :dumps ("aa" "bb")))))
        (true (search "- The terminal does not answer DECRQCRA checksums" printed))
        (true (search "- The terminal prints its screen into a private file when asked (Media Copy)." printed))
        (true (search "were read from such prints, with bold, underline, blink, reverse and invisible." printed))
        (true (search "| screen print (Media Copy) | `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps (\"aa\" \"bb\"))` |"
                      printed)))
      (let ((text-only (markdown-with :print '(:calibrated :format :text :attributes nil :rows 24 :dumps ("aa" "bb")))))
        (true (search "were read from such prints. A print shows printable ASCII only" text-only))
        (false (search "with bold, underline" text-only)))
      (let ((failed (markdown-with :print '(:uncalibrated :reason "the calibration print did not reproduce the drawn cells"))))
        (true (search "- The terminal has a private print file, but its screen print did not reproduce a known screen on this instance" failed))
        (false (search "prints its screen" failed)))
      (let ((full (markdown-with :decrqm :answered :decrqss :unanswered
                                 :decrqcra '(:calibrated :negated t :erased 0 :space 32))))
        (true (search "- The terminal answers DECRQM, so mode checks were read back directly." full))
        (true (search "- The terminal does not answer DECRQSS, so setting checks used other routes" full))
        (true (search "so screen contents were read back one cell at a time." full))
        (true (search "<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255" full))
        (true (search "| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32)` |" full)))
      (let ((limited (markdown-with :decrqm :answered :decrqcra '(:calibrated :negated t) :max-level 2)))
        (true (search "The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report" limited))
        (true (search "but this run was limited to DEC Level 2, which has none, so screen contents were not read back" limited))
        (true (search "limited to what a genuine DEC Level 2 terminal can answer (--max-level 2)" limited))
        (true (search "| level limit (--max-level) | `2` |" limited))
        (false (search "cannot read characters above code 255" limited)))
      (true (search "refuses DECRQCRA checksums by its own policy" (markdown-with :decrqcra :refused)))
      (true (search "does not answer DECRQCRA checksums" (markdown-with :decrqcra :unanswered)))
      (true (search "not with a recipe ttest can decode" (markdown-with :decrqcra '(:uncalibrated :observed 7)))))
    (setf (t::run-backend run) :ghostty-vt)
    (let ((markdown (scorecard-markdown-of (t::score-run run catalog))))
      (true (search "ttest reads the screen contents straight from the terminal library" markdown))
      (false (search "answers cursor position reports" markdown)))))

(define-test cli-run-max-level
  :parent scorecard
  (dolist (level '("0" "6" "x" "2.5"))
    (multiple-value-bind (code output error-text)
        (scorecard-main "run" "--standard" "dec-vt102" "--subject" "xterm-102" "--max-level" level)
      (is = 2 code)
      (is string= "" output)
      (true (search "--max-level needs a DEC level from 1 to 5" error-text))))
  (is eql 3 (t::parse-max-level "3")))

(define-test measured-statuses
  :parent scorecard
  (dolist (status '(:verified :verified-provisional :awaiting-reverification :draft :disputed :stub :misattributed))
    (dolist (outcome '(:pass :fail))
      (let ((entry (list :status status :outcome outcome :results (list (t::make-result :outcome outcome)))))
        (if (member status '(:verified :verified-provisional :awaiting-reverification :draft))
            (progn (is eq outcome (t::counted-entry-outcome entry))
                   (is equal (list entry) (t::counted-scorecard-entries (list entry))))
            (progn (is eq :status (t::entry-uncounted-reason entry))
                   (false (t::counted-scorecard-entries (list entry)))))))))

(define-test awaiting-reverification-counts-as-measured
  :parent scorecard
  (flet ((entry (id status outcome)
           (list :id id :row "s" :status status :outcome outcome :required t
                 :results (list (t::make-result :behaviour-id id :outcome outcome)))))
    (let* ((entries (list (entry "s/a" :awaiting-reverification :pass) (entry "s/b" :awaiting-reverification :fail)
                          (entry "s/c" :draft :pass) (entry "s/d" :verified :pass) (entry "s/e" :disputed :pass)))
           (counted (t::counted-scorecard-entries entries))
           (measured (first (t::set-rows "s" '("s") counted (t::score-set-statuses :provisional))))
           (verified (first (t::set-rows "s" '("s") counted (t::score-set-statuses :headline)))))
      (is equal '(4 3 1) (list (getf measured :n) (getf measured :pass) (getf measured :fail)))
      (is equal '(1 1 0) (list (getf verified :n) (getf verified :pass) (getf verified :fail)))
      (is string= "3/4" (t::score-fraction-text measured))
      (is string= "This run counted 4 behaviours: 3 pass, 1 fail. 1 more rests on a rule that is disputed or unsettled and is not counted."
          (t::card-count-sentences entries))
      (is string= "Verification of the rules themselves: 1 verified; 2 awaiting re-verification; 1 draft; 1 disputed."
          (t::verification-breakdown-sentence entries)))))

(define-test disputed-cards-are-unscored
  :parent scorecard
  (multiple-value-bind (run catalog) (scorecard-run)
    (let* ((id (t::result-behaviour-id (first (t::run-results run))))
           (behaviour (gethash id (t::catalog-behaviours catalog))))
      (setf (t::behaviour-status behaviour) :disputed)
      (let* ((score (t::score-run run catalog))
             (markdown (scorecard-markdown-of score)))
        (is = 10 (length (getf score :behaviours)))
        (is = 9 (getf (scorecard-row score :provisional "dec-vt102") :n))
        (true (search "status disputed" markdown))))))

(define-test unchecked-scorecard-assumptions
  :parent scorecard
  (let* ((catalog (fixture-catalog))
         (behaviour (runner-behaviour "s/g/x" :assumes '("outside/g/missing"))))
    (is equal nil (t::unmet-assumptions catalog behaviour nil nil))
    (is equal nil (t::unmet-assumptions catalog behaviour '(("outside/g/missing" . :pass)) nil))
    (let ((unmet (t::unmet-assumptions catalog behaviour '(("outside/g/missing" . :fail)) nil)))
      (is = 1 (length unmet))
      (is eq :fail (getf (first unmet) :outcome)))))

(define-test new-reply-pattern-words
  :parent scorecard
  (true (search "8 hexadecimal digits"
                (t::human-pattern '(:dcs :intermediate "!" :final #\|
                                    :payload (:hex 8) :introducer :8-bit :terminator :st))))
  (true (search "8-bit introducer"
                (t::human-pattern '(:csi :final #\R :introducer :8-bit))))
  (true (search "BEL terminator"
                (t::human-pattern '(:osc :payload "answer" :terminator :bel))))
  (is equal "CSI ?1c or CSI ?2c"
      (t::pattern-text '(:or (:csi :private "?" :params (1) :final #\c)
                             (:csi :private "?" :params (2) :final #\c))))
  (true (search " or " (t::human-pattern '(:or (:osc :payload "one") (:osc :payload "two"))))))

(define-test passing-animation-unobservable-evidence
  :parent scorecard
  (let* ((score (scorecard-fixture-score))
         (result (scorecard-result score "ecma-48/cursor/cup#positions"))
         (warning "No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable."))
    (setf (t::result-outcome result) :pass
          (t::result-note result) warning
          (t::result-evidence result) '((:kind :svg :path "grid.svg")))
    (true (search warning (scorecard-markdown-of score)))
    (true (search warning (format nil "~{~A~}"
                                  (mapcar (lambda (block) (t::render-html-block block (constantly "grid.svg")))
                                          (t::document-blocks (t::scorecard-document score))))))
    (is eq :pass (t::result-outcome result))))

(define-test animated-pass-label
  :parent scorecard
  (let* ((result (t::make-result :evidence '((:kind :gif :animation (:frames 5)))))
         (entry (list :outcome :pass :visual :visual-unconfirmed :results (list result))))
    (flet ((label () (t::render-markdown-inlines (t::entry-outcome-inlines entry) (constantly nil))))
      (true (search "pass (animation not verified)" (label)))
      (setf (getf entry :visual) :visual-match)
      (false (search "not verified" (label)))
      (setf (getf entry :visual) :visual-unconfirmed (t::result-evidence result) nil)
      (false (search "animation" (label))))))

(define-test e2e-two-axis-outcomes)

(define-test score-conformance-visual-product
  :parent e2e-two-axis-outcomes
  (let ((catalog (scorecard-fixture-text (fixture-catalog))))
    (dolist (outcome '(nil :pass :fail :deviant :unsupported :not-applicable :unobservable
                       :needs-interaction :refused-by-policy :error))
      (dolist (visual '(nil :visual-match :visual-mismatch :visual-unconfirmed))
        (let* ((run (scorecard-run)) (result (first (t::run-results run))))
          (setf (t::run-results run) (list result)
                (t::result-conformance result) (and outcome (list :outcome outcome :tier 1))
                (t::result-visual result) (and visual (list (list :snapshot "demo" :outcome visual :tier 4))))
          (t::project-result result)
          (let* ((score (t::score-run run catalog))
                 (entry (first (getf score :behaviours)))
                 (row (first (getf score :provisional))))
            (is eq (or outcome :unobservable) (getf entry :outcome))
            (is eq visual (getf entry :visual))
            (is = (if (member outcome '(:pass :fail :deviant :unsupported)) 1 0) (getf row :determinable))
            (is = (if (eq outcome :pass) 1 0) (getf row :pass))
            (is = (if (member outcome '(:fail :deviant :unsupported)) 1 0)
                (length (t::known-entries (t::known-from-run run))))))))))

(define-test width-observation-labels
  :parent scorecard
  (let ((expected (t::render-markdown-inlines
                    (t::expectation-inlines '(:width :sample :fixture :advance 2)) (constantly nil)))
        (observed (t::render-markdown-inlines
                    (t::observation-inlines '(:width :sample :fixture :advance 1 :mode-2027 3)) (constantly nil))))
    (true (search "Expected advance: 2 cells" expected))
    (true (search "Observed advance: 1 cells" observed))
    (true (search "mode 2027: 3" observed))))

(define-test width-summary-shows-unobserved-selected-samples
  :parent scorecard
  (let* ((result (t::make-result :test-id "terminal-unicode-core/width/clusters#scored"
                                :outcome :unobservable :expected '(:mode (:dec 2027) :set)))
         (blocks (t::unicode-width-summary-blocks (list (list :results (list result)))))
         (markdown (t::render-markdown (t::make-document :blocks blocks) nil)))
    (true blocks)
    (true (search "| standard | category | sample agreement | observed |" markdown))
    (true (search "terminal-unicode-core" markdown))
    (true (search "| 0/0 | 0/1 |" markdown))))

(define-test uncatalogued-behaviour-has-no-library-link
  :parent scorecard
  (flet ((section (entry)
           (t::render-markdown (t::make-document :blocks (t::behaviour-section-blocks '(:subject "xterm") entry nil ""))
                               '("results" "xterm"))))
    (let ((entry (list :id "ecma-48/cursor/cup" :outcome :pass :status :verified :results nil)))
      (true (search "[Compare with the original](../../library/ecma-48/cursor/cup/README.md)"
                    (section (list* :home "ecma-48" entry))))
      (false (search "Compare with the original" (section (list* :home nil entry)))))))

(defun marks-fixture (&key (reasons t) (root-outcome :fail))
  (let* ((catalog (catalog-of (standard-form :a) '(subject :id :s :declared-claims (:a))
                              (behaviour-form "a/g/root")
                              (behaviour-form "a/g/child" :assumes '("a/g/root"))
                              (behaviour-form "a/g/leaf" :assumes '("a/g/child"))
                              (behaviour-form "a/g/design")
                              (behaviour-form "a/g/later")
                              (behaviour-form "a/g/waits" :assumes '("a/g/later"))
                              (behaviour-form "a/g/far" :assumes '("a/g/elsewhere"))
                              (behaviour-form "a/g/elsewhere")
                              (behaviour-form "a/g/mixed" :tests '((test :slug :one :kind :cursor
                                                                    :steps ((:send (:csi "1;1" #\H)) (:expect-cursor 1 1)))
                                                                   (test :slug :two :kind :cursor
                                                                    :steps ((:send (:csi "1;1" #\H)) (:expect-cursor 1 1)))))
                              (behaviour-form "a/g/broken")))
         (rows `(("a/g/root#one" ,root-outcome nil)
                 ("a/g/child#one" :unobservable (:blocked-by-prerequisite ("a/g/root" . :fail)))
                 ("a/g/leaf#one" :unobservable (:blocked-by-prerequisite ("a/g/child" . :unobservable)))
                 ("a/g/design#one" :unobservable (:by-design "This library has no screen."))
                 ("a/g/later#one" :unobservable (:no-screen-readback "no grid route"))
                 ("a/g/waits#one" :unobservable (:blocked-by-prerequisite ("a/g/later" . :unobservable)))
                 ("a/g/far#one" :unobservable (:blocked-by-prerequisite ("a/g/elsewhere" . :fail)))
                 ("a/g/mixed#one" :unobservable (:by-design "This library has no printer."))
                 ("a/g/mixed#two" :unobservable (:reply-silent "no reply"))
                 ("a/g/broken#one" :error nil)))
         (run (t::make-run :id "r" :subject "s" :standard-id "a"
                           :results (loop for (id outcome reason) in rows
                                          collect (t::make-result :test-id id :behaviour-id (subseq id 0 (position #\# id))
                                                                  :subject "s" :run-id "r" :outcome outcome
                                                                  :observed (and (eq outcome :fail) '(:cursor 2 2))
                                                                  :expected (and (eq outcome :fail) '(:cursor 1 1))
                                                                  :unobservable-reason (and reasons reason))))))
    (values (t::score-run run catalog) catalog run)))

(defun marks-state (score id)
  (let ((entry (find id (getf score :behaviours) :key (lambda (entry) (getf entry :id)) :test #'equal)))
    (list (getf entry :unobservable-state) (getf (getf entry :blocked-by) :id))))

(defun markdown-summary-text (markdown)
  (subseq markdown (search "## Summary" markdown) (search "<a id=" markdown)))

(define-test unobservable-marks-follow-typed-reasons
  :parent scorecard
  (let ((score (marks-fixture)))
    (is equal '(nil nil) (marks-state score "a/g/root"))
    (is equal '(:blocked "a/g/root") (marks-state score "a/g/child"))
    (is equal '(:blocked "a/g/root") (marks-state score "a/g/leaf"))
    (is equal '(:by-design nil) (marks-state score "a/g/design"))
    (is equal '(:not-checked-yet nil) (marks-state score "a/g/later"))
    (is equal '(:not-checked-yet nil) (marks-state score "a/g/waits"))
    (is equal '(:blocked "a/g/elsewhere") (marks-state score "a/g/far"))
    (is equal '(:not-checked-yet nil) (marks-state score "a/g/mixed"))
    (is equal '(nil nil) (marks-state score "a/g/broken"))
    (let ((far (find "a/g/far" (getf score :behaviours) :key (lambda (entry) (getf entry :id)) :test #'equal)))
      (is equal '(:id "a/g/elsewhere" :outcome :fail :on-card nil :plain-title "a/g/elsewhere") (getf far :blocked-by)))))

(define-test unobservable-marks-when-a-blocker-now-passes
  :parent scorecard
  (let* ((score (marks-fixture :root-outcome :pass))
         (summary (markdown-summary-text (scorecard-markdown-of score))))
    (is equal '(:not-checked-yet nil) (marks-state score "a/g/child"))
    (is equal '(:not-checked-yet nil) (marks-state score "a/g/leaf"))
    (true (search "which now passes on this terminal; this check has not been run again since" summary))
    (is = 1 (count-matches "blocked by another check" summary))))

(define-test unobservable-marks-leave-counts-alone
  :parent scorecard
  (let ((marked (marks-fixture))
        (plain (marks-fixture :reasons nil)))
    (true (some (lambda (entry) (getf entry :unobservable-state)) (getf marked :behaviours)))
    (dolist (set '(:headline :provisional))
      (is equal (getf plain set) (getf marked set)))
    (is equal (mapcar (lambda (entry) (getf entry :outcome)) (getf plain :behaviours))
        (mapcar (lambda (entry) (getf entry :outcome)) (getf marked :behaviours)))
    (is equal '(9 0 1 1 7) (let ((row (first (getf marked :provisional))))
                             (list (getf row :n) (getf row :pass) (getf row :fail) (getf row :determinable) (getf row :unobservable))))))

(define-test unobservable-marks-on-the-markdown-card
  :parent scorecard
  (let* ((markdown (scorecard-markdown-of (marks-fixture)))
         (summary (markdown-summary-text markdown)))
    (true (search "This run recorded outcomes for 9 behaviours: 1 fail, 7 unobservable, 1 error. Of the unobservable ones: 1 cannot be checked here, 3 blocked by another check, 3 not checked yet." markdown))
    (true (search "| – cannot be checked here | [a/g/design](#a-g-design) | *This library has no screen.* |" summary))
    (true (search "| ❔ not checked yet | [a/g/later](#a-g-later) | *The test could not read the screen to check this.* |" summary))
    (true (search "| ❔ not checked yet | [a/g/waits](#a-g-waits) | *It relies on “a/g/later”, which has not been decided on this terminal yet.* |" summary))
    (true (search "*This library has no printer. The terminal did not answer a question the test needed to check this.*" summary))
    (true (search (format nil "| ❌ fail | [a/g/root](#a-g-root) |  |~%| ⏸️ blocked by another check | [a/g/child](#a-g-child), [a/g/leaf](#a-g-leaf) | Not scored: they rely on [“a/g/root”](#a-g-root), which came out fail on this terminal. |")
                  summary))
    (true (search "| ⏸️ blocked by another check | [a/g/far](#a-g-far) | Not scored: it relies on “a/g/elsewhere”, which came out fail on this terminal. |" summary))
    (is = 2 (count-matches "⏸️ blocked by another check" summary))
    (false (search "| ⏸️ blocked by another check | [a/g/child](#a-g-child) |" summary))
    (false (search "❔ unobservable" markdown))
    (true (search "## ⏸️ a/g/child" markdown))
    (true (search "## ⏸️ a/g/leaf" markdown))
    (true (search "## – a/g/design" markdown))
    (true (search "## ❔ a/g/later" markdown))
    (true (search "2 behaviours on this card rely on this one and were not scored: [a/g/child](#a-g-child), [a/g/leaf](#a-g-leaf)."
                  (markdown-section-text markdown "a-g-root")))
    (true (search "That in turn relies on [“a/g/root”](#a-g-root), which came out fail on this terminal."
                  (markdown-section-text markdown "a-g-leaf")))
    (false (search "That in turn relies on" (markdown-section-text markdown "a-g-child")))
    (true (search "tests `a/g/mixed#one` –, `a/g/mixed#two` ❔" markdown))
    (true (search "tests `a/g/design#one` –" markdown))
    (true (search "tests `a/g/far#one` ⏸️" markdown))))

(define-test unobservable-marks-on-the-html-card
  :parent scorecard
  (let ((html (t::render-html-body (t::scorecard-document (marks-fixture)) '("cards" "s"))))
    (true (search "<span class=\"outcome outcome-by-design\" title=\"This library has no screen.\">– cannot be checked here</span>" html))
    (true (search "<span class=\"outcome outcome-not-checked-yet\" title=\"The test could not read the screen to check this.\">❔ not checked yet</span>" html))
    (true (search "<span class=\"outcome outcome-blocked\" title=\"Not scored: they rely on “a/g/root”, which came out fail on this terminal.\">⏸️ blocked by another check</span>" html))
    (true (search "<span class=\"outcome outcome-blocked\" title=\"Not scored: it relies on “a/g/elsewhere”, which came out fail on this terminal.\">⏸️ blocked by another check</span>" html))
    (true (search "<span class=\"outcome outcome-blocked\" title=\"It relies on “a/g/root”, which came out fail on this terminal.\">⏸️ blocked by another check</span> a/g/leaf" html))
    (false (search "outcome-unobservable" html))
    (true (search "Not scored: they rely on <a href=\"#a-g-root\">“a/g/root”</a>, which came out fail on this terminal." html))
    (true (search ".outcome-by-design { color: var(--muted); }" t::*site-css*))))

(define-test unobservable-marks-use-run-subject
  :parent scorecard
  (let* ((id "dec-vt102/printer/device")
         (catalog (catalog-of (standard-form :dec-vt102)
                              '(subject :id :ghostty-vt :declared-claims (:dec-vt102))
                              (behaviour-form id)))
         (result (t::make-result :test-id (concatenate 'string id "#one") :behaviour-id id
                                 :outcome :unobservable :note "printer byte observation is unavailable"))
         (run (t::make-run :id "r" :subject "ghostty-vt" :standard-id "dec-vt102" :results (list result)))
         (score (t::score-run run catalog))
         (markdown (scorecard-markdown-of score))
         (html (t::render-html-body (t::scorecard-document score) '("cards" "ghostty-vt")))
         (explanation "This library does not expose a printer or implement Media Copy."))
    (true (search (format nil "| – cannot be checked here | [~A](#dec-vt102-printer-device) | *~A* |" id explanation)
                  (markdown-summary-text markdown)))
    (true (search (format nil "<span class=\"outcome outcome-by-design\" title=\"~A\">– cannot be checked here</span>" explanation) html))
    (true (search (format nil "Test *one*: ~A" explanation) markdown))
    (true (search (format nil "Test <em>one</em>: ~A" explanation) html))
    (true (search "tests `dec-vt102/printer/device#one` –" markdown))
    (true (search "<code>dec-vt102/printer/device#one</code> <span class=\"outcome outcome-by-design\">" html))
    (false (search "could not read the bytes sent to the printer" markdown))
    (false (search "could not read the bytes sent to the printer" html))
    (setf (t::result-subject result) "ghostty-vt")
    (let ((explicit (t::score-run run catalog)))
      (dolist (set '(:headline :provisional))
        (is equal (getf explicit set) (getf score set))))
    (let ((row (first (getf score :provisional))))
      (is equal '(1 0 0 1) (mapcar (lambda (key) (getf row key)) '(:n :fail :determinable :unobservable))))))

(define-test unobservable-marks-survive-a-failing-sibling
  :parent scorecard
  (multiple-value-bind (original catalog run) (marks-fixture)
    (let ((failed (scorecard-result original "a/g/mixed#two")))
      (setf (t::result-outcome failed) :fail
            (t::result-unobservable-reason failed) nil
            (t::result-expected failed) '(:cursor 1 1)
            (t::result-observed failed) '(:cursor 2 2)))
    (let* ((score (t::score-run run catalog))
           (markdown (scorecard-markdown-of score))
           (section (markdown-section-text markdown "a-g-mixed"))
           (html (t::render-html-body (t::scorecard-document score) '("cards" "s")))
           (row (first (getf score :provisional))))
      (true (search "| ❌ fail | [a/g/mixed](#a-g-mixed) |" (markdown-summary-text markdown)))
      (true (search "tests `a/g/mixed#one` –, `a/g/mixed#two` ❌" section))
      (true (search "<code>a/g/mixed#one</code> <span class=\"outcome outcome-by-design\">– cannot be checked here</span>, <code>a/g/mixed#two</code> <span class=\"outcome outcome-fail\">❌ fail</span>" html))
      (true (search "Test *one*: This library has no printer." section))
      (true (search "Test <em>one</em>: This library has no printer." html))
      (true (search "row 2, column 2" section))
      (true (search "row 2, column 2" html))
      (is equal '(9 0 2 2 6) (mapcar (lambda (key) (getf row key)) '(:n :pass :fail :determinable :unobservable)))
      (setf (t::result-unobservable-reason (scorecard-result original "a/g/mixed#one")) nil)
      (let ((plain (t::score-run run catalog)))
        (dolist (set '(:headline :provisional))
          (is equal (getf plain set) (getf score set)))))))

(define-test reader-frame-presentation
  :parent scorecard
  (let* ((id "tests/terminal/read#demo")
         (scene '(:kind :png :path "captures/tests-terminal-read--demo.png" :sha256 "scene")))
    (flet ((image (name)
             (list :kind :png :path (format nil "captures/tests-terminal-read--demo-~A.png" name)
                   :sha256 "new marker")))
      (dolist (sample '(("tmux-in-xterm" "tmux-text-1" :tmux-text)
                        ("terminal-simulator-vt100" "vt100-grid-read-3" :vt100-read)
                        ("terminal-simulator-vt100" "vt100-grid-challenge-2" :vt100-challenge)
                        ("xterm" "cursor-grid-space-1" :cursor-space)
                        ("foot" "cursor-grid-letter-2" :cursor-letter)
                        ("st" "cursor-grid-visible-1" :cursor-visible)
                        ("rio" "cursor-grid-plain-page-1" :plain-page)
                        ("xterm" "cursor-grid-wide-1" :wide-line)
                        ("st" "cursor-grid-ink-3" :cursor-ink)
                        ("xterm-102" "cursor-grid-cleared-3" :cursor-cleared)
                        ("xterm" "cursor-grid-line-normal-1" :line-normal)
                        ("xterm" "cursor-grid-line-wide-2" :line-wide)
                        ("xterm" "cursor-grid-line-edge-3" :line-edge)
                        ("kitty" "cursor-grid-wrap-reference-1" :wrap-reference)
                        ("kitty" "cursor-grid-wrap-waiting-2" :wrap-waiting)
                        ("tmux-in-xterm" "cursor-grid-wrap-advanced-3" :wrap-advanced)
                        ("tmux-in-xterm" "cursor-grid-wrap-bottom-4" :wrap-bottom)
                        ("kitty" "cursor-grid-wrap-scrolled-5" :wrap-scrolled)
                        ("tmux-in-xterm" "cursor-grid-wrap-cleared-6" :wrap-cleared)
                        ("wezterm" "cursor-grid-placement-reference-1" :placement-reference)
                        ("wezterm" "cursor-grid-placement-targets-2" :placement-targets)
                        ("wezterm-kitty-keyboard" "cursor-grid-placement-cleared-3" :placement-cleared)
                        ("common-term" "cursor-grid-before-4" :cursor-before)
                        ("alacritty" "cursor-grid-after-5" :cursor-after)))
        (destructuring-bind (subject name role) sample
          (let* ((frame (image name))
                 (result (t::make-result :test-id id :subject subject :evidence (list frame scene)))
                 (blocks (t::evidence-blocks (list result) "A terminal" nil "results/"))
                 (gallery (assoc :gallery blocks))
                 (thumbnail (first (third gallery))))
            (is eq role (t::reader-frame-role result frame))
            (is equal (list scene) (t::presentation-evidence result))
            (is equal (list frame scene) (t::result-evidence result))
            (is equal '("scene") (t::acquisition-scene-hashes result))
            (is = 1 (count :image blocks :key #'first))
            (is equal (getf scene :path) (third (second (assoc :image blocks))))
            (is equal "Screen measurements for test demo" (t::render-html-inlines (second gallery) (constantly nil)))
            (is = 1 (length (third gallery)))
            (is eq :thumbnail (first thumbnail))
            (is equal (getf frame :path) (third (second thumbnail)))
            (is equal (t::reader-frame-label role) (third thumbnail))
            ;; The calibration alone cannot stand in for an authored picture.
            (setf (t::result-evidence result) (list frame))
            (false (t::demo-result (list result)))
            (false (assoc :image (t::evidence-blocks (list result) "Terminal" nil "results/")))
            (false (t::acquisition-scene-hashes result))
            ;; An explicitly named authored capture still belongs to the scene.
            (setf (t::result-visual result) (list (list :snapshot name)))
            (is equal (list frame) (t::presentation-evidence result)))))
      (dolist (name '("tmux-text-figure" "cursor-grid-after" "cursor-grid-after-" "cursor-grid-after-2-final"
                      "vt100-grid" "vt100-grid-read-1-overlay" "frame-tmux-text-1"))
        (let ((result (t::make-result :test-id id :evidence (list (image name)))))
          (is equal (t::result-evidence result) (t::presentation-evidence result))))
      (let* ((wrong (image "tmux-text-1"))
             (result (t::make-result :test-id "other#demo" :evidence (list wrong))))
        (false (t::reader-frame-role result wrong))))))

(define-test reader-frame-acquisition-media
  :parent scorecard
  (with-results-directory (root)
    (let* ((run (merge-pathnames "runs/run.lisp" root))
           (scene '(:kind :png :path "example--demo.png" :sha256 "1"))
           (frame '(:kind :png :path "example--demo-cursor-grid-space-1.png" :sha256 "2"))
           (primary (t::make-result :test-id "example#demo" :evidence (list scene frame)))
           (repeat (t::make-result :test-id "example#demo" :evidence (copy-tree (t::result-evidence primary)))))
      (setf (getf (second (t::result-evidence repeat)) :sha256) "3")
      (is equal (t::acquisition-scene-hashes primary) (t::acquisition-scene-hashes repeat))
      (setf (getf (first (t::result-evidence repeat)) :sha256) "4")
      (false (equal (t::acquisition-scene-hashes primary) (t::acquisition-scene-hashes repeat)))
      (dolist (item (t::result-evidence primary))
        (let ((path (merge-pathnames (getf item :path) (uiop:pathname-directory-pathname run))))
          (with-open-file (stream (ensure-directories-exist path) :direction :output)
            (write-line "fixture" stream))))
      (let ((media (t::acquisition-media primary run root)))
        (is equal '(:sub "Screen measurements") (find '(:sub "Screen measurements") media :test #'equal))
        (is equal '("Captured terminal output" "cursor on a space")
            (loop for node in media when (and (consp node) (eq :thumbnail (first node))) collect (third node)))))))
