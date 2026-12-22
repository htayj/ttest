(in-package #:ttest)

;; xterm 412 print.c:printLine starts attr at zero for *every* cell.
;; A nonzero stored ATTRIBUTES mask on a graphic triggers send_SGR.
;; misc.c:xtermFormatSGR writes "0" for protection alone. Other SGR
;; attributes can mask it, so admit only plain ASCII and DECSCA here.
;; This checks stored bits. A separate text assertion tests erasure.
(defun xterm-protection-steps-p (steps)
  (let ((marked nil) (requested nil))
    (labels ((plain (form)
               (case (first form)
                 (:text (print-readable-text-p (second form)))
                 (:esc (member (second form) '("7" "8") :test #'equal))
                 (:csi
                  (let ((params (second form)))
                    (case (third form)
                      (#\q (cond ((equal params "1\"") (setf marked t))
                                 ((member params '("0\"" "2\"") :test #'equal) t)))
                      (#\H (every (lambda (c) (find c "0123456789;")) params))
                      ((#\K #\J) (member params '("2" "?" "?0" "?1" "?2") :test #'equal))
                      (#\{ (and (uiop:string-suffix-p params "$")
                                (every (lambda (c) (find c "0123456789;")) (subseq params 0 (1- (length params)))))))))))
             (readable (clause)
               (if (and (eq (first clause) :cell) (equal (nthcdr 4 clause) '(:attrs (:protected))))
                   (and marked (native-text-clause-p (subseq clause 0 4) nil)
                        (not (equal (fourth clause) " ")) (setf requested t))
                   (native-text-clause-p clause nil))))
      (and (every (lambda (step)
                    (case (first step)
                      (:send (every #'plain (rest step)))
                      (:expect-grid (every #'readable (rest step)))
                      (:snapshot t)))
                  steps)
           requested))))

(defun selected-xterm-protection (session entry cap probe environment config e2e)
  (let ((print (print-calibration probe)) (case (first (resolved-tests entry))))
    (and (eq :xterm (getf environment :terminal))
         (equal (second (assoc :xterm *link-pins*)) (getf environment :package-store))
         (getf e2e :source-hash) (not cap) (not (resolved-context entry))
         (not (decrqcra-calibration probe))
         (equal "XTerm(412)" (getf probe :xtversion))
         (equal '(24 80) (getf probe :geometry)) (eql 24 (getf print :rows))
         (eq :attributed (getf print :format)) (getf print :attributes)
         (equal (canonical-data '(:enabled t :attributes 1 :form-feed nil :extent t :raw-chars t))
                (canonical-data (getf config :printer-policy)))
         (xterm-protection-steps-p (case-steps case))
         session)))

(defun calibrate-xterm-protection (session)
  ;; Print identical characters with and without the flag. Include
  ;; column 1, adjacent flags, unmarked neighbours and a fresh nonce.
  ;; No selective erase, save, restore or rectangle commands are involved.
  (let ((text (concatenate 'string "ABCDE" (print-nonce))))
    (labels ((read-page ()
               (multiple-value-bind (dump problem) (session-print-screen session)
                 (unless problem (parse-print-dump dump 24 :attributed :protection t))))
             (clear ()
               (session-send session '(:csi "0\"" #\q) '(:csi "2" #\J) '(:csi "1;1" #\H)))
             (write-plain ()
               (session-send session '(:csi "0\"" #\q) '(:csi "1;1" #\H) (list :text text)
                             '(:csi "1;1" #\H)))
             (matches (lines expected)
               (and lines
                    (loop for row across lines for number from 1
                          always (and (null (second row))
                                      (equal (coerce (first row) 'list) (and (= number 1) expected)))))))
      (let* ((plain (map 'list (lambda (c) (list (string c))) text))
             (flagged (loop for cell in plain for col from 1
                            collect (if (member col '(1 3 4)) (append cell '(:protected)) cell))))
        (unwind-protect
             (progn
               (clear)
               (write-plain)
               (unless (matches (read-page) plain) (return-from calibrate-xterm-protection nil))
               (session-send session '(:csi "1\"" #\q) '(:text "A") '(:csi "1;3" #\H) '(:text "CD")
                             '(:csi "0\"" #\q) '(:csi "1;1" #\H))
               (unless (matches (read-page) flagged) (return-from calibrate-xterm-protection nil))
               (write-plain)
               (unless (matches (read-page) plain) (return-from calibrate-xterm-protection nil)))
          (clear))
        (matches (read-page) nil)))))

;; Only use Media Copy for a character grid the case already offers.
;; In particular, keep the separate glyph oracles and their admission
;; rules. UTF-8 xterm already has a reviewed route for :glyph cases.
(defun xterm-print-encoding (subject case probe environment flags)
  (let* ((print (print-calibration probe))
         (resources (getf flags :resources))
         (utf8 (remove-if-not (lambda (s) (uiop:string-prefix-p "*utf8:" s)) resources))
         (legacy (xterm-eight-bit-p subject)))
    (when (and (eq :attributed (getf print :format)) (eql 24 (getf print :rows))
               (eql 2 (getf flags :utf8)) (getf flags :render-font)
               (eq :render-profile (getf flags :cursor-blink-owner)))
      (if legacy
          (and (equal '("*utf8: 0") utf8) (eq :dec-vt220 (getf flags :identity))
               (eq :m4-glyph (getf environment :render-profile))
               (eq :8-bit (getf environment :reference-encoding))
               (eq :builtin (getf environment :box-drawing))
               (eq :two-level (getf environment :color-class))
               (equal '(10 19) (getf environment :cell-size))
               :8-bit)
          (and (or (null utf8) (equal '("*utf8: 2") utf8))
               (eq :utf-8 (getf environment :reference-encoding :utf-8))
               (demo-case-p case) (not (glyph-case-group (case-steps case)))
               :utf-8)))))

(defun xterm-printed-characters (line encoding)
  ;; xterm 412 print.c, printLine and charToPrinter. Nonempty rows
  ;; start in ordinary text. SO/SI surround runs of internal DEC codes
  ;; only in eight-bit mode. A final SI follows the closing SGR reset.
  (let* ((bytes (map 'octet-vector #'char-code line))
         (body (print-line-content bytes t))
         (final-si (and (> (length line) 1) (= 15 (aref bytes (- (length line) 2)))))
         (shifted nil) (ink nil) (need-plain nil))
    (unless (and body (or (equalp bytes #(13)) (and (= 53 (aref bytes 2)) (plusp (length body)))))
      (grid-readback-fail "malformed or scaled xterm printer row"))
    (let* ((text (native-text-characters (map 'string #'code-char body) *native-text-graphics*))
           (result
             (with-output-to-string (out)
               (loop for c across text do
                 (cond ((and (eq :8-bit encoding) (= 14 (char-code c)) (not shifted) (not need-plain))
                        (setf shifted t ink nil))
                       ((and shifted ink (= 15 (char-code c)))
                        (setf shifted nil need-plain t))
                       (shifted
                        (let ((i (position c *native-text-plain-control*)))
                          (unless i (grid-readback-fail "unknown DEC code in xterm printer row"))
                          (setf ink t)
                          (write-char (char *native-text-graphics* i) out)))
                       ((native-text-character-p c (ecase encoding (:8-bit "£") (:utf-8 *native-text-graphics*)))
                        (setf need-plain nil)
                        (write-char c out))
                       (t (grid-readback-fail "unexpected character in xterm printer row")))))))
      (unless (and (not need-plain) (eq shifted final-si) (or (not shifted) ink) (<= (length result) 80))
        (grid-readback-fail "incomplete shift or long xterm printer row"))
      result)))

(defun parse-xterm-graphics-print (raw encoding)
  (let ((lines (readback-split raw #\Newline)))
    (unless (and (= 25 (length lines)) (equal "" (car (last lines))))
      (grid-readback-fail "expected 24 terminated xterm printer rows"))
    (let ((rows (make-array 24)))
      (loop for i below 24 for line in lines do
        (let ((cells (make-array 80 :initial-element " ")))
          (map-into cells #'string (xterm-printed-characters line encoding))
          (setf (svref rows i) cells)))
      (make-grid :rows rows))))

;; A text print is not itself a raster oracle. Check the printer's
;; character identity against a second channel when it cannot be
;; challenged with literal UTF-8. On the pinned 10 by 19 rendition
;; xtermDrawBoxChar (fontutils.c) places one-pixel strokes through
;; floor(width/2)-1, floor(height/2)-1. No SCS is sent to learn them.
(defun xterm-box-tile (arms fg bg)
  (let ((data (pixel-image-rgba (solid-pixel-image 10 19 bg))))
    (dotimes (y 19 data)
      (dotimes (x 10)
        (when (or (and (= x 4) (or (and (<= y 8) (member :up arms))
                                    (and (>= y 8) (member :down arms))))
                  (and (= y 8) (or (and (<= x 4) (member :left arms))
                                   (and (>= x 4) (member :right arms)))))
          (replace data fg :start1 (* 4 (+ (* y 10) x))))))))

(defparameter *xterm-box-arms*
  '((#\┘ :left :up) (#\┐ :left :down) (#\┌ :right :down) (#\└ :right :up)
    (#\┼ :left :right :up :down) (#\─ :left :right)
    (#\├ :up :down :right) (#\┤ :up :down :left)
    (#\┴ :left :right :up) (#\┬ :left :right :down) (#\│ :up :down)))

(defun xterm-extend-tiles (reference fg bg pound)
  (flet ((record (tile char)
           (unless (and tile (not (gethash tile reference)))
             (grid-readback-fail "ambiguous xterm character reference"))
           (setf (gethash tile reference) char)))
    (loop for (char . arms) in *xterm-box-arms*
          do (record (xterm-box-tile arms fg bg) char))
    (record pound #\£)))

(defun xterm-joined-tiles (reference fg left up)
  ;; At 10 by 19, xterm 412 fontutils.c scales segment endpoints to
  ;; x = -1, 4, 9 and y = -1, 8, 18. A left or upward stroke from a
  ;; neighbouring cell therefore also paints the last pixel here.
  (let ((table (make-hash-table :test #'equalp)))
    (maphash (lambda (base char)
               (declare (ignore char))
               (let ((tile (copy-seq base)))
                 (when left (replace tile fg :start1 (* 4 (+ (* 8 10) 9))))
                 (when up (replace tile fg :start1 (* 4 (+ (* 18 10) 4))))
                 (when (gethash tile table)
                   (grid-readback-fail "ambiguous xterm line endpoint"))
                 (setf (gethash tile table) base)))
             reference)
    table))

(defun xterm-decode-tiles (tiles reference)
  ;; Decode from bottom right so both neighbours are already known.
  ;; Require the exact overdraw for that pair of neighbours. The printer
  ;; bytes and the expected characters play no part in this lookup.
  (let ((tables (make-array 4 :initial-element nil))
        (fg (glyph-rgba-color (getf *glyph-environment* :foreground))))
    (flet ((arm (i direction)
             (member direction (cdr (assoc (gethash (svref tiles i) reference) *xterm-box-arms*)))))
      (loop for i downfrom 1919 to 0
            for left = (and (< (mod i 80) 79) (arm (1+ i) :left))
            for up = (and (< i (* 23 80)) (arm (+ i 80) :up))
            for index = (+ (if left 1 0) (if up 2 0))
            when (plusp index) do
              (let ((table (or (svref tables index)
                               (setf (svref tables index) (xterm-joined-tiles reference fg left up)))))
                (setf (svref tiles i)
                      (or (gethash (svref tiles i) table)
                          (grid-readback-fail "xterm endpoint mismatch at row ~D, column ~D"
                                              (1+ (floor i 80)) (1+ (mod i 80))))))))
    tiles))

(defun calibrate-xterm-view (view)
  (let ((session (cursor-view-session view)) (env *glyph-environment*))
    (call-with-native-readback
     (lambda ()
       (unless (and env (eq :xterm (getf env :terminal)) (environment-pixels-p env)
                    (eq :8-bit (getf env :reference-encoding)) (eql 1 (getf env :scale))
                    (member (getf env :buffer-scale) '(nil 1)) (equal '(24 80) (getf env :geometry))
                    (equal '(800 456) (cddr (cursor-view-crop view)))
                    (session-capture session) (control-capability-p (session-controller session) :screenshot)
                    (not (transport-grid (session-transport session))))
         (grid-readback-fail "no measured eight-bit xterm screen"))
       (calibrate-cursor-view view)
       (unless (cursor-view-reference view)
         (grid-readback-fail "no xterm character references: ~A" (cursor-view-problem view)))
       (let* ((fg (glyph-rgba-color (getf env :foreground))) (bg (glyph-rgba-color (getf env :background)))
              (pound (handler-case
                         (glyph-atlas-window
                          '(:cells 1 1 1 1)
                          (make-glyph-candidate :writes (list (make-glyph-write :row 1 :column 1 :text "£" :width 1)))
                          '(10 19) (glyph-reviewed-lookup env) fg bg)
                       (error () nil))))
         (xterm-extend-tiles (cursor-view-reference view) fg bg (and pound (pixel-image-rgba pound))))
       t))))

(defun xterm-verified-print (view capture)
  ;; The printer supplies the text. Every printed and blank cell must
  ;; agree with both stable images, including the character at the cursor.
  (let ((grid nil))
    (multiple-value-bind (position problem tiles)
        (cursor-view-read view (lambda () (setf grid (funcall capture))) #'xterm-decode-tiles)
      (when problem (grid-readback-fail "~A" problem))
      (dotimes (i 1920)
        (let* ((value (gethash (svref tiles i) (cursor-view-reference view)))
               (char (case value (:cursor #\Space) (:cursor-a #\A) (t value)))
               (row (1+ (floor i 80))) (col (1+ (mod i 80))))
          (unless (equal (string char) (grid-cell grid row col))
            (grid-readback-fail "xterm printer and screen disagree at row ~D, column ~D" row col))))
      (setf (grid-cursor grid) position)
      grid)))
