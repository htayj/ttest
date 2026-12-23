(in-package #:ttest/tests)

(define-test "guide")

(defun guide-fixture-data (catalog)
  (setf (gethash catalog t::*guide-data*)
        (let ((data (t::make-guide-data)))
          (setf (gethash "dec-vt102" (t::guide-data-guides data))
                '(:id "dec-vt102" :lede "Fixture lede." :history ("Fixture history.") :problem ("Fixture problem.")
                  :today "Fixture today." :further (("Fixture manual" "https://example.org/manual"))
                  :excluded "Fixture reason.")
                (gethash (cons "ecma-48/cursor/cup" nil) (t::guide-data-uses data)) "Fixture use.")
          data)))

(defun guide-positions (text &rest needles)
  (mapcar (lambda (needle) (search needle text)) needles))

(defun guide-prose-problems (text)
  (loop for (needle name) in '(("; " "semicolon") (": " "colon") (", not " "contrast"))
        when (search needle text) collect name))

(define-test guide-data-covers-every-comparison
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (data (t::catalog-guide-data catalog)))
    (dolist (target (loop for (nil . ids) in t::*comparison-sections* append ids))
      (true (gethash target (t::guide-data-guides data)) "~A has an introduction" target)
      (dolist (resolved (t::effective-behaviours catalog target))
        (let ((id (t::behaviour-id (t::resolved-behaviour resolved))))
          (true (t::behaviour-use catalog id (t::resolved-overridden-in resolved)) "~A says why programs use it" id))))
    (loop for guide being the hash-values of (t::guide-data-guides data) using (hash-key id)
          do (dolist (text (list* (getf guide :lede) (getf guide :today)
                                  (append (getf guide :history) (getf guide :problem))))
               (is equal nil (guide-prose-problems text) "~A: ~A" id text)))
    (loop for text being the hash-values of (t::guide-data-uses data) using (hash-key key)
          do (is equal nil (guide-prose-problems text) "~A" key))))

(define-test guide-key-illustrations-match-their-tests
  :parent "guide"
  (let ((catalog (t::load-catalog)))
    (dolist (slug '("functional-key-codes" "keypad-distinct-identity" "legacy-cursor-key-mode"
                    "legacy-c0-keys" "legacy-ctrl-ascii-map" "legacy-text-modifier-matrix"
                    "legacy-functional-editing-keys" "legacy-functional-f1-f12" "lock-modifier-bits"))
      (let* ((id (format nil "kitty-keyboard-protocol/keyboard/~A" slug))
             (resolved (resolved-entry catalog "kitty-keyboard-protocol" id))
             (block (t::guide-test-illustration catalog resolved))
             (reference (loop for step in (t::ttest-case-steps (t::guide-demo-test catalog resolved))
                              append (loop for form in (rest step)
                                           when (and (consp form) (eq :text (first form))
                                                     (search "Kitty reference bytes: " (second form)))
                                             collect (subseq (second form) (length "Kitty reference bytes: ")))))
             (reply (find "Terminal sends" (second block) :key #'first :test #'equal)))
        (is eq :exchange (first block))
        (true (find-if (lambda (row) (uiop:string-prefix-p "Person presses" (first row))) (second block)) "~A" id)
        (is equal "Kitty’s reference encoding" (third reply) "~A" id)
        (is equal (if (equal slug "legacy-cursor-key-mode")
                      "Switch the cursor keys to application mode" "Use normal cursor keys")
            (third (first (second block))) "~A" id)
        (is equal (cond ((equal slug "functional-key-codes") "Give ambiguous key presses distinct codes")
                        ((uiop:string-prefix-p "legacy-" slug) "Turn off the kitty keyboard extensions")
                        (t "Send an escape code for every key"))
            (third (second (second block))) "~A" id)
        (is string= (remove #\Space (first reference))
            (remove #\Space (second reply)) "~A" id)))))

(define-test guide-shows-the-same-key-with-each-lock-combination
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (entry (resolved-entry catalog "kitty-keyboard-protocol"
                                "kitty-keyboard-protocol/keyboard/lock-modifier-bits"))
         (picture (first (t::guide-pictures catalog nil entry nil)))
         (rows (rest (second picture))))
    (is eq :screen (first picture))
    (is = 4 (length rows))
    (loop for row in rows
          for label in '("Neither" "Caps Lock" "Num Lock" "Both")
          for locks in '(nil (:caps-lock) (:num-lock) (:caps-lock :num-lock))
          for event = (t::kitty-key-event :a :flags 8 :modifiers locks)
          for bytes = (first (getf event :allowed))
          do (is = 27 (first bytes))
             (is equal (format nil "~12AESC~A" label (map 'string #'code-char (rest bytes))) row))))

(define-test guide-keeps-the-step-being-tested
  :parent "guide"
  (let ((catalog (t::load-catalog)))
    (flet ((illustration (standard behaviour)
             (let* ((id (concatenate 'string standard "/" behaviour))
                    (entry (resolved-entry catalog standard id)))
               (t::render-markdown-block (t::guide-test-illustration catalog entry) #'identity))))
      (let* ((text (illustration "in-band-resize-2048" "reports/resize-completion-notifies"))
             (positions (guide-positions text "nothing or a size report" "the window to 30 rows by 100 columns"
                                         "a size report of 30 rows by 100 columns" "the window to 24 rows by 80 columns")))
        (true (every #'identity positions) "~A" text)
        (is equal (sort (copy-list positions) #'<) positions))
      (let ((text (illustration "kitty-keyboard-protocol" "keyboard/stack-full-evicts-oldest")))
        (true (search "ESC [ ? 9 u" text))
        (true (search "ESC [ ? 3 u" text))))))

(define-test guide-width-rulers-show-the-measured-position
  :parent "guide"
  (let ((catalog (t::load-catalog)) (covered 0))
    (dolist (standard '("wcwidth-spec" "terminal-unicode-core"))
      (dolist (entry (t::effective-behaviours catalog standard))
        (let* ((demo (t::guide-demo-test catalog entry))
               (step (and demo (find :expect-width (t::case-steps demo) :key #'first))))
          (when step
            (incf covered)
            (multiple-value-bind (pictures see description) (t::guide-pictures catalog nil entry nil)
              (let* ((screen (first pictures))
                     (text (t::render-markdown-block screen #'identity))
                     (html (t::render-html-block screen #'identity))
                     (sample (getf (rest step) :sample)))
                (is eq :screen (first screen))
                (true (t::guide-width-sample-name sample))
                (false (search (format nil " ~%") text))
                (true (search "Before  [10]" text))
                (true (search "class=\"cursor\">[10]" html))
                (is eq (equal standard "terminal-unicode-core") (not (null (search "mode 2027 on" description))))
                (case sample
                  (:u00231a-00fe0e
                   (true (search "U+231A U+FE0E" description))
                   (if (equal standard "wcwidth-spec")
                       (progn (true (search "1 cell to column 11" see))
                              (true (search "After    10 [11]" text)))
                       (progn (true (search "2 cells to column 12" see))
                              (true (search "After    10  11 [12]" text)))))
                  (:u00093b
                   (true (search "stays in column 10" see))
                   (true (search "After   [10]" text))))))))))
    (is = 16 covered)))

(define-test guide-link-keys-match-the-cell-assertions
  :parent "guide"
  (let ((catalog (t::load-catalog)) (checked 0))
    (dolist (entry (t::effective-behaviours catalog "osc8-hyperlinks"))
      (let* ((demo (t::guide-demo-test catalog entry))
             (cells (remove-if-not (lambda (step) (eq :expect-link (first step))) (t::case-steps demo))))
        (when cells
          (let* ((id (t::behaviour-id (t::resolved-behaviour entry)))
                 (key (gethash id (t::guide-data-illustrations (t::catalog-guide-data catalog))))
                 (letters (cond ((search "/close-already-closed" id) "X")
                                ((search "/overwrite-clears-link" id) "XB")
                                (t "AB"))))
            (incf checked)
            (true (getf key :legend))
            (is = (length letters) (length cells))
            (is equal
                (loop for (nil row col nil uri) in cells
                      do (is = 6 row)
                      collect (format nil "~C → ~A" (char letters (1- col)) (or uri "no link")))
                (getf key :screen))))))
    (is = 4 checked)))

(define-test guide-boxes-match-the-downloaded-dots
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (id "dec-vt220/rendering/decdld-loads-custom-glyph")
         (demo (t::guide-demo-test catalog (resolved-entry catalog "dec-vt220" id)))
         (download (second (find :dcs (rest (first (t::case-steps demo))) :key #'first)))
         (key (gethash id (t::guide-data-illustrations (t::catalog-guide-data catalog))))
         (boxes (last (getf key :screen) 5)))
    ;; Each character in the enlargement shows two dots in one column.
    ;; The download encodes the first six dots and the last four separately.
    (destructuring-bind (top bottom) (uiop:split-string (subseq download (1+ (position #\@ download))) :separator "/")
      (dotimes (x 7)
        (let ((bits (+ (- (char-code (char top x)) 63)
                       (ash (- (char-code (char bottom x)) 63) 6))))
          (dotimes (n 3)
            (is = bits (loop for row in boxes for shift from 0 by 2
                             sum (ash (position (char row (+ 4 (* 9 n) x)) " ▀▄█") shift)))))))))

(define-test guide-exchanges-keep-their-directions-and-bytes
  :parent "guide"
  (let ((diagram (t::exchange-svg '(("Client receives as input" "FF" nil)
                                    ("Client sends" "FF FF" nil)
                                    ("Server reads" "FF" nil)))))
    (false (search ">Person<" diagram))
    (true (search ">Client<" diagram))
    (true (search ">Server<" diagram))
    (is = 1 (site-count-substrings "class=\"arrow\"" diagram))
    (is = 3 (site-count-substrings "class=\"number\"" diagram))
    (true (apply #'< (guide-positions diagram ">1</text>" ">2</text>" ">3</text>")))
    (true (search "aria-hidden=\"true\"" diagram)))
  (let* ((sequence "ESC [ ? 2 0 4 8 ; 1 ; 2 u")
         (row (list "Terminal sends" sequence nil))
         (picture (t::exchange-svg (list '("Person presses" nil "Enter") row))))
    (true (search "ESC [ ? 2048 ; 1 ; 2 u" (t::compact-parameter-digits sequence)))
    (true (search "2048" picture))
    (is equal sequence (t::inline-text (t::exchange-row-inlines row)))
    (let ((answer '("Terminal answers" "ESC [ ? 0 u" "The keyboard flags are clear.")))
      (is equal "ESC [ ? 0 u. The keyboard flags are clear."
          (t::inline-text (t::exchange-row-inlines answer)))
      (is equal '((:code "ESC [ ? 0 u") " " (:span (:class "meaning") "The keyboard flags are clear."))
          (t::exchange-row-inlines answer :html t)))
    (is equal "FF 1 0" (t::compact-parameter-digits "FF 1 0"))))

(define-test guide-page-order-and-links
  :parent "guide"
  (with-results-directory (root)
    (let* ((catalog (report-catalog)))
      (site-fixture root catalog)
      (guide-fixture-data catalog)
      (let* ((cards (t::current-scorecards catalog root))
             (t::*site-root* root)
             (t::*site-files* (make-hash-table :test 'equal))
             (t::*site-media-names* (make-hash-table :test 'equal))
             (location '("library" "compare"))
             (document (t::compare-document catalog cards "dec-vt102"
                                            :library-directory (merge-pathnames "library/" root)))
             (page (t::site-page document location "abc1234" :current :library))
             (markdown (t::render-markdown document location))
             (order (guide-positions page "<h1>" "class=\"page-nav\"" "id=\"about\"" "Fixture history."
                                     "Fixture problem." "id=\"behaviours\"" "id=\"results\"" "<table")))
        (true (every #'identity order) "~S" order)
        (is equal (sort (copy-list order) #'<) order)
        (true (search "<details id=\"from-ecma-48\"><summary><h3>From ECMA-48" page))
        (true (search (format nil "<a id=\"from-ecma-48\"></a>~%~%<details>") markdown))
        (true (search "<strong>VT102</strong><ul>" page))
        (true (search "<h2 id=\"about\">About</h2>" page))
        (true (search "id=\"b-ecma-48-cursor-cup\"" page))
        (true (search "Fixture use." page))
        (true (search "href=\"https://example.org/manual\"" page))
        (true (search "src=\"../ecma-48/cursor/cup/exemplar.png\"" page))
        (true (search "<label><input type=\"checkbox\"> Enlarge image</label></figcaption><div class=\"capture-frame\">" page))
        (false (search "Enlarge image" markdown))
        (true (search "![Correct result for “Fixture cursor jump”](../ecma-48/cursor/cup/exemplar.png)" markdown))
        (true (search "](../ecma-48/cursor/cup/README.md)" markdown))
        (loop for start = (search "href=\"#" page) then (search "href=\"#" page :start2 (1+ start))
              while start
              do (let ((anchor (subseq page (+ start 7) (position #\" page :start (+ start 7)))))
                   (is = 1 (site-count-substrings (format nil "id=\"~A\"" anchor) page) "~A" anchor)))
        (loop for start = (search "<img " page) then (search "<img " page :start2 (1+ start))
              while start
              do (true (search "loading=\"lazy\"" page :start2 start :end2 (position #\> page :start start))))))))

(define-test guide-keeps-markdown-results-in-place
  :parent "guide"
  (with-results-directory (root)
    (let ((catalog (report-catalog)))
      (site-fixture root catalog)
      (guide-fixture-data catalog)
      (let* ((resolved (resolved-entry catalog "ecma-48" "ecma-48/cursor/cup"))
             (location '("library" "compare"))
             (blocks (t::guide-group-blocks catalog nil "ecma-48" (list "ecma-48" resolved)
                                            (merge-pathnames "library/" root)
                                            (t::make-id-table) (t::make-id-table)))
             (doc (t::make-document :blocks (append blocks '((:heading 2 ("Results") :id "results")))))
             (html (t::render-html-body doc location))
             (markdown (t::render-markdown doc location)))
        (true (apply #'< (guide-positions markdown "<a id=\"from-ecma-48\"></a>"
                                          "<details><summary>ECMA-48 · 1 behaviour with examples</summary>"
                                          "id=\"b-ecma-48-cursor-cup\"" "exemplar.png" "</details>" "id=\"results\"")))
        (false (search "<details" html))
        (true (apply #'< (guide-positions html "<h3 id=\"from-ecma-48\">Defined in "
                                          "id=\"b-ecma-48-cursor-cup\"" "exemplar.png" "id=\"results\"")))))))

(define-test guide-uses-only-captures-that-passed
  :parent "guide"
  (with-results-directory (root)
    (let ((catalog (report-catalog)))
      (site-fixture root catalog)
      (guide-fixture-data catalog)
      (let* ((cards (t::current-scorecards catalog root))
             (library (merge-pathnames "library/" root))
             (resolved (resolved-entry catalog "dec-vt102" "ecma-48/cursor/cup"))
             (exemplar (merge-pathnames "ecma-48/cursor/cup/exemplar.lisp" library)))
        (flet ((picture () (first (t::guide-pictures catalog cards resolved library))))
          (is equal '(:exemplar "ecma-48/cursor/cup" nil "exemplar.png") (second (picture)))
          (t::write-data-forms '((t::exemplar :behaviour "ecma-48/cursor/cup" :system :xterm-102 :run "r"
                                  :test "ecma-48/cursor/cup#demo" :outcome :fail
                                  :evidence ((:kind :png :path "exemplar.png"))))
                               exemplar)
          (false (equal :exemplar (first (second (picture)))) "a failed exemplar is not shown as correct")
          (dolist (extra '((:test "ecma-48/cursor/cup#positions")
                           (:test "ecma-48/cursor/cup#demo" :override-in :dec-vt102)
                           (:test "ecma-48/cursor/cup#demo" :behaviour "ecma-48/reports/cpr-reply")))
            (t::write-data-forms
             (list (append '(t::exemplar :system :xterm-102 :run "r" :outcome :pass)
                           extra (unless (getf extra :behaviour) '(:behaviour "ecma-48/cursor/cup"))
                           '(:evidence ((:kind :png :path "exemplar.png")))))
             exemplar)
            (false (equal :exemplar (first (second (picture)))) "the passing case must match the caption"))
          (delete-file exemplar)
          (let ((drawn (t::guide-test-illustration catalog resolved)))
            (is eq :exchange (first drawn))
            (is equal '(:strong "Illustration.") (first (third drawn)))))))))

(define-test guide-passing-demo-from-original-run
  :parent "guide"
  (let* ((catalog (report-catalog))
         (id "ecma-48/cursor/cup")
         (resolved (resolved-entry catalog "dec-vt102" id))
         (demo (t::make-result :test-id "ecma-48/cursor/cup#demo" :behaviour-id id :outcome :pass
                               :evidence '((:kind :png :path "demo.png"))))
         (positions (t::make-result :test-id "ecma-48/cursor/cup#positions" :behaviour-id id :outcome :pass
                                    :evidence '((:kind :png :path "positions.png"))))
         (entry (list :id id :results (list positions demo) :status :verified :outcome :pass
                      :source (list :case-sources (list (cons (t::result-test-id demo)
                                                              '(:directory "results/earlier/"))))))
         (run (t::make-run :subject "xterm-102" :backend :tty))
         (scored (list :score (list :behaviours (list entry)) :run run :directory "results/newer/"))
         (cards (list (list :rows (list (cons id scored))))))
    (flet ((picture () (first (t::guide-terminal-pictures catalog cards resolved "A box" nil))))
      (is equal '(:evidence "results/earlier/" "demo.png") (second (picture)))
      (setf (t::result-outcome demo) :fail)
      (false (picture))
      (setf (t::result-outcome demo) :pass (getf entry :outcome) :unobservable)
      (false (picture))
      (setf (getf entry :outcome) :pass (t::run-backend run) :common-term-engine)
      (false (picture)))))

(define-test guide-avoids-known-rendering-discrepancies
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (id "dec-vt100/lines/decdhl-halves-line-width")
         (resolved (resolved-entry catalog "dec-vt100" id))
         (demo (t::make-result :test-id (concatenate 'string id "#demo") :behaviour-id id :outcome :pass
                               :evidence '((:kind :png :path "right-edge.png"))))
         (entry (list :id id :results (list demo) :status :verified :outcome :pass))
         (run (t::make-run :subject "terminal-simulator-vt100" :backend :tty))
         (scored (list :score (list :behaviours (list entry)) :run run :directory "results/paired/"))
         (cards (list (list :rows (list (cons id scored))))))
    (true (t::guide-display-discrepancy-p (t::exemplar-system-id (t::behaviour-exemplar
                                                                 (t::resolved-behaviour resolved))) id))
    (false (t::guide-terminal-pictures catalog cards resolved "Big Z" nil))
    (setf (t::run-subject run) "common-term")
    (true (t::guide-terminal-pictures catalog cards resolved "Big Z" nil))
    (setf (t::run-backend run) :common-term-engine)
    (false (t::guide-terminal-pictures catalog cards resolved "Big Z" nil))
    (false (t::guide-display-discrepancy-p "terminal-simulator-vt100" "dec-vt100/lines/decdwl-halves-line-width"))))

(define-test guide-shows-only-the-finished-rgb-screen-alongside-its-key
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (id "kitty-graphics-protocol/graphics/opaque-rgb-placement")
         (resolved (resolved-entry catalog "kitty-graphics-protocol" id))
         (test (concatenate 'string id "#demo"))
         (frames (loop for name in '("placement-checkpoint" "rgb-reference" "rgb-proof" "rgb-blocks")
                       collect (list :kind :png :path (format nil "~A.png" (t::file-name-safe (t::evidence-stem test name))))))
         (demo (t::make-result :test-id test :behaviour-id id :outcome :pass
                               :observed '(:rgb-placement) :evidence frames))
         (entry (list :id id :results (list demo) :status :verified :outcome :pass))
         (run (t::make-run :subject "kitty" :backend :tty))
         (scored (list :score (list :behaviours (list entry)) :run run :directory "results/paired/"))
         (cards (list (list :rows (list (cons id scored))))))
    (let ((blocks (t::guide-pictures catalog cards resolved nil)))
      (is equal '(:screen :image) (mapcar #'first blocks))
      (is equal (getf (fourth frames) :path) (third (second (second blocks)))))
    (setf (t::result-evidence demo) (butlast frames))
    (let ((blocks (t::guide-pictures catalog cards resolved nil)))
      (is equal '(:screen) (mapcar #'first blocks))
      (true (search "Column 30" (t::render-markdown-block (first blocks) #'identity))))))

(define-test guide-keeps-named-views-together
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (id "dec-vt520/rendering/decscusr-selects-visible-shape")
         (resolved (resolved-entry catalog "dec-vt520" id))
         (block '(:kind :png :path "block.png" :repeat (:snapshot "block")))
         (line '(:kind :png :path "underline.png" :repeat (:snapshot "underline")))
         (demo (t::make-result :test-id (concatenate 'string id "#demo") :behaviour-id id :outcome :pass
                               :evidence (list line block)))
         (entry (list :id id :results (list demo) :status :verified :outcome :pass))
         (run (t::make-run :subject "xterm-520" :backend :tty))
         (scored (list :score (list :behaviours (list entry)) :run run :directory "results/paired/"))
         (cards (list (list :rows (list (cons id scored))))))
    (flet ((frames () (t::guide-terminal-pictures catalog cards resolved "Cursor" nil)))
      (let ((all (frames)))
        (is equal '((:evidence "results/paired/" "block.png") (:evidence "results/paired/" "underline.png"))
            (mapcar #'second all))
        (is equal '("Cursor (block)" "Cursor (underline)") (mapcar #'third all))
        (true (search "2. Underline" (t::inline-text (getf (cdddr (second all)) :caption)))))
      (setf (t::result-evidence demo) (list block))
      (false (frames))
      (setf (t::result-evidence demo) (list line line))
      (false (frames))))
  (let* ((catalog (t::load-catalog))
         (resolved (resolved-entry catalog "synchronized-output-2026"
                                   "synchronized-output-2026/rendering/sync-holds-until-explicit-release"))
         (block (first (t::guide-pictures catalog nil resolved nil)))
         (page (t::render-html-block block #'identity)))
    (is eq :screen (first block))
    (is = 2 (site-count-substrings ">WAIT</span>" page))
    (is = 1 (site-count-substrings ">DONE</span>" page))))

(define-test guide-links-to-every-page-of-the-same-tests
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (id "dec-vt52/cursor/cursor-moves-stop-at-edges")
         (entry (resolved-entry catalog "dec-vt52" id))
         (tests (loop for case in (t::resolved-tests entry)
                      collect (t::matrix-test (t::ttest-case-id case) "g" entry :missing nil nil)))
         (t::*tests-per-comparison* 2))
    (true (> (length tests) 2))
    (dolist (standard '("dec-vt52" "dec-vt100"))
      (let* ((rows (loop for name in '("foot" "kitty")
                         collect (list :subject name :standard standard :tests tests)))
             (links (reverse (gethash (t::guide-behaviour-anchor entry) (t::guide-chart-links rows)))))
        (is = (ceiling (length tests) 2) (length links))
        (loop for link in links for page from 1 for start from 0 by 2
              for suffix = (t::comparison-test-suffix (t::comparison-test-key (nth start tests)))
              do (is equal (list :by-test standard page (concatenate 'string "c-" suffix)) (second link)))
        (is equal "Compare terminals on 2 tests" (third (first links)))))))

(define-test guide-separates-behaviours-that-apply-nowhere
  :parent "guide"
  (let* ((catalog (t::load-catalog))
         (entries (t::effective-behaviours catalog "telnet-nvt"))
         (inherited (remove "telnet-nvt" entries :key #'t::guide-behaviour-origin :test #'equal))
         (tests (loop for entry in entries
                      append (loop for case in (t::resolved-tests entry)
                                   collect (t::matrix-test (t::ttest-case-id case) "g" entry
                                                           (if (member entry inherited) :inapplicable :missing)
                                                           nil nil))))
         (unused (count :inapplicable tests :key #'t::matrix-test-state))
         (used (- (length tests) unused))
         (row (list :subject "plink-telnet" :standard "telnet-nvt" :tests tests :selected (length tests)
                    :inapplicable unused :executed used :passed used :shared 0 :unobserved 0 :prerequisite 0
                    :missing 0 :error 0 :not-applicable 0 :failed 0 :unsupported 0 :unobservable 0 :refused 0 :visual 0))
         (cards (list (list :run (t::make-run :id "r" :subject "plink-telnet" :standard-id "telnet-nvt")
                            :matrix-survey (list row)))))
    (true inherited)
    (multiple-value-bind (tested excluded) (t::guide-behaviours catalog cards "telnet-nvt")
      (is = (length inherited) (length excluded))
      (is = (- (length entries) (length inherited)) (length tested)))
    (let ((page (t::render-html-body (t::compare-document catalog cards "telnet-nvt") '("library" "compare"))))
      (true (search "id=\"not-tested\"" page))
      (true (search " for 1 client</span>" page))
      (true (search "Compare clients on 2 tests" page))
      (true (search "Select a client for its results" page))
      (true (search ">Client</th>" page))
      (false (search "Compare terminals" page))
      (true (search "<h4 id=\"from-telnet-nvt-area-input\">Input</h4>" page))
      (true (search "<h5 id=\"b-telnet-nvt-input-return-sends-nvt-newline\"" page))
      (is = (- (length entries) (length inherited)) (site-count-substrings "telnet-nvt/_tests-1.html#c-" page))
      (true (search "carry the connection" page))
      (is < (search "id=\"results\"" page) (search "id=\"not-tested\"" page)))))

(define-test guide-animations-load-lazily
  :parent "guide"
  (with-results-directory (root)
    (let ((file (merge-pathnames "frame.svg" root)))
      (t::write-text-file file "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"816\" height=\"496\"></svg>")
      (is equal '(816 496) (t::picture-size file))
      (t::write-text-file file "<svg width=\"100%\" height=\"496\"></svg>")
      (false (t::picture-size file))
      (t::write-text-file file "<svg height=\"42\"><rect width=\"500\"/></svg>")
      (false (t::picture-size file))))
  (let ((html (t::render-html-block '(:image "a.gif" "blink" :poster "a.png" :size (640 384) :enlarge t) #'identity)))
    (is = 1 (site-count-substrings "Enlarge image" html))
    (true (search "<details class=\"motion-play\"><summary>Play the animation</summary>" html))
    (is = 3 (site-count-substrings "loading=\"lazy\"" html))
    (is = 3 (site-count-substrings "width=\"640\" height=\"384\"" html))))

(define-test guide-draws-every-behaviour-without-a-capture
  :parent "guide"
  (let ((catalog (t::load-catalog)) (seen (make-hash-table :test 'equal)))
    (dolist (target (loop for (nil . ids) in t::*comparison-sections* append ids))
      (dolist (resolved (t::effective-behaviours catalog target))
        (let ((id (t::behaviour-id (t::resolved-behaviour resolved))))
          (unless (gethash id seen)
            (setf (gethash id seen) t)
            (let* ((block (first (t::guide-pictures catalog nil resolved nil)))
                   (html (and block (t::render-html-block block #'identity))))
              (true (member (first block) '(:screen :exchange)) "~A has a drawing without evidence" id)
              (true block "~A can be drawn" id)
              (when (eq :exchange (first block))
                (true (search "<svg " html) "~A" id)
                (false (svg-ratio-p html) "~A" id)))))))
    (let* ((resolved (resolved-entry catalog "kitty-keyboard-protocol" "kitty-keyboard-protocol/keyboard/repeat-event"))
           (rows (second (t::guide-test-illustration catalog resolved))))
      (is equal '("ESC [ 2 7 u" "ESC [ 2 7 ; 1 : 2 u" "ESC [ 2 7 ; 1 : 3 u")
          (loop for row in rows when (equal "Terminal sends" (first row)) collect (second row)))
      (is equal "One of the accepted encodings" (third (car (last rows))))
      (true (find "Person holds down" rows :key #'first :test #'equal)))))

(defun svg-ratio-p (html)
  (loop for name in '(" x=\"" " y=\"" " x1=\"" " x2=\"" " y1=\"" " y2=\"" " cx=\"" " cy=\"" "viewBox=\"")
        thereis (loop for start = (search name html) then (search name html :start2 (1+ start))
                      while start
                      thereis (let ((value (+ start (length name))))
                                (find #\/ html :start value :end (position #\" html :start value))))))
