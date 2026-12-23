(in-package #:ttest)

;; The pinned st and Foot renderers select the bold face and underline,
;; exchange foreground and background, and change the foreground on the
;; shared blink clock directly from the stored cell flags. See st 0.9.3
;; xmakeglyphfontspecs/xdrawglyphfontspecs and Foot 1.28 render.c.
;; Only invert this mapping on a restricted, colour-free ASCII page. The
;; character always comes from an independent text copy.
(defun chart-cell-size (adapter)
  (if (eq adapter :rio) '(7 14) '(10 19)))

(defun chart-mask-count (adapter)
  (if (eq adapter :rio) 8 16))

(defun selected-style-chart-view (session id environment config e2e)
  (let ((adapter (first *selected-text-observer*)) (flags (getf config :terminal-flags)))
    (when (and (member adapter '(:st :foot :rio)) (eq adapter (getf environment :terminal))
               (getf e2e :source-hash) (not (getf e2e :session-cases))
               (eq :m3-static (getf environment :render-profile)) (eq :m3-static (getf config :render-profile))
               (environment-p environment) (environment-pixels-p environment)
               (equal '(24 80) (getf environment :geometry)) (eql 1 (getf environment :scale))
               (equal (chart-cell-size adapter) (getf environment :cell-size))
               (equal (case adapter (:st '(2 2 800 456)) (:foot '(0 0 800 456)) (:rio '(0 2 560 336)))
                      (getf environment :crop))
               (equal (getf environment :semantic-config-sha256) (semantic-config-fingerprint config))
               (steady-cursor-policy-p adapter flags)
               (session-capture session) (session-controller session)
               (control-capability-p (session-controller session) :screenshot)
               (case adapter
                 (:rio (and (eql 0 (getf flags :history)) (control-capability-p (session-controller session) :mouse-pixel)
                            (control-capability-p (session-controller session) :key)))
                 (:foot (eq :pipe-visible (getf flags :text-reader)))
                 (:st (and (typep session 'iofile-print-session)
                           (getf (getf config :printer-policy) :enabled)
                           (control-capability-p (session-controller session) :printer)))))
      (make-cursor-view :session session :case-id id :size (chart-cell-size adapter) :crop (getf environment :crop)
                        :epoch (session-geometry-epoch session)))))

(defun chart-style-flags (mask)
  (loop for attribute in '(:bold :underline :reverse :blink) for index from 0
        when (logbitp index mask) collect attribute))

(defun chart-style-code (mask)
  (format nil "0~{;~D~}" (loop for n in '(1 4 7 5) for i from 0 when (logbitp i mask) collect n)))

(defun style-chart-index (mask letter)
  ;; Erase can leave reverse video all the way to the bottom. Keep its
  ;; controls above the stimulus so cleanup never touches that area.
  (if *reverse-erase-rows*
      (+ (* 80 (floor mask 8)) (* 7 (mod mask 8)) (* 2 letter))
      (+ (* 80 (+ 19 (floor mask 4))) (* 18 (mod mask 4)) (* 2 letter))))

(defun style-chart-letters (grid positions)
  ;; The fixed W control is present even if the only requested character
  ;; has a narrow stem. The canvas has nine slots per style.
  (let ((letters (list "W")))
    (loop for (row col) in positions for text = (grid-cell grid row col)
          do (unless (and (stringp text) (= 1 (length text)) (<= 33 (char-code (char text 0)) 126))
               (grid-readback-fail "style chart needs a printed ASCII character"))
             (pushnew text letters :test #'equal))
    (when (> (length letters) 9) (grid-readback-fail "too many different letters for the style chart"))
    (nreverse letters)))

(defun style-chart-row (letters)
  (let ((group (format nil "~{~A ~}" letters)))
    (string-right-trim " " (if *reverse-erase-rows*
                               (format nil "~8{~7A~}" (make-list 8 :initial-element group))
                               (format nil "~4{~18A~}" (make-list 4 :initial-element group))))))

(defun check-style-chart-text (before after &optional letters nonce adapter)
  (loop for row from 1 to 24
        for original = (grid-row-text before row)
        for spare = (if *reverse-erase-rows* (<= row 2) (>= row 20))
        for expected = (cond ((not spare) original)
                             ((not letters) "")
                             ((and *reverse-erase-rows* (= row 1))
                              (format nil "~60A~A" (style-chart-row letters) nonce))
                             (*reverse-erase-rows* (if (= (chart-mask-count adapter) 16)
                                                      (style-chart-row letters) ""))
                             ((= row 24) nonce)
                             ((>= row (+ 20 (floor (chart-mask-count adapter) 4))) "")
                             (t (style-chart-row letters)))
        unless (and (or (not spare) (equal original ""))
                    (equal expected (grid-row-text after row)))
          do (grid-readback-fail "unexpected text on row ~D during the style check" row)))

(defun draw-style-chart (session letters marker adapter)
  (dotimes (mask (chart-mask-count adapter))
    (multiple-value-bind (row col) (floor (style-chart-index mask 0) 80)
      (session-send session (list :csi (format nil "~D;~D" (1+ row) (1+ col)) #\H)))
    (dolist (letter letters)
      (session-send session (list :csi (chart-style-code mask) #\m) (list :text letter)
                    '(:csi "0" #\m) '(:text " "))))
  (if *reverse-erase-rows*
      (session-send session '(:csi "1;61" #\H) (list :text marker) '(:csi "2;79" #\H))
      (session-send session '(:csi "24;1" #\H) (list :text marker) '(:csi "24;24" #\H))))

(defun style-chart-tile (frame index &optional adapter)
  (pixel-image-rgba
   (cell-window-pixels frame (glyph-cell-window (list (1+ (floor index 80)) (1+ (mod index 80))))
                       (chart-cell-size adapter))))

(defun chart-phases (view adapter)
  (when (eq adapter :rio)
    (let ((a (cursor-view-snapshot view :style-chart)) (b (cursor-view-snapshot view :style-chart)))
      (unless (pixel-images-equal-p a b) (grid-readback-fail "the steady style chart changed"))
      (return-from chart-phases (values a b))))
  ;; A phase is identified by a blinking W next to a steady one, never
  ;; by a delay or the expected state of a test cell.
  (let ((bright nil) (dim nil))
    (loop repeat 12
          for frame = (cursor-view-snapshot view :style-chart)
          for steady = (style-chart-tile frame (style-chart-index 0 0))
          for blinking = (style-chart-tile frame (style-chart-index 8 0))
          do (if (equalp steady blinking) (setf bright frame) (setf dim frame))
             (when (and bright dim) (return (values bright dim)))
          finally (grid-readback-fail "the style control did not show both blink phases"))))

(defun style-grey-tile-p (tile low high octets)
  (and (= octets (length tile))
       (loop for i below octets by 4 for v = (aref tile i)
             always (and (= v (aref tile (+ i 1)) (aref tile (+ i 2)))
                         (= 255 (aref tile (+ i 3))) (<= low v high)))))

(defun style-ink (tile)
  (loop for i below (length tile) by 4 sum (aref tile i)))

(defun foot-blink-palette (foreground background faded)
  ;; For each possible glyph coverage, pixman rounds the foreground
  ;; and background contributions separately. Both frames must admit
  ;; the same coverage, including along antialiased edges.
  (let ((palette (make-array 256 :initial-element nil)))
    (dotimes (coverage 256 palette)
      (let ((base (round (* (- 255 coverage) background) 255)))
        (pushnew (+ base (round (* coverage faded) 255))
                 (aref palette (+ base (round (* coverage foreground) 255))))))))

(defparameter *foot-blink-palette* (foot-blink-palette 255 103 170))
(defparameter *foot-reversed-blink-palette* (foot-blink-palette 103 255 68))

(defun verify-style-controls (adapter bright dim)
  ;; Check the four labels independently. A table of different pictures
  ;; alone could accept a missing or transposed control.
  (let* ((foot (eq adapter :foot)) (steady (eq adapter :rio))
         (count (chart-mask-count adapter))
         (size (chart-cell-size adapter))
         (stride (* 4 (first size))) (octets (* stride (second size)))
         (background (if foot 103 0)) (foreground (if (eq adapter :st) 229 255))
         (underline (ecase adapter (:rio 12) (:foot 15) (:st 16))))
    (unless
        (and (= count (length bright) (length dim))
             (loop for mask below 8
                   for reverse = (logbitp 2 mask)
                   for fg = (if reverse background foreground)
                   for bg = (if reverse foreground background)
                   ;; Foot dims the foreground toward black by one third.
                   ;; st replaces it with the cell background.
                   for faded = (if foot (if reverse 68 170) bg)
                   for palette = (if reverse *foot-reversed-blink-palette* *foot-blink-palette*)
                   for tile = (aref bright mask)
                   for off = (unless steady (aref dim (+ 8 mask)))
                   always
                   (and (style-grey-tile-p tile background foreground octets)
                        (= bg (aref tile 0))
                        (equalp tile (aref dim mask))
                        (or steady
                            (and (style-grey-tile-p off (min faded bg) (max faded bg) octets)
                                 (= bg (aref off 0))
                                 (not (equalp tile off))
                                 (equalp tile (aref bright (+ 8 mask)))))
                        (loop for p below octets by 4
                              always
                              (and (= (+ background foreground)
                                      (+ (aref tile p) (aref (aref bright (logxor mask 4)) p)))
                                   (or (not foot) (member (aref off p) (aref palette (aref tile p))))
                                   (or (logbitp 1 mask)
                                       (= (aref (aref bright (+ 2 mask)) p)
                                          (if (= (floor p stride) underline) fg (aref tile p))))))))
             (> (style-ink (aref bright 0)) (* (floor octets 4) background))
             (> (style-ink (aref bright 1)) (style-ink (aref bright 0)))
             (= count (length (remove-duplicates
                            (map 'list #'cons bright dim) :test #'equalp))))
      (grid-readback-fail "the style chart is ambiguous or does not match the renderer"))))

(defun read-chart-style (adapter bright dim index letter)
  (flet ((samples (frame)
           (coerce (loop for mask below (chart-mask-count adapter)
                         collect (style-chart-tile frame (style-chart-index mask letter) adapter)) 'vector)))
    (let ((on (samples bright)) (off (samples dim))
          (a (style-chart-tile bright index adapter)) (b (style-chart-tile dim index adapter)))
      (verify-style-controls adapter on off)
      (let ((mask (loop for i below (length on)
                        when (and (equalp a (aref on i)) (equalp b (aref off i))) return i)))
        (unless mask (grid-readback-fail "test cell did not match both images of any style"))
        (chart-style-flags mask)))))

(defun read-reverse-space (adapter bright dim index letter)
  ;; In the two colour-free erase cases only SGR 7 can be active.
  ;; st tclearregion, Foot erase_cell_range and Rio blank_with_bg /
  ;; reset_region keep default colours in this situation. A reversed
  ;; blank therefore has the foreground fill, never a custom background.
  ;; Check both flat fills independently of the requested cell.
  (let ((background (if (eq adapter :foot) 103 0))
        (foreground (if (eq adapter :st) 229 255))
        (size (apply #'* 4 (chart-cell-size adapter))))
    (flet ((steady (i)
             (let ((tile (style-chart-tile bright i adapter)))
               (unless (equalp tile (style-chart-tile dim i adapter))
                 (grid-readback-fail "unstable space on the erase chart"))
               tile)))
      (let ((plain (steady (style-chart-index 0 letter)))
            (reverse (steady (style-chart-index 4 letter)))
            (target (steady index)))
        (unless (and (style-grey-tile-p plain background background size)
                     (style-grey-tile-p reverse foreground foreground size))
          (grid-readback-fail "the erase chart did not distinguish plain and reversed spaces"))
        (cond ((equalp target plain) nil)
              ((equalp target reverse) '(:reverse))
              (t (grid-readback-fail "erased cell did not match either space control")))))))

(defun decode-style-grid (adapter grid positions letters bright dim)
  (let ((attributes (make-array 24 :initial-element nil)))
    ;; Check W separately if it is not one of the requested letters.
    (read-chart-style adapter bright dim (style-chart-index 0 0) 0)
    (loop for (row col) in positions
          for index = (+ (* 80 (1- row)) (1- col))
          for letter = (position (grid-cell grid row col) letters :test #'equal)
          do (unless (svref attributes (1- row))
               (setf (svref attributes (1- row)) (make-array 80 :initial-element :unread)))
             (setf (svref (svref attributes (1- row)) (1- col))
                   (if (and *reverse-erase-rows* (equal " " (nth letter letters)))
                       (read-reverse-space adapter bright dim index letter)
                       (read-chart-style adapter bright dim index letter))))
    (make-grid :rows (grid-rows grid) :attributes attributes)))

(defun chart-style-grid (session view cursor clauses)
  (unless (and (eq session (cursor-view-session view))
               clauses
               (loop for clause in clauses
                     always (or (eq :cursor (first clause))
                                (and (eq :cell (first clause)) (or (= 4 (length clause)) (eq :attrs (fifth clause)))
                                     (typep (second clause) '(integer 1 19))
                                     (typep (third clause) '(integer 1 80))))))
    (grid-readback-fail "style chart only checks the requested ASCII cells"))
  (let* ((adapter (first *selected-text-observer*))
         (foot (eq adapter :foot))
         (original (native-text-dump session :read))
         (printed (loop for clause in clauses for row = (second clause) for col = (third clause)
                          when (and (eq :attrs (fifth clause)) (not (equal " " (grid-cell original row col))))
                            collect (list row col)))
         (positions (if *reverse-erase-rows*
                        (loop for clause in clauses when (eq :attrs (fifth clause))
                                collect (list (second clause) (third clause)))
                        printed))
         (letters (append (style-chart-letters original printed) (when *reverse-erase-rows* '(" "))))
         (nonce (print-nonce)))
    ;; Erase leaves the cursor on a target. Both observations take
    ;; place with the cursor parked next to the controls.
    (when (and *reverse-erase-rows*
               (or (> (length letters) 3) (some (lambda (pos) (< (first pos) 3)) positions)))
      (grid-readback-fail "insufficient room for the erase controls"))
    (when (and (not *reverse-erase-rows*) (member cursor positions :test #'equal))
      (grid-readback-fail "the cursor covers a requested style cell"))
    (check-style-chart-text original original)
    (let ((before (cursor-view-snapshot view :before-style))
          (decoded nil))
      (unwind-protect
           (progn
             (session-send session '(:esc "7"))
             ;; A reversed cell on Foot normally has black foreground.
             ;; Dimming black is invisible. Set the default background
             ;; temporarily so both blink states are distinguishable.
             (when foot (session-send session '(:osc "11;#676767")))
             (draw-style-chart session letters nonce adapter)
             (unless (equal (if *reverse-erase-rows* '(2 79) '(24 24)) (multiple-value-list (session-cpr session)))
               (grid-readback-fail "cursor missed the end of the style controls"))
             (check-style-chart-text original (native-text-dump session :style-chart nonce) letters nonce adapter)
             (multiple-value-bind (bright dim) (chart-phases view adapter)
               (setf decoded (decode-style-grid adapter original positions letters bright dim))))
        (if *reverse-erase-rows*
            (session-send session '(:csi "0" #\m) '(:csi "1;1" #\H) '(:csi "2" #\K)
                          '(:csi "2;1" #\H) '(:csi "2" #\K))
            (session-send session '(:csi "0" #\m) '(:csi "20;1" #\H) '(:csi "0" #\J)))
        (when foot (session-send session '(:osc "111")))
        (session-send session '(:esc "8")))
      (unless (equal cursor (multiple-value-list (session-cpr session)))
        (grid-readback-fail "the cursor did not return after the style check"))
      (check-style-chart-text original (native-text-dump session :restored))
      (unless (loop repeat 12 thereis
                (pixel-images-equal-p before (cursor-view-snapshot view :after-style)))
        (grid-readback-fail "the original screen did not return after the style check"))
      decoded)))
