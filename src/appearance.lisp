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
     "A block cursor and an underline cursor")
    ("dec-vt100/rendering/decswl-draws-single-width-again" :single "appearance"
     "A wide line drawn at normal width again")
    ("dec-vt100/rendering/erase-draws-single-width-again" :erase "appearance"
     "An erased wide line drawn at normal width again")))

(defun appearance-test (result)
  (let ((id (result-behaviour-id result)))
    (when (and (eq :visual-unconfirmed (result-outcome result))
               (not (or (result-conformance result) (result-leaked result)
                        (result-observed result) (result-expected result)))
               (member (result-test-id result) (list (concatenate 'string id "#scored")
                                                     (concatenate 'string id "#demo")) :test #'equal))
      (assoc id *appearance-tests* :test #'equal))))

(defun appearance-stimulus (test &optional letters)
  (destructuring-bind (id kind snapshot title) test
    (declare (ignore id snapshot))
    (let ((clear '((:csi "2" #\J) (:csi "1;1" #\H)))
          (hide '(:csi "?25" #\l)))
      (case kind
        (:single
         (list (apply #'wire-event :tx clear)
               (wire-event :tx (list :text title))
               (wire-event :tx '(:csi "5;1" #\H) '(:esc "#6") '(:text "BIG"))))
        (:erase
         (list (wire-event :tx (first clear) '(:csi "5;1" #\H) '(:esc "#6") '(:text "WIDE"))))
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
          (list* (apply #'wire-event :tx clear)
                (wire-event :tx (list :text title))
                (apply #'wire-event :tx '(:csi "6;1" #\H) '(:text "ABCDEFGH") '(:csi "8;1" #\H)
                       (append (ecase kind
                                 (:wide '((:esc "#6") (:text "ABCDEFGH")))
                                 (:tall '((:esc "#3") (:text "ABCDEFGH")
                                          (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH"))))
                               (unless letters (list hide))))
                (when letters (list (wire-event :tx hide)))))))))

(defun appearance-delivery-p (test result probe &optional letters)
  ;; Each capture needs its own answered DA1 immediately after the
  ;; corresponding stimulus. Never let the second reply cover both.
  (let ((events (case-wire-events result)) (da (getf probe :da1))
        (change (and letters (letter-width-change (result-test-id result))))
        (comparison (and (not letters) (member (second test) '(:single :erase))
                         (= 3 (length (result-evidence result))))))
    (flet ((delivered (sends)
             (and (loop for event in sends always (equalp event (pop events)))
                  (equalp (pop events) (wire-event :tx *da1-request*))
                  (equalp (join-octets (loop while (eq :rx (caar events)) collect (second (pop events))))
                          (concatenate 'vector #(27 91) (map 'vector #'char-code da))))))
      (and (stringp da) (da1-level (first (da1-parameters probe)))
           (every (lambda (event) (eq t (getf event :cleanup)))
                  (nthcdr (length events) (result-io result)))
           (delivered
            (cond (change
                   (list (wire-event :tx '(:csi "2" #\J) '(:csi "5;1" #\H) '(:esc "#6")
                                     (list :text (if (eq :single (second test)) "BIG" "WIDE")))
                         (wire-event :tx '(:csi "?25" #\l))))
                  (comparison
                   (append (appearance-stimulus test) (list (wire-event :tx '(:csi "?25" #\l)))))
                  (t (appearance-stimulus test letters))))
           (case (cond (change :restore) (letters :letters) (t (second test)))
             (:restore
              (and (delivered (list (apply #'wire-event :tx change)))
                   (delivered (list (apply #'wire-event :tx *letter-width-control*)))
                   (equalp (pop events) (wire-event :tx '(:csi "?25" #\h)))))
             (:letters
              (and (delivered (list (wire-event :tx '(:csi "16;1" #\H) '(:text "HGFEDCBA") '(:csi "24;1" #\H))))
                   (equalp (pop events) (wire-event :tx '(:csi "?25" #\h)))))
             (:shape (delivered (list (wire-event :tx '(:csi "4 " #\q)))))
             ((:reverse :download)
              (or (= 1 (length (result-evidence result)))
                  (let ((forms (plain-page-control (result-test-id result))))
                    (and forms (= 2 (length (result-evidence result)))
                         (delivered (list (apply #'wire-event :tx forms)))))))
             (:hide (delivered (list (wire-event :tx '(:csi "?25" #\l)))))
             (:single
              (delivered (list (wire-event :tx '(:csi "5;1" #\H) '(:esc "#5")
                                           '(:csi "5;30" #\H) '(:text "Z") '(:csi "?25" #\l)))))
             (:erase
              (delivered (list (wire-event :tx '(:csi "2" #\J))
                               (wire-event :tx '(:csi "1;1" #\H) (list :text (fourth test))
                                           '(:csi "5;1" #\H) '(:text "BIG")
                                           '(:csi "5;30" #\H) '(:text "Z") '(:csi "?25" #\l)))))
             (otherwise t))
           (or (not comparison) (delivered (list (apply #'wire-event :tx *letter-width-control*))))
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

(defun appearance-reference-p (result env name role &optional (index 1))
  ;; Both launches must supply the extra frame from their own instance.
  ;; It is measurement evidence only, never an authored snapshot.
  (let* ((evidence (result-evidence result)) (item (nth index evidence)))
    (and item (eq role (reader-frame-role result item))
         (appearance-capture-p item (result-test-id result) name env)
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
         (case (second test)
           (:hide (and (= 2 (length evidence))
                       (appearance-reference-p result env *cursor-hide-control-name* :cursor-visible)))
           ((:reverse :download)
            (or (= 1 (length evidence))
                (and (= 2 (length evidence)) (eq :rio (getf env :terminal))
                     (equal '(7 14) (getf env :cell-size))
                     (appearance-reference-p result env *plain-page-name* :plain-page))))
           ((:single :erase)
            (and (equal id (concatenate 'string (first test) "#demo"))
                 (appearance-reference-p result env *wide-line-control-name* :wide-line)
                 (if (member (getf env :terminal) '(:vt100 :common-term :contour :wezterm))
                     (and (= 3 (length evidence))
                          (appearance-reference-p result env *letter-check-name* :letter-check 2))
                     (= 2 (length evidence)))))
           (otherwise (= (length names) (length evidence))))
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

(defun letter-row-span (image background)
  ;; Ignore only complete background rows above and below the letters.
  ;; Keep the full width, internal gaps and all antialiased pixels.
  (let ((w (pixel-image-width image)) (h (pixel-image-height image)))
    (flet ((ink-p (y) (not (background-only-p image background (list 0 y w 1)))))
      (let ((top (loop for y below h when (ink-p y) return y)))
        (when top
          (values top (loop for y downfrom (1- h) to top when (ink-p y) return (1+ y))))))))

(defun exact-doubling-p (normal target tall background)
  (let* ((w (pixel-image-width normal)) (h (pixel-image-height normal))
         (a (pixel-image-rgba normal)) (b (pixel-image-rgba target)))
    (and (= (* 2 w) (pixel-image-width target))
         (= (* (if tall 2 1) h) (pixel-image-height target))
         (flet ((row-matches-p (src dst)
                  (loop for x below (* 2 w)
                        always (rgba-at-equal-p a b (* 4 (+ (* src w) (floor x 2)))
                                                (* 4 (+ (* dst 2 w) x))))))
           (if tall
               ;; The baseline can move within the two rows. Both halves
               ;; must contribute to one complete, unclipped enlargement.
               (multiple-value-bind (start end) (letter-row-span normal background)
                 (multiple-value-bind (top bottom) (letter-row-span target background)
                   (and start top (< top h bottom) (= (- bottom top) (* 2 (- end start)))
                        (loop for src from start below end for dst from top by 2
                              always (and (row-matches-p src dst) (row-matches-p src (1+ dst)))))))
               (loop for y below h always (row-matches-p y y)))))))

;; A renderer can double the glyph bitmap at its original left bearing
;; with the space to the left of the bitmap unchanged. The normal glyph
;; alone determines the offset. Compare every pixel, including the blank
;; tail, without trying different alignments.
(defun fixed-bearing-doubling-p (normal target cell-width tall background)
  (let* ((w (pixel-image-width normal)) (h (pixel-image-height normal))
         (a (pixel-image-rgba normal)) (b (pixel-image-rgba target))
         (sy (if tall 2 1)) (span (* 2 cell-width)))
    (and (plusp cell-width) (zerop (mod w cell-width))
         (= (* 2 w) (pixel-image-width target)) (= (* sy h) (pixel-image-height target))
         (or (not tall)
             (multiple-value-bind (top bottom) (letter-row-span normal background)
               (and top (< (* 2 top) h (* 2 bottom)))))
         (loop for cell from 0 below w by cell-width
               for left = (loop for i below cell-width
                                unless (background-only-p normal background (list (+ cell i) 0 1 h))
                                  return i)
               always
               (if left
                   (and (or (zerop left)
                            (background-only-p target background (list (+ (* 2 cell) (- span left)) 0 left (* sy h))))
                        (loop for y below (* sy h)
                              always (loop for x below (- span left)
                                           always (rgba-at-equal-p
                                                   a b (* 4 (+ (* (floor y sy) w) cell (floor (+ x left) 2)))
                                                   (* 4 (+ (* 2 y w) (* 2 cell) x))))))
                   (background-only-p target background (list (* 2 cell) 0 span (* sy h))))))))

;; FreeType draws a fresh outline for each size. These are the RGBA
;; fingerprints of ABCDEFGH produced from the font alone (normal, wide,
;; tall). The unit check regenerates all six from the pinned typeface.
;; A match always needs BOTH the control and the requested larger size.
(defparameter *appearance-letter-references*
  '((:m3-static :normal "4e69263ae7bc406270165d563fe33691a7a04425c297a196d046dca62f886559"
                :wide   "787175699f0554a2fad308574cfa5cfd0b4e0197e077564f25b111687a27aac3"
                :tall   "1e5b2cb5c45c5b7f494be30ff9d45c06edfb81e52b6a9aa96379cf674029f375")
    (:m4-glyph  :normal "41eeb96b247ef8ffa0f20a34dddb2a1f92d9dfd44e9caf47843905523b67794b"
                :wide   "bff7ca1727d20f110e8a743e7221d2576a4d6d50acff32553f9f7a59d6c5fdfb"
                :tall   "ece8f373d86ff87e695d65e904026c1f838170d601896b8c6a040ee79319eeb4")))

(defun appearance-letter-profile (env policy)
  (let ((profile (getf env :render-profile)))
    (when (and (eq :wezterm (getf env :terminal)) (equal *wezterm-store* (getf env :package-store))
               (equal "wezterm-0-unstable-2026-11-08" (getf env :version))
               (equal '(10 19) (getf env :cell-size)) (equal '(24 80) (getf env :geometry))
               (eql 1 (getf env :scale)) (steady-appearance-policy-p env policy)
               (equal "ffffff" (getf policy :foreground)) (equal "000000" (getf policy :background)))
      (return-from appearance-letter-profile :fixed-bearing))
    (when (and (member profile '(:m3-static :m4-glyph))
               (eq :xterm (getf env :terminal)) (equal "xterm-412" (getf env :version))
               (equal '(10 19) (getf env :cell-size))
               (eql 1 (getf env :scale)) (eql 12 (getf env :font-size)) (eql 96 (getf env :dpi))
               (equal "ffffff" (getf policy :foreground)) (equal "000000" (getf policy :background))
               (every (lambda (key) (equal (getf policy key) (getf env key)))
                      '(:terminal :render-profile :font-files :scale :font-size :dpi))
               (equal (second (assoc "DejaVuSansMono.ttf" (getf env :font-files) :test #'equal))
                      "9d9bfebceb1c3f6f4ad383ded568a6926086208f43f7f92f92f7e93a1383fa38")
               (or (eq profile :m3-static)
                   (and (null (getf env :antialias :missing))
                        (eq :hintfull (getf env :hintstyle))
                        (eq :two-level (getf env :color-class))
                        (equal "2.14.3" (getf env :freetype-version)))))
      profile)))

;; These short runs are drawn with exactly the same FreeType settings
;; as ABCDEFGH above. No pixel from a terminal supplies a reference.
(defparameter *appearance-width-references*
  '((:m3-static
     :wide-big "00c8df1fd0a2b8a5522cf3f37b8bab72fe6f2c520b6492c452d7cb6fd4c62453"
     :wide-word "4a7b3dc1a6376fd53c1f9e68e60e622b85b996b9b5e84e0223007cdee37918f6"
     :wide-z "beceb19c8b949e80205f538e77a82f0e2b893fcf563648aedf4bf7892d32c39b"
     :big "6bd5afb867a356d201e16ad4a0729b9c9a7c04a13b5f94ec67565740801bfad6"
     :z "5359aecbe7aa8f8017c131362e427204cbf6c6ccbea8a01115def68227331939")
    (:m4-glyph
     :wide-big "7d90e73c49f364df90d58d217fcb298f53ddc3d5a647d1563127f4f8cbb8fb22"
     :wide-word "b1b20f7804e4c9ad6c8c676f80bb38c2d6a46aa13e15fb67177ec007a8386644"
     :wide-z "c8af36212848fb3c1cfc8f06e4daa4d33b8c77d8eea1ba8e6eb6ca485d9e4b73"
     :big "9c1906fd1d07816276f2179d3a9239ab7fe21b8a948dcb61573c16b7b7fef88a"
     :z "49bb17add31db26952cc4b761cadde37e79a2b1d2916e62ffcb047c9028e8f76")))

(defun appearance-restored-width (test before after size profile)
  (let* ((references (cdr (assoc profile *appearance-width-references*)))
         (erase (eq :erase (second test)))
         (word-end (if erase 8 6))
         (scene (list (list 1 (fourth test)) '(5 :target)))
         (black '(0 0 0 255)))
    (flet ((band (image start end)
             (cell-window-pixels image (list :cells 5 start 5 end) size)))
      (when (and before after references (equal size '(10 19))
                 (appearance-layout-p before size (if erase (rest scene) scene) black)
                 (appearance-layout-p after size scene black)
                 (or erase (pixel-images-equal-p (cell-window-pixels before '(:cells 1 1 1 80) size)
                                                 (cell-window-pixels after '(:cells 1 1 1 80) size)))
                 ;; Prove the wide precondition, including its two-cell cursor.
                 (equal (getf references (if erase :wide-word :wide-big))
                        (pixels-fingerprint (band before 1 word-end)))
                 (background-only-p (band before (1+ word-end) (+ 2 word-end)) '(255 255 255 255))
                 (background-only-p (band before (+ 3 word-end) 80) black))
        (flet ((match (scale letters z)
                 (let ((z-start (1+ (* scale 29))) (z-end (* scale 30)))
                   (and (equal (getf references letters) (pixels-fingerprint (band after 1 (* 3 scale))))
                        (background-only-p (band after (1+ (* 3 scale)) (1- z-start)) black)
                        (equal (getf references z) (pixels-fingerprint (band after z-start z-end)))
                        (background-only-p (band after (1+ z-end) 80) black)))))
          (cond ((match 1 :big :z) :restored-width)
                ((match 2 :wide-big :wide-z) :stayed-wide)))))))

(defun appearance-letter-size (test image size background &optional profile)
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
             (letters (cell-window-pixels image '(:cells 6 1 6 8) size))
             (target (cell-window-pixels image (list :cells 8 1 (if tall 9 8) 16) size))
             (clear (background-only-p
                     (cell-window-pixels image (list :cells 8 17 (if tall 9 8) 80) size) background))
             (reference (cdr (assoc profile *appearance-letter-references*))))
        (when clear
          (cond ((exact-doubling-p letters target tall background)
                 (unless normal (if tall :double-size :double-width)))
                (normal :single)
                ((and (eq profile :fixed-bearing)
                      (fixed-bearing-doubling-p letters target (first size) tall background))
                 (if tall :bitmap-double-size :bitmap-double-width))
                ((and reference (equal size '(10 19))
                      (equal (pixels-fingerprint letters) (getf reference :normal))
                      (equal (pixels-fingerprint target) (getf reference (second test))))
                 (if tall :font-double-size :font-double-width))))))))

(defun appearance-download (test image size background &optional printed-data matched-title)
  ;; The defined hollow box has ink on every row between top and
  ;; bottom. Require a gap between the exclamation stroke and its dot.
  (flet ((scene (line)
           ;; The VT100 ROM can draw the download bytes after the title.
           ;; The contradiction still requires all nine punctuation cells.
           (appearance-layout-p image size (list (list 1 (cond (matched-title :target)
                                                               (printed-data (concatenate 'string (fourth test)
                                                                                          "0;1;0;4;1;1{ @~@@@@@~/NGGGGGN"))
                                                               (t (fourth test)))) '(6 "ASCII: !!!")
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

(defun plain-page-contradiction (test image control size level)
  ;; A small antialiased font can paint into the space after a w or
  ;; never reach full intensity in a single letter. Require every pixel
  ;; of the page to match an independent, ordinary redraw in this window.
  ;; A difference cannot establish successful reversal or a custom glyph.
  (let ((black '(0 0 0 255)) (title (fourth test)))
    (when (and image control (typep level '(integer 1 255))
               (glyph-grid-image-p image '(24 80) size)
               (pixel-images-equal-p image control)
               (appearance-letter-colours-p control level level)
               (loop for letter across title for col from 1
                     always (or (char= letter #\Space)
                                (not (background-only-p
                                      (cell-window-pixels image (list :cells 1 col 1 col) size) black))))
               (background-only-p (cell-window-pixels image (list :cells 1 (1+ (length title)) 1 80) size) black))
      (case (second test)
        (:download
         (when (eq :unchanged-exclamations (appearance-download test image size black nil t))
           :unchanged-exclamations))
        (:reverse
         (let ((letters (make-hash-table)))
           (when (and (appearance-layout-p image size '((1 :target) (6 "NORMAL COLOURS")) black)
                      (loop for letter across "NORMAL COLOURS" for col from 1
                            for cell = (cell-window-pixels image (list :cells 6 col 6 col) size)
                            for previous = (gethash letter letters)
                            always (or (char= letter #\Space)
                                       (if previous (pixel-images-equal-p cell previous)
                                           (setf (gethash letter letters) cell))))
                      (glyph-distinguishable-p (loop for cell being the hash-values of letters collect cell)))
             :normal-colours)))))))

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

(defun appearance-reading (test image size &optional grey-level letter-profile)
  (let ((background (pixel-rgba image 0 (1- (pixel-image-height image)))))
    (when (and (positive-integer-list-p size 2)
               (or (eq :reverse (second test)) (equal background '(0 0 0 255)))
               (loop for offset from 3 below (length (pixel-image-rgba image)) by 4
                     always (= 255 (aref (pixel-image-rgba image) offset))))
      (case (second test)
        (:reverse (appearance-reversal test image size background grey-level))
        ((:wide :tall) (appearance-letter-size test image size background letter-profile))
        (:download (appearance-download test image size background))))))

(defun vt100-video-lines (image)
  ;; The flat shader has ten scans per 10 by 20 cell. Check all the
  ;; intervening lines before comparing the ten rows of video data.
  ;; Never crop out a cursor, recolour pixels or change a stored frame.
  (when (and image (= (pixel-image-width image) 800) (= (pixel-image-height image) 480)
             (two-level-p image '(189 189 189 255) '(0 0 0 255))
             (loop for row from 1 below 480 by 2
                   always (background-only-p image '(0 0 0 255) (list 0 row 800 1))))
    (let ((bytes (make-array (* 800 240 4) :element-type 'octet)))
      (loop for offset from 0 below (length bytes) by 3200
            do (replace bytes (pixel-image-rgba image) :start1 offset :end1 (+ offset 3200)
                        :start2 (* 2 offset)))
      (make-pixel-image :width 800 :height 240 :rgba bytes))))

(defun vt100-printed-shape-p (test frame1 frame2 profile)
  ;; The Level 1 parser can treat the final q in CSI Ps SP q as
  ;; ordinary text. Require the chart's actual q at both positions.
  (let ((a (vt100-video-lines frame1)) (b (vt100-video-lines frame2))
        (black '(0 0 0 255)) (size '(10 10)))
    (when (and a b
               (appearance-layout-p a size (list (list 1 (fourth test)) '(8 "Cursor target: [q]")) black)
               (appearance-layout-p b size (list (list 1 (fourth test)) '(8 "Cursor target: [qqX")) black)
               (background-only-p (cell-window-pixels b '(:cells 8 19 8 19) size) '(189 189 189 255))
               (= (differing-pixel-count a b) (differing-pixel-count a b '(170 70 20 10))))
      (multiple-value-bind (lookup fingerprint)
          (vt100-chart-lookup (merge-pathnames "goldens/vt100-chart/" (system-root)))
        (let* ((write (make-glyph-write :row 1 :column 1 :text "q" :width 1))
               (chart (glyph-atlas-window '(:cells 1 1 1 1) (make-glyph-candidate :writes (list write))
                                          '(10 20) lookup '(189 189 189 255) black)))
          (and chart
               (equal profile (vt100-glyph-profile-sha256
                               fingerprint (media-sha256 (merge-pathnames "nix/terminal-simulator-flat.shader" (system-root)))))
               (pixel-images-equal-p chart (cell-window-pixels frame1 '(:cells 8 17 8 17) '(10 20)))
               (pixel-images-equal-p chart (cell-window-pixels frame2 '(:cells 8 18 8 18) '(10 20)))))))))

(defun appearance-result-p (result)
  (and (consp (result-observed result)) (eq :appearance (first (result-observed result)))))

(defun appearance-verdict (test reading)
  (when reading
    (let* ((tall (eq :tall (second test)))
           (expected (ecase (second test) (:wide :double-width) (:tall :double-size)
                              ((:single :erase) :restored-width)
                              (:download :hollow-box) (:reverse :reversed-colours) (:shape :block-then-underline)
                              (:hide :cursor-hidden)))
           (observed (case reading
                       ((:bitmap-double-width :font-double-width) :double-width)
                       ((:bitmap-double-size :font-double-size) :double-size)
                       (otherwise reading)))
           (note (ecase reading
                   (:single (if tall
                                "Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall."
                                "Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide."))
                   (:double-width "Row 8 repeats every pixel column of the letters on row 6 twice, with the same height.")
                   (:double-size "Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down.")
                   (:bitmap-double-width "Each letter on row 8 starts at its original distance from the left of its cell. Its pixels match row 6 exactly at twice the width.")
                   (:bitmap-double-size "Each letter across rows 8 and 9 keeps its original left margin. Its pixels match row 6 exactly at twice the width and height.")
                   (:font-double-width "The letters match DejaVu Sans Mono pixel for pixel at normal size on row 6 and twice the width on row 8.")
                   (:font-double-size "The letters match DejaVu Sans Mono pixel for pixel at normal size on row 6 and twice the width and height across rows 8 and 9.")
                   (:restored-width "Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.")
                   (:stayed-wide "Row 5 started with double-width letters. BIG stayed twice as wide and the Z still fills columns 59 and 60.")
                   (:reversed-colours "The entire background took the configured text colour. The title and NORMAL COLOURS are black.")
                   (:normal-colours "The background stayed black and the text kept its original colour. They should have exchanged colours.")
                   (:block-then-underline "The filled block between the brackets changed to a thin underline at the bottom of the same cell. All other pixels stayed the same.")
                   (:still-block "The cursor stayed a filled block between the brackets after the request for an underline. The two pictures are identical.")
                   (:printed-shape "Each shape request printed its final q. Both letters match the VT100 character chart and the cursor is a block after the second letter.")
                   (:cursor-hidden "The filled cursor was visible between the brackets before the hide request. Only that cell changed and it became blank.")
                   (:cursor-visible "The filled cursor was still visible between the brackets after the hide request. The two pictures are identical.")
                   (:extra-before-exclamations "Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.")
                   (:unchanged-exclamations "The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides."))))
      (list (if (eq observed expected) :pass :fail) (list :appearance reading) note
            :expected (list :appearance expected) :tier 4))))

(defun appearance-reference-image (primary repeat result path &optional (index 1))
  ;; appearance-pair-image checked the scene and both reference frames.
  ;; Recheck the cursor policy and compare the references directly.
  (let ((env (run-environment primary))
        (other (find (result-test-id result) (run-results repeat) :key #'result-test-id :test #'equal)))
    (when (and other (appearance-control-policy-p env (appearance-policy primary result path))
               (appearance-control-policy-p env (appearance-policy repeat other path)))
      (matching-appearance-image (nth index (result-evidence result)) (nth index (result-evidence other)) env path))))

(defun letter-scene-test (result)
  ;; Only visible comparisons with an absent atlas. Never override a
  ;; failed calibration, an experiment or an existing atlas verdict.
  (let* ((kind (letter-scene-kind (result-test-id result)))
         (test (and kind (assoc (result-behaviour-id result) *appearance-tests* :test #'equal)))
         (record (and test (glyph-scaled-result-observation result))))
    (when (and record (eq kind (second test)) (eq :unobservable (result-outcome result))
               (eq :unobservable (result-conformance-outcome result))
               (not (or (result-leaked result) (result-visual result)))
               ;; The static renderer has no glyph environment. A glyph
               ;; renderer can instead report a missing subject profile.
               (or (equal record (glyph-scaled-absent ":glyph-scaled needs an integral UTF-8 m4-glyph capture profile"))
                   (equal record (glyph-scaled-absent ":glyph-scaled needs a calibrated xterm profile")))
               (equal (result-expected result)
                      (list :glyph-scaled
                            (if (member kind '(:single :erase))
                                '(:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single :versus (:stayed-wide) :about :visible)
                                (list :block
                                      (append '((:row 6 "ABCDEFGH") (:row 7 ""))
                                              (ecase kind
                                                (:wide '((:row 8 "ABCDEFGH" :scale :double-width)))
                                                (:tall '((:row 8 "ABCDEFGH" :scale :top)
                                                         (:row 9 "ABCDEFGH" :scale :bottom)))))
                                      :versus '(:single :spaced) :about :visible :attribute-before-write t)))))
      test)))

(defun letter-scene-evidence-p (test run result source)
  (let* ((id (result-test-id result)) (env (run-environment run))
         (instance (find id (getf (run-e2e run) :instances) :test #'equal :key (lambda (i) (getf i :case))))
         (change (letter-width-change id))
         (items (result-evidence result)))
    (and test (equal test (letter-scene-test result))
         (eq :tty (run-backend run)) (equal env (getf instance :environment))
         (not (eq :xterm (getf env :terminal))) (environment-pixels-p env)
         (equal '(24 80) (getf env :geometry)) (sha256-string-p source)
         (eq result (pinned-run-result run (list :id id :behaviour (first test) :source-hash source)))
         (appearance-delivery-p test result (getf instance :probe) t)
         (= (if change 3 2) (length items))
         (loop for item in items
               for role in (if change '(:wide-line :letter-scene :letter-check) '(:letter-scene :letter-check))
               for name in (append (when change (list *wide-line-control-name*)) (list *letter-scene-name* *letter-check-name*))
               always (and (eq role (reader-frame-role result item)) (appearance-capture-p item id name env)
                           (equal (pathname-directory (getf (first items) :path)) (pathname-directory (getf item :path)))
                           (eql (getf (getf (first items) :capture) :geometry-epoch)
                                (getf (getf item :capture) :geometry-epoch))
                           (not (or (getf item :repeat) (getf item :nondeterministic)))
                           (member (getf item :comparison) '(nil :not-tested)))))))

(defun letter-scene-reading (test scene check size &optional profile)
  (when (and scene check (pixel-image-size-equal-p scene check))
    (let ((reading (appearance-reading test scene size nil profile)))
      (when (and reading
                 (loop for window in '((:cells 1 1 15 80) (:cells 16 9 16 80) (:cells 17 1 24 80))
                       always (pixel-images-equal-p (cell-window-pixels scene window size)
                                                    (cell-window-pixels check window size)))
                 (loop for i from 1 to 8 for j downfrom 8
                       always (pixel-images-equal-p (cell-window-pixels scene (list :cells 6 i 6 i) size)
                                                    (cell-window-pixels check (list :cells 16 j 16 j) size))))
        reading))))

(defun letter-width-reading (test before after check size &optional demo profile)
  ;; A normal Z at column 30 occupies cells 59 and 60 if the line
  ;; stayed wide. Check the entire row against both possibilities.
  (let* ((black '(0 0 0 255))
         (erase (eq :erase (second test)))
         (end (if erase 4 3))
         (line (concatenate 'string "BIG" (make-string 26 :initial-element #\Space) "Z"))
         (rows (append (when demo (list (list 1 (fourth test)))) '((5 :target)))))
    (flet ((doubled (normal wide)
             (or (exact-doubling-p normal wide nil black)
                 (and (eq :fixed-bearing profile)
                      (fixed-bearing-doubling-p normal wide (first size) nil black))))
           (band (image row start stop)
             (cell-window-pixels image (list :cells row start row stop) size)))
      (when (and before after check (positive-integer-list-p size 2)
                 (appearance-layout-p before size (if erase '((5 :target)) rows) black)
                 (appearance-layout-p after size rows black)
                 (appearance-layout-p check size (append rows (list '(16 "WIDE") (list 17 line))) black)
                 (or (not demo)
                     (and (or erase (pixel-images-equal-p (band before 1 1 80) (band after 1 1 80)))
                          (pixel-images-equal-p (band after 1 1 80) (band check 1 1 80))))
                 (loop for i from 3 below (length (pixel-image-rgba check)) by 4
                       always (= 255 (aref (pixel-image-rgba check) i)))
                 (pixel-images-equal-p (band after 5 1 80) (band check 5 1 80))
                 ;; Check every control glyph. I occurs in both words.
                 (pixel-images-equal-p (band check 16 2 2) (band check 17 2 2))
                 (glyph-distinguishable-p
                  (loop for (row col) in '((16 1) (16 2) (16 3) (16 4) (17 1) (17 3) (17 30))
                        collect (band check row col col)))
                 (doubled (band check (if erase 16 17) 1 end) (band before 5 1 (* 2 end)))
                 (background-only-p (band before 5 (1+ (* 2 end)) 80) black))
        (let ((target (band after 5 1 80)))
          (cond ((pixel-images-equal-p (band check 17 1 80) target) :restored-width)
                ((doubled (band check 17 1 40) target) :stayed-wide)))))))

(defun letter-scene-pair (test primary repeat result path)
  ;; These reader frames have no authored snapshot names or regression
  ;; receipts. Verify every complete capture in both cold instances.
  (let* ((id (result-test-id result))
         (peer (find id (run-results repeat) :key #'result-test-id :test #'equal))
         (instance (find id (getf (run-e2e primary) :instances) :key (lambda (i) (getf i :case)) :test #'equal))
         (source (getf (getf instance :e2e) :source-hash))
         (env (run-environment primary)))
    (when (and peer (equal env (run-environment repeat))
               (letter-scene-evidence-p test primary result source)
               (letter-scene-evidence-p test repeat peer source)
               (appearance-control-policy-p env (appearance-policy primary result path))
               (appearance-control-policy-p env (appearance-policy repeat peer path)))
      (flet ((frame (n)
               (matching-appearance-image (nth n (result-evidence result)) (nth n (result-evidence peer)) env path)))
        (let* ((firmware (eq :vt100 (getf env :terminal)))
               (profile (and (eq :wezterm (getf env :terminal))
                             (eq :fixed-bearing (appearance-letter-profile env (appearance-policy primary result path)))
                             (appearance-letter-profile env (appearance-policy repeat peer path))))
               (size (if firmware '(10 10) (getf env :cell-size))))
          (flet ((sample (n) (if firmware (vt100-video-lines (frame n)) (frame n))))
            (if (letter-width-change id)
                (letter-width-reading test (sample 0) (sample 1) (sample 2) size nil profile)
                (letter-scene-reading test (sample 0) (sample 1) size profile))))))))

(defun glyph-contradiction-kind (result env)
  (let ((id (result-test-id result)))
    (cond ((and (eq :xterm (getf env :terminal)) (equal "xterm-412" (getf env :version))
                (equal '(10 19) (getf env :cell-size))
                (member id '("dec-vt100/charset/scs-uk-set-shows-pound#pound"
                             "dec-vt100/charset/scs-uk-set-shows-pound#demo") :test #'equal))
           :boxed-pound)
          ((and (eq :vt100 (getf env :terminal)) (eq :dec-vt100 (getf env :reference-encoding))
                (eq :rom (getf env :box-drawing)) (equal '(10 20) (getf env :cell-size))
                (member id '("dec-vt220/reset/decstr-resets-character-sets#designation-and-shift"
                             "dec-vt220/reset/decstr-resets-character-sets#demo") :test #'equal))
           :shifted-lines))))

(defun glyph-contradiction-p (kind target control labels size)
  ;; The windows include one blank guard row above and below. Identify a
  ;; specific wrong image. No fuzzy matches and no verdict for other ink.
  (let ((black '(0 0 0 255)))
    (flet ((band (image row left right)
             (cell-window-pixels image (list :cells row left row right) size)))
      (ecase kind
        (:boxed-pound
         ;; xterm 412, fontutils.c, xtermDrawBoxChar. At this cell size
         ;; the one-pixel outline starts at (1,1) and ends at (9,18).
         (and (member labels '(("£1£" "#1#") ("£1ABC" "#1ABC")) :test #'equal)
              (loop for c across (first labels) for i from 1
                    for seen = (band target 2 i i) for expected = (band control 2 i i)
                    always (if (char= c #\POUND_SIGN)
                               (and (not (pixel-images-equal-p seen expected))
                                    (loop for y below 19 always
                                      (loop for x below 10
                                            for border = (and (plusp x) (plusp y)
                                                              (or (= x 1) (= x 9) (= y 1) (= y 18)))
                                            always (equal (pixel-rgba seen x y) (if border '(255 255 255 255) black)))))
                               (pixel-images-equal-p seen expected)))
              (background-only-p (band target 2 (1+ (length (first labels))) 80) black)))
        (:shifted-lines
         ;; Each row has an extra scan line, followed by the *entire*
         ;; declared line-drawing alternative, displaced by one cell.
         (and (equal labels '(("lqqk" "lqqk") ("┌──┐" "lqqk") ("lqqk" "┌──┐") ("┌──┐" "┌──┐")))
              (loop for row in '(2 3)
                    for prefix = (band target row 1 1)
                    always (and (loop for y below 20
                                      always (background-only-p prefix (if (= y 4) '(189 189 189 255) black)
                                                                (list 0 y 10 1)))
                                (pixel-images-equal-p (band target row 2 5) (band control row 1 4))
                                (background-only-p (band target row 6 80) black)))))))))

(defun measured-appearance-reading (test primary repeat result path image level profile)
  (let* ((env (run-environment primary))
         (firmware (eq :vt100 (getf env :terminal)))
         (size (if firmware '(10 10) (getf env :cell-size)))
         (kind (second test)))
    (when (and firmware (not (vt100-appearance-policy-p env (appearance-policy primary result path))))
      (return-from measured-appearance-reading nil))
    (flet ((sample (frame) (if firmware (vt100-video-lines frame) frame)))
      (let ((scene (sample image)))
        (when scene
          (case kind
            (:shape
             (let ((other (appearance-pair-image test primary repeat result path 1)))
               (if firmware
                   (and (vt100-printed-shape-p test image other
                                              (getf (appearance-policy primary result path) :glyph-profile-sha256))
                        :printed-shape)
                   (appearance-cursor-shape test scene other size))))
            (:hide
             (let ((seen (appearance-cursor-shape
                          test (sample (appearance-reference-image primary repeat result path)) scene size)))
               ;; Seeing an active cursor disproves hiding it. A blank
               ;; frame on a blinking display cannot establish hiding.
               (unless (and firmware (eq seen :cursor-hidden)) seen)))
            ((:single :erase)
             (let ((before (sample (appearance-reference-image primary repeat result path))))
               (if (= 3 (length (result-evidence result)))
                   (letter-width-reading test before scene
                                         (sample (appearance-reference-image primary repeat result path 2)) size t profile)
                   (appearance-restored-width test before scene size profile))))
            ((:download :reverse)
             (if (= 2 (length (result-evidence result)))
                 (plain-page-contradiction test scene (appearance-reference-image primary repeat result path)
                                           size level)
                 (or (appearance-reading test scene size level profile)
                     (and firmware (eq :download kind) (appearance-download test scene size '(0 0 0 255) t)))))
            (otherwise (appearance-reading test scene size level profile))))))))

(defun reviewed-appearance-verdicts (primary repeat path)
  (when (and repeat (or (some #'appearance-test (run-results primary))
                        (some #'letter-scene-test (run-results primary)))
             (row-replay-pair-p primary repeat))
    (loop for result in (run-results primary)
          for test = (appearance-test result)
          for image = (and test (appearance-pair-image test primary repeat result path))
          for level = (when (and image (member (second test) '(:reverse :download)))
                        (let ((value (appearance-grey-level primary result path)))
                          (and value (eql value (appearance-grey-level repeat result path)) value)))
          for profile = (when (and image (member (second test) '(:wide :tall :single :erase)))
                          (let ((value (appearance-letter-profile (run-environment primary)
                                                                  (appearance-policy primary result path))))
                            (and value (eq value (appearance-letter-profile (run-environment repeat)
                                                                            (appearance-policy repeat result path)))
                                 value)))
          for reading = (when image
                          (measured-appearance-reading test primary repeat result path image level profile))
          for letters = (and (not test) (letter-scene-test result))
          for measured = (or reading (and letters (letter-scene-pair letters primary repeat result path)))
          when measured
            collect (let ((verdict (appearance-verdict (or test letters) measured)))
                      (when (eq :vt100 (getf (run-environment primary) :terminal))
                        (setf (third verdict)
                              (concatenate 'string (third verdict)
                                           " The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.")))
                      (cons (result-test-id result) verdict)))))
