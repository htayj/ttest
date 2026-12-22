(in-package #:ttest)

;; The picture comparison against an approved baseline is a regression
;; check. It stays separate from measurements against the same screen
;; or its recorded display settings. Only use reciprocal, identical
;; cold-start captures. Never compare one subject's font with another's.
(defparameter *appearance-tests*
  '(("dec-vt100/rendering/decdwl-doubles-glyph-width" :wide "appearance" "A line of wider letters")
    ("dec-vt100/rendering/decdhl-draws-two-halves" :tall "appearance" "Two rows make one tall line")
    ("dec-vt220/rendering/decdld-loads-custom-glyph" :download "custom-glyph" "Drawing a small downloaded hollow box")
    ("dec-vt220/rendering/dectcem-hides-cursor" :hide "appearance" "Hiding the text cursor")
    ("dec-vt100/rendering/decscnm-reverses-screen" :reverse "appearance" "Reversing the screen colours")
    ("dec-vt520/rendering/decscusr-selects-visible-shape" :shape ("block" "underline")
     "A block cursor and an underline cursor")))

(defun appearance-test (result)
  (let ((id (result-behaviour-id result)))
    (when (and (eq :visual-unconfirmed (result-outcome result))
               (not (or (result-conformance result) (result-leaked result)
                        (result-observed result) (result-expected result)))
               (member (result-test-id result) (list (concatenate 'string id "#scored")
                                                     (concatenate 'string id "#demo")) :test #'equal))
      (assoc id *appearance-tests* :test #'equal))))

(defun appearance-stimulus (test)
  (destructuring-bind (id kind snapshot title) test
    (declare (ignore id snapshot))
    (let ((clear '((:csi "2" #\J) (:csi "1;1" #\H)))
          (hide '(:csi "?25" #\l)))
      (case kind
        (:hide
         (list (apply #'wire-event :tx clear)
               (wire-event :tx (list :text title))
               (wire-event :tx '(:csi "8;1" #\H) '(:text "Cursor target: [ ]") '(:csi "8;17" #\H))))
        (:shape
         (list (apply #'wire-event :tx clear)
               (wire-event :tx (list :text title) '(:csi "8;1" #\H) '(:text "Cursor target: [ ]")
                           '(:csi "8;17" #\H) '(:csi "?25" #\h) '(:csi "2 " #\q))))
        (:reverse
         (list (apply #'wire-event :tx clear)
               (wire-event :tx (list :text title))
               (wire-event :tx '(:csi "6;1" #\H) '(:text "NORMAL COLOURS") '(:csi "?5" #\h) hide)))
        (:download
          (list (wire-event :tx '(:c0 :si) '(:esc "(B") (first clear) (second clear) (list :text title)
                            '(:dcs "0;1;0;4;1;1{ @~@@@@@~/NGGGGGN")
                            '(:csi "6;1" #\H) '(:text "ASCII: !!!")
                            '(:csi "8;1" #\H) '(:text "Custom: ") '(:esc "( @") '(:text "!!!") '(:esc "(B")
                            '(:csi "10;1" #\H) '(:text "Back to ASCII: !!!") hide)))
        (otherwise
          (list (apply #'wire-event :tx clear)
                (wire-event :tx (list :text title))
                (apply #'wire-event :tx '(:csi "6;1" #\H) '(:text "ABCDEFGH") '(:csi "8;1" #\H)
                       (append (ecase kind
                                 (:wide '((:esc "#6") (:text "ABCDEFGH")))
                                 (:tall '((:esc "#3") (:text "ABCDEFGH")
                                          (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH"))))
                               (list hide)))))))))

(defun appearance-delivery-p (test result probe)
  ;; Each capture needs its own answered DA1 immediately after the
  ;; corresponding stimulus. Never let the second reply cover both.
  (let ((events (case-wire-events result)) (da (getf probe :da1)))
    (flet ((delivered (sends)
             (and (loop for event in sends always (equalp event (pop events)))
                  (equalp (pop events) (wire-event :tx *da1-request*))
                  (equalp (join-octets (loop while (eq :rx (caar events)) collect (second (pop events))))
                          (concatenate 'vector #(27 91) (map 'vector #'char-code da))))))
      (and (stringp da) (da1-level (first (da1-parameters probe)))
           (every (lambda (event) (eq t (getf event :cleanup)))
                  (nthcdr (length events) (result-io result)))
           (delivered (appearance-stimulus test))
           (case (second test)
             (:shape (delivered (list (wire-event :tx '(:csi "4 " #\q)))))
             (:hide (delivered (list (wire-event :tx '(:csi "?25" #\l)))))
             (otherwise t))
           (null events)))))

(defun appearance-capture-p (item id name env)
  (let ((capture (getf item :capture)))
    (and (eq :png (getf item :kind)) (stringp (getf item :path))
         (equal (pathname-name (getf item :path)) (file-name-safe (evidence-stem id name)))
         (sha256-string-p (getf item :sha256)) (sha256-string-p (getf item :pixels-sha256))
         (eq :stable (getf capture :settle)) (not (getf capture :stability-excluded))
         (equal (getf env :crop) (getf capture :crop))
         (typep (getf capture :geometry-epoch) '(integer 0))
         ;; The Wayland adapter checks three identical frames over
         ;; 200 ms itself, without writing the X11 loop counters.
         (if (and (eq :foot (getf env :terminal)) (eq :sway (getf env :display)))
             (not (or (member :elapsed-ms capture) (member :retry-count capture)))
             (and (>= (getf capture :elapsed-ms 0) 200) (>= (getf capture :retry-count 0) 2))))))

(defun visible-cursor-reference-p (result env)
  ;; Both launches must supply the extra frame from their own instance.
  ;; It is measurement evidence only, never an authored snapshot.
  (let* ((evidence (result-evidence result)) (item (second evidence)))
    (and (= 2 (length evidence)) (eq :cursor-visible (reader-frame-role result item))
         (appearance-capture-p item (result-test-id result) *cursor-hide-control-name* env)
         (equal (pathname-directory (getf item :path)) (pathname-directory (getf (first evidence) :path)))
         (not (getf item :repeat)) (member (getf item :comparison) '(nil :not-tested)))))

(defun appearance-evidence-p (test run result other item &optional (index 0))
  (let* ((id (result-test-id result)) (receipt (getf item :repeat))
         (capture (getf item :capture)) (env (run-environment run))
         (instance (find id (getf (run-e2e run) :instances) :test #'equal :key (lambda (i) (getf i :case))))
         (peer (find id (getf (run-e2e other) :instances) :test #'equal :key (lambda (i) (getf i :case))))
         (source (getf receipt :source-hash))
         (names (if (listp (third test)) (third test) (list (third test))))
         (name (nth index names))
         (evidence (result-evidence result)))
    (and (eq :tty (run-backend run)) (equal env (getf instance :environment))
         (member (getf env :render-profile) '(:m3-static :m4-glyph))
         (equal (getf env :geometry) '(24 80)) (environment-pixels-p env)
         (sha256-string-p source)
         (eq result (pinned-run-result run (list :id id :behaviour (first test) :source-hash source)))
         (equal test (appearance-test result))
         (let ((visual (result-visual result)))
           (and name (= (* 2 (length names)) (length visual))
                (loop for snapshot in names for (check frame) on visual by #'cddr
                      always (and (eq :rgba-exact (getf check :method))
                                  (equal snapshot (getf check :snapshot)) (equal snapshot (getf frame :snapshot))
                                  (eq :visual-unconfirmed (getf check :outcome))
                                  (eq :visual-unconfirmed (getf frame :outcome))))))
         (appearance-delivery-p test result (getf instance :probe))
         (eq item (nth index evidence))
         (appearance-capture-p item id name env)
         (if (eq (second test) :hide)
             (visible-cursor-reference-p result env)
             (= (length names) (length evidence)))
         (every (lambda (frame)
                  (eql (getf (getf frame :capture) :geometry-epoch) (getf capture :geometry-epoch))) evidence)
         (eq :static (getf item :comparison))
         (eq nil (getf item :nondeterministic :absent))
         (equal (environment-fingerprint env) (getf item :environment-id))
         (eq t (getf receipt :cold-start))
         (equal id (getf receipt :test)) (equal name (getf receipt :snapshot))
         (equal (getf peer :id) (getf receipt :instance))
         (equal (run-id other) (getf receipt :run))
         (equal (getf receipt :hash) (getf item :pixels-sha256)))))

(defun matching-appearance-image (a b env path)
  (when (equal (getf a :pixels-sha256) (getf b :pixels-sha256))
    (let* ((dir (uiop:pathname-directory-pathname path))
           (one (checked-media-path dir (getf a :path) (getf a :sha256)))
           (two (checked-media-path dir (getf b :path) (getf b :sha256)))
           (image (load-pixel-image one)))
      (when (and (equal (getf a :pixels-sha256) (pixels-fingerprint image))
                 (or (equal (getf a :sha256) (getf b :sha256))
                     (pixel-images-equal-p image (load-pixel-image two)))
                 (equal (cddr (getf env :crop)) (list (pixel-image-width image) (pixel-image-height image))))
        image))))

(defun appearance-pair-image (test primary repeat result path &optional (index 0))
  ;; In addition to the bundle checks on read, join the two images to
  ;; the exact test, instance, pixel hash, file hash and capture crop.
  (let* ((peer (find (result-test-id result) (run-results repeat) :key #'result-test-id :test #'equal))
         (a (nth index (result-evidence result)))
         (b (and peer (nth index (result-evidence peer))))
         (env (run-environment primary)))
    (when (and a b (equal (run-environment repeat) env)
               (appearance-evidence-p test primary result repeat a index)
               (appearance-evidence-p test repeat peer primary b index)
               (equal (getf (getf a :repeat) :source-hash) (getf (getf b :repeat) :source-hash)))
      (matching-appearance-image a b env path))))

(defun appearance-layout-p (image size rows background)
  ;; Check every cell, including the blank gaps and everything outside
  ;; the test scene. A row marked :target is checked pixel by pixel below.
  (destructuring-bind (cw ch) size
    (and (= (pixel-image-width image) (* cw 80)) (= (pixel-image-height image) (* ch 24))
         (loop for row from 1 to 24 for line = (second (assoc row rows))
               always (cond ((eq line :target) t)
                            ((not line) (background-only-p image background
                                                          (list 0 (* (1- row) ch) (* 80 cw) ch)))
                            (t
                             (loop for col from 1 to 80
                                   for blank = (or (> col (length line)) (char= #\Space (char line (1- col))))
                                   always (eq blank
                                              (background-only-p image background
                                                                 (list (* (1- col) cw) (* (1- row) ch) cw ch))))))))))

(defun exact-doubling-p (normal target tall)
  (let* ((w (pixel-image-width normal)) (h (pixel-image-height normal))
         (a (pixel-image-rgba normal)) (b (pixel-image-rgba target)))
    (and (= (* 2 w) (pixel-image-width target))
         (= (* (if tall 2 1) h) (pixel-image-height target))
         (loop for y below (pixel-image-height target)
               always (loop for x below (* 2 w)
                            always (rgba-at-equal-p a b
                                                    (* 4 (+ (* (if tall (floor y 2) y) w) (floor x 2)))
                                                    (* 4 (+ (* y 2 w) x))))))))

(defun appearance-letter-size (test image size background)
  (let* ((tall (eq (second test) :tall))
         (rows (list* (list 1 (fourth test)) '(6 "ABCDEFGH") '(8 :target) (when tall '((9 :target))))))
    (when (and (appearance-layout-p image size rows background)
               ;; Eight different glyphs, excluding blanks or a row of
               ;; identical missing-glyph boxes.
               (glyph-distinguishable-p
                (loop for col from 1 to 8 collect (cell-window-pixels image (list :cells 6 col 6 col) size))))
      (let* ((control (cell-window-pixels image '(:cells 6 1 6 80) size))
             (normal (loop for row from 8 to (if tall 9 8)
                           always (pixel-images-equal-p control (cell-window-pixels image (list :cells row 1 row 80) size))))
             (scaled (and (exact-doubling-p
                           (cell-window-pixels image '(:cells 6 1 6 8) size)
                           (cell-window-pixels image (list :cells 8 1 (if tall 9 8) 16) size) tall)
                          (background-only-p
                           (cell-window-pixels image (list :cells 8 17 (if tall 9 8) 80) size) background))))
        (cond ((and normal (not scaled)) :single)
              ((and scaled (not normal)) (if tall :double-size :double-width)))))))

(defun appearance-download (test image size background)
  ;; The defined hollow box has ink on every row between top and
  ;; bottom. Require a gap between the exclamation stroke and its dot.
  (flet ((scene (line)
           (appearance-layout-p image size (list (list 1 (fourth test)) '(6 "ASCII: !!!")
                                                 (list 8 line) '(10 "Back to ASCII: !!!")) background)))
    (let ((start (cond ((scene "Custom: !!!") 9) ((scene "Custom: X!!!") 10))))
      (when start
        (let* ((mark (cell-window-pixels image '(:cells 6 8 6 8) size))
               (rows (loop for y below (second size)
                           unless (background-only-p mark background (list 0 y (first size) 1)) collect y)))
          (when (and rows (> (1+ (- (car (last rows)) (first rows))) (length rows))
                     (or (= start 9) (not (pixel-images-equal-p mark (cell-window-pixels image '(:cells 8 9 8 9) size))))
                     (loop for row in '(6 8 10) for first in (list 8 start 16)
                           always (loop for col from first below (+ first 3)
                                        always (pixel-images-equal-p
                                                mark (cell-window-pixels image (list :cells row col row col) size)))))
            (if (= start 9) :unchanged-exclamations :extra-before-exclamations)))))))

(defun appearance-policy (run result path)
  ;; read-run verifies each policy file and its completion receipt. Take
  ;; the palette from the instance that drew this scene, never a screenshot.
  (let* ((e2e (run-e2e run))
         (instance (find (result-test-id result) (getf e2e :instances) :test #'equal
                         :key (lambda (item) (getf item :case))))
         (record (find (getf instance :id) (getf e2e :semantic-configs) :test #'equal
                       :key (lambda (item) (getf item :instance))))
         (policy (when record
                   (first (memo-content-forms
                           (e2e-owned-file-under (uiop:pathname-directory-pathname path) (getf record :path)))))))
    (when (and instance policy
               (equal (semantic-config-fingerprint policy) (getf (run-environment run) :semantic-config-sha256)))
      policy)))

(defun appearance-grey-level (run result path)
  (let* ((policy (appearance-policy run result path)) (fg (getf policy :foreground)))
    (when (and (rgb24-string-p fg) (equal "000000" (getf policy :background)))
      (destructuring-bind (red green blue alpha) (glyph-rgba-color fg)
        (declare (ignore alpha))
        (when (and (= red green blue) (plusp red)) red)))))

(defun appearance-letter-colours-p (cell level ink)
  ;; Each letter must reach the exact ink colour. Antialiasing can use
  ;; only opaque shades between the two configured endpoints.
  (loop with rgba = (pixel-image-rgba cell)
        with found = nil
        for i from 0 below (length rgba) by 4 for red = (aref rgba i)
        unless (and (= red (aref rgba (+ i 1)) (aref rgba (+ i 2)))
                    (<= red level) (= 255 (aref rgba (+ i 3))))
          return nil
        when (= red ink) do (setf found t)
        finally (return found)))

(defun appearance-reversal (test image size background level)
  (when (typep level '(integer 1 255))
    (let* ((normal (equal background '(0 0 0 255)))
           (ink (if normal level 0))
           (lines (list (list 1 (fourth test)) '(6 "NORMAL COLOURS")))
           (letters (make-hash-table)))
      (when (and (or normal (equal background (list level level level 255)))
                 (appearance-layout-p image size lines background)
                 (loop for (row text) in lines
                       always
                       (loop for letter across text for col from 1
                             for cell = (cell-window-pixels image (list :cells row col row col) size)
                             for previous = (gethash letter letters)
                             always (cond ((char= letter #\Space) t)
                                          (previous (pixel-images-equal-p cell previous))
                                          ((appearance-letter-colours-p cell level ink)
                                           (setf (gethash letter letters) cell)))))
                 (glyph-distinguishable-p (loop for cell being the hash-values of letters collect cell)))
        (if normal :normal-colours :reversed-colours)))))

(defun appearance-underline-p (cell ink background)
  ;; A solid, uninterrupted bar in the bottom quarter. Some renderers
  ;; leave the last inter-character spacing column unpainted.
  (let* ((w (pixel-image-width cell)) (h (pixel-image-height cell))
         (rows (loop for y below h unless (background-only-p cell background (list 0 y w 1))
                       collect y)))
    (when (and rows (>= (first rows) (ceiling (* 3 h) 4))
               (= (length rows) (1+ (- (car (last rows)) (first rows)))))
      (let ((width (if (equal background (pixel-rgba cell (1- w) (first rows))) (1- w) w))
            ;; A half-covered top edge is possible at fractional
            ;; thickness. Still require a full line in the block colour.
            (edge (append (mapcar (lambda (c) (floor c 2)) (subseq ink 0 3)) '(255))))
        (and (>= width (ceiling (* w 9) 10))
             (loop for y in rows
                   for band = (list 0 y width 1)
                   always (and (or (background-only-p cell ink band)
                                   (and (rest rows) (= y (first rows)) (background-only-p cell edge band)))
                               (or (= width w) (equal background (pixel-rgba cell width y))))))))))

(defun appearance-cursor-shape (test first-frame second-frame size)
  (let ((background '(0 0 0 255))
        (region '(:cells 8 17 8 17)))
    (when (and first-frame second-frame (positive-integer-list-p size 2)
               (pixel-image-size-equal-p first-frame second-frame)
               (appearance-layout-p first-frame size
                                    (list (list 1 (fourth test)) '(8 "Cursor target: [X]")) background)
               (loop for offset from 3 below (length (pixel-image-rgba first-frame)) by 4
                     always (= 255 (aref (pixel-image-rgba first-frame) offset)))
               (not (pixel-images-equal-p (cell-window-pixels first-frame '(:cells 8 16 8 16) size)
                                          (cell-window-pixels first-frame '(:cells 8 18 8 18) size))))
      (let* ((before (cell-window-pixels first-frame region size))
             (after (cell-window-pixels second-frame region size))
             (ink (pixel-rgba before 0 0)))
        ;; The first request independently witnesses a filled cursor.
        ;; Nothing outside it may move or change colour between frames.
        (when (and (not (equal background ink)) (background-only-p before ink)
                   (= (differing-pixel-count first-frame second-frame) (differing-pixel-count before after)))
          (cond ((eq :hide (second test))
                 (cond ((background-only-p after background) :cursor-hidden)
                       ((pixel-images-equal-p before after) :cursor-visible)))
                ((pixel-images-equal-p before after) :still-block)
                ((appearance-underline-p after ink background) :block-then-underline)))))))

(defun appearance-reading (test image size &optional grey-level)
  (let ((background (pixel-rgba image 0 (1- (pixel-image-height image)))))
    (when (and (positive-integer-list-p size 2)
               (or (eq :reverse (second test)) (equal background '(0 0 0 255)))
               (loop for offset from 3 below (length (pixel-image-rgba image)) by 4
                     always (= 255 (aref (pixel-image-rgba image) offset))))
      (case (second test)
        (:reverse (appearance-reversal test image size background grey-level))
        ((:wide :tall) (appearance-letter-size test image size background))
        (:download (appearance-download test image size background))))))

(defun appearance-result-p (result)
  (and (consp (result-observed result)) (eq :appearance (first (result-observed result)))))

(defun appearance-verdict (test reading)
  (when reading
    (let* ((tall (eq :tall (second test)))
           (expected (ecase (second test) (:wide :double-width) (:tall :double-size)
                              (:download :hollow-box) (:reverse :reversed-colours) (:shape :block-then-underline)
                              (:hide :cursor-hidden)))
           (note (ecase reading
                   (:single (if tall
                                "Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall."
                                "Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide."))
                   (:double-width "Row 8 repeats every pixel column of the letters on row 6 twice, with the same height.")
                   (:double-size "Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down.")
                   (:reversed-colours "The entire background took the configured text colour. The title and NORMAL COLOURS are black.")
                   (:normal-colours "The background stayed black and the text kept its original colour. They should have exchanged colours.")
                   (:block-then-underline "The filled block between the brackets changed to a thin underline at the bottom of the same cell. All other pixels stayed the same.")
                   (:still-block "The cursor stayed a filled block between the brackets after the request for an underline. The two pictures are identical.")
                   (:cursor-hidden "The filled cursor was visible between the brackets before the hide request. Only that cell changed and it became blank.")
                   (:cursor-visible "The filled cursor was still visible between the brackets after the hide request. The two pictures are identical.")
                   (:extra-before-exclamations "Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.")
                   (:unchanged-exclamations "The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides."))))
      (list (if (eq reading expected) :pass :fail) (list :appearance reading) note
            :expected (list :appearance expected) :tier 4))))

(defun before-hide-image (primary repeat result path)
  ;; appearance-pair-image checked the scene and both reference frames.
  ;; Recheck the steady cursor policy and compare the references directly.
  (let ((env (run-environment primary))
        (other (find (result-test-id result) (run-results repeat) :key #'result-test-id :test #'equal)))
    (when (and other (cursor-hide-policy-p env (appearance-policy primary result path))
               (cursor-hide-policy-p env (appearance-policy repeat other path)))
      (matching-appearance-image (second (result-evidence result)) (second (result-evidence other)) env path))))

(defun reviewed-appearance-verdicts (primary repeat path)
  (when (and repeat (some #'appearance-test (run-results primary)) (row-replay-pair-p primary repeat))
    (loop for result in (run-results primary)
          for test = (appearance-test result)
          for image = (and test (appearance-pair-image test primary repeat result path))
          for level = (when (and image (eq :reverse (second test)))
                        (let ((value (appearance-grey-level primary result path)))
                          (and value (eql value (appearance-grey-level repeat result path)) value)))
          for size = (getf (run-environment primary) :cell-size)
          for reading = (when image
                          (case (second test)
                            (:shape (appearance-cursor-shape test image
                                                            (appearance-pair-image test primary repeat result path 1) size))
                            (:hide (appearance-cursor-shape test (before-hide-image primary repeat result path) image size))
                            (otherwise (appearance-reading test image size level))))
          when reading collect (cons (result-test-id result) (appearance-verdict test reading)))))
