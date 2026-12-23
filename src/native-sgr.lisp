(in-package #:ttest)

;; A formatted screen copy can attest only the attributes that the
;; adapter independently reproduces in the current window.
(declaim (ftype function route-spec-routes runner-grid-clause-p))

(defparameter *four-style-calibration-cells*
  ;; Kitty 0.50.0 select_graphic_rendition ignores SGR 8 and 28 (invisible)
  ;; and stores bold, underline, blink and reverse in GPUCell attrs.
  ;; These are also the four SGR attributes exposed by the rxvt-unicode reader.
  ;; Include a written plain space between styled cells as well.
  '(("A" nil) ("B" "1") ("C" nil) ("D" "4") ("E" "5") ("F" "7") (" " nil) ("H" "1;4;5;7") ("I" nil)))

(defun native-sgr-supported-attributes (adapter)
  (case adapter
    ((:common-term :wezterm) '(:bold :underline :blink :reverse :invisible))
    (:rio '(:bold :underline :reverse))
    ;; On the pinned base VT100 the single video bit is either plain
    ;; or reverse. Separate bold, underline and blink flags cannot be set.
    ((:kitty :urxvt :vt100 :st :foot) '(:bold :underline :blink :reverse))
    (otherwise '())))

(defun native-sgr-observer-p (&optional (observer *selected-text-observer*))
  (eq :sgr (third observer)))

(defun native-sgr-clause-p (clause adapter)
  (and (runner-grid-clause-p clause)
       (case (first clause)
         (:cursor t)
         (:row (and (= 3 (length clause)) (stringp (third clause)) (print-readable-text-p (third clause))))
         (:cell (let ((text (fourth clause)))
                  (and (stringp text) (= 1 (length text)) (print-readable-text-p text)
                       (or (= 4 (length clause))
                           (and (clause-attributes-tail-p clause)
                                (subsetp (clause-attributes clause)
                                         (native-sgr-supported-attributes adapter))))))))))

(defun native-sgr-checksum-step-p (step adapter)
  (and (consp step) (eq :expect-grid (first step)) (rest step)
       (every (lambda (clause)
                (and (not (eq :row (first clause)))
                     (native-sgr-clause-p clause adapter)))
              (rest step))))

(defun vt100-style-form-p (form)
  (case (first form)
    (:text (print-readable-text-p (second form)))
    (:c0 (equal form '(:c0 :cr :lf)))
    (:esc (member (second form) '("7" "8") :test #'equal))
    (:csi
     (let ((params (second form)))
       (flet ((numbers (end)
                (loop for i below end always (find (char params i) "0123456789;"))))
         (and (stringp params)
              (case (third form)
                ((#\H #\J #\K #\m) (numbers (length params)))
                ((#\t #\r) (and (uiop:string-suffix-p params "$") (numbers (1- (length params)))))
                (#\x (member params '("0*" "2*") :test #'equal)))))))))

(defun single-style-read-p (case)
  ;; The observer parks the cursor temporarily. Stay in the full,
  ;; unshifted page and admit one stored-rendition check only.
  (let ((id (ttest-case-id case)) (steps (case-steps case)))
    (and id (some (lambda (prefix) (eql 0 (search prefix id)))
                  '("ecma-48/sgr/" "dec-vt100/sgr/" "dec-vt100/cursor/decsc-saves-graphic-rendition#"
                    "dec-vt420/rectangles/deccara-" "dec-vt420/rectangles/decrara-"
                    "dec-vt420/rectangles/decsace-"))
         (= 1 (count :via steps :key #'first))
         (not (assoc :expect-grid steps))
         (loop for step in steps
               always (or (not (eq :send (first step))) (every #'vt100-style-form-p (rest step)))))))

(defun chart-style-control-p (form adapter &optional after-read)
  ;; Rio's pinned parser stores SGR 5 but the renderer never draws
  ;; that bit. Exclude blink until the only grid read is complete.
  ;; The DECCARA and DECRARA demos draw blinking legends afterwards.
  (or (not (eq :csi (first form)))
      (let ((parameters (second form))
            (allow-blink (or after-read (not (eq adapter :rio)))))
        (case (third form)
          (#\m (or (member parameters '("" "0" "1" "4" "7" "1;4" "1;4;7" "22" "24" "27") :test #'equal)
                   (and allow-blink (member parameters '("5" "1;4;5;7" "25") :test #'equal))))
          ((#\r #\t)
           (let ((fields (uiop:split-string (string-right-trim "$" parameters) :separator '(#\;))))
             (and (> (length fields) 4)
                  (loop for field in (nthcdr 4 fields)
                        always (or (member field '("0" "1" "4" "7" "22" "24" "27") :test #'equal)
                                   (and allow-blink (member field '("5" "25") :test #'equal)))))))
          (t t)))))

(defun reverse-erase-rows (test)
  ;; These are the only two assertions in which physical blank cells
  ;; can have just one of two renditions. No colour, other style or
  ;; further screen operation can occur before or after the read.
  (let* ((slug (ttest-case-slug test))
         (check (list :expect-grid '(:cell 3 2 "B") '(:cell 3 3 " " :attrs ())
                      (if (eq slug :el) '(:cell 3 4 " " :attrs ()) '(:cell 4 1 " " :attrs ())))))
    (when (and (not (ttest-case-setup test)) (not (ttest-case-restore test))
               (equal "dec-vt100/sgr/erase-leaves-cells-unattributed" (case-behaviour-id test))
               (member slug '(:el :ed))
               (equal (case-steps test)
                      (list (list :send '(:csi "3;1" #\H) '(:text "ABCDEF") '(:csi "3;3" #\H)
                                  '(:csi "7" #\m) (list :csi "0" (if (eq slug :el) #\K #\J)) '(:csi "0" #\m))
                            (list :via (list :checksum check) (list :grid-attributes check)))))
      (if (eq slug :el) '(3) '(3 4)))))

(defun chart-style-case-p (case adapter)
  ;; Only four flags can be set by this stimulus. Control cells occupy
  ;; rows 20 to 24 during the single cell assertion. Spaces have no
  ;; reliable style signature, but do not hide a contradiction elsewhere.
  (and (member adapter '(:st :foot :rio))
       (not (ttest-case-setup case))
       (single-style-read-p case)
       (loop with after-read = nil for step in (case-steps case) always
         (case (first step)
           (:send (every (lambda (form) (chart-style-control-p form adapter after-read)) (rest step)))
           (:via (setf after-read t)
                 (loop for group in (rest step)
                       always
                       (or (eq :decrqss (first group))
                           (and (member (first group) '(:checksum :grid-attributes))
                                (= 2 (length group)) (eq :expect-grid (first (second group)))
                                (some (lambda (clause)
                                        (and (eq (fifth clause) :attrs)
                                             (not (equal " " (fourth clause)))))
                                      (rest (second group)))
                                (every (lambda (clause)
                                         (or (eq :cursor (first clause))
                                             (and (eq :cell (first clause))
                                                  (typep (second clause) '(integer 1 19))
                                                  (typep (third clause) '(integer 1 80)))))
                                       (rest (second group)))))))
           (:snapshot t)))))

(defparameter *rendition-reset-id* "dec-vt220/reset/decstr-resets-character-attributes#rendition")
(defparameter *selective-erase-behaviour* "dec-vt220/erase/decsel-skips-protected-cells")

(defun rendition-reset-case-p (entry case)
  ;; The other two cases use both DECSCA and DECSEL. This one only
  ;; needs the stored rendition of a letter written after DECSTR.
  (and (equal (ttest-case-id case) *rendition-reset-id*)
       (null (resolved-context entry)) (null (ttest-case-setup case))
       (member (ttest-case-geometry case) '((:probe) (24 80)) :test #'equal)
       (equal (case-steps case)
              '((:send (:csi "3;1" #\H) (:csi "1;4;5;7" #\m) (:csi "!" #\p) (:text "R"))
                (:via (:checksum (:expect-grid (:cell 3 1 "R"))))))
       (equal (ttest-case-restore case) '((:send (:csi "0" #\m))))))

(defun native-sgr-case-p (entry case &optional adapter)
  (when (and (or (member adapter '(:kitty :wezterm :common-term :urxvt))
                 (and (member adapter '(:st :foot :vt100 :rio)) (rendition-reset-case-p entry case))
                 (and (member adapter '(:st :foot :rio)) (reverse-erase-rows case))
                 (and (eq adapter :vt100) (single-style-read-p case))
                 (chart-style-case-p case adapter))
             (not (native-text-case-p entry case adapter)))
    (let ((steps (case-steps case)) (reads 0))
      (labels ((printable (form)
                 (and (consp form)
                      (case (first form)
                        (:text (and (stringp (second form)) (print-readable-text-p (second form))))
                        (:repeat (every #'printable (cddr form)))
                        ((:csi :esc :c0) t))))
               (grid-step-p (step require-attrs)
                 (and (consp step) (eq :expect-grid (first step)) (rest step)
                      (or (not require-attrs) (some #'clause-attributes-tail-p (rest step)))
                      (every (lambda (clause) (native-sgr-clause-p clause adapter)) (rest step))))
               (eligible (step)
                 (case (first step)
                   (:expect-grid (incf reads) (grid-step-p step t))
                   (:via
                    (let* ((groups (rest step))
                           (ga (find-if (lambda (g) (equal '(:grid-attributes) (route-spec-routes (first g)))) groups))
                           (cs (find-if (lambda (g) (equal '(:checksum) (route-spec-routes (first g)))) groups))
                           (any-grid (find-if (lambda (g)
                                                (intersection '(:grid :grid-attributes) (route-spec-routes (first g))))
                                              groups))
                           (has-decrqss (find-if (lambda (g) (member :decrqss (route-spec-routes (first g)))) groups)))
                      (cond (ga (incf reads)
                                (and (rest ga) (every (lambda (s) (grid-step-p s nil)) (rest ga))))
                            ((and cs (not any-grid) (or (member adapter '(:wezterm :urxvt :vt100 :st :rio)) (not has-decrqss)))
                             (incf reads)
                             (and (rest cs) (every (lambda (s) (native-sgr-checksum-step-p s adapter)) (rest cs)))))))
                   (:send (every #'printable (rest step)))
                   ((:expect-cursor :snapshot) t))))
        (and (not (resolved-context entry))
             (member (ttest-case-geometry case) '((:probe) (24 80)) :test #'equal)
             (eq (caar steps) :send)
             (every #'eligible steps) (plusp reads))))))

(defun native-sgr-refusal (clauses adapter)
  (let ((supported (native-sgr-supported-attributes adapter))
        (unreadable (pane-unreadable-character clauses)))
    (or (loop for clause in clauses
              when (clause-attributes-tail-p clause)
                do (when (member :protected (clause-attributes clause))
                     (return "native screen copy cannot show the protected attribute"))
                   (let ((missing (find-if-not (lambda (a) (member a supported))
                                               (clause-attributes clause))))
                     (when missing
                       (return (format nil "native screen copy cannot show the ~(~A~) attribute" missing)))))
        (and unreadable
             (format nil "native screen copy cannot read U+~4,'0X: the copy holds printable ASCII only"
                     (char-code unreadable)))
        (unless (every (lambda (clause) (native-sgr-clause-p clause adapter)) clauses)
          (or (print-unreadable-note *selected-text-session* clauses nil)
              "native screen copy failed: unsupported grid assertion"))
        (and (member adapter '(:wezterm :common-term :urxvt))
             (find :cursor clauses :key #'first)
             (print-origin-set-p *selected-text-session*)
             *native-relative-cursor-note*))))

(defun native-sgr-token-p (token)
  ;; Consume a colon colour as a single parameter without interpreting
  ;; its components as independent SGR codes. Colours are never scored.
  (flet ((component-p (part)
           (and (<= 1 (length part) 3) (every #'digit-char-p part) (<= (parse-integer part) 255))))
    (or (and (component-p token) (not (member (parse-integer token) '(38 48 58))))
        (member token '("4:0" "4:1" "4:2" "4:3" "4:4" "4:5") :test #'equal)
        (let ((parts (readback-split token #\:)))
          (and (member (first parts) '("38" "48" "58") :test #'equal)
               (cond ((equal "2" (second parts))
                      (or (and (= (length parts) 5) (every #'component-p (cddr parts)))
                          (and (= (length parts) 6) (equal "" (third parts))
                               (every #'component-p (cdddr parts)))))
                     ((equal "5" (second parts))
                      (and (= (length parts) 3) (component-p (third parts))))))))))

(defun native-sgr-sequence (line start adapter)
  ;; The pinned xterm-256color terminfo used by WezTerm prefixes an
  ;; attribute change with ESC ( B. No independent charset controls.
  (let* ((size (length line))
         (i (if (and (eq adapter :wezterm) (<= (+ start 3) size)
                     (string= line "(B" :start1 (1+ start) :end1 (+ start 3)))
                (+ start 3) start))
         (stop (and (< (1+ i) size) (char= #\Escape (char line i)) (char= #\[ (char line (1+ i)))
                    (position #\m line :start (+ i 2)))))
    (unless stop (grid-readback-fail "unexpected escape in ~(~A~) formatted screen" adapter))
    (let* ((parameters (subseq line (+ i 2) stop))
           (tokens (readback-split parameters #\;)))
      (unless (or (zerop (length parameters)) (every #'native-sgr-token-p tokens))
        (grid-readback-fail "unexpected SGR parameters ~S" parameters))
      (let ((actions (pane-sgr-codes parameters)))
        (dolist (action actions)
          (when (and (member (first action) '(:set :clear))
                     (not (member (second action) (native-sgr-supported-attributes adapter))))
            (grid-readback-fail "uncalibrated attribute ~S" (second action))))
        (values actions (1+ stop))))))

(defun native-sgr-row (line adapter state &key need-reset)
  (let ((cells (make-array 80 :initial-element " "))
        (styles (make-array 80 :initial-element nil))
        (col 0) (i 0))
    (loop while (< i (length line))
          for c = (char line i)
          do (cond ((char= #\Escape c)
                    (multiple-value-bind (actions next) (native-sgr-sequence line i adapter)
                      (when (and need-reset (not (eq :reset (caar actions))))
                        (grid-readback-fail "missing initial SGR reset"))
                      (setf i next need-reset nil)
                      (dolist (action actions)
                        (ecase (first action)
                          (:reset (setf state nil))
                          (:ignore nil)
                          (:set (pushnew (second action) state))
                          (:clear (setf state (remove (second action) state)))))))
                   ((and (not need-reset) (< col 80) (<= 32 (char-code c) 126))
                    (setf (svref cells col) (string c)
                          (svref styles col) (attribute-set state))
                    (incf i) (incf col))
                   (t (grid-readback-fail "invalid cell or missing SGR reset in ~(~A~) row" adapter))))
    (values cells styles state col)))

(defun parse-wezterm-sgr-dump (raw)
  ;; Line::changes omits trailing spaces only when their SGR is plain.
  ;; It can also omit a reset on a wholly blank row following a styled
  ;; column 80. Require an explicit reset before reading more text then.
  (unless (and (stringp raw) (<= 25 (length raw) 65536)
               (char= #\Newline (char raw (1- (length raw)))))
    (grid-readback-fail "incomplete WezTerm formatted screen"))
  (let ((parts (readback-split (subseq raw 0 (1- (length raw))) #\Newline))
        (rows (make-array 24)) (styles (make-array 24)) (state nil) (need-reset nil))
    (unless (= 25 (length parts)) (grid-readback-fail "expected 24 formatted WezTerm rows"))
    (dotimes (r 24)
      (let* ((part (pop parts)) (end (1- (length part))))
        (unless (and (>= end 0) (char= #\Return (char part end)))
          (grid-readback-fail "missing CR on WezTerm row ~D" (1+ r)))
        (multiple-value-bind (cells attrs next columns)
            (native-sgr-row (subseq part 0 end) :wezterm state :need-reset need-reset)
          (when (and (plusp end) (< columns 80) next)
            (grid-readback-fail "open attribute at the end of WezTerm row ~D" (1+ r)))
          (setf (svref rows r) cells (svref styles r) attrs
                state next need-reset (and (zerop end) next)))))
    (multiple-value-bind (cells attrs final columns) (native-sgr-row (first parts) :wezterm state)
      (declare (ignore cells attrs))
      (when (or final (plusp columns)) (grid-readback-fail "invalid WezTerm final reset")))
    (make-grid :rows rows :attributes styles)))

(defun parse-kitty-sgr-dump (raw)
  ;; Kitty drops trailing erased cells even when they have styles.
  ;; Keep their attributes unknown so an assertion cannot use them.
  (unless (and (stringp raw) (<= 36 (length raw) 65536))
    (grid-readback-fail "invalid Kitty formatted screen size"))
  (multiple-value-bind (lines cursor) (kitty-screen-rows raw)
    (let ((rows (make-array 24)) (styles (make-array 24)) (open nil))
      (dotimes (r 24)
        (let ((line (svref lines r)))
          (multiple-value-bind (cells attrs final columns)
              (native-sgr-row line :kitty nil :need-reset open)
            (when (plusp (length line))
              (unless (plusp columns) (grid-readback-fail "empty Kitty row with attributes"))
              (setf open final))
            (setf (svref rows r) cells (svref styles r) (subseq attrs 0 columns)))))
      (make-grid :rows rows :attributes styles :cursor cursor))))

(defun parse-common-term-sgr-dump (raw request)
  ;; The live feed-done hook copies all text and then two hex digits
  ;; per cell from Nerimux's cell-attrs field in the same callback.
  (let ((start (+ 17 (* 24 81))) (styles (make-array 24)))
    (unless (= (length raw) (+ start (* 24 161)))
      (grid-readback-fail "incomplete Common-Term attribute grid"))
    (let ((text (parse-requested-text-dump (subseq raw 0 start) request)))
      (dotimes (row 24)
        (let ((cells (make-array 80)))
          (dotimes (col 80)
            (let ((high (digit-char-p (char raw start) 16))
                  (low (digit-char-p (char raw (1+ start)) 16)))
              (unless (and high low) (grid-readback-fail "invalid Common-Term attribute byte"))
              (incf start 2)
              (let ((flags (+ (* high 16) low)))
                (unless (zerop (logandc2 flags #x5d))
                  (grid-readback-fail "unsupported Common-Term attribute flag"))
                (setf (svref cells col)
                      (loop for (bit attr) in '((0 :bold) (2 :reverse) (3 :underline) (4 :blink) (6 :invisible))
                            when (logbitp bit flags) collect attr)))))
          (unless (char= #\Newline (char raw start))
            (grid-readback-fail "unterminated Common-Term attribute row"))
          (incf start)
          (setf (svref styles row) cells)))
      (make-grid :rows (grid-rows text) :attributes styles))))

(defun parse-urxvt-sgr-dump (raw request)
  ;; In the pinned 9.31 build, ROW_r returns one 32-bit rendition per
  ;; physical cell, including trailing blanks. Require the default colour
  ;; and font bits on every cell. Reject italic and any unknown bits.
  (let ((offset (+ 17 (* 24 81))) (styles (make-array 24)))
    (unless (= (length raw) (+ offset (* 24 (1+ (* 8 80)))))
      (grid-readback-fail "incomplete rxvt-unicode attribute grid"))
    (let ((text (parse-requested-text-dump (subseq raw 0 offset) request)))
      (dotimes (row 24)
        (let ((cells (make-array 80)))
          (dotimes (col 80)
            (let ((word 0))
              (dotimes (i 8)
                (let ((digit (digit-char-p (char raw offset) 16)))
                  (unless digit (grid-readback-fail "invalid rxvt-unicode rendition"))
                  (setf word (+ (ash word 4) digit))
                  (incf offset)))
              (unless (= #x00080001 (logandc2 word #xe8000000))
                (grid-readback-fail "unknown rxvt-unicode style, font or colour"))
              (setf (svref cells col)
                    (loop for (bit attr) in '((27 :bold) (31 :underline) (29 :blink) (30 :reverse))
                          when (logbitp bit word) collect attr))))
          (unless (char= #\Newline (char raw offset))
            (grid-readback-fail "unterminated rxvt-unicode attribute row"))
          (incf offset)
          (setf (svref styles row) cells)))
      (make-grid :rows (grid-rows text) :attributes styles))))

(defun native-sgr-dump (session phase &optional challenge)
  (let ((terminal (first *selected-text-observer*)))
    (check-native-text-size session)
    (multiple-value-bind (raw request) (native-link-dump session *selected-text-observer*)
      (session-observe-io session :control :data
                          (list* :native-sgr terminal :phase phase :challenge challenge
                                 :bytes (map 'octet-vector #'char-code raw)
                                 (when request (list :request request))) nil)
      (check-native-text-size session)
      (ecase terminal
        (:common-term (parse-common-term-sgr-dump raw request))
        (:urxvt (parse-urxvt-sgr-dump raw request))
        (:kitty (parse-kitty-sgr-dump raw))
        (:wezterm (parse-wezterm-sgr-dump raw))))))

(defun native-sgr-calibration-cells (terminal)
  (ecase terminal
    ((:common-term :wezterm) *pane-calibration-cells*)
    ((:kitty :urxvt)
     (if (and (eq terminal :kitty) *reverse-erase-rows*)
         ;; Before examining an erased space, distinguish adjacent
         ;; reversed spaces from plain ones in this very window.
         (append *four-style-calibration-cells*
                 '((" " "7") (" " "7") (" " nil) (" " "1") (" " "4") (" " "5") (" " nil)))
         *four-style-calibration-cells*))))

(defun selected-reverse-erase-rows (entry e2e)
  ;; Use a marked formatted copy or a separate space chart only on a
  ;; single fresh instance with the normal package and observer pins.
  (when (and (native-sgr-observer-p)
             (member (first *selected-text-observer*) '(:kitty :st :foot :rio))
             (eql 1 (getf e2e :schema)) (getf e2e :source-hash) (getf e2e :plan-hash)
             (getf e2e :launch-sha256) (not (getf e2e :session-cases))
             (not (resolved-context entry)) (= 1 (length (resolved-tests entry))))
    (reverse-erase-rows (first (resolved-tests entry)))))

(defun kitty-erase-copy-p (before after marks)
  ;; The formatted copy omits trailing erased cells even when they
  ;; carry attributes. Only a literal space *emitted* by the terminal
  ;; can acquire a style. Never infer it from padding or background.
  (and (equal '(3 3) (grid-cursor before)) (equal '(3 3) (grid-cursor after))
       (member (mapcar #'car marks) '((3) (3 4)) :test #'equal)
       (loop for row from 1 to 24
             for old = (svref (grid-attributes before) (1- row))
             for new = (svref (grid-attributes after) (1- row))
             for tag = (cdr (assoc row marks))
             always
             (and (if tag
                      (and (<= (length old) 48) (= 16 (length tag)) (= 64 (length new))
                           (every #'equal old (subseq new 0 (length old)))
                           (every #'null (subseq new 48)))
                      (and (= (length old) (length new)) (every #'equal old new)))
                  (loop for col from 1 to 80
                        for was = (grid-cell before row col)
                        for now = (grid-cell after row col)
                        always (if (and tag (<= 49 col 64))
                                   (and (equal was " ") (equal now (string (char tag (- col 49)))))
                                   (equal was now)))))))

(defun kitty-erase-grid (session cursor)
  (let ((before (native-sgr-dump session :read))
        (marks (loop for row in *reverse-erase-rows* collect (cons row (print-nonce)))))
    (unless (and (equal '(3 3) cursor) (equal cursor (grid-cursor before))
                 (every (lambda (row) (<= (length (svref (grid-attributes before) (1- row))) 48))
                        *reverse-erase-rows*))
      (grid-readback-fail "unexpected cursor or occupied marker position before the Kitty erase check"))
    (unwind-protect
         (loop for (row . tag) in marks
               do (session-send session (list :csi (format nil "~D;49" row) #\H) (list :text tag)))
      (session-send session '(:csi "3;3" #\H)))
    (unless (equal cursor (multiple-value-list (session-cpr session)))
      (grid-readback-fail "cursor moved during the Kitty erase check"))
    (let ((after (native-sgr-dump session :interior-spaces)))
      (unless (kitty-erase-copy-p before after marks)
        (grid-readback-fail "Kitty did not return the complete marked rows with the original cells intact"))
      (setf *kitty-erase-read* t)
      after)))

(defun native-sgr-expected-state (table nonce)
  (multiple-value-bind (texts styles) (pane-calibration-expected table 24 80)
    (setf (aref texts 10 79) "R")
    (loop for c across nonce for col from 3
          do (setf (aref texts 11 col) (string c)))
    (values texts styles)))

(defun native-sgr-expected-emitted (terminal row cleared)
  (ecase terminal
    ((:common-term :wezterm :urxvt) 80)
    (:kitty (if cleared 0 (case row (1 20) (11 80) (12 19) (24 80) (t 0))))))

(defun native-sgr-matches-expected-p (terminal grid texts styles cleared)
  (let ((attr-rows (grid-attributes grid)))
    (and attr-rows (= 24 (length (grid-rows grid))) (= 24 (length attr-rows))
         (loop for row from 1 to 24
               for expected-len = (native-sgr-expected-emitted terminal row cleared)
               for row-styles = (svref attr-rows (1- row))
               always (and (= expected-len (length row-styles))
                           (loop for col from 1 to 80
                                 always (equal (grid-cell grid row col)
                                               (if cleared " " (aref texts (1- row) (1- col)))))
                           (loop for col from 1 to (length row-styles)
                                 always (equal (attribute-set (svref row-styles (1- col)))
                                               (if cleared '() (aref styles (1- row) (1- col))))))))))

(defun calibrate-native-sgr (session)
  (let* ((terminal (first *selected-text-observer*))
         (table (native-sgr-calibration-cells terminal))
         (nonce (print-nonce)))
    (flet ((read-checked (phase marker)
             (unless (equal '(1 1) (multiple-value-list (session-cpr session)))
               (grid-readback-fail "native screen cursor check failed"))
             (let ((grid (native-sgr-dump session phase marker)))
               (unless (or (not (grid-cursor grid)) (equal '(1 1) (grid-cursor grid)))
                 (grid-readback-fail "native screen cursor disagreed with CPR in ~A" phase))
               grid)))
      (call-with-native-readback
       (lambda ()
         (multiple-value-bind (texts styles) (native-sgr-expected-state table nonce)
           (unwind-protect
                (progn
                  (pane-calibration-draw session '(24 80) table)
                  (session-send session '(:csi "11;80" #\H) '(:text "R")
                                '(:csi "12;4" #\H) (list :text nonce)
                                '(:csi "1;1" #\H))
                  (let ((first-grid (read-checked :challenge nonce)))
                    (unless (native-sgr-matches-expected-p terminal first-grid texts styles nil)
                      (grid-readback-fail "calibration capture did not reproduce the drawn cells and attributes"))
                    (session-send session '(:csi "1;3" #\H) '(:csi "1" #\m) '(:text "C")
                                  '(:csi "0" #\m) '(:csi "1;1" #\H))
                    ;; Check all cells again against the first control
                    ;; with just the bold attribute of C changed.
                    (setf (aref styles 0 2) '(:bold))
                    (unless (native-sgr-matches-expected-p
                             terminal (read-checked :negative-control nonce) texts styles nil)
                      (grid-readback-fail "the negative control did not change only the bold attribute of C"))))
             (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H)))
           (let ((cleared (read-checked :cleared nil)))
             (unless (native-sgr-matches-expected-p terminal cleared texts styles t)
               (grid-readback-fail "cleared screen capture retained text or attributes")))
           t))
       "native screen copy failed: "))))
