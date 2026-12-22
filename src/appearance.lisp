(in-package #:ttest)

;; The picture comparison against an approved baseline is a regression
;; check. It stays separate from these measurements of a relationship
;; between two parts of the SAME screen. Only use reciprocal, identical
;; cold-start captures. Never compare one subject's font with another's.
(defparameter *appearance-tests*
  '(("dec-vt100/rendering/decdwl-doubles-glyph-width" :wide "appearance" "A line of wider letters")
    ("dec-vt100/rendering/decdhl-draws-two-halves" :tall "appearance" "Two rows make one tall line")
    ("dec-vt220/rendering/decdld-loads-custom-glyph" :download "custom-glyph" "Drawing a small downloaded hollow box")))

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
      (if (eq kind :download)
          (list (wire-event :tx '(:c0 :si) '(:esc "(B") (first clear) (second clear) (list :text title)
                            '(:dcs "0;1;0;4;1;1{ @~@@@@@~/NGGGGGN")
                            '(:csi "6;1" #\H) '(:text "ASCII: !!!")
                            '(:csi "8;1" #\H) '(:text "Custom: ") '(:esc "( @") '(:text "!!!") '(:esc "(B")
                            '(:csi "10;1" #\H) '(:text "Back to ASCII: !!!") hide))
          (list (apply #'wire-event :tx clear)
                (wire-event :tx (list :text title))
                (apply #'wire-event :tx '(:csi "6;1" #\H) '(:text "ABCDEFGH") '(:csi "8;1" #\H)
                       (append (ecase kind
                                 (:wide '((:esc "#6") (:text "ABCDEFGH")))
                                 (:tall '((:esc "#3") (:text "ABCDEFGH")
                                          (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH"))))
                               (list hide))))))))

(defun appearance-delivery-p (test result probe)
  ;; The DA1 behind the last write must be answered before the capture.
  (let* ((sends (appearance-stimulus test)) (events (case-wire-events result))
         (later (nthcdr (length sends) events)) (da (getf probe :da1)))
    (and (stringp da) (da1-level (first (da1-parameters probe)))
         (every (lambda (event) (eq t (getf event :cleanup)))
                (nthcdr (length events) (result-io result)))
         (equalp sends (subseq events 0 (min (length sends) (length events))))
         (equalp (first later) (wire-event :tx *da1-request*))
         (every (lambda (event) (eq :rx (first event))) (rest later))
         (equalp (join-octets (mapcar #'second (rest later)))
                 (concatenate 'vector #(27 91) (map 'vector #'char-code da))))))

(defun appearance-evidence-p (test run result other item)
  (let* ((id (result-test-id result)) (receipt (getf item :repeat))
         (capture (getf item :capture)) (env (run-environment run))
         (instance (find id (getf (run-e2e run) :instances) :test #'equal :key (lambda (i) (getf i :case))))
         (peer (find id (getf (run-e2e other) :instances) :test #'equal :key (lambda (i) (getf i :case))))
         (source (getf receipt :source-hash)))
    (and (eq :tty (run-backend run)) (equal env (getf instance :environment))
         (member (getf env :render-profile) '(:m3-static :m4-glyph))
         (equal (getf env :geometry) '(24 80)) (environment-pixels-p env)
         (sha256-string-p source)
         (eq result (pinned-run-result run (list :id id :behaviour (first test) :source-hash source)))
         (equal test (appearance-test result))
         (let ((visual (result-visual result)))
           (and (= 2 (length visual)) (eq :rgba-exact (getf (first visual) :method))
                (every (lambda (v)
                         (and (equal (third test) (getf v :snapshot))
                              (eq :visual-unconfirmed (getf v :outcome)))) visual)))
         (appearance-delivery-p test result (getf instance :probe))
         (equal (list item) (result-evidence result))
         (eq :png (getf item :kind)) (eq :static (getf item :comparison))
         (eq nil (getf item :nondeterministic :absent))
         (equal (environment-fingerprint env) (getf item :environment-id))
         (sha256-string-p (getf item :sha256)) (sha256-string-p (getf item :pixels-sha256))
         (eq :stable (getf capture :settle)) (not (getf capture :stability-excluded))
         (equal (getf env :crop) (getf capture :crop))
         (typep (getf capture :geometry-epoch) '(integer 0))
         ;; The Wayland adapter checks three identical frames over
         ;; 200 ms itself, without writing the X11 loop counters.
         (if (and (eq :foot (getf env :terminal)) (eq :sway (getf env :display)))
             (not (or (member :elapsed-ms capture) (member :retry-count capture)))
             (and (>= (getf capture :elapsed-ms 0) 200) (>= (getf capture :retry-count 0) 2)))
         (eq t (getf receipt :cold-start))
         (equal id (getf receipt :test)) (equal (third test) (getf receipt :snapshot))
         (equal (getf peer :id) (getf receipt :instance))
         (equal (run-id other) (getf receipt :run))
         (equal (getf receipt :hash) (getf item :pixels-sha256)))))

(defun appearance-pair-image (test primary repeat result path)
  ;; In addition to the bundle checks on read, join the two images to
  ;; the exact test, instance, pixel hash, file hash and capture crop.
  (let* ((peer (find (result-test-id result) (run-results repeat) :key #'result-test-id :test #'equal))
         (a (first (result-evidence result)))
         (b (and peer (first (result-evidence peer))))
         (env (run-environment primary)))
    (when (and a b (equal (run-environment repeat) env)
               (appearance-evidence-p test primary result repeat a)
               (appearance-evidence-p test repeat peer primary b)
               (equal (getf (getf a :repeat) :source-hash) (getf (getf b :repeat) :source-hash))
               (equal (getf a :pixels-sha256) (getf b :pixels-sha256)))
      (let* ((dir (uiop:pathname-directory-pathname path))
             (one (checked-media-path dir (getf a :path) (getf a :sha256)))
             (two (checked-media-path dir (getf b :path) (getf b :sha256)))
             (image (load-pixel-image one)))
        (when (and (equal (getf a :pixels-sha256) (pixels-fingerprint image))
                   (or (equal (getf a :sha256) (getf b :sha256))
                       (pixel-images-equal-p image (load-pixel-image two)))
                   (equal (cddr (getf env :crop)) (list (pixel-image-width image) (pixel-image-height image))))
          image)))))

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
  (when (appearance-layout-p image size (list (list 1 (fourth test))
                                               '(6 "ASCII: !!!") '(8 "Custom: !!!") '(10 "Back to ASCII: !!!"))
                             background)
    (let* ((mark (cell-window-pixels image '(:cells 6 8 6 8) size))
           (rows (loop for y below (second size)
                       unless (background-only-p mark background (list 0 y (first size) 1)) collect y)))
      (when (and rows (> (1+ (- (car (last rows)) (first rows))) (length rows))
                 (loop for (row start) in '((6 8) (8 9) (10 16))
                       always (loop for col from start below (+ start 3)
                                    always (pixel-images-equal-p
                                            mark (cell-window-pixels image (list :cells row col row col) size)))))
        :unchanged-exclamations))))

(defun appearance-reading (test image size)
  (let ((background (pixel-rgba image 0 (1- (pixel-image-height image)))))
    (when (and (positive-integer-list-p size 2) (equal background '(0 0 0 255))
               (loop for offset from 3 below (length (pixel-image-rgba image)) by 4
                     always (= 255 (aref (pixel-image-rgba image) offset))))
      (case (second test)
        ((:wide :tall) (appearance-letter-size test image size background))
        (:download (appearance-download test image size background))))))

(defun appearance-result-p (result)
  (and (consp (result-observed result)) (eq :appearance (first (result-observed result)))))

(defun appearance-verdict (test reading)
  (when reading
    (let* ((tall (eq :tall (second test)))
           (expected (ecase (second test) (:wide :double-width) (:tall :double-size) (:download :hollow-box)))
           (note (ecase reading
                   (:single (if tall
                                "Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall."
                                "Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide."))
                   (:double-width "Row 8 repeats every pixel column of the letters on row 6 twice, with the same height.")
                   (:double-size "Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down.")
                   (:unchanged-exclamations "The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides."))))
      (list (if (eq reading expected) :pass :fail) (list :appearance reading) note
            :expected (list :appearance expected) :tier 4))))

(defun reviewed-appearance-verdicts (primary repeat path)
  (when (and repeat (some #'appearance-test (run-results primary)) (row-replay-pair-p primary repeat))
    (loop for result in (run-results primary)
          for test = (appearance-test result)
          for image = (and test (appearance-pair-image test primary repeat result path))
          for reading = (and image (appearance-reading test image (getf (run-environment primary) :cell-size)))
          when reading collect (cons (result-test-id result) (appearance-verdict test reading)))))
