(in-package #:ttest/tests)

(define-test glyph-scaled :parent glyph)

(defparameter *scaled-test-geometry* '(24 80))
(defparameter *scaled-test-letters* "ABCDEFGHIWZ")

(defparameter *scaled-test-dwl*
  '(:block ((:row 6 "ABCDEFGH") (:row 7 "") (:row 8 "ABCDEFGH" :scale :double-width))
    :versus (:single :spaced) :about :visible :attribute-before-write t))

(defparameter *scaled-test-dhl*
  '(:block ((:row 6 "ABCDEFGH") (:row 7 "") (:row 8 "ABCDEFGH" :scale :top) (:row 9 "ABCDEFGH" :scale :bottom))
    :versus (:single :spaced) :about :visible :attribute-before-write t))

(defparameter *scaled-test-restore*
  '(:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single :versus (:stayed-wide) :about :visible))

(defparameter *scaled-test-witness* '(:row 5 "BIG" :scale :double-width))

(defun scaled-test-mask (code salt width height)
  (let ((mask (make-array (list height width) :element-type 'bit)))
    (dotimes (y height)
      (dotimes (x width)
        (setf (aref mask y x)
              (if (logbitp 9 (mod (* (+ (* code 7919) (* salt 104729) (* x 131) (* y 977) 12345) 2654435761)
                                  4294967291))
                  1 0))))
    (setf (aref mask 1 (mod code width)) 1 (aref mask (- height 2) (mod (* 3 code) width)) 1)
    mask))

(defun scaled-test-lookup ()
  (let ((cache (make-hash-table :test #'equal)))
    (lambda (cluster kind)
      (when (and (= 1 (length cluster)) (find (char cluster 0) *scaled-test-letters*))
        (or (gethash (list cluster kind) cache)
            (setf (gethash (list cluster kind) cache)
                  (destructuring-bind (salt width height)
                      (ecase kind (:single '(1 4 4)) (:double-width '(2 8 4)) (:double-height '(3 8 8)))
                    (t::make-glyph-raster :mask (scaled-test-mask (char-code (char cluster 0)) salt width height)
                                          :bitmap-left 0 :bitmap-top height :ascender height))))))))

(defun scaled-test-solid (color)
  (let ((image (glyph-test-frame '(1 1))))
    (dotimes (x 4) (dotimes (y 4) (glyph-test-dot image '(1 1) x y color)))
    image))

(defun scaled-test-paste (frame cell picture)
  (destructuring-bind (x y w h) (t::cell-region-pixels (t::glyph-cell-window cell) *glyph-test-cell-size*)
    (dotimes (row h)
      (replace (t::pixel-image-rgba frame) (t::pixel-image-rgba picture)
               :start1 (* 4 (+ x (* (+ y row) (t::pixel-image-width frame))))
               :start2 (* 4 row w) :end2 (* 4 (1+ row) w)))))

(defun scaled-test-frame (specs lookup &key park fiducial)
  (let ((frame (t::glyph-scaled-render-window (list :cells 1 1 24 80) specs *glyph-test-cell-size* lookup
                                              *glyph-test-foreground* *glyph-test-background*)))
    (assert frame)
    (when park (scaled-test-paste frame '(24 20) (scaled-test-solid *glyph-test-foreground*)))
    (when fiducial (scaled-test-paste frame '(24 5) (scaled-test-solid *glyph-test-foreground*)))
    frame))

(defun scaled-test-plan (clause &rest options)
  (apply #'t::plan-glyph-scaled clause *scaled-test-geometry* *glyph-test-cell-size*
         (glyph-test-frame *scaled-test-geometry*) *glyph-test-background* options))

(defun scaled-test-specs (plan label)
  (or (cdr (assoc label (t::glyph-scaled-candidate-specs plan))) (error "No candidate ~S" label)))

(defun scaled-test-control-specs (plan)
  (loop for control in (t::glyph-scaled-plan-controls plan) append
        (loop for (row mode spans) in (t::glyph-scaled-control-rows plan control)
              collect (list row mode (t::glyph-scaled-cells spans)))))

(defun scaled-test-references (plan lookup)
  (let ((table (make-hash-table :test #'equal)))
    (dolist (key (t::glyph-scaled-reference-requests plan) table)
      (destructuring-bind (mode spans) key
        (setf (gethash key table)
              (t::glyph-scaled-render-window '(:cells 1 1 1 80) (list (list 1 mode (t::glyph-scaled-cells spans)))
                                             *glyph-test-cell-size* lookup *glyph-test-foreground*
                                             *glyph-test-background*))))))

(defun scaled-test-observe (clause &key (target :expected) (target-specs nil target-specs-p) witness k1-specs
                                        control-specs mutate bad-cpr (park-cprs-ok t) (epochs nil)
                                        (lookup (scaled-test-lookup)) (evaluation-lookup lookup))
  (let* ((plan (scaled-test-plan clause :witness witness))
         (target-specs (if target-specs-p target-specs (scaled-test-specs plan target)))
         (controls (or control-specs (scaled-test-control-specs plan)))
         (s0 (glyph-test-frame *scaled-test-geometry*))
         (s1 (scaled-test-frame target-specs lookup :park t))
         (s2 (scaled-test-frame (append target-specs controls) lookup :park t :fiducial t))
         (k1 (when witness
               (scaled-test-frame (or k1-specs (list (t::glyph-scaled-row-spec (t::glyph-scaled-plan-witness plan)
                                                                                :double-width)))
                                  lookup :park t)))
         (cprs (loop for control in (t::glyph-scaled-plan-controls plan)
                     collect (t::glyph-scaled-control-cprs plan control)))
         (park (t::glyph-scaled-plan-park plan)))
    (when mutate (funcall mutate s0 s1 s2 k1 plan))
    (when bad-cpr (incf (second (first (first cprs)))))
    (t::evaluate-glyph-scaled plan s0 s1 s2 :k1 k1 :foreground *glyph-test-foreground* :background *glyph-test-background*
                              :tofu (mapcar #'glyph-test-picture '(:tofu :pua))
                              :references (scaled-test-references plan lookup) :cprs cprs :lookup evaluation-lookup
                              :park-picture (scaled-test-solid *glyph-test-foreground*)
                              :fiducial-picture (scaled-test-solid *glyph-test-foreground*)
                              :fiducial-cpr '(24 6)
                              :park-cprs (loop repeat (if witness 3 2)
                                               collect (if park-cprs-ok park (list 23 (second park))))
                              :epochs (or epochs (if witness '(0 0 0 0) '(0 0 0))))))

(defun scaled-test-row-band (image row window)
  (t::cell-window-pixels image (list :cells (1+ (- row (second window))) 1 (1+ (- row (second window))) 80)
                         *glyph-test-cell-size*))

(define-test glyph-scaled-layouts
  :parent glyph-scaled
  (flet ((layout (plan)
           (list (t::glyph-scaled-plan-window plan)
                 (loop for control in (t::glyph-scaled-plan-controls plan)
                       collect (list (t::glyph-scaled-control-keyword control) (t::glyph-scaled-control-band control)
                                     (t::glyph-scaled-control-guards control)))
                 (t::glyph-scaled-plan-park plan) (t::glyph-scaled-plan-fiducial plan))))
    (is equal '((:cells 5 1 9 80) ((:single ((8 . 12)) (11 13)) (:spaced ((8 . 14)) (13 15))) (24 20) (24 5))
        (layout (scaled-test-plan *scaled-test-dwl*)))
    (is equal '((:cells 5 1 10 80) ((:single ((8 . 12) (9 . 13)) (11 14)) (:spaced ((8 . 15) (9 . 16)) (14 17)))
                (24 20) (24 5))
        (layout (scaled-test-plan *scaled-test-dhl*)))
    (is equal '((:cells 4 1 6 80) ((:pass ((5 . 12)) (11 13))) (24 20) (24 5))
        (layout (scaled-test-plan *scaled-test-restore* :witness *scaled-test-witness*)))
    (is equal '(:swapped :top-twice :bottom-twice :double-width)
        (t::glyph-scaled-plan-diagnostics (scaled-test-plan *scaled-test-dhl*)))
    (false (t::glyph-scaled-plan-diagnostics (scaled-test-plan *scaled-test-dwl*)))
    (let ((s0 (glyph-test-frame *scaled-test-geometry*)) (s1 (glyph-test-frame *scaled-test-geometry*)))
      (glyph-test-dot s0 '(12 40) 0 0)
      (glyph-test-dot s1 '(14 2) 0 0)
      (is equal '(((8 . 14)) ((8 . 16)))
          (mapcar #'t::glyph-scaled-control-band
                  (t::glyph-scaled-plan-controls
                   (t::plan-glyph-scaled *scaled-test-dwl* *scaled-test-geometry* *glyph-test-cell-size* s0
                                         *glyph-test-background*))))
      (is equal '(((8 . 16)) ((8 . 18)))
          (mapcar #'t::glyph-scaled-control-band
                  (t::glyph-scaled-plan-controls
                   (t::plan-glyph-scaled *scaled-test-dwl* *scaled-test-geometry* *glyph-test-cell-size* s0
                                         *glyph-test-background* :s1 s1)))))
    (let ((crowded (glyph-test-frame *scaled-test-geometry*)) (stale (glyph-test-frame *scaled-test-geometry*))
          (marked (glyph-test-frame *scaled-test-geometry*)))
      (loop for row from 11 to 22 by 2 do (glyph-test-dot crowded (list row 70) 0 0))
      (glyph-test-dot stale '(7 50) 0 0)
      (glyph-test-dot marked '(23 21) 0 0)
      (dolist (sample (list (list crowded :no-room) (list stale :blank-before) (list marked :no-room)))
        (destructuring-bind (frame reason) sample
          (multiple-value-bind (plan why)
              (t::plan-glyph-scaled *scaled-test-dwl* *scaled-test-geometry* *glyph-test-cell-size* frame
                                    *glyph-test-background*)
            (false plan)
            (is eq reason why)
            (is eq :gate-failed (getf (t::glyph-scaled-plan-failure why) :report-class))
            (is eq :unobservable (t::glyph-scaled-conformance-outcome (t::glyph-scaled-plan-failure why)))))))
    (is eq :geometry (nth-value 1 (t::plan-glyph-scaled *scaled-test-dwl* '(24 30) *glyph-test-cell-size*
                                                        (glyph-test-frame '(24 30)) *glyph-test-background*)))))

(define-test glyph-scaled-shape-refusals
  :parent glyph-scaled
  (flet ((block-with (&rest rows)
           `(:block ,rows :versus (:single :spaced) :about :visible :attribute-before-write t)))
    (dolist (clause (list '(:row 8 "AB" :scale :double-width :versus () :about :visible :attribute-before-write t)
                          (block-with '(:row 8 "A" :scale :double-width))
                          (block-with '(:row 8 "AB C" :scale :double-width))
                          (block-with '(:row 8 "ABC" :scale :top))
                          (block-with '(:row 8 "ABC" :scale :bottom))
                          (block-with '(:row 8 "ABC" :scale :top) '(:row 9 "ABD" :scale :bottom))
                          (block-with '(:row 8 "ABC" :scale :bottom) '(:row 9 "ABC" :scale :top))
                          (block-with '(:row 8 :spans ((3 "AB")) :scale :double-width))
                          (block-with '(:row 8 :spans ((1 "AB") (5 "CD")) :scale :double-width))
                          (block-with '(:row 8 "ABC" :scale :triple))
                          (block-with (list :row 8 (make-string 40 :initial-element #\A) :scale :double-width))
                          (block-with '(:row 8 "ABC" :scale :double-width) '(:row 10 "ABC"))
                          (block-with '(:row 22 "ABC" :scale :double-width))
                          (block-with '(:row 1 "ABC" :scale :double-width))
                          (block-with '(:row 8 "ABC"))
                          (block-with '(:row 8 "ABC" :scale :double-width :versus (:single)))
                          '(:block ((:row 8 "ABC" :scale :double-width)) :versus ("ABC") :about :visible
                            :attribute-before-write t)
                          '(:block ((:row 8 "ABC" :scale :double-width)) :versus (:single :single) :about :visible
                            :attribute-before-write t)
                          '(:block ((:row 8 "ABC" :scale :double-width)) :versus (:stayed-wide) :about :visible
                            :attribute-before-write t)
                          '(:block ((:row 8 "ABC" :scale :double-width)) :versus (:single) :attribute-before-write t)
                          '(:block ((:row 8 "ABC" :scale :double-width)) :versus (:single) :about :visible)
                          '(:block ((:row 8 "ABC" :scale :double-width)) :versus (:single) :about :visible
                            :attribute-before-write t :written-once t)
                          '(:row 5 :spans ((1 "BIG") (60 "Z")) :scale :single :versus (:stayed-wide) :about :visible)
                          '(:row 5 :spans ((2 "BIG") (30 "Z")) :scale :single :versus (:stayed-wide) :about :visible)
                          '(:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single :versus (:stayed-wide :single)
                            :about :visible)))
      (fail (t::glyph-scaled-compile clause *scaled-test-geometry*))))
  (fail (scaled-test-plan *scaled-test-restore*))
  (fail (scaled-test-plan *scaled-test-dwl* :witness *scaled-test-witness*))
  (fail (scaled-test-plan *scaled-test-restore* :witness '(:row 6 "BIG" :scale :double-width)))
  (fail (scaled-test-plan *scaled-test-restore* :witness '(:row 5 "BIG")))
  (dolist (clause (list *scaled-test-dwl* *scaled-test-dhl*
                        '(:row 8 "ABC" :scale :double-width :versus (:single :spaced) :about :visible
                          :attribute-before-write t)
                        (list :block (list (list :row 8 (make-string 39 :initial-element #\A) :scale :double-width))
                              :versus '(:single) :about :visible :attribute-before-write t)))
    (true (t::glyph-scaled-compile clause *scaled-test-geometry*))))

(define-test glyph-scaled-control-encoding
  :parent glyph-scaled
  (let ((prefix '(27 91 48 109 15 27 40 66 27 41 66)) (cpr '(27 91 54 110))
        (dwl (scaled-test-plan *scaled-test-dwl*))
        (restore (scaled-test-plan *scaled-test-restore* :witness *scaled-test-witness*)))
    (flet ((bytes (plan index) (mapcar (lambda (vector) (coerce vector 'list))
                                       (t::glyph-scaled-control-bytes plan (nth index (t::glyph-scaled-plan-controls plan)))))
           (cprs (plan index) (t::glyph-scaled-control-cprs plan (nth index (t::glyph-scaled-plan-controls plan))))
           (ascii (string) (map 'list #'char-code string)))
      (is equal (list (append prefix (ascii (format nil "~C[12;1H" #\Esc)) (ascii "ABCDEFGH") cpr)) (bytes dwl 0))
      (is equal (list (append prefix
                              (loop for letter across "ABCDEFGH" for column from 1 by 2
                                    append (ascii (format nil "~C[14;~DH~C" #\Esc column letter)))
                              cpr))
          (bytes dwl 1))
      (is equal '((12 9)) (cprs dwl 0))
      (is equal '((14 16)) (cprs dwl 1))
      (is equal (list (append prefix (ascii (format nil "~C[12;1HBIG~C[12;30HZ" #\Esc #\Esc)) cpr)) (bytes restore 0))
      (is equal '((12 31)) (cprs restore 0))
      (is equal 2 (length (bytes (scaled-test-plan *scaled-test-dhl*) 1)))
      (is equal '((:single ((1 "ABCDEFGH"))) (:spaced ((1 "ABCDEFGH"))))
          (t::glyph-scaled-reference-requests dwl))
      (is equal '((:single ((1 "BIG") (30 "Z")))) (t::glyph-scaled-reference-requests restore)))))

(define-test glyph-scaled-placement
  :parent glyph-scaled
  (let ((fg *glyph-test-foreground*) (bg *glyph-test-background*) (size '(10 19)))
    (flet ((render (mode mask left top ascender &optional (column 2))
             (t::glyph-scaled-render-window
              '(:cells 1 1 1 80) (list (list 1 mode (list (cons column "Q"))))
              size (lambda (cluster kind) (declare (ignore cluster kind))
                     (t::make-glyph-raster :mask mask :bitmap-left left :bitmap-top top :ascender ascender))
              fg bg))
           (lit (image) (loop for y below (t::pixel-image-height image) append
                              (loop for x below (t::pixel-image-width image)
                                    when (= 255 (aref (t::pixel-image-rgba image) (* 4 (+ x (* y (t::pixel-image-width image))))))
                                      collect (list x y)))))
      (is equal '((23 5)) (lit (render :double-width #2A((1)) 3 10 15)))
      (is equal '((23 14)) (lit (render :double-width #2A((1)) 3 1 15)))
      (is equal '((13 5)) (lit (render :single #2A((1)) 3 10 15)))
      (is equal '((23 5)) (lit (render :spaced #2A((1)) 3 10 15)))
      (let ((seam #2A((1 0) (0 1))))
        (is equal '((20 18)) (lit (render :top-half seam 0 12 30)))
        (is equal '((21 0)) (lit (render :bottom-half seam 0 12 30))))
      (false (render :double-width (make-array '(1 21) :element-type 'bit :initial-element 1) 0 15 15))
      (false (render :double-width #2A((1)) 0 16 15))
      (false (render :top-half #2A((1)) 0 -8 30))
      (false (render :top-half #2A((1)) 20 30 30))
      (true (render :double-width #2A((1)) 0 15 15 40))
      (is equal nil (lit (render :double-width #2A((1)) 0 15 15 41)))
      (false (t::glyph-scaled-render-window '(:cells 1 1 1 80) '((1 :single ((1 . "Q")))) size (constantly nil) fg bg)))))

(define-test glyph-scaled-candidates
  :parent glyph-scaled
  (let ((lookup (scaled-test-lookup)) (fg *glyph-test-foreground*) (bg *glyph-test-background*))
    (dolist (clause (list *scaled-test-dwl* *scaled-test-dhl*))
      (let* ((plan (scaled-test-plan clause))
             (candidates (t::glyph-scaled-atlas-candidates plan lookup fg bg))
             (expected (cdr (assoc :expected candidates))))
        (true (every #'cdr candidates))
        (true (t::glyph-distinguishable-p (mapcar #'cdr candidates)))
        (dolist (label '(:single :spaced))
          (true (plusp (t::differing-pixel-count expected (cdr (assoc label candidates))))))))
    (let* ((plan (scaled-test-plan *scaled-test-dhl*)) (window (t::glyph-scaled-plan-window plan))
           (candidates (t::glyph-scaled-atlas-candidates plan lookup fg bg))
           (expected (cdr (assoc :expected candidates))))
      (flet ((rows-differ (label)
               (loop for row in '(8 9)
                     collect (not (t::pixel-images-equal-p (scaled-test-row-band expected row window)
                                                           (scaled-test-row-band (cdr (assoc label candidates)) row window))))))
        (is equal '(t t) (rows-differ :swapped))
        (is equal '(nil t) (rows-differ :top-twice))
        (is equal '(t nil) (rows-differ :bottom-twice))
        (is equal '(t t) (rows-differ :double-width))))))

(defun scaled-test-timeline (&rest events)
  (list* '(:erase-display) '(:write 1 1 "A line of wider letters") events))

(defparameter *scaled-test-dwl-timeline*
  (scaled-test-timeline '(:write 6 1 "ABCDEFGH") '(:attribute 8 :double-width) '(:write 8 1 "ABCDEFGH")))

(defparameter *scaled-test-dhl-timeline*
  (scaled-test-timeline '(:write 6 1 "ABCDEFGH") '(:attribute 8 :top) '(:write 8 1 "ABCDEFGH")
                        '(:attribute 9 :bottom) '(:write 9 1 "ABCDEFGH")))

(defun scaled-test-gate (clause timeline &optional witness)
  (t::glyph-scaled-reachable-gate clause timeline *scaled-test-geometry* *glyph-test-cell-size* (scaled-test-lookup)
                                  *glyph-test-foreground* *glyph-test-background* :witness witness))

(define-test glyph-scaled-reachable-pictures
  :parent glyph-scaled
  (let ((wide '(:row 5 "WIDE" :scale :double-width)))
    (dolist (sample (list (list *scaled-test-dwl* *scaled-test-dwl-timeline*)
                          (list *scaled-test-dhl* *scaled-test-dhl-timeline*)
                          (list *scaled-test-restore*
                                '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "BIG") (:witness)
                                  (:attribute 5 :single) (:write 5 30 "Z"))
                                *scaled-test-witness*)
                          (list *scaled-test-restore*
                                '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "WIDE") (:witness)
                                  (:erase-display) (:write 5 1 "BIG") (:write 5 30 "Z"))
                                wide)
                          (list *scaled-test-restore*
                                '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "WIDE") (:witness)
                                  (:erase-below 4 1) (:write 5 1 "BIG") (:write 5 30 "Z"))
                                wide)))
      (destructuring-bind (clause timeline &optional witness) sample
        (multiple-value-bind (ok reason details) (scaled-test-gate clause timeline witness)
          (true ok)
          (false reason)
          (true (plusp (getf details :margin)))
          (when witness (true (plusp (getf details :witness-margin))))))))
  (flet ((refused (reason clause timeline &optional witness)
           (is eq reason (nth-value 1 (scaled-test-gate clause timeline witness)))))
    (refused :prefix-equals-candidate *scaled-test-dwl*
             (scaled-test-timeline '(:write 6 1 "ABCDEFGH") '(:write 8 1 "ABCDEFGH") '(:attribute 8 :double-width)
                                   '(:write 8 1 "ABCDEFGH")))
    (refused :prefix-equals-candidate *scaled-test-dwl*
             (scaled-test-timeline '(:write 6 1 "ABCDEFGH") '(:write 8 1 "ABCDEFGH") '(:attribute 8 :double-width)))
    (refused :not-attribute-before-write *scaled-test-dwl*
             (append *scaled-test-dwl-timeline* '((:write 8 1 "ABCDEFGH"))))
    (refused :model-mismatch *scaled-test-dwl*
             (scaled-test-timeline '(:write 6 1 "ABCDEFGH") '(:attribute 8 :top) '(:write 8 1 "ABCDEFGH")))
    (refused :model-mismatch *scaled-test-dwl* (scaled-test-timeline '(:write 6 1 "ABCDEFGH") '(:write 8 1 "ABCDEFGH")))
    (refused :witness-mismatch *scaled-test-restore*
             '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "BI") (:witness) (:write 5 3 "G")
               (:attribute 5 :single) (:write 5 30 "Z"))
             *scaled-test-witness*)
    (refused :witness-missing *scaled-test-restore*
             '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "BIG") (:attribute 5 :single)
               (:write 5 30 "Z"))
             *scaled-test-witness*)
    (refused :witness-stale *scaled-test-restore*
             '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "BIG") (:erase-display)
               (:attribute 5 :double-width) (:write 5 1 "BIG") (:witness) (:attribute 5 :single) (:write 5 30 "Z"))
             *scaled-test-witness*)
    (refused :prefix-equals-candidate *scaled-test-restore*
             '((:erase-display) (:write 5 1 "BIG") (:write 5 30 "Z") (:erase-display) (:attribute 5 :double-width)
               (:write 5 1 "BIG") (:witness) (:attribute 5 :single) (:write 5 30 "Z"))
             *scaled-test-witness*)
    (refused :raster '(:block ((:row 8 "ABCX" :scale :double-width)) :versus (:single) :about :visible
                       :attribute-before-write t)
             (scaled-test-timeline '(:attribute 8 :double-width) '(:write 8 1 "ABCX")))))

(define-test glyph-scaled-decisions
  :parent glyph-scaled
  (dolist (clause (list *scaled-test-dwl* *scaled-test-dhl*))
    (let ((pass (scaled-test-observe clause)))
      (is eq :pass (getf pass :decision))
      (is eq :decided (getf pass :report-class))
      (is eq :scaled-atlas (getf pass :method))
      (is equal '(:appearance) (getf pass :claims))
      (is eq :two-level (getf pass :class))
      (is eq :unobservable (t::glyph-scaled-conformance-outcome pass))
      (true (search "observational" (nth-value 1 (t::glyph-scaled-conformance-outcome pass))))
      (fail (t::glyph-scaled-conformance-outcome pass :admitted))
      (is eq :pass (t::glyph-scaled-cold-agreement pass (copy-tree pass)))
      (dolist (sample '((:single :f1) (:spaced :f2)))
        (destructuring-bind (label class) sample
          (let ((obs (scaled-test-observe clause :target label)))
            (is eq :fail (getf obs :decision))
            (is eq label (getf obs :reading))
            (is eq class (getf obs :fail-class))
            (is eq :unobservable (t::glyph-scaled-conformance-outcome obs))
            (is eq :cold-disagreement (nth-value 1 (t::glyph-scaled-cold-agreement pass obs))))))))
  (dolist (label '(:swapped :top-twice :bottom-twice :double-width))
    (let ((obs (scaled-test-observe *scaled-test-dhl* :target label)))
      (is eq :fail (getf obs :decision))
      (is eq :f3 (getf obs :fail-class))
      (is eq :diagnostic-reading (getf obs :finding)))))

(defun scaled-test-flip (image cell x y)
  (let ((offset (* 4 (+ (* 4 (1- (second cell))) x (* (+ (* 4 (1- (first cell))) y) (t::pixel-image-width image))))))
    (glyph-test-dot image cell x y (if (= 255 (aref (t::pixel-image-rgba image) offset))
                                       *glyph-test-background* *glyph-test-foreground*))))

(defun scaled-test-undecided-p (observation)
  (and (eq :unobservable (getf observation :decision)) (eq :undecided (getf observation :report-class))
       (eq :matched-nothing (getf observation :finding))))

(define-test glyph-scaled-negative-pictures
  :parent glyph-scaled
  (flet ((both (function) (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 k1 plan))
                            (funcall function s1) (funcall function s2))))
    (true (scaled-test-undecided-p (scaled-test-observe *scaled-test-dhl* :mutate (both (lambda (image) (scaled-test-flip image '(9 3) 1 2))))))
    (dolist (row '(5 6 7 8 9 10))
      (true (scaled-test-undecided-p
             (scaled-test-observe *scaled-test-dhl* :mutate (both (lambda (image) (scaled-test-flip image (list row 60) 2 2)))))))
    (let* ((plan (scaled-test-plan *scaled-test-dhl*)) (lookup (scaled-test-lookup))
           (expected (scaled-test-frame (scaled-test-specs plan :expected) lookup)))
      (flet ((shifted (s0 s1 s2 k1 plan)
               (declare (ignore s0 k1 plan))
               (dolist (image (list s1 s2))
                 (let ((rgba (t::pixel-image-rgba image)) (stride (* 4 320)))
                   (loop for y from (* 4 7) below (* 4 9)
                         do (replace rgba (t::pixel-image-rgba expected) :start1 (+ 4 (* y stride)) :end1 (* (1+ y) stride)
                                     :start2 (* y stride))))))
             (seam (s0 s1 s2 k1 plan)
               (declare (ignore s0 k1 plan))
               (dolist (image (list s1 s2))
                 (let ((rgba (t::pixel-image-rgba image)) (stride (* 4 320)))
                   (replace rgba rgba :start1 (* (* 4 8) stride) :end1 (* (1+ (* 4 8)) stride)
                                      :start2 (* (1- (* 4 8)) stride))))))
        (let ((obs (scaled-test-observe *scaled-test-dhl* :mutate #'shifted)))
          (true (scaled-test-undecided-p obs))
          (true (plusp (cdr (assoc :expected (getf obs :distances))))))
        (let ((obs (scaled-test-observe *scaled-test-dhl* :mutate #'seam)))
          (true (scaled-test-undecided-p obs))
          (true (plusp (cdr (assoc :expected (getf obs :distances))))))))))

(define-test glyph-scaled-counterfeit-and-stale
  :parent glyph-scaled
  (let* ((plan (scaled-test-plan *scaled-test-dhl*)) (lookup (scaled-test-lookup))
         (counterfeit (scaled-test-frame (scaled-test-specs plan :single) lookup)))
    (loop for row in '(8 9) do
      (replace (t::pixel-image-rgba counterfeit)
               (t::pixel-image-rgba (t::solid-pixel-image 320 4 *glyph-test-background*))
               :start1 (* 4 320 4 (1- row))))
    (loop for (column . cluster) in (t::glyph-scaled-cells '((1 "ABCDEFGH")))
          do (true (t::glyph-scaled-draw counterfeit (funcall lookup cluster :double-height)
                                         (* 8 (1- column)) (* 4 7) 8 8 0 96 *glyph-test-foreground*)))
    (let ((obs (scaled-test-observe *scaled-test-dhl*
                                    :mutate (lambda (s0 s1 s2 k1 plan)
                                              (declare (ignore s0 k1 plan))
                                              (dolist (image (list s1 s2))
                                                (replace (t::pixel-image-rgba image) (t::pixel-image-rgba counterfeit)
                                                         :start1 (* 4 320 4 7) :end1 (* 4 320 4 9)
                                                         :start2 (* 4 320 4 7)))))))
      (is eq :pass (getf obs :decision))
      (is equal '(:appearance) (getf obs :claims))
      (false (getf obs :ownership))
      (false (getf obs :seam))))
  (let ((row-six '((6 :single ((1 . "A") (2 . "B") (3 . "C") (4 . "D") (5 . "E") (6 . "F") (7 . "G") (8 . "H"))))))
    (dolist (specs (list nil row-six (append row-six '((8 :double-width ((1 . "A") (2 . "B") (3 . "C")))))
                         (append row-six '((8 :top-half ((1 . "A") (2 . "B")))))))
      (dolist (clause (list *scaled-test-dwl* *scaled-test-dhl*))
        (let ((obs (scaled-test-observe clause :target-specs specs)))
          (is eq :unobservable (getf obs :decision))
          (isnt eq :fail (getf obs :decision))
          (is eq :undecided (getf obs :report-class)))))))

(define-test glyph-scaled-tail-and-gates
  :parent glyph-scaled
  (let ((long (list :block (list (list :row 8 (subseq (format nil "~{~A~}" (loop repeat 4 collect "ABCDEFGHIW")) 0 39)
                                       :scale :double-width))
                    :versus '(:single :spaced) :about :visible :attribute-before-write t)))
    (let ((obs (scaled-test-observe long)))
      (is eq :pass (getf obs :decision)))
    (let* ((plan (scaled-test-plan long))
           (expected (cdr (assoc :expected (t::glyph-scaled-atlas-candidates plan (scaled-test-lookup)
                                                                              *glyph-test-foreground*
                                                                              *glyph-test-background*)))))
      (true (t::pixel-image-nonblank-p expected *glyph-test-background* (list (* 4 76) 4 8 4)))
      (true (t::background-only-p expected *glyph-test-background* (list (* 4 78) 0 8 12)))))
  (let* ((plan (scaled-test-plan *scaled-test-dwl*))
         (stuck (scaled-test-observe *scaled-test-dwl*
                                     :control-specs (list (list 12 :double-width (t::glyph-scaled-cells '((1 "ABCDEFGH"))))
                                                          (list 14 :spaced (t::glyph-scaled-cells '((1 "ABCDEFGH"))))))))
    (declare (ignore plan))
    (is eq :control-reference (getf stuck :gate))
    (is eq :gate-failed (getf stuck :report-class))
    (true (plusp (getf (first (getf stuck :control-mismatches)) :different-pixels))))
  (flet ((gate (&rest options) (getf (apply #'scaled-test-observe *scaled-test-dwl* options) :gate)))
    (is eq :two-level (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 k1 plan))
                                      (dolist (image (list s1 s2)) (glyph-test-dot image '(8 3) 1 1 '(9 9 9 255))))))
    (is eq :parked (gate :park-cprs-ok nil))
    (is eq :parked (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 k1 plan))
                                   (dolist (image (list s1 s2))
                                     (scaled-test-paste image '(24 20) (scaled-test-solid *glyph-test-background*))))))
    (is eq :fiducial (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s1 k1 plan))
                                     (scaled-test-paste s2 '(24 5) (scaled-test-solid *glyph-test-background*)))))
    (is eq :blank-before (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s1 s2 k1 plan))
                                         (glyph-test-dot s0 '(9 70) 0 0))))
    (is eq :unperturbed (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s1 k1 plan))
                                        (scaled-test-flip s2 '(6 1) 0 0))))
    (is eq :context (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s1 k1 plan))
                                    (glyph-test-dot s2 '(13 40) 0 0))))
    (is eq :control-destination (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s2 k1 plan))
                                                (glyph-test-dot s1 '(12 70) 0 0))))
    (is eq :width (gate :bad-cpr t))
    (is eq :geometry-epoch (gate :epochs '(0 0 1)))
    (is eq :raster (gate :evaluation-lookup (let ((inner (scaled-test-lookup)))
                                   (lambda (cluster kind) (unless (and (eq kind :double-width) (string= cluster "H"))
                                                            (funcall inner cluster kind))))))
    (is eq :ink (gate :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s1 k1 plan))
                                (scaled-test-paste s2 '(14 3) (glyph-test-picture :tofu))))))
  (let ((obs (scaled-test-observe *scaled-test-dwl* :target :single
                                  :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s1 k1 plan))
                                            (scaled-test-flip s2 '(14 3) 1 1)))))
    (is eq :control-reference (getf obs :gate))
    (isnt eq :fail (getf obs :decision))))

(define-test glyph-scaled-restore
  :parent glyph-scaled
  (let* ((witness *scaled-test-witness*)
         (pass (scaled-test-observe *scaled-test-restore* :witness witness))
         (stuck (scaled-test-observe *scaled-test-restore* :witness witness :target :stayed-wide))
         (never (scaled-test-observe *scaled-test-restore* :witness witness
                                     :k1-specs '((5 :single ((1 . "B") (2 . "I") (3 . "G")))))))
    (is eq :pass (getf pass :decision))
    (is eq :fail (getf stuck :decision))
    (is eq :f4 (getf stuck :fail-class))
    (is eq :stayed-wide (getf stuck :reading))
    (is eq :witness (getf never :gate))
    (is eq :double-width-pre-state-not-seen (getf never :finding))
    (is eq :unobservable (getf never :decision))
    (let ((late (scaled-test-observe *scaled-test-restore* :witness witness
                                     :k1-specs '((5 :double-width ((1 . "B") (2 . "I")))))))
      (is eq :witness (getf late :gate)))
    (is eq :parked (getf (scaled-test-observe *scaled-test-restore* :witness witness
                                              :mutate (lambda (s0 s1 s2 k1 plan) (declare (ignore s0 s1 s2 plan))
                                                        (scaled-test-paste k1 '(24 20) (scaled-test-solid *glyph-test-background*))))
                         :gate))
    (let* ((plan (scaled-test-plan *scaled-test-restore* :witness witness)) (lookup (scaled-test-lookup))
           (window (t::glyph-scaled-plan-window plan))
           (stayed (t::cell-window-pixels (scaled-test-frame (scaled-test-specs plan :stayed-wide) lookup) window
                                          *glyph-test-cell-size*))
           (k1 (t::cell-window-pixels (scaled-test-frame (list (t::glyph-scaled-row-spec (t::glyph-scaled-plan-witness plan)
                                                                                         :double-width))
                                                         lookup)
                                      window *glyph-test-cell-size*)))
      (is equal '((:cells 2 1 2 2) (:cells 2 3 2 4) (:cells 2 5 2 6)) (t::glyph-scaled-k1-cells plan))
      (true (t::glyph-scaled-k1-agrees-p plan stayed k1))
      (scaled-test-flip k1 '(2 4) 0 0)
      (false (t::glyph-scaled-k1-agrees-p plan stayed k1)))
    (let ((ed (t::plan-glyph-scaled *scaled-test-restore* *scaled-test-geometry* *glyph-test-cell-size*
                                    (glyph-test-frame *scaled-test-geometry*) *glyph-test-background*
                                    :witness '(:row 5 "WIDE" :scale :double-width))))
      (is equal '((:cells 2 1 2 2) (:cells 2 3 2 4) (:cells 2 5 2 6)) (t::glyph-scaled-k1-cells ed)))
    (is eq :pass (getf (scaled-test-observe *scaled-test-restore* :witness '(:row 5 "WIDE" :scale :double-width))
                       :decision))
    (let ((ed (scaled-test-observe *scaled-test-restore* :witness '(:row 5 "WIDE" :scale :double-width)
                                   :target :stayed-wide)))
      (is eq :unobservable (getf ed :decision))
      (is eq :undecided (getf ed :report-class))
      (is eq :k1-span-mismatch (getf ed :finding))
      (false (getf ed :fail-class)))))

(define-test glyph-scaled-reporting
  :parent glyph-scaled
  (let* ((decided (scaled-test-observe *scaled-test-dwl*))
         (failed (scaled-test-observe *scaled-test-dwl* :target :single))
         (undecided (scaled-test-observe *scaled-test-dwl* :target-specs nil))
         (gated (scaled-test-observe *scaled-test-dwl* :bad-cpr t))
         (absent (t::glyph-scaled-absent ":glyph-scaled needs a two-level subject with raster admission"))
         (all (list decided failed undecided gated absent)))
    (is equal '(:absent 1 :gate-failed 1 :undecided 1 :decided 2) (t::glyph-scaled-counts all))
    (dolist (observation all)
      (is eq :unobservable (t::glyph-scaled-conformance-outcome observation)))
    (is equal "glyph route decided pass (observational, scaled class not admitted)"
        (nth-value 1 (t::glyph-scaled-conformance-outcome decided)))
    (is equal "glyph route decided fail: drawn at normal width (observational, scaled class not admitted)"
        (nth-value 1 (t::glyph-scaled-conformance-outcome failed)))
    (true (search "matched no candidate (T~expected" (nth-value 1 (t::glyph-scaled-conformance-outcome undecided))))
    (is equal "glyph-scaled gate failed: width" (nth-value 1 (t::glyph-scaled-conformance-outcome gated)))
    (is equal "no route: :glyph-scaled needs a two-level subject with raster admission"
        (nth-value 1 (t::glyph-scaled-conformance-outcome absent)))
    (is eq :unobservable (t::glyph-scaled-cold-agreement '(:decision :pass) '(:decision :pass)))
    (fail (t::glyph-scaled-counts (list '(:report-class :pass))))
    (let ((copy (copy-tree decided)))
      (setf (getf (getf copy :hashes) :target) "different")
      (is eq :cold-disagreement (nth-value 1 (t::glyph-scaled-cold-agreement decided copy))))))

(define-test glyph-scaled-joint-readings
  :parent glyph-scaled
  (let* ((plan (scaled-test-plan *scaled-test-dhl*))
         (context (remove-if (lambda (spec) (member (first spec) '(8 9))) (scaled-test-specs plan :single))))
    (dolist (modes '((:single :spaced) (:spaced :single) (:top-half :single) (:spaced :bottom-half)))
      (true (scaled-test-undecided-p
             (scaled-test-observe *scaled-test-dhl* :target-specs
                                  (append context (loop for row in '(8 9) for mode in modes
                                                        collect (list row mode (t::glyph-scaled-cells '((1 "ABCDEFGH"))))))))))))

(define-test glyph-scaled-late-marker
  :parent glyph-scaled
  (is eq :prefix-equals-candidate
      (nth-value 1 (scaled-test-gate *scaled-test-restore*
                                    '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "BIG") (:witness)
                                      (:attribute 5 :single) (:write 5 30 "Z") (:write 5 30 "Z"))
                                    *scaled-test-witness*))))

(define-test glyph-scaled-parked-replan
  :parent glyph-scaled
  (let ((s1 (scaled-test-frame nil (scaled-test-lookup) :park t)))
    (true (scaled-test-plan *scaled-test-dwl* :s1 s1))
    (glyph-test-dot s1 '(23 20) 0 0)
    (false (scaled-test-plan *scaled-test-dwl* :s1 s1))))

(define-test glyph-scaled-pinned-distances
  :parent glyph-scaled
  (when (uiop:getenv "TTEST_E2E_GLYPH_FONTCONFIG")
    (with-results-directory (root)
      (let* ((fonts (uiop:ensure-directory-pathname (uiop:getenv "TTEST_E2E_FONT_DIR")))
             (profile (t::glyph-scaled-atlas-profile (t::glyph-atlas-fonts fonts)))
             (atlas (t::glyph-atlas-directory (merge-pathnames "goldens/glyph-atlas/" (t::system-root)) profile))
             (font (merge-pathnames (getf profile :face) fonts))
             (rasters (make-hash-table :test #'equal)) (size '(10 19))
             (fg *glyph-test-foreground*) (bg *glyph-test-background*))
        (ensure-directories-exist root)
        (loop for c across "ABCDEFGH" for cluster = (string c) do
          (let ((entry (t::glyph-atlas-render-entry font profile (char-code c) root nil)))
            (setf (gethash (list cluster :single) rasters)
                  (t::make-glyph-raster :mask (t::load-pbm (merge-pathnames (getf entry :file) root))
                                        :bitmap-left (getf entry :bitmap-left) :bitmap-top (getf entry :bitmap-top)
                                        :ascender (getf entry :ascender))))
          (dolist (recipe (getf profile :scales))
            (let ((file (format nil "U+~4,'0X.~A.pbm" (char-code c) (getf (rest recipe) :suffix))))
              (setf (gethash (list cluster (first recipe)) rasters)
                    (t::make-glyph-raster :mask (t::load-pbm (merge-pathnames file atlas))
                                          :bitmap-left 0 :bitmap-top 0 :ascender 0)))))
        (flet ((lookup (cluster kind) (gethash (list cluster kind) rasters)))
          (loop for clause in (list *scaled-test-dwl* *scaled-test-dhl*)
                for distances in '((0 677 683) (0 1535 1553 1842 921 921 1571))
                for plan = (t::plan-glyph-scaled clause '(24 80) size (t::solid-pixel-image 800 456 bg) bg)
                for candidates = (t::glyph-scaled-atlas-candidates plan #'lookup fg bg)
                do (when (eq clause *scaled-test-dhl*)
                     (let* ((wide (cdr (assoc :double-width (t::glyph-scaled-candidate-specs plan))))
                            (partial (t::glyph-scaled-render-window (t::glyph-scaled-plan-window plan)
                                       (remove 9 wide :key #'first) size #'lookup fg bg)))
                       (is = 1415 (t::differing-pixel-count (cdar candidates) partial))
                       (false (find partial candidates :key #'cdr :test #'t::pixel-images-equal-p))))
                   (is equal distances (mapcar (lambda (entry) (t::differing-pixel-count (cdar candidates) (cdr entry))) candidates)))
          (let* ((band (t::glyph-scaled-render-window '(:cells 1 1 2 80)
                         (loop for mode in '(:top-half :bottom-half) for row from 1
                               collect (list row mode (t::glyph-scaled-cells '((1 "ABCDEFGH"))))) size #'lookup fg bg)))
            (is = 41 (t::differing-pixel-count (t::pixel-region band '(0 18 800 1)) (t::pixel-region band '(0 19 800 1))))))))))

(define-test glyph-scaled-indistinguishable
  :parent glyph-scaled
  (let* ((inner (scaled-test-lookup))
         (lookup (lambda (cluster kind) (funcall inner cluster (if (eq kind :double-width) :single kind)))))
    (is eq :indistinguishable
        (nth-value 1 (t::glyph-scaled-reachable-gate *scaled-test-dwl* *scaled-test-dwl-timeline*
                      *scaled-test-geometry* *glyph-test-cell-size* lookup *glyph-test-foreground* *glyph-test-background*)))
    (let ((obs (scaled-test-observe *scaled-test-dwl* :lookup lookup)))
      (is eq :unobservable (getf obs :decision))
      (is eq :distinguishable (getf obs :gate)))))

(define-test glyph-scaled-diagnostic-prefix
  :parent glyph-scaled
  (let ((lookup (scaled-test-lookup)))
    (let ((mask (t::glyph-raster-mask (funcall lookup "H" :double-height))))
      (dotimes (y 4) (dotimes (x 8) (setf (aref mask y x) 0))))
    (multiple-value-bind (ok reason details)
        (t::glyph-scaled-reachable-gate *scaled-test-dhl* *scaled-test-dhl-timeline* *scaled-test-geometry*
                                       *glyph-test-cell-size* lookup *glyph-test-foreground* *glyph-test-background*)
      (false ok)
      (is eq :prefix-equals-candidate reason)
      (true (member (getf details :kind) '(:swapped :top-twice))))))
