(in-package #:ttest/tests)

(defun rgb-fixture-paint (image rectangle color)
  (destructuring-bind (left top width height) rectangle
    (loop for y from top below (+ top height) do
      (loop for x from left below (+ left width) do
        (replace (t::pixel-image-rgba image) color
                 :start1 (* 4 (+ x (* y (t::pixel-image-width image)))))))))

(defun rgb-fixture-write (path image fault)
  (ensure-directories-exist path)
  (let ((raw (make-pathname :type "rgba" :defaults path)))
    (report-write-octets raw (t::pixel-image-rgba image))
    (unwind-protect
         (uiop:run-program
          (list "python3" "-I" "-c"
                "import pathlib,struct,sys,zlib
src,dst,w,h,fault=sys.argv[1:]; w,h=int(w),int(h)
a=pathlib.Path(src).read_bytes(); s=4*w
chunk=lambda t,v:struct.pack('>I',len(v))+t+v+struct.pack('>I',zlib.crc32(t+v))
png=b'\\x89PNG\\r\\n\\x1a\\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',w,h,8,6,0,0,0))
png+=chunk(b'IDAT',zlib.compress(b''.join(b'\\0'+a[y:y+s] for y in range(0,h*s,s))))+chunk(b'IEND',b'')
pathlib.Path(dst).write_bytes(png[:20] if fault=='truncated' else b'bad png' if fault=='malformed' else png)"
                (namestring raw) (namestring path) (write-to-string (t::pixel-image-width image))
                (write-to-string (t::pixel-image-height image)) (string-downcase (symbol-name fault))))
      (delete-file raw))))

(defun rgb-fixture-image (fake size placements fault finalp &optional checkpointp)
  (let* ((bg #(12 14 16 255)) (fg #(231 234 240 255))
         (w (first size)) (h (second size))
         (image (t::solid-pixel-image (* w 80) (* h 24) bg)))
    (loop for col from 1 to 66 for cell = (fake-cell fake 18 col)
          for reversed = (and cell (logbitp 5 (cdr cell)))
          when (if (and finalp (eq fault :other-instance) (> col 2)) (not reversed) reversed)
            do (rgb-fixture-paint image (list (* (1- col) w) (* 17 h) w h) fg))
    (loop for col from 67 to 80 for cell = (fake-cell fake 18 col)
          when (and cell (char/= #\Space (car cell)))
            do (rgb-fixture-paint image (list (* (1- col) w) (* 17 h) w h) fg))
    (when (and (= 3 placements) (not (member fault '(:silence :missing :malformed-reply :truncated-reply)))
               (not (and checkpointp (eq fault :delayed))))
      (loop for (rectangle color) in (t::rgb-placement-boxes size) for index from 0 do
        (let ((box (copy-list rectangle)))
          (when (and (= index 0) (eq fault :misaligned)) (incf (first box)))
          (when (and (= index 1) (eq fault :scaled)) (incf (third box)))
          (rgb-fixture-paint image box (if (and (= index 2) (eq fault :translucent)) #(0 0 255 128) color)))))
    (when (and (= 3 placements) (eq fault :spill)) (rgb-fixture-paint image '(0 0 1 1) #(255 0 0 255)))
    (when (and (= 3 placements) (eq fault :spill-column-67))
      (rgb-fixture-paint image (list (* 66 w) (* 17 h) 1 1) #(255 0 0 255)))
    image))

(defvar *rgb-fixture-catalog* nil)

(defun selected-rgb-fixture (fault &key (slug "scored") (standard "kitty-graphics-protocol"))
  (with-capture-directory (directory)
    (let* ((fake (make-fake-terminal :da1 "?62c"))
           (parser (t::make-reply-parser)) (query nil) (placements 0) (reference nil)
           (run "2026-11-29T000000Z-b10c") (size '(4 4)) (crop '(0 0 320 96))
           (config '(:schema 1))
           (environment (pixel-environment-fixture))
           (controller (t::%make-controller :run (if (eq fault :wrong-scope) "other" run)
                                            :capabilities '(:screenshot t)))
           (transport
             (make-instance 't::scripted-transport :responder
               (lambda (bytes)
                 (let ((replies (fake-respond fake bytes)))
                   (dolist (control (t::feed-parser parser bytes))
                     (let ((payload (t::control-payload control)))
                       (cond
                         ((and (eq :apc (t::control-kind control)) (uiop:string-prefix-p "Ga=q," payload))
                          (setf query t)
                          (let* ((start (+ 3 (search ",i=" payload))) (end (position #\, payload :start start))
                                 (id (subseq payload start end)))
                            (setf replies
                                  (case fault
                                    ((:silence :no-sentinel :draw-without-reply) (t::empty-octets))
                                    (:malformed-reply (t::encode-form '(:apc "Gi=0;OK")))
                                    (:truncated-reply (t::encode-form '(:bytes 27 95 71 105 61)))
                                    (otherwise (t::encode-form (list :apc (format nil "Gi=~A;OK" id))))))))
                         ((and query (t::match-reply '(:csi :final #\c) control))
                          (setf query nil)
                          (when (eq fault :no-sentinel) (setf replies (t::empty-octets))))
                         ((and (eq :apc (t::control-kind control))
                               (or (uiop:string-prefix-p "Ga=T," payload) (uiop:string-prefix-p "Ga=p," payload)))
                          (when (and (eq fault :payload) (zerop placements))
                            (fake-respond fake (t::encode-forms '((:csi "18;67" #\H) (:text "PAYLOADPAYLOAD")))))
                          (incf placements)))))
                   replies))))
           (session (make-instance 't::session :transport transport :controller controller :timeout 0.01
                                   :capture (t::make-capture :run-file (merge-pathnames "run.lisp" directory)))))
      (setf (getf environment :semantic-config-sha256) (t::semantic-config-fingerprint config)
            (getf environment :geometry) '(24 80)
            (getf environment :cell-size) size (getf environment :crop) crop)
      (when (eq fault :wrong-geometry) (setf (getf environment :geometry) '(25 80)))
      (t::transport-open transport)
      (with-test-function (t::control-request
                           (lambda (connection operation request &key timeout)
                             (declare (ignore timeout))
                             (assert (eq connection controller))
                             (case operation
                               (:finish-case '(:status :ok))
                               (:screenshot
                                (let* ((name (getf request :name))
                                       (finalp (uiop:string-suffix-p name "-rgb-proof"))
                                       (image (if (and finalp (eq fault :stale)) reference
                                                  (rgb-fixture-image fake size placements fault finalp
                                                                     (search "placement-checkpoint" name))))
                                       (relative (format nil "captures/~A.png" name))
                                       (path (merge-pathnames relative directory)))
                                  (when (uiop:string-suffix-p name "-rgb-reference") (setf reference image))
                                  (rgb-fixture-write path image (and finalp fault))
                                  (list :status :ok :observed
                                        (list :path relative :crop crop
                                              :geometry-epoch (if (and finalp (eq fault :wrong-epoch)) 1 0)
                                              :sha256 (t::media-sha256 path)
                                              :rgba-sha256 (t::pixels-fingerprint image)))))
                               (otherwise (error "Unexpected fixture controller operation ~S" operation)))))
        (let ((run (t::run-selected-case
                    (rgb-fixture-catalog) "kitty" standard session
                    (format nil "kitty-graphics-protocol/graphics/opaque-rgb-placement#~A" slug)
                    :environment environment :semantic-config config :e2e '(:schema 1)
                    :run-id run :include-draft t :nixpkgs "fixture" :catalog-rev "fixture")))
          (values (first (t::run-results run)) run))))))

(defun rgb-fixture-catalog ()
  (or *rgb-fixture-catalog* (setf *rgb-fixture-catalog* (t::load-catalog (t::system-root)))))

(defun rgb-fixture-stems (items)
  (mapcar (lambda (item) (subseq (pathname-name (getf item :path)) (+ 2 (search "--" (pathname-name (getf item :path))))))
          items))

(defun rgb-fixture-text (inlines)
  (with-output-to-string (stream)
    (labels ((walk (node) (cond ((stringp node) (write-string node stream)) ((consp node) (mapc #'walk node)))))
      (walk inlines))))

(define-test rgb-placement-selected-case :parent runner
  (dolist (slug '("scored" "demo"))
    (let ((result (selected-rgb-fixture nil :slug slug)))
      (is eq :pass (t::result-outcome result))
      (is = 4 (t::result-tier result))
      (is equal '(0 0 0) (getf (rest (t::result-observed result)) :wrong-pixels-per-block))
      (is = 4 (length (t::result-evidence result)))
      (is = 1 (length (t::presentation-evidence result)))))
  (is eq :unsupported (t::result-outcome (selected-rgb-fixture :silence)))
  (dolist (fault '(:missing :misaligned :scaled :translucent :spill :spill-column-67))
    (is eq :fail (t::result-outcome (selected-rgb-fixture fault))))
  (dolist (fault '(:wrong-scope :wrong-geometry :wrong-epoch :stale :other-instance :truncated :malformed
                   :malformed-reply :truncated-reply :no-sentinel :draw-without-reply))
    (is eq :unobservable (t::result-outcome (selected-rgb-fixture fault)))))

(define-test rgb-placement-needs-a-display :parent runner
  (let ((reason '(:by-design "This library does not render the terminal display."))
        (geometry-calls 0))
    (with-test-function (t::rgb-placement-geometry (lambda (geometry) (declare (ignore geometry)) (incf geometry-calls)))
      (dolist (slug '("scored" "demo"))
        (let* ((id (format nil "kitty-graphics-protocol/graphics/opaque-rgb-placement#~A" slug))
               (run (t::run-selected-case (rgb-fixture-catalog) "ghostty-vt" "kitty" (make-fake-session) id
                                          :include-draft t :e2e '(:schema 1 :role :library :route "ghostty-vt")
                                          :nixpkgs "fixture" :catalog-rev "fixture"))
               (result (first (t::run-results run))))
          (is eq :unobservable (t::result-outcome result))
          (is equal reason (t::result-unobservable-reason result))
          (setf (t::result-unobservable-reason result) '(:no-approved-comparison "Missing geometry"))
          (is equal reason (t::effective-unobservable-reason result))
          (is equal (second reason) (rgb-fixture-text (t::result-problem-inlines result)))
          (false (t::visual-regression-blocks (list :results (list result)))))))
    (is = 0 geometry-calls))
  (let* ((result (selected-rgb-fixture :wrong-scope))
         (reason (t::effective-unobservable-reason result)))
    (is eq :unobservable (t::result-outcome result))
    (is eq :no-approved-comparison (first reason))
    (true (search "needs exact selected-case scope and measured cell geometry" (second reason)))))

(define-test rgb-placement-scores-the-proof-not-the-checkpoint :parent runner
  (dolist (slug '("scored" "demo"))
    (let ((result (selected-rgb-fixture :delayed :slug slug)))
      (is eq :pass (t::result-outcome result) "~A: squares absent at the checkpoint and present at proof" slug)
      (is equal '(0 0 0) (getf (rest (t::result-observed result)) :wrong-pixels-per-block))
      (is = 0 (getf (rest (t::result-observed result)) :outside-changes)))))

(define-test rgb-placement-stray-pixels-outside-the-strip-fail :parent runner
  (dolist (fault '(:spill :spill-column-67))
    (let ((observed (rest (t::result-observed (selected-rgb-fixture fault)))))
      (is equal '(0 0 0) (getf observed :wrong-pixels-per-block) "~S" fault)
      (is = 1 (getf observed :outside-changes) "~S" fault)))
  (let* ((size '(4 4)) (background '(12 14 16 255))
         (reference (t::solid-pixel-image 320 96 (coerce background 'vector))))
    (flet ((outside (&rest pixels)
             (let ((actual (t::solid-pixel-image 320 96 (coerce background 'vector))))
               (loop for (rectangle color) in (t::rgb-placement-boxes size)
                     do (rgb-fixture-paint actual rectangle color))
               (loop for (column dx) in pixels
                     do (rgb-fixture-paint actual (list (+ dx (* (1- column) (first size))) (+ 1 (* 17 (second size))) 1 1)
                                           #(255 255 255 255)))
               (multiple-value-bind (inside outside) (t::compare-rgb-placement reference actual size background)
                 (is equal '(0 0 0) inside)
                 outside))))
      (is = 0 (outside))
      (is = 0 (outside '(1 0) '(33 2) '(66 3)) "changes inside row 18, columns 1-66 are excluded")
      (is = 1 (outside '(67 0)) "a change in row 18, column 67 is counted")
      (is = 1 (outside '(66 3) '(67 0))))))

(define-test rgb-placement-marker-erase-keeps-payload-beyond-column-66 :parent runner
  (let ((erase (t::rgb-placement-marker-forms nil))
        (marker (t::rgb-placement-marker-forms #xA5A5A5A5A5A5A5A5)))
    (is equal (list '(:csi "18;1" #\H) '(:csi "0" #\m) (list :text (make-string 66 :initial-element #\Space)) '(:csi "20;1" #\H))
        erase)
    (is = 66 (count '(:text " ") marker :test #'equal))
    (is = (length (t::rgb-placement-marker-bits 0)) (length (second (third erase))))
    (let ((fake (make-fake-terminal)))
      (fake-respond fake (t::encode-forms '((:csi "18;1" #\H)
                                            (:text "################################################################################"))))
      (fake-respond fake (t::encode-forms marker))
      (fake-respond fake (t::encode-forms erase))
      (is equal (make-list 66 :initial-element #\Space)
          (loop for col from 1 to 66 collect (car (fake-cell fake 18 col))))
      (is equal (make-list 14 :initial-element #\#)
          (loop for col from 67 to 80 collect (car (fake-cell fake 18 col))))
      (is equal '(20 1) (list (fake-row fake) (fake-col fake)))))
  (dolist (slug '("scored" "demo"))
    (let* ((result (selected-rgb-fixture :payload :slug slug)) (observed (rest (t::result-observed result))))
      (is eq :fail (t::result-outcome result) "~A: the presentation guard accepts the kept payload" slug)
      (is equal '(0 0 0) (getf observed :wrong-pixels-per-block))
      (is = (* 14 4 4) (getf observed :outside-changes))
      (is equal "all three squares were exact; 224 pixels changed elsewhere on the screen, which the test does not allow"
          (rgb-fixture-text (t::result-problem-inlines result))))))

(define-test rgb-placement-cases-draw-on-a-blank-canvas :parent runner
  (let* ((behaviour (t::find-behaviour (rgb-fixture-catalog) "kitty-graphics-protocol/graphics/opaque-rgb-placement"))
         (erase (t::rgb-placement-marker-forms nil)))
    (is equal '("kitty-graphics-protocol/graphics/opaque-rgb-placement#scored"
                "kitty-graphics-protocol/graphics/opaque-rgb-placement#demo")
        (mapcar #'t::ttest-case-id (t::behaviour-tests behaviour)))
    (dolist (test (t::behaviour-tests behaviour))
      (let* ((steps (t::case-steps test))
             (split (position '(:rgb-placement-reference) steps :test #'equal))
             (texts (lambda (step) (and (eq :send (first step))
                                        (remove :text (rest step) :key #'first :test-not #'eq)))))
        (true split)
        (true (member '(:send (:csi "2" #\J)) (subseq steps 0 split) :test #'equal))
        (true (member '(:send (:csi "?25" #\l)) (subseq steps 0 split) :test #'equal))
        (dolist (step (subseq steps 0 split))
          (is equal nil (funcall texts step) "~A sends no printable text before the reference" (t::ttest-case-id test)))
        (let ((writes (remove nil (subseq steps (1+ split)) :key texts)))
          (is = 2 (length writes))
          (dolist (step writes)
            (is equal erase (rest step) "~A writes only row 18, columns 1-66 after the reference" (t::ttest-case-id test))))
        (is equal '(:snapshot :name "placement-checkpoint")
            (find :snapshot steps :key #'first))
        (is equal '(:expect-rgb-placement) (car (last steps)))))))

(define-test rgb-placement-keeps-its-frames-on-every-outcome :parent runner
  (let ((plan (first (t::e2e-resolve-cases (rgb-fixture-catalog) "kitty-graphics-protocol" :include-draft t
                                           :selected '("kitty-graphics-protocol/graphics/opaque-rgb-placement#scored")))))
    (is equal '("placement-checkpoint" "rgb-blocks") (getf plan :snapshots))
    (dolist (fault '(nil :silence :missing :wrong-epoch :stale :other-instance :truncated :malformed
                     :malformed-reply :no-sentinel :draw-without-reply))
      (multiple-value-bind (result run) (selected-rgb-fixture fault)
        (is eq run (t::e2e-check-snapshot-obligations run plan) "~S keeps its authored final frame" fault)
        (is equal '("scored-rgb-blocks") (rgb-fixture-stems (t::presentation-evidence result))
            "~S presents only the final frame" fault)
        (is eq (not (eq fault :no-sentinel))
            (and (member "scored-rgb-reference" (rgb-fixture-stems (t::result-evidence result)) :test #'equal) t)
            "~S keeps the challenged reference as evidence" fault)))
    (multiple-value-bind (result run) (selected-rgb-fixture :wrong-scope)
      (is eq :unobservable (t::result-outcome result))
      (fail (t::e2e-check-snapshot-obligations run plan) 't::protocol-error))))

(define-test rgb-placement-scores-in-the-kitty-emulator-scope :parent runner
  (is equal '("kitty-graphics-protocol/graphics/opaque-rgb-placement#scored"
               "kitty-graphics-protocol/graphics/opaque-rgb-placement#demo")
      (mapcar (lambda (plan) (getf plan :id))
              (t::e2e-resolve-cases (rgb-fixture-catalog) "kitty" :include-draft t
                                    :selected '("kitty-graphics-protocol/graphics/opaque-rgb-placement#scored"))))
  (dolist (slug '("scored" "demo"))
    (multiple-value-bind (result run) (selected-rgb-fixture nil :slug slug :standard "kitty")
      (is eq :pass (t::result-outcome result))
      (is equal "kitty" (t::catalog-id (t::run-standard-id run)))))
  (is eq :fail (t::result-outcome (selected-rgb-fixture :missing :standard "kitty"))))

(define-test rgb-placement-silence-is-unsupported-only-when-required :parent runner
  (let ((behaviour (t::find-behaviour (rgb-fixture-catalog) "kitty-graphics-protocol/graphics/opaque-rgb-placement")))
    (is eq t (t::behaviour-required behaviour))
    (unwind-protect
         (progn (setf (t::behaviour-required behaviour) nil)
                (is eq :not-applicable (t::result-outcome (selected-rgb-fixture :silence)))
                (is eq :unobservable (t::result-outcome (selected-rgb-fixture :draw-without-reply))))
      (setf (t::behaviour-required behaviour) t))))

(define-test rgb-placement-card-sentences :parent runner
  (flet ((text (fault) (rgb-fixture-text (t::result-problem-inlines (selected-rgb-fixture fault)))))
    (let ((missing (text :missing)) (spill (text :spill)) (silence (text :silence)))
      (true (search "256 of the 256 pixels of the red square, 256 of the green and 256 of the blue" missing))
      (true (search "all three squares were exact; 1 pixel changed elsewhere" spill))
      (true (search "did not answer the graphics question, answered the ordinary status question" silence))
      (false (search "did not answer at all" silence)))
    (is equal "all three squares were exact; 1 pixel changed elsewhere on the screen, which the test does not allow"
        (text :spill))
    (is equal "the three squares were not drawn exactly as placed: 256 of the 256 pixels of the red square, 256 of the green and 256 of the blue had the wrong colour, and 0 pixels changed elsewhere on the screen"
        (text :missing))
    (false (search "not drawn exactly" (text :spill)))
    (true (search "but the screen changed" (text :draw-without-reply)))
    (true (search "was not the expected one" (text :malformed-reply)))
    (true (search "did not answer a question the test needed" (text :no-sentinel)))
    (let ((pass (rgb-fixture-text (t::rgb-placement-card-blocks (list (selected-rgb-fixture nil))))))
      (true (search "every pixel of the three squares has exactly the colour that was sent" pass)))
    (let* ((blocks (t::rgb-placement-card-blocks (list (selected-rgb-fixture nil))))
           (lines (uiop:split-string (second (find :code-block blocks :key #'first)) :separator '(#\Newline))))
      (true (search "Illustration, not scored:" (rgb-fixture-text (first blocks))))
      (true (search "not captured from the terminal" (rgb-fixture-text (first blocks))))
      (loop for (label column) in '(("RED" "col 10") ("GREEN" "col 20") ("BLUE" "col 30"))
            do (is = (search column (first lines)) (search label (third lines)) "~A sits under ~A" label column)
               (is eql #\v (char (second lines) (search column (first lines)))))
      (true (search "row 12" (third lines))))
    (is equal nil (t::rgb-placement-card-blocks nil))
    (dolist (fault '(:missing :silence :stale))
      (let ((blocks (t::rgb-placement-card-blocks (list (selected-rgb-fixture fault)))))
        (is equal '(:paragraph :code-block) (mapcar #'first blocks) "~S shows only the illustration" fault)
        (false (search "every pixel of the three squares" (rgb-fixture-text blocks)) "~S" fault)))
    (dolist (fault '(:stale :wrong-epoch :wrong-scope))
      (let ((sentence (text fault)))
        (true (search "could not take trustworthy pictures" sentence) "~S" fault)
        (false (search "approved picture" sentence) "~S" fault)))))
