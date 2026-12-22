(in-package #:ttest)

;; Alacritty 0.17 --ref-test writes its grid only on exit. Cleanup has
;; to reset and check the terminal first. In that same window replay
;; the exact sends up to one read, then draw a fresh control on row 23.
;; The controller checks the terminal's own byte recording and export.
;; No other case or window supplies cells to this measurement.

(defun alacritty-grid-behaviour-p (id)
  (or (uiop:string-prefix-p "ecma-48/sgr/" id)
      (uiop:string-prefix-p "dec-vt100/sgr/" id)
      (member id *link-cases* :test #'equal)
      (member id '("dec-vt100/cursor/decsc-saves-graphic-rendition"
                   "dec-vt420/rectangles/deccara-changes-attributes"
                   "dec-vt420/rectangles/decrara-reverses-attributes"
                   "dec-vt420/rectangles/decsace-selects-rectangle-or-stream") :test #'equal)))

(defun alacritty-grid-job-p (job cases)
  (and (eq :alacritty (getf job :adapter))
       (eq :m3-static (getf job :render-profile)) (eql 2 (getf job :replays))
       (not (getf (getf job :options) :session)) (not (getf (getf job :options) :max-level))
       (some (lambda (item)
               (or (equal (getf item :id) *rendition-reset-id*)
                   (alacritty-grid-behaviour-p (getf item :behaviour))))
             cases)))

(defun alacritty-grid-form-p (form)
  (and (consp form)
       (case (first form)
         (:text (print-readable-text-p (second form)))
         (:c0 (member (second form) '(:cr :lf)))
         (:esc (member (second form) '("7" "8" #\7 #\8) :test #'equal))
         (:osc (and (uiop:string-prefix-p "8;;" (second form)) (print-readable-text-p (second form))))
         (:csi (and (find (third form) "HmJKrtx")
                    (every (lambda (c) (find c "0123456789;$*")) (second form)))))))

(defun alacritty-grid-clauses (step)
  ;; A checksum asserts empty attributes on unqualified cells. Retain
  ;; those assertions, and require agreement with any explicit grid.
  (when (eq :via (first step))
    (let* ((groups (rest step))
           (cs (assoc :checksum groups))
           (ga (assoc :grid-attributes groups))
           (check (and (= 2 (length cs)) (eq :expect-grid (first (second cs)))
                       (first (checksum-attribute-steps (rest cs))))))
      (when (and check (= 1 (count :checksum groups :key #'first))
                 (<= (count :grid-attributes groups :key #'first) 1)
                 (every (lambda (g) (member (first g) '(:checksum :grid-attributes :decrqss))) groups)
                 (or (null ga) (equal (rest ga) (rest cs)) (equal (rest ga) (list check)))
                 (rest check)
                 (loop for clause in (rest check)
                       always (and (runner-grid-clause-p clause)
                                   (or (eq :cursor (first clause))
                                       (and (eq :cell (first clause)) (eq :attrs (fifth clause))
                                            (typep (second clause) '(integer 1 22))
                                            (typep (third clause) '(integer 1 80))
                                            (subsetp (sixth clause) '(:bold :underline :blink :reverse :invisible)))))))
        (mapcar (lambda (clause) (resolve-grid-clause clause '(24 80))) (rest check))))))

(defun alacritty-grid-plan (entry)
  (let* ((case (first (resolved-tests entry)))
         (steps (case-steps case))
         (sends (loop while (eq :send (caar steps)) collect (pop steps)))
         (links (loop while (eq :expect-link (caar steps)) collect (rest (pop steps))))
         (cells (unless links (alacritty-grid-clauses (pop steps)))))
    (when (and (or (rendition-reset-case-p entry case)
                   (and (alacritty-grid-behaviour-p (case-behaviour-id case))
                        (every (lambda (step) (every #'alacritty-grid-form-p (rest step))) sends)))
               (not (resolved-context entry)) (not (ttest-case-setup case))
               (member (ttest-case-geometry case) '((:probe) (24 80)) :test #'equal)
               sends
               (if (member (case-behaviour-id case) *link-cases* :test #'equal)
                   (and links (every (lambda (link)
                                       (and (= 4 (length link)) (eql 6 (first link))
                                            (typep (second link) '(integer 1 80)) (eq :uri (third link))))
                                     links))
                   cells)
               ;; A presentation after the read must contain no more
               ;; tests. It already ran in the original, restored case.
               (or (null steps)
                   (and (demo-case-p case)
                        (every (lambda (step) (member (first step) '(:send :snapshot))) steps))))
      (list :forms (loop for send in sends append (copy-list (rest send)))
            :cells cells :links links))))

(defun alacritty-grid-control (nonce links)
  (append (when links '((:osc "8;;")))
          (list '(:csi "0" #\m) '(:csi "23;1" #\H) (list :text nonce))
          (if links
              (list (list :osc (format nil "8;;https://example.invalid/~A" nonce))
                    '(:text "A") '(:osc "8;;") '(:text "B"))
              '((:text "A") (:csi "1" #\m) (:text "BB") (:csi "0" #\m) (:csi "23;19" #\H) (:text "C")
                (:csi "4" #\m) (:text "D") (:csi "0;7" #\m) (:text "E")
                (:csi "0;1;4;7" #\m) (:text "F") (:csi "0" #\m) (:text "G")))))

(defun alacritty-grid-entry (catalog run)
  (selected-case-entry catalog (run-standard-id run) (result-test-id (first (run-results run))) :include-draft t))

(defun alacritty-grid-sent-p (result plan)
  ;; The replay cannot supply any missing prerequisite or stimulus.
  ;; Verify the original sends as well as the final recording.
  (when (equal (result-test-id result) *rendition-reset-id*)
    ;; send-step-forms checks the terminal's identity after DECSTR
    ;; before sending the letter. Require the whole exchange in order,
    ;; including an exact (possibly fragmented) Alacritty DA1 reply.
    (let ((events (case-wire-events result))
          (forms (getf plan :forms)))
      (return-from alacritty-grid-sent-p
        (and (= 4 (length forms))
             (loop for form in (subseq forms 0 3)
                   always (equalp (pop events) (wire-event :tx form)))
             (equalp (pop events) (wire-event :tx *da1-request*))
             (equalp (join-octets (loop while (eq :rx (caar events)) collect (second (pop events))))
                     (encode-form '(:csi "?6" #\c)))
             (equalp events (list (wire-event :tx (fourth forms))))))))
  (let ((sent (join-octets
               (loop for event in (result-io result)
                     when (and (eq :tx (getf event :direction)) (not (getf event :cleanup)))
                       collect (getf event :octets)))))
    (search (encode-forms (getf plan :forms)) sent)))

(defun alacritty-grid-request (session catalog run policy)
  (let ((result (first (run-results run))) (env (run-environment run)))
    (when (and (eq :alacritty (getf env :terminal)) (eq :m3-static (getf env :render-profile))
               (equal (third (assoc "alacritty" *selection-text-pins* :test #'equal)) (getf env :package-store))
               (eq :on-exit (getf (getf policy :terminal-flags) :reference-grid))
               (eq :unobservable (result-conformance-outcome result)) (not (result-leaked result))
               (not (getf (run-e2e run) :session-cases)) (null (rest (run-results run)))
               (or (and (equal (result-test-id result) *rendition-reset-id*)
                        (equal (result-note result) "no route: needs one of :checksum"))
                   (member (result-note result) '("cell hyperlink metadata is unavailable"
                                                  "no route: needs one of :checksum, :grid-attributes"
                                                  "no route: needs one of :decrqss, :checksum") :test #'equal)))
      (let* ((entry (alacritty-grid-entry catalog run))
             (plan (alacritty-grid-plan entry))
             (nonce (print-nonce)))
        (when (and plan (alacritty-grid-sent-p result plan)
                   (equal (getf (run-e2e run) :source-hash)
                               (e2e-case-source-hash entry (first (resolved-tests entry)))))
          (session-clear-transcript session)
          (apply #'session-send session (getf plan :forms))
          (let ((cursor (multiple-value-list (session-cpr session))))
            (apply #'session-send session (alacritty-grid-control nonce (getf plan :links)))
            (let ((end (multiple-value-list (session-cpr session))))
              (setf (result-io result)
                    (append (result-io result)
                            (list (list :direction :control :ms (result-ms result)
                                        :data (list :alacritty-reference :nonce nonce
                                                    :cursor cursor :end end :io (session-ordered-io session))
                                        :cleanup nil)))))))))))

(defun alacritty-grid-style (text)
  ;; v0.17.0 alacritty_terminal/src/term/cell.rs serializes all Flags.
  ;; There is no stored blink flag. Reject unfamiliar bits instead of
  ;; treating a different style, a wide cell or a wrap marker as plain.
  (unless (equal text "")
    (let ((names (uiop:split-string text :separator " ")))
      (unless (and (oddp (length names))
                   (loop for part in (rest names) by #'cddr always (equal part "|")))
        (grid-readback-fail "invalid Alacritty cell flags"))
      (let ((attributes
              (loop for name in names by #'cddr
                    collect (or (cdr (assoc name '(("BOLD" . :bold) ("UNDERLINE" . :underline)
                                                    ("INVERSE" . :reverse) ("HIDDEN" . :invisible)) :test #'equal))
                                (grid-readback-fail "unknown Alacritty cell flag")))))
        (unless (= (length attributes) (length (remove-duplicates attributes)))
          (grid-readback-fail "duplicate Alacritty cell flag"))
        (attribute-set attributes)))))

(defun alacritty-cell-link (extra)
  (unless (eq 'null extra)
    (control-json-keys extra '("zerowidth" "underline_color" "hyperlink") nil)
    (control-json-array (gethash "zerowidth" extra) 0)
    (unless (eq 'null (gethash "underline_color" extra))
      (grid-readback-fail "unexpected Alacritty underline colour"))
    (let* ((link (control-json-keys (gethash "hyperlink" extra) '("inner") nil))
           (inner (control-json-keys (gethash "inner" link) '("id" "uri") nil))
           (uri (gethash "uri" inner)))
      (unless (and (stringp (gethash "id" inner)) (stringp uri)
                   (uiop:string-prefix-p "https://example.invalid/" uri)
                   (print-readable-text-p uri))
        (grid-readback-fail "invalid Alacritty hyperlink"))
      uri)))

(defun parse-alacritty-grid (bytes cursor)
  (let* ((obj (control-json-keys (parse-bounded-json bytes)
                                 '("columns" "lines" "display_offset" "max_scroll_limit" "raw") nil))
         (raw (control-json-keys (gethash "raw" obj) '("inner" "zero" "visible_lines" "len") nil))
         (lines (control-json-array (gethash "inner" raw) 24))
         (rows (make-array 24)) (attrs (make-array 24)) (links (make-array '(24 80))))
    ;; Grid::truncate serializes the top visible line last. A nonzero
    ;; offset or other history would make that correspondence ambiguous.
    (unless (and (eql 80 (gethash "columns" obj)) (eql 24 (gethash "lines" obj))
                 (eql 0 (gethash "display_offset" obj)) (eql 0 (gethash "max_scroll_limit" obj))
                 (eql 0 (gethash "zero" raw)) (eql 24 (gethash "visible_lines" raw))
                 (eql 24 (gethash "len" raw)))
      (grid-readback-fail "invalid Alacritty grid dimensions or scroll position"))
    (loop for row from 0 below 24 for line across (reverse lines)
          do (control-json-keys line '("inner" "occ") nil)
             (control-json-integer (gethash "occ" line) 0 80)
             (setf (svref rows row) (make-array 80) (svref attrs row) (make-array 80))
             (loop for cell across (control-json-array (gethash "inner" line) 80) for col from 0
                   do (control-json-keys cell '("c" "fg" "bg" "flags" "extra") nil)
                      (let ((char (gethash "c" cell)))
                        (unless (and (stringp char) (= 1 (length char)) (print-readable-text-p char)
                                     (loop for (key colour) in '(("fg" "Foreground") ("bg" "Background"))
                                           always (equal colour
                                                         (gethash "Named" (control-json-keys (gethash key cell)
                                                                                          '("Named") nil)))))
                          (grid-readback-fail "Alacritty cell outside the ASCII and default-colour scope"))
                        (setf (svref (svref rows row) col) char
                              (svref (svref attrs row) col) (alacritty-grid-style (gethash "flags" cell))
                              (aref links row col) (alacritty-cell-link (gethash "extra" cell))))))
    (values (make-grid :rows rows :attributes attrs :cursor cursor) links)))

(defun alacritty-grid-control-p (grid urls nonce links)
  (let* ((letters (if links "AB" "ABCDEFG"))
         (expected (concatenate 'string nonce letters))
         (url (format nil "https://example.invalid/~A" nonce)))
    (and (equal (grid-row-text grid 23) expected)
         (loop for col from 1 to 80
               always (and (equal (aref urls 22 (1- col)) (and links (= col 17) url))
                           (equal (svref (svref (grid-attributes grid) 22) (1- col))
                                  (and (not links)
                                       (case col
                                         (18 '(:bold)) (20 '(:underline)) (21 '(:reverse))
                                         (22 (attribute-set '(:bold :underline :reverse)))))))))))

(defun alacritty-grid-measure (plan grid urls)
  (let ((cells (getf plan :cells)))
    (if cells
        (let ((observed (grid-attribute-clauses grid cells)))
          (unless observed (grid-readback-fail "incomplete Alacritty cell styles"))
          (values (cons :grid observed) (cons :grid cells)))
        (loop for (row col key uri) in (getf plan :links)
              for actual = (aref urls (1- row) (1- col))
              for observed = (list :link row col key actual)
              for expected = (list :link row col key uri)
              unless (equal actual uri) return (values observed expected)
              finally (return (values observed expected))))))

(defun alacritty-grid-wire-p (plan request recording identity)
  ;; Require the complete input suffix, two independent cursor reports
  ;; and this instance's exact DA1 after each report. No later reset or
  ;; shell output may intervene between the control and the export.
  (let* ((io (getf request :io)) (links (getf plan :links)) (nonce (getf request :nonce))
         (cursor (getf request :cursor)) (end (getf request :end))
         (events (loop for e in io collect (list (getf e :direction) (getf e :octets))))
         (transmitted (join-octets (loop for (dir bytes) in events when (eq dir :tx) collect bytes))))
    (and (stringp nonce) (= 16 (length nonce)) (every (lambda (c) (find c "0123456789abcdef")) nonce)
         (equal identity "?6c")
         (equal end (list 23 (if links 19 24)))
         (eql 2 (length cursor)) (typep (first cursor) '(integer 1 24)) (typep (second cursor) '(integer 1 80))
         (>= (length recording) (length transmitted))
         (equalp transmitted (subseq recording (- (length recording) (length transmitted))))
         (flet ((exchange (forms position)
                  (and (equalp (pop events) (list :tx (encode-forms forms)))
                       (equalp (pop events) (wire-event :tx *cpr-request*))
                       (equalp (pop events) (wire-event :tx *da1-request*))
                       (equalp (join-octets (loop while (eq :rx (caar events)) collect (second (pop events))))
                               (encode-forms (list (list :csi (format nil "~D;~D" (first position) (second position)) #\R)
                                                   '(:csi "?6" #\c)))))))
           (and (exchange (getf plan :forms) cursor)
                (exchange (alacritty-grid-control nonce links) end) (null events))))))

(defun alacritty-grid-file (root filename limit)
  (let ((path (merge-pathnames filename root)))
    (unless (and (probe-file path) (sb-posix:s-isreg (sb-posix:stat-mode (sb-posix:lstat path)))
                 (<= 1 (sb-posix:stat-size (sb-posix:stat path)) limit))
      (grid-readback-fail "missing or invalid Alacritty export"))
    (read-octets path)))

(defun alacritty-grid-export (root plan request probe)
  (let* ((recording (alacritty-grid-file root "alacritty.recording" 1048576))
         (size (parse-bounded-json (alacritty-grid-file root "size.json" 1024)))
         (config (parse-bounded-json (alacritty-grid-file root "config.json" 1024)))
         (raw (alacritty-grid-file root "grid.json" 524288)))
    (control-json-keys size '("columns" "screen_lines") nil)
    (control-json-keys config '("history_size") nil)
    (unless (and (eql 80 (gethash "columns" size)) (eql 24 (gethash "screen_lines" size))
                 (eql 0 (gethash "history_size" config))
                 (alacritty-grid-wire-p plan request recording (getf probe :da1)))
      (grid-readback-fail "the Alacritty recording, dimensions or delivery checks did not match"))
    (multiple-value-bind (grid links) (parse-alacritty-grid raw (getf request :cursor))
      (unless (alacritty-grid-control-p grid links (getf request :nonce) (getf plan :links))
        (grid-readback-fail "Alacritty did not reproduce the control cells"))
      (multiple-value-bind (observed expected) (alacritty-grid-measure plan grid links)
        (values observed expected
                (list :alacritty-grid :recording recording :geometry '(24 80) :history 0
                      :json (sb-ext:octets-to-string raw :external-format :utf-8)))))))

(defun e2e-finish-alacritty-grid (catalog run work process)
  (let* ((result (first (run-results run)))
         (request (getf (car (last (result-io result))) :data)))
    (when (and (consp request) (eq :alacritty-reference (first request)))
      (let ((deadline (deadline-after 5))
            (plan (alacritty-grid-plan (alacritty-grid-entry catalog run))))
        (loop while (uiop:process-alive-p process)
              do (unless (plusp (seconds-until deadline))
                   (control-fail "Alacritty did not finish writing the grid"))
                 (sleep 0.01))
        (unless (and plan (alacritty-grid-sent-p result plan) (zerop (uiop:wait-process process))
                     (eq :unobservable (result-conformance-outcome result)))
          (control-fail "Unexpected Alacritty exit or grid request"))
        (handler-case
            (multiple-value-bind (observed expected data)
                (alacritty-grid-export work plan (rest request) (run-probe run))
              (let ((kind (if (getf plan :cells) :styles :hyperlinks)))
                (setf (result-io result)
                      (append (result-io result)
                              (list (list :direction :control :ms (result-ms result) :data data :cleanup nil)))
                      (result-observed result) observed (result-expected result) expected
                      (result-unobservable-reason result) nil
                      (result-note result)
                      (join-notes
                       (list "Read from Alacritty's final grid after replaying the commands in the same window"
                             (when (getf (run-probe run) :rendition-reset) *rendition-reset-note*)))
                      (getf (run-probe run) :exit-grid) kind
                      (result-conformance result) (list :outcome (if (equal observed expected) :pass :fail) :tier 2))
                (project-result result)))
          (grid-readback-error (condition)
            (setf (result-note result) (grid-readback-error-message condition)
                  (result-unobservable-reason result) nil)))
        ;; The child's sealed result predates the export. Keep that
        ;; file intact and give prerequisites the controller's completed
        ;; measurement under a separate receipt.
        (let ((out (merge-pathnames "exported.lisp" work)))
          (write-run run out)
          (e2e-write-completion out (run-id run) (list (result-test-id result))
                                (e2e-run-files run out))
          out)))))
