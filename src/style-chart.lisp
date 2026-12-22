(in-package #:ttest)

;; The pinned st and Foot renderers select the bold face and underline,
;; exchange foreground and background, and change the foreground on the
;; shared blink clock directly from the stored cell flags. See st 0.9.3
;; xmakeglyphfontspecs/xdrawglyphfontspecs and Foot 1.28 render.c.
;; Only invert this mapping on a restricted, colour-free ASCII page. The
;; character always comes from an independent text copy.
(defun selected-style-chart-view (session id environment config e2e)
  (let ((adapter (first *selected-text-observer*)) (flags (getf config :terminal-flags)))
    (when (and (member adapter '(:st :foot)) (eq adapter (getf environment :terminal))
               (getf e2e :source-hash) (not (getf e2e :session-cases))
               (eq :m3-static (getf environment :render-profile)) (eq :m3-static (getf config :render-profile))
               (environment-p environment) (environment-pixels-p environment)
               (equal '(24 80) (getf environment :geometry)) (eql 1 (getf environment :scale))
               (equal '(10 19) (getf environment :cell-size))
               (equal (if (eq adapter :st) '(2 2 800 456) '(0 0 800 456)) (getf environment :crop))
               (equal (getf environment :semantic-config-sha256) (semantic-config-fingerprint config))
               (steady-cursor-policy-p adapter flags)
               (session-capture session) (session-controller session)
               (control-capability-p (session-controller session) :screenshot)
               (case adapter
                 (:foot (eq :pipe-visible (getf flags :text-reader)))
                 (:st (and (typep session 'iofile-print-session)
                           (getf (getf config :printer-policy) :enabled)
                           (control-capability-p (session-controller session) :printer)))))
      (make-cursor-view :session session :case-id id :size '(10 19) :crop (getf environment :crop)
                        :epoch (session-geometry-epoch session)))))

(defun chart-style-flags (mask)
  (loop for attribute in '(:bold :underline :reverse :blink) for index from 0
        when (logbitp index mask) collect attribute))

(defun chart-style-code (mask)
  (format nil "0~{;~D~}" (loop for n in '(1 4 7 5) for i from 0 when (logbitp i mask) collect n)))

(defun style-chart-index (mask letter)
  (+ (* 80 (+ 19 (floor mask 4))) (* 18 (mod mask 4)) (* 2 letter)))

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
  (string-right-trim " " (format nil "~4{~18A~}" (make-list 4 :initial-element (format nil "~{~A ~}" letters)))))

(defun check-style-chart-text (before after &optional letters nonce)
  (loop for row from 1 to 24
        for original = (grid-row-text before row)
        for expected = (cond ((< row 20) original)
                             ((not letters) "")
                             ((= row 24) nonce)
                             (t (style-chart-row letters)))
        unless (and (or (< row 20) (equal original ""))
                    (equal expected (grid-row-text after row)))
          do (grid-readback-fail "unexpected text on row ~D during the style check" row)))

(defun draw-style-chart (session letters marker)
  (dotimes (mask 16)
    (session-send session (list :csi (format nil "~D;~D" (+ 20 (floor mask 4)) (1+ (* 18 (mod mask 4)))) #\H))
    (dolist (letter letters)
      (session-send session (list :csi (chart-style-code mask) #\m) (list :text letter)
                    '(:csi "0" #\m) '(:text " "))))
  (session-send session '(:csi "24;1" #\H) (list :text marker) '(:csi "24;24" #\H)))

(defun style-chart-tile (frame index)
  (pixel-image-rgba
   (cell-window-pixels frame (glyph-cell-window (list (1+ (floor index 80)) (1+ (mod index 80)))) '(10 19))))

(defun chart-phases (view)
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

(defun style-grey-tile-p (tile low high)
  (and (= 760 (length tile))
       (loop for i below 760 by 4 for v = (aref tile i)
             always (and (= v (aref tile (+ i 1)) (aref tile (+ i 2)))
                         (= 255 (aref tile (+ i 3))) (<= low v high)))))

(defun style-ink (tile)
  (loop for i below 760 by 4 sum (aref tile i)))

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
  (let* ((foot (eq adapter :foot))
         (background (if foot 103 0)) (foreground (if foot 255 229))
         (underline (if foot 15 16)))
    (unless
        (and (= 16 (length bright) (length dim))
             (loop for mask below 8
                   for reverse = (logbitp 2 mask)
                   for fg = (if reverse background foreground)
                   for bg = (if reverse foreground background)
                   ;; Foot dims the foreground toward black by one third.
                   ;; st replaces it with the cell background.
                   for faded = (if foot (if reverse 68 170) bg)
                   for palette = (if reverse *foot-reversed-blink-palette* *foot-blink-palette*)
                   for tile = (aref bright mask)
                   for off = (aref dim (+ 8 mask))
                   always
                   (and (style-grey-tile-p tile background foreground)
                        (style-grey-tile-p off (min faded bg) (max faded bg))
                        (= bg (aref tile 0) (aref off 0))
                        (not (equalp tile off))
                        (equalp tile (aref dim mask))
                        (equalp tile (aref bright (+ 8 mask)))
                        (loop for p below 760 by 4
                              always
                              (and (= (+ background foreground)
                                      (+ (aref tile p) (aref (aref bright (logxor mask 4)) p)))
                                   (or (not foot) (member (aref off p) (aref palette (aref tile p))))
                                   (or (logbitp 1 mask)
                                       (= (aref (aref bright (+ 2 mask)) p)
                                          (if (= (floor p 40) underline) fg (aref tile p))))))))
             (> (style-ink (aref bright 0)) (* 190 background))
             (> (style-ink (aref bright 1)) (style-ink (aref bright 0)))
             (= 16 (length (remove-duplicates
                            (map 'list #'cons bright dim) :test #'equalp))))
      (grid-readback-fail "the style chart is ambiguous or does not match the renderer"))))

(defun read-chart-style (adapter bright dim index letter)
  (flet ((samples (frame)
           (coerce (loop for mask below 16
                         collect (style-chart-tile frame (style-chart-index mask letter))) 'vector)))
    (let ((on (samples bright)) (off (samples dim))
          (a (style-chart-tile bright index)) (b (style-chart-tile dim index)))
      (verify-style-controls adapter on off)
      (let ((mask (loop for i below 16
                        when (and (equalp a (aref on i)) (equalp b (aref off i))) return i)))
        (unless mask (grid-readback-fail "test cell did not match both phases of any style"))
        (chart-style-flags mask)))))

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
                   (read-chart-style adapter bright dim index letter)))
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
         (positions (loop for clause in clauses for row = (second clause) for col = (third clause)
                          when (and (eq :attrs (fifth clause)) (not (equal " " (grid-cell original row col))))
                            collect (list row col)))
         (letters (style-chart-letters original positions))
         (nonce (print-nonce)))
    (when (member cursor positions :test #'equal)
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
             (draw-style-chart session letters nonce)
             (unless (equal '(24 24) (multiple-value-list (session-cpr session)))
               (grid-readback-fail "cursor missed the end of the style controls"))
             (check-style-chart-text original (native-text-dump session :style-chart nonce) letters nonce)
             (multiple-value-bind (bright dim) (chart-phases view)
               (setf decoded (decode-style-grid adapter original positions letters bright dim))))
        (session-send session '(:csi "0" #\m) '(:csi "20;1" #\H) '(:csi "0" #\J))
        (when foot (session-send session '(:osc "111")))
        (session-send session '(:esc "8")))
      (unless (equal cursor (multiple-value-list (session-cpr session)))
        (grid-readback-fail "the cursor did not return after the style check"))
      (check-style-chart-text original (native-text-dump session :restored))
      (unless (loop repeat 12 thereis
                (pixel-images-equal-p before (cursor-view-snapshot view :after-style)))
        (grid-readback-fail "the original screen did not return after the style check"))
      decoded)))
