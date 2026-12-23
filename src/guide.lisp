(in-package #:ttest)

(defvar *guide-data* (make-hash-table :test #'eq :weakness :key :synchronized t))

(defstruct guide-data
  (guides (make-id-table))
  (uses (make-id-table))
  (illustrations (make-id-table)))

(defun guide-form-p (form name)
  (and (consp form) (symbolp (first form)) (string= name (symbol-name (first form)))))

(defun check-guide-text (value file form)
  (unless (and (stringp value) (plusp (length value)))
    (data-fail file form "expected a nonempty string, got ~S" value)))

(defun read-guides (path catalog)
  (let ((table (make-id-table)))
    (dolist (form (read-data-file path) table)
      (unless (guide-form-p form "GUIDE") (data-fail path form "expected a GUIDE form"))
      (let* ((guide (check-plist (rest form) '(:id :lede :history :problem :today :further :excluded) path form))
             (id (getf guide :id)))
        (require-keys guide '(:id :lede :history :problem :today :further) path form)
        (unless (gethash id (catalog-standards catalog)) (data-fail path form "unknown standard ~S" id))
        (when (gethash id table) (data-fail path form "a second guide for ~A" id))
        (dolist (text (list* (getf guide :lede) (getf guide :today)
                             (append (getf guide :history) (getf guide :problem) (reduce #'append (getf guide :further)))))
          (check-guide-text text path form))
        (loop for (nil url) in (getf guide :further)
              unless (uiop:string-prefix-p "https://" url)
                do (data-fail path form "expected an https link, got ~S" url))
        (setf (gethash id table) guide)))))

(defun check-guide-behaviour (catalog id file form)
  (unless (gethash id (catalog-behaviours catalog))
    (data-fail file form "unknown behaviour ~S" id)))

(defun read-behaviour-uses (path catalog)
  (let ((table (make-hash-table :test 'equal)))
    (dolist (form (read-data-file path) table)
      (unless (guide-form-p form "USES") (data-fail path form "expected a USES form"))
      (loop for (suffix . more) in (cddr form)
            for id = (concatenate 'string (second form) suffix)
            for in = (and (consp (first more)) (second (first more)))
            for text = (if in (second more) (first more))
            for key = (cons id in)
            do (check-guide-behaviour catalog id path form)
               (when (and in (not (find-override catalog id in)))
                 (data-fail path form "~A has no version of its own in ~A" id in))
               (check-guide-text text path form)
               (when (gethash key table) (data-fail path form "a second use for ~A" key))
               (setf (gethash key table) text)))))

(defun read-illustrations (path catalog)
  (let ((table (make-id-table)))
    (dolist (form (read-data-file path) table)
      (unless (guide-form-p form "ILLUSTRATION") (data-fail path form "expected an ILLUSTRATION form"))
      (let ((id (second form))
            (illustration (check-plist (cddr form) '(:screen :exchange :caption :see :legend) path form)))
        (check-guide-behaviour catalog id path form)
        (check-guide-text (getf illustration :caption) path form)
        (unless (exactly-one-p (getf illustration :screen) (getf illustration :exchange))
          (data-fail path form "expected either :screen or :exchange"))
        (when (gethash id table) (data-fail path form "a second illustration for ~A" id))
        (setf (gethash id table) illustration)))))

(defun exactly-one-p (left right)
  (if left (not right) (and right t)))

(defun catalog-guide-data (catalog)
  (multiple-value-bind (data cached) (gethash catalog *guide-data*)
    (if cached
        data
        (setf (gethash catalog *guide-data*)
              (let ((data (make-guide-data)) (root (catalog-root catalog)))
                (flet ((file (name)
                         (and root (probe-file (merge-pathnames (format nil "standards/~A.lisp" name) root)))))
                  (let ((guides (file "guides")) (uses (file "uses")) (illustrations (file "illustrations")))
                    (when guides (setf (guide-data-guides data) (read-guides guides catalog)))
                    (when uses (setf (guide-data-uses data) (read-behaviour-uses uses catalog)))
                    (when illustrations
                      (setf (guide-data-illustrations data) (read-illustrations illustrations catalog)))))
                data)))))

(defun behaviour-use (catalog id in)
  (let ((uses (guide-data-uses (catalog-guide-data catalog))))
    (or (and in (gethash (cons id in) uses)) (gethash (cons id nil) uses))))

;; Tested behaviours and where they come from.

(defun guide-behaviours (catalog cards standard-id)
  "Return the behaviours tested on some terminal, then those that apply to none."
  (let ((applies (make-hash-table :test 'equal)) (found '()))
    (flet ((add (resolved applicable)
             (let ((key (cons (behaviour-id (resolved-behaviour resolved)) (resolved-overridden-in resolved))))
               (unless (nth-value 1 (gethash key applies))
                 (push (cons key resolved) found))
               (when applicable (setf (gethash key applies) t))
               (unless (nth-value 1 (gethash key applies)) (setf (gethash key applies) nil)))))
      (dolist (row (comparison-survey cards))
        (when (equal standard-id (getf row :standard))
          (dolist (test (getf row :tests))
            (add (matrix-test-entry test) (not (eq :excluded (test-section test)))))))
      (let ((projection (nth-value 1 (standard-role catalog standard-id))))
        (dolist (card (compare-columns cards standard-id))
          (dolist (resolved (compare-selection catalog card projection))
            (add resolved (not (nth-value 1 (gethash (cons (behaviour-id (resolved-behaviour resolved))
                                                            (resolved-overridden-in resolved))
                                                      applies))))))))
    (loop for (key . resolved) in (nreverse found)
          if (gethash key applies) collect resolved into tested
          else collect resolved into excluded
          finally (return (values tested excluded)))))

(defun guide-behaviour-origin (resolved)
  (or (resolved-overridden-in resolved)
      (first (split-path (behaviour-id (resolved-behaviour resolved))))))

(defun guide-behaviour-area (resolved)
  (or (second (split-path (behaviour-id (resolved-behaviour resolved)))) ""))

(defun guide-groups (catalog standard-id behaviours)
  (let ((groups (make-id-table)))
    (dolist (resolved behaviours)
      (push resolved (gethash (guide-behaviour-origin resolved) groups)))
    (sort (loop for origin being the hash-keys of groups using (hash-value members)
                collect (cons origin (stable-sort (nreverse members) #'string< :key #'guide-behaviour-area)))
          (lambda (left right)
            (and (not (equal right standard-id))
                 (or (equal left standard-id)
                     (< (standard-rank catalog left) (standard-rank catalog right)))))
          :key #'car)))

(defparameter *guide-area-names*
  '(("sgr" . "Text styles") ("winops" . "Window operations") ("charset" . "Character sets") ("alt-screen" . "Alternate screen")
    ("edit" . "Editing") ("erase" . "Erasing") ("wrap" . "Line wrapping") ("scroll" . "Scrolling")
    ("rendering" . "Rendering") ("level" . "Conformance level") ("designation" . "Designating character sets")
    ("invocation" . "Invoking character sets") ("lines" . "Line size") ("tabs" . "Tab stops")
    ("controls" . "Control characters") ("parser" . "Escape parsing") ("width" . "Cell width")
    ("cells" . "Hyperlinked cells") ("geometry" . "Page and screen size") ("printer" . "Printer port")
    ("rectangles" . "Rectangular areas") ("checksum" . "Checksums")))

(defun guide-area-name (area)
  (or (cdr (assoc area *guide-area-names* :test #'string=))
      (if (string= area "") "General"
          (let ((words (substitute #\Space #\- area)))
            (concatenate 'string (string-upcase (subseq words 0 1)) (subseq words 1))))))

(defun guide-behaviour-anchor (resolved)
  (format nil "b-~A~@[-in-~A~]" (behaviour-anchor (behaviour-id (resolved-behaviour resolved)))
          (resolved-overridden-in resolved)))

(defun guide-behaviour-target (resolved)
  (list :behaviour (behaviour-id (resolved-behaviour resolved))
        (and (resolved-overridden-in resolved) (override-anchor (resolved-overridden-in resolved)))))

(defun guide-group-anchor (origin)
  (concatenate 'string "from-" origin))

(defun guide-index-block (members target)
  (let ((areas (remove-duplicates (mapcar #'guide-behaviour-area members) :test #'string= :from-end t)))
    (list :list
          (loop for area in areas
                collect (inlines (list :strong (guide-area-name area)) " "
                                 (join-inlines
                                  (loop for resolved in members
                                        when (string= area (guide-behaviour-area resolved))
                                          collect (list :link (funcall target resolved) (compare-row-title resolved)))
                                  " · "))))))

;; A picture of the correct result. A capture counts only when its own test
;; passed. Everything else is drawn and labelled as an illustration.

(defun guide-behaviour-override (catalog resolved)
  (and (resolved-overridden-in resolved)
       (find-override catalog (behaviour-id (resolved-behaviour resolved)) (resolved-overridden-in resolved))))

(defun guide-tests (catalog resolved)
  (let ((override (guide-behaviour-override catalog resolved)))
    (or (and override (override-tests override)) (behaviour-tests (resolved-behaviour resolved))
        (resolved-tests resolved))))

(defun guide-demo-test (catalog resolved)
  (let ((tests (guide-tests catalog resolved)))
    (or (find :demo tests :key #'ttest-case-slug) (find-if #'demo-test-p tests) (first tests))))

(defun guide-picture-test-ids (catalog resolved)
  "The description beside a picture is written for the demo when there is one."
  (let* ((tests (guide-tests catalog resolved))
         (demo (find :demo tests :key #'ttest-case-slug)))
    (mapcar #'ttest-case-id (if demo (list demo) (remove-if-not #'demo-test-p tests)))))

(defun guide-needs-animation-p (catalog resolved)
  (animated-demo-test (resolved-behaviour resolved) (guide-behaviour-override catalog resolved)))

(defun guide-picture-item (items animated)
  (find-if (lambda (item)
             (if animated (verified-animation-p item) (member (getf item :kind) *picture-evidence-kinds*)))
           items))

(defun guide-demo-snapshots (catalog resolved)
  (let ((demo (guide-demo-test catalog resolved)))
    (when demo (remove-if-not #'snapshot-step-p (case-steps demo)))))

(defun guide-snapshot-items (items snapshots animated)
  "Keep the named views of a demonstration together, in the order the test
requests them. Never complete a partial series with another recording."
  (cond ((not (rest snapshots))
         (let ((item (guide-picture-item items animated)))
           (when item (list item))))
        ;; A change detector cannot certify a held, intentionally still frame.
        ;; Use the illustration for the synchronized-output sequence.
        ((not animated)
         (loop for step in snapshots
               for name = (getf (rest step) :name)
               for item = (and name
                               (find-if (lambda (candidate)
                                          (and (member (getf candidate :kind) '(:png :svg))
                                               (equal name (getf (getf candidate :repeat) :snapshot))))
                                        items))
               unless item return nil
               collect item))))

(defun grid-svg-size (header)
  ;; WRITE-GRID-SVG writes both pixel dimensions on the opening tag.
  ;; Ignore other formats, including lengths expressed as percentages.
  (let ((end (or (position #\> header) (length header))))
    (flet ((dimension (key)
             (let* ((at (search key header :end2 end))
                    (start (and at (+ at (length key))))
                    (stop (and start (position #\" header :start start :end end))))
               (when (and stop (< start stop) (every #'digit-char-p (subseq header start stop)))
                 (parse-integer header :start start :end stop)))))
      (let ((width (dimension " width=\"")) (height (dimension " height=\"")))
        (when (and (plusp (or width 0)) (plusp (or height 0))) (list width height))))))

;; The size keeps the page from moving under a deep link while pictures load.
(defun picture-size (path)
  (let ((path (and path (probe-file path))))
    (when path
      (with-open-file (stream path :element-type '(unsigned-byte 8))
        (let* ((head (make-array 128 :element-type '(unsigned-byte 8) :initial-element 0))
               (length (read-sequence head stream)))
          (flet ((starts (&rest octets) (equalp octets (coerce (subseq head 0 (length octets)) 'list)))
                 (number (&rest indexes) (reduce (lambda (sum index) (+ (* 256 sum) (aref head index)))
                                                 indexes :initial-value 0)))
            (cond ((and (>= length 24) (starts 137 80 78 71 13 10 26 10))
                   (list (number 16 17 18 19) (number 20 21 22 23)))
                  ((starts 60 115 118 103 32)
                   (grid-svg-size (map 'string #'code-char (subseq head 0 length))))
                  ((and (>= length 10) (starts 71 73 70 56))
                   (list (number 7 6) (number 9 8))))))))))

(defun guide-picture-block (item target poster alt caption directory)
  (append (list :image target alt :caption caption :enlarge t
                :size (and directory
                           (picture-size (merge-pathnames (uiop:parse-unix-namestring (getf item :path)) directory))))
          (and (eq :gif (getf item :kind)) poster (list :poster poster))))

(defun guide-capture-caption (item name &optional stand-in)
  (inlines (if (eq :svg (getf item :kind))
               "Drawn from screen cells recorded by "
               (if stand-in "Passing demo with " "Passing demo on "))
           (list :strong name)
           (if stand-in " as a stand-in." ".")))

(defun guide-display-discrepancy-p (subject id)
  ;; Each declaration documents a VT100 cursor check that passes even
  ;; though the simulator misdraws the right edge. Leave the recordings
  ;; in the library, but never use them to illustrate a correct screen.
  (and (equal subject "terminal-simulator-vt100")
       (member id '("dec-vt100/lines/decdhl-halves-line-width"
                    "dec-vt100/tabs/ht-stops-at-last-column"
                    "dec-vt100/modes/deccolm-selects-column-count") :test #'equal)))

(defun guide-exemplar-picture (catalog resolved library-directory alt)
  (let* ((behaviour (resolved-behaviour resolved))
         (id (behaviour-id behaviour))
         (in (resolved-overridden-in resolved))
         (spec (getf (plain-fields behaviour (guide-behaviour-override catalog resolved)) :exemplar))
         (provenance (and library-directory (not (getf spec :gap))
                          (read-exemplar-provenance library-directory id in)))
         ;; A different passing case may draw just one glyph while the
         ;; demonstration and its caption describe several rows.
         (item (and (eq :pass (getf provenance :outcome))
                    ;; An exemplar is a single view.
                    (not (rest (guide-demo-snapshots catalog resolved)))
                    (equal id (getf provenance :behaviour))
                    (equal in (and (getf provenance :override-in) (catalog-id (getf provenance :override-in))))
                    (member (getf provenance :test) (guide-picture-test-ids catalog resolved) :test #'equal)
                    (equal (exemplar-system-id spec) (exemplar-system-id provenance))
                    (not (guide-display-discrepancy-p (exemplar-system-id provenance) id))
                    (guide-picture-item (getf provenance :evidence) (guide-needs-animation-p catalog resolved)))))
    (when item
      (guide-picture-block item (list :exemplar id in (getf item :path))
                           (and (getf item :poster) (list :exemplar id in (getf item :poster)))
                           alt
                           (guide-capture-caption item (subject-plain-name catalog (exemplar-system-id provenance))
                                                  (exemplar-stand-in spec))
                           (merge-pathnames (uiop:parse-unix-namestring (exemplar-subdirectory id in))
                                            library-directory)))))

(defun guide-scored-runs (cards id)
  (loop for card in cards
        for row = (cdr (assoc id (getf card :rows) :test #'equal))
        when row collect row))

(defun guide-passing-pictures (catalog cards resolved)
  (let ((id (behaviour-id (resolved-behaviour resolved)))
        (animated (guide-needs-animation-p catalog resolved))
        (snapshots (guide-demo-snapshots catalog resolved))
        (shown (guide-picture-test-ids catalog resolved)))
    (loop for (scored . entry) in (behaviour-run-rows id (guide-scored-runs cards id))
          for run = (getf scored :run)
          when (and (eq :pass (counted-entry-outcome entry))
                    (not (eq :common-term-engine (run-backend run)))
                    (not (guide-display-discrepancy-p (run-subject run) id))
                    (equal (resolved-overridden-in resolved) (getf entry :overridden-in)))
            append (loop for result in (getf entry :results)
                         for items = (and (eq :pass (result-outcome result))
                                          (member (result-test-id result) shown :test #'string=)
                                          ;; A placement checkpoint can still be blank. The
                                          ;; presentation frame is verified after rendering.
                                          (if (rgb-placement-case-p (result-test-id result))
                                              (presentation-evidence result)
                                              (loop for (nil . item) in (evidence-items (list result))
                                                    unless (glyph-hidden-frame-p result item) collect item)))
                         for frames = (and items (guide-snapshot-items items snapshots animated))
                         when frames
                           collect (list (run-subject run) frames
                                         (getf (or (case-source entry result) scored) :directory))))))

(defparameter *guide-capture-order* '("xterm" "kitty" "foot" "wezterm" "ghostty" "alacritty"))

(defun guide-capture-rank (picture)
  (destructuring-bind (subject frames directory) picture
    (declare (ignore directory))
    (+ (if (eq :svg (getf (first frames) :kind)) 100 0)
       (or (position subject *guide-capture-order* :test #'string=) (length *guide-capture-order*)))))

(defun guide-terminal-pictures (catalog cards resolved alt library-directory)
  (let ((picture (first (sort (guide-passing-pictures catalog cards resolved)
                              (lambda (left right)
                                (let ((a (guide-capture-rank left)) (b (guide-capture-rank right)))
                                  (if (= a b) (string< (first left) (first right)) (< a b))))))))
    (when picture
      (destructuring-bind (subject frames directory) picture
        (let ((root (and library-directory directory
                         (merge-pathnames (uiop:parse-unix-namestring directory)
                                          (uiop:pathname-parent-directory-pathname library-directory)))))
          (loop for item in frames for i from 1
                for name = (and (rest frames) (getf (getf item :repeat) :snapshot))
                for label = (and name (format nil "~D. ~A" i (string-capitalize name)))
                collect (guide-picture-block
                         item (evidence-target directory item)
                         (and (getf item :poster) (list :evidence directory (getf item :poster)))
                         (if label (format nil "~A (~A)" alt name) alt)
                         (inlines (and label (list :strong label)) (and label ". ")
                                  (guide-capture-caption item (subject-plain-name catalog subject)))
                         root)))))))

(defun guide-key-name (key)
  (let ((name (symbol-name key)))
    (cond ((uiop:string-prefix-p "KP-" name) (format nil "keypad ~A" (string-capitalize (subseq name 3))))
          ((uiop:string-prefix-p "DIGIT-" name) (subseq name 6))
          (t (string-capitalize (substitute #\Space #\- name))))))

(defun guide-chord-name (key mods)
  (format nil "~{~A + ~}~A"
          (mapcar (lambda (mod) (if (eq mod :control) "Ctrl" (string-capitalize (substitute #\Space #\- (symbol-name mod)))))
                  mods)
          (guide-key-name key)))

(defun guide-place-text (place)
  (if (eq :pixel (first place))
      (format nil "pixel ~D, ~D" (second place) (third place))
      (position-text (second place) (third place))))

;; An exchange row holds who acts, the bytes sent and a description. Either
;; of the last two can be missing.
(defun guide-person-row (action)
  (destructuring-bind (kind &optional subject &rest options) action
    (ecase kind
      (:press
       (destructuring-bind (&key mods event locks) options
         (let ((chord (guide-chord-name subject mods)))
           (list (case event
                   (:tap "Person presses and releases")
                   ((:hold-on :hold-off) "Person holds down")
                   (:repeat "Person keeps holding")
                   (:release "Person releases")
                   (t "Person presses"))
                 nil
                 (format nil "~A~@[ with ~{~A~^ and ~} on~]" chord (mapcar #'guide-key-name locks))))))
      (:mouse
       (destructuring-bind (&key button at &allow-other-keys) options
         (list (case subject (:down "Person presses") (:up "Person releases") (:move "Person moves the pointer")
                 (:click "Person clicks")
                 (t "Person uses the mouse"))
               nil
               (format nil "~:[~;to ~]~@[~(~A~) mouse button at ~]~A" (eq subject :move) button (guide-place-text at)))))
      (:paste (list "Person pastes" nil (quoted-text subject)))
      (:focus (list "Person switches" nil (if (eq subject :out) "to another window" "back to this window")))
      (:resize (list "Person resizes" nil (format nil "the window to ~D rows by ~D columns" subject (first options)))))))

(defun guide-sequence-text (form)
  (case (first form)
    (:csi (format nil "ESC [ ~@[~A ~]~A" (and (plusp (length (second form))) (spaced-characters (second form)))
                  (third form)))
    (:esc (format nil "ESC ~A" (spaced-characters
                                (format nil "~{~A~}" (loop for part in (rest form) until (keywordp part) collect part)))))
    (:dcs (format nil "ESC P ~A ESC \\" (second form)))
    (:osc (format nil "ESC ] ~A ESC \\" (second form)))
    (:apc (format nil "ESC _ ~A ESC \\" (second form)))
    (t (sequence-text form))))

(defun guide-shown-command-p (form)
  (not (or (member (first form) '(:text :repeat :decscl))
           (and (eq :csi (first form)) (member (third form) '(#\H #\J))))))

(defun guide-keyboard-command (form)
  (cond ((equal form '(:csi "?1" #\l)) "Use normal cursor keys")
        ((equal form '(:csi "?1" #\h)) "Switch the cursor keys to application mode")
        ((equal form '(:csi "=0" #\u)) "Turn off the kitty keyboard extensions")
        ((equal form '(:csi "=1" #\u)) "Give ambiguous key presses distinct codes")
        ((equal form '(:csi "=8" #\u)) "Send an escape code for every key")))

(defun separate-reports (row)
  (let* ((bytes (second row)) (found (and bytes (search " + ESC" bytes))))
    (if found
        (cons (list (first row) (subseq bytes 0 found) nil)
              (separate-reports (list (first row) (subseq bytes (+ found 3)) (third row))))
        (list row))))

(defun guide-input-row (expectation repeats)
  ;; The demo illustrates kitty's own encoding. Other terminals can have
  ;; different reference bytes for the same legacy key in terminfo.
  (let* ((reference (and (eq :kitty-tap (first expectation)) (resolve-kitty-tap expectation t nil)))
         (expectation (cond (reference)
                            ((eq :escape-hold (first expectation)) (escape-hold-expectation (second expectation) repeats))
                            (t expectation))))
    ;; Illustrate one legal spelling when the same gesture has several
    ;; encodings. An optional notification needs both possible outcomes.
    (when (and (eq :one-of (first expectation))
               (every (lambda (choice) (and (eq :bytes (first choice)) (rest choice))) (rest expectation)))
      (let ((row (guide-input-row (second expectation) repeats)))
        (setf (third row) "One of the accepted encodings")
        (return-from guide-input-row row)))
    (case (first expectation)
      (:bytes (if (rest expectation)
                  (list "Terminal sends"
                        (escaped-input-octets (coerce (rest expectation) '(vector (unsigned-byte 8))))
                        (when reference "Kitty’s reference encoding"))
                  (list "Terminal sends" nil "nothing")))
      (:utf8 (list "Terminal sends" (second expectation) nil))
      (:reports (list "Terminal sends" (format nil "~{~A~^, then ~}" (mapcar #'human-pattern (rest expectation))) nil))
      (t (list "Terminal sends" nil (inline-text (input-expectation-inlines expectation)))))))

(defun guide-step-rows (step &optional (repeats 0))
  (case (first step)
    (:send (loop for form in (rest step)
                 when (guide-shown-command-p form)
                   collect (list "Program sends" (guide-sequence-text form) (guide-keyboard-command form))))
    (:input (let ((held (find :hold-on (rest step) :key (lambda (action) (and (eq :press (first action))
                                                                              (getf (cddr action) :event))))))
              (mapcan (lambda (action) (guide-step-rows action (if held 1 0))) (rest step))))
    ((:press :mouse :paste :focus :resize) (list (guide-person-row step)))
    (:expect-input (separate-reports (guide-input-row (second step) repeats)))
    (:expect-reply (list (list "Terminal answers" (human-pattern (second step)) nil)))
    (:expect-no-reply (list (list "Terminal answers" nil "nothing")))
    ((:expect-cursor :expect-grid :expect-mode :expect-status :expect-cursor-report)
     (list (list "Expected" nil
                 (inline-text (expectation-inlines
                               (cons (intern (subseq (symbol-name (first step)) (length "EXPECT-")) :keyword)
                                     (rest step)))))))))

(defun guide-width-sample-name (id)
  (case id
    (:u0000ad "a soft hyphen")
    (:u001100-001161-0011a8 "a Hangul syllable written as three separate letters")
    (:u000915-00094d-000937 "two Devanagari consonants joined by a virama")
    (:u000061-000301-000308 "a lower-case a followed by an acute accent and a diaeresis")
    (:u01f44d-01f3fb "a thumbs-up sign with a light skin tone")
    (:u000041 "a capital A")
    (:u01f1e6-01f1e7 "the regional indicator letters A and B")
    (:u00093b "a Devanagari vowel sign on its own")
    (:u00231a-00fe0e "a watch with a selector requesting text presentation")
    (:u002764-00fe0f "a heart with a selector requesting emoji presentation")
    (:u00ff21 "a fullwidth capital A")
    (:u01f469-00200d-01f4bb "a woman and a laptop linked by a zero-width joiner")))

(defun guide-width-illustration (catalog demo)
  ;; MEASURE-SAMPLE-WIDTH reads the position twice, then moves the cursor to
  ;; write the measurement. The cursor visible in the capture has moved on.
  (let* ((steps (and demo (case-steps demo)))
         (step (find :expect-width steps :key #'first)))
    (when step
      (let* ((id (getf (rest step) :sample))
             (sample (find-width-sample catalog id))
             (profile (getf (rest step) :profile :wcwidth-spec))
             (width (getf (width-profile-sample sample profile) :expected))
             (rightmost (max 12 (+ 10 width)))
             (cluster (member '(:expect-mode (:dec 2027) :set) steps :test #'equal)))
        (flet ((ruler (label column)
                 (cons label
                       (loop for n from 10 to rightmost
                             collect (if (= n column)
                                         (list :cursor (format nil "[~D]" n))
                                         (format nil " ~D~:[ ~;~]" n (= n rightmost)))))))
          (list :legend t
                :screen (list (ruler "Before  " 10) (ruler "After   " (+ 10 width)))
                :caption "Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result."
                :explain (format nil "~:[The program prints~;With mode 2027 on, the program prints~] ~A (~{U+~4,'0X~^ ~})."
                                 cluster (or (guide-width-sample-name id) "the sample") (getf sample :codepoints))
                :see (if (zerop width)
                         "The cursor stays in column 10."
                         (format nil "The cursor advances ~D cell~:P to column ~D." width (+ 10 width)))))))))

(defun exchange-setup-p (row next)
  (or (member (second row) '("ESC [ ? 2 5 l" "ESC [ ? 2 5 h") :test #'equal)
      (and (equal "ESC [ = 0 u" (second row)) next (uiop:string-prefix-p "ESC [ = " (or (second next) "")))))

(defun tidy-exchange (rows expected)
  "Leave out preparation and put presses that follow each other in one step."
  (let ((kept (or (loop for (row next) on rows unless (exchange-setup-p row next) collect row) rows))
        (merged '()))
    (dolist (row kept)
      (let ((last (first merged)))
        (cond ((not (equal (first last) (first row))) (push (copy-list row) merged))
              ((uiop:string-prefix-p "Person" (first row))
               (setf (third last) (format nil "~A, then ~A" (third last) (third row))))
              (t (push (copy-list row) merged)))))
    (let ((outcome (position "Program sends" merged :key #'first :test-not #'equal)))
      (if (and outcome (some (lambda (row) (not (uiop:string-prefix-p "P" (first row)))) merged))
          (setf merged (nthcdr outcome merged))
          (push (list "Result" nil expected) merged)))
    (nreverse merged)))

(defun guide-authored-row (row)
  (if (stringp row)
      row
      (flet ((part (part)
               (cond ((stringp part) part)
                     ((integerp part) (list :span '(:class "row-number") (format nil "~2D  " part)))
                     (t (list :span (list :class (string-downcase (symbol-name (first part)))) (second part))))))
        (mapcar #'part row))))

(defun guide-authored-illustration (illustration)
  (let ((caption (inlines '(:strong "Illustration.") " " (getf illustration :caption))))
    (if (getf illustration :screen)
        (list :screen (mapcar #'guide-authored-row (getf illustration :screen)) caption)
        (list :exchange (getf illustration :exchange) caption))))

(defun guide-test-illustration (catalog resolved)
  (let* ((test (guide-demo-test catalog resolved))
         (rows (when test (loop for step in (case-steps test) append (guide-step-rows step)))))
    (when rows
      ;; Keep the middle of the exchange. For resize tests this is the only
      ;; point where the terminal reports the new size before it is restored.
      (list :exchange (tidy-exchange rows (or (resolved-you-should-see resolved)
                                             (resolved-explain resolved) (compare-row-title resolved)))
            (inlines '(:strong "Illustration.")
                     " ESC stands for the escape byte (0x1B). Spaces separate the bytes.")))))

(defun guide-pictures (catalog cards resolved library-directory)
  "Return a list of picture blocks and the text describing the correct result."
  (let* ((title (compare-row-title resolved))
         (see (resolved-you-should-see resolved))
         (alt (format nil "Correct result for “~A”" title))
         (exemplar (guide-exemplar-picture catalog resolved library-directory alt))
         (capture (if exemplar (list exemplar)
                      (guide-terminal-pictures catalog cards resolved alt library-directory)))
         (illustration (or (guide-width-illustration catalog (guide-demo-test catalog resolved))
                           (gethash (behaviour-id (resolved-behaviour resolved))
                                    (guide-data-illustrations (catalog-guide-data catalog))))))
    (cond ((getf illustration :legend)
           (values (cons (guide-authored-illustration illustration) capture) (or (getf illustration :see) see)
                   (getf illustration :explain)))
          (capture (values capture see))
          (illustration (values (list (guide-authored-illustration illustration)) (or (getf illustration :see) see)))
          (t (let ((drawn (guide-test-illustration catalog resolved)))
               (values (when drawn (list drawn))
                       (unless (some (lambda (row) (member (first row) '("Result" "Terminal sends") :test #'equal))
                                     (second drawn))
                         see)))))))

(defun guide-chart-links (rows)
  ;; Link to the same rows as the per-terminal result pages, including
  ;; the continuation when the tests straddle two pages. These targets
  ;; belong to the current standard, unlike the shared pictures.
  (let ((links (make-id-table))
        (standard (getf (first rows) :standard))
        (lines (align-comparison-tests rows)))
    (flet ((key (line)
             (guide-behaviour-anchor (matrix-test-entry (compared-test-sample line)))))
      (loop while lines
            for line = (pop lines)
            for id = (key line)
            for page = (compared-test-page line)
            for count = 1
            do (loop while (and lines (= page (compared-test-page (first lines)))
                                (equal id (key (first lines))))
                     do (pop lines) (incf count))
               (push (list :link (list :by-test standard page (compared-test-chart-anchor line))
                           (if (gethash id links)
                               (format nil "Next ~D test~:P" count)
                               (format nil "Compare ~As on ~D test~:P" (comparison-subject-noun standard) count)))
                     (gethash id links))))
    links))

(defun guide-behaviour-blocks (catalog cards resolved library-directory pictures chart-links level)
  (let* ((id (behaviour-id (resolved-behaviour resolved)))
         (in (resolved-overridden-in resolved))
         (use (behaviour-use catalog id in))
         (links (gethash (guide-behaviour-anchor resolved) chart-links)))
    (destructuring-bind (blocks see &optional description)
        (or (gethash (cons id in) pictures)
            (setf (gethash (cons id in) pictures)
                  (multiple-value-list (guide-pictures catalog cards resolved library-directory))))
      (append
       (list (list :heading level (inlines (list :link (guide-behaviour-target resolved) (compare-row-title resolved)))
                   :id (guide-behaviour-anchor resolved)))
       (let ((explanation (or description (resolved-explain resolved))))
         (when explanation (list (list :paragraph (inlines explanation)))))
       (when use (list (list :paragraph (inlines '(:strong "In practice.") " " use))))
       (when see (list (list :paragraph (inlines '(:strong "Expected result.") " " see))))
       blocks
       (when links (list (list :paragraph (join-inlines (reverse links) " · "))))))))

(defun guide-group-blocks (catalog cards standard-id group library-directory pictures chart-links)
  (destructuring-bind (origin . members) group
    (let* ((own (equal origin standard-id))
           (name (standard-display-name catalog origin))
           (anchor (guide-group-anchor origin))
           (areas (remove-duplicates (mapcar #'guide-behaviour-area members) :test #'equal :from-end t))
           (grouped (rest areas)))
      (labels ((area-id (area) (format nil "~A-area-~A" anchor area))
               (contents (area)
                 (let ((entries (remove-if-not (lambda (entry) (equal area (guide-behaviour-area entry))) members)))
                   (append
                    (when grouped
                      (list (list :heading 4 (inlines (guide-area-name area)) :id (area-id area))))
                    (when (rest entries)
                      (list (list :list
                                  (loop for entry in entries
                                        collect (inlines (list :link (format nil "#~A" (guide-behaviour-anchor entry))
                                                               (compare-row-title entry)))))))
                    (loop for resolved in entries
                          append (guide-behaviour-blocks catalog cards resolved library-directory pictures chart-links
                                                         (if grouped 5 4)))))))
        (let ((blocks
                (append (when grouped
                          (list (list :paragraph
                                      (join-inlines
                                       (loop for area in areas
                                             collect (list :link (format nil "#~A" (area-id area))
                                                           (guide-area-name area)))
                                       " · "))))
                        (loop for area in areas append (contents area)))))
          ;; Repository previews give pictures no initial height. Keep the
          ;; group closed there so loading it cannot move a #results jump.
          ;; The site reserves the space and shows the standard's own group.
          (let ((site-heading (when own (inlines (format nil "Defined in ~A" name)))))
            (if (and own (not (find :image blocks :key #'first)))
                (cons (list :heading 3 site-heading :id anchor) blocks)
                (let ((summary (format nil (if own "~A · ~D behaviour~:P with examples" "From ~A · ~D behaviour~:P")
                                       (comparison-target-name origin) (length members))))
                  (list (list :disclosure (inlines summary) blocks :id anchor :site-heading site-heading))))))))))

(defun guide-about-blocks (guide)
  (when guide
    (flet ((paragraphs (texts) (mapcar (lambda (text) (list :paragraph (inlines text))) texts)))
      (append
       (list (list :heading 2 (inlines "About") :id "about"))
       (paragraphs (list (getf guide :lede)))
       (list (list :heading 3 (inlines "History")))
       (paragraphs (getf guide :history))
       (list (list :heading 3 (inlines "Why it matters")))
       (paragraphs (getf guide :problem))
       (list (list :heading 3 (inlines "In use today")))
       (paragraphs (list (getf guide :today)))
       (list (list :heading 3 (inlines "References"))
             (list :list (loop for (title url) in (getf guide :further)
                               collect (inlines (list :link url title)))))))))

(defun guide-behaviours-blocks (catalog cards standard-id behaviours library-directory pictures rows)
  (when behaviours
    (let ((groups (guide-groups catalog standard-id behaviours))
          (chart-links (guide-chart-links rows)))
      (append
       (list (list :heading 2 (inlines "Tested behaviours") :id "behaviours")
             (list :paragraph
                   (inlines (format nil "The tests cover ~D behaviour~:P. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged."
                                    (length behaviours)))))
       ;; A composite profile already starts with its collapsed groups.
       ;; Offer shortcuts when readers would otherwise scroll past the
       ;; standard's own behaviours to reach the inherited groups.
       (when (and (rest groups) (equal standard-id (caar groups)))
         (list (list :paragraph
                     (inlines "This standard also includes tests from "
                              (join-inlines
                               (loop for (origin) in (rest groups)
                                     collect (list :link (format nil "#~A" (guide-group-anchor origin))
                                                   (comparison-target-name origin)))
                               ", ") "."))))
       (loop for group in groups
             append (guide-group-blocks catalog cards standard-id group library-directory pictures chart-links))))))

(defun guide-excluded-blocks (guide excluded)
  (when excluded
    (list (list :heading 3 (inlines "Inherited behaviours outside the test") :id "not-tested")
          (list :paragraph
                (inlines (or (getf guide :excluded) "These behaviours do not apply to any of the configurations below.")))
          (guide-index-block excluded #'guide-behaviour-target))))

(defun guide-navigation-block (guide behaviours standard-id tests)
  (list :navigation "On this page"
        (append (when guide (list '(:link "#about" "About")))
                (when behaviours (list '(:link "#behaviours" "Behaviours")))
                (list (if tests
                          (list :link "#results" "Results"
                                (list :span '(:class "terminal-count")
                                      (format nil " for ~D ~A~P" (length tests) (comparison-subject-noun standard-id) (length tests))))
                          '(:link "#results" "Results"))))
        :context (comparison-target-name standard-id)))
