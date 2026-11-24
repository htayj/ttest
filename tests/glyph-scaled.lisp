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

(defparameter *scaled-test-dwl-payload*
  '((:send (:csi "2" #\J) (:csi "1;1" #\H))
    (:send (:text "A line of wider letters"))))

(defun scaled-test-case (steps &key restore (geometry '(24 80)))
  (t::make-ttest-case :id "fixture/rendering/scaled#glyph" :slug :glyph :geometry geometry :steps steps
                      :restore restore))

(defun scaled-test-block-case (clause rows-forms &key restore (geometry '(24 80)))
  (scaled-test-case (append *scaled-test-dwl-payload*
                            (list (cons :send rows-forms))
                            (list `(:via (:glyph-scaled (:expect-glyph ,clause)))))
                    :restore restore :geometry geometry))

(defparameter *scaled-test-dwl-forms*
  '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH")))

(defparameter *scaled-test-dhl-forms*
  '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#3") (:text "ABCDEFGH")
    (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH")))

(defun scaled-test-restore-case (first witness after &key restore)
  (scaled-test-case `((:send ,@first)
                      (:via (:glyph-scaled (:witness-glyph ,witness) (:send ,@after)
                                           (:expect-glyph ,*scaled-test-restore*))))
                    :restore restore))

(defparameter *scaled-test-wide* '(:row 5 "WIDE" :scale :double-width))

(defun scaled-test-catalogue-cases ()
  (list (list (scaled-test-block-case *scaled-test-dwl* *scaled-test-dwl-forms*
                                      :restore '((:send (:csi "8;1" #\H) (:esc "#5"))))
              *scaled-test-dwl-timeline*)
        (list (scaled-test-block-case *scaled-test-dhl* *scaled-test-dhl-forms*
                                      :restore '((:send (:csi "8;1" #\H) (:esc "#5") (:csi "9;1" #\H) (:esc "#5"))))
              *scaled-test-dhl-timeline*)
        (list (scaled-test-restore-case '((:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "BIG"))
                                        *scaled-test-witness*
                                        '((:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z")))
              '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "BIG") (:witness)
                (:attribute 5 :single) (:write 5 30 "Z"))
              *scaled-test-witness*)
        (list (scaled-test-restore-case '((:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE"))
                                        *scaled-test-wide*
                                        '((:csi "2" #\J) (:csi "5;1" #\H) (:text "BIG") (:csi "5;30" #\H) (:text "Z")))
              '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "WIDE") (:witness)
                (:erase-display) (:write 5 1 "BIG") (:write 5 30 "Z"))
              *scaled-test-wide*)
        (list (scaled-test-restore-case '((:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE"))
                                        *scaled-test-wide*
                                        '((:csi "4;1" #\H) (:csi "0" #\J) (:csi "5;1" #\H) (:text "BIG")
                                          (:csi "5;30" #\H) (:text "Z")))
              '((:erase-display) (:attribute 5 :double-width) (:write 5 1 "WIDE") (:witness)
                (:erase-below 4 1) (:write 5 1 "BIG") (:write 5 30 "Z"))
              *scaled-test-wide*)))

(defun scaled-test-timeline-of (case)
  (multiple-value-bind (clause witness) (t::glyph-scaled-case-parts case)
    (t::glyph-scaled-check-payload clause witness '(24 80) (t::glyph-scaled-case-items case))))

(define-test glyph-scaled-validator-accepts-catalogue-payloads
  :parent glyph-scaled
  (dolist (sample (scaled-test-catalogue-cases))
    (destructuring-bind (case timeline &optional witness) sample
      (true (t::glyph-scaled-test-p case))
      (false (t::glyph-scaled-case-problem case))
      (is equal timeline (scaled-test-timeline-of case))
      (multiple-value-bind (clause) (t::glyph-scaled-case-parts case)
        (true (scaled-test-gate clause (scaled-test-timeline-of case) witness)))))
  (is equal '(:glyph-scaled) (t::step-route-kinds `(:expect-glyph ,*scaled-test-dwl*)))
  (is equal '(:glyph-scaled) (t::step-route-kinds `(:expect-glyph ,*scaled-test-restore*)))
  (is equal '(:glyph) (t::step-route-kinds '(:expect-glyph (:row 3 "ABC" :versus () :about :visible :written-once t))))
  (false (t::glyph-scaled-test-p (t::make-ttest-case :geometry '(24 80) :steps '((:send (:text "x")))))))

(define-test glyph-scaled-validator-refusals
  :parent glyph-scaled
  (flet ((refused (case) (true (t::glyph-scaled-case-problem case)))
         (dwl-with (forms &key restore (clause *scaled-test-dwl*))
           (scaled-test-block-case clause forms :restore restore)))
    (dolist (forms (list '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;2" #\H) (:esc "#6") (:text "ABCDEFGH"))
                         '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:text "A") (:esc "#6"))
                         '((:csi "8;1" #\H) (:esc "#8"))
                         '((:csi "6;1" #\H) (:bytes 10))
                         '((:csi "6;1" #\H) (:bytes 13))
                         '((:esc "D")) '((:esc "M")) '((:esc "E")) '((:esc "c"))
                         '((:csi "1" #\S)) '((:csi "1" #\T)) '((:csi "1;24" #\r)) '((:csi "1" #\L))
                         '((:csi "1" #\M)) '((:csi "2" #\K)) '((:csi "!" #\p)) '((:csi "?1049" #\h))
                         '((:csi "?6" #\h)) '((:csi "?3" #\h)) '((:csi "?25" #\l)) '((:csi "0" #\m))
                         '((:bytes #x9b)) '((:csi "8:1" #\H)) '((:csi "08;1" #\H)) '((:csi "" #\H))
                         '((:csi "6" #\H)) '((:esc "(0")) '((:c0 :si))
                         '((:csi "23;1" #\H) (:esc "#6"))
                         '((:csi "8;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6"))
                         '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "6;1" #\H) (:text "ABCDEFGH")
                           (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH"))
                         '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#3") (:text "ABCDEFGH"))
                         '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH")
                           (:csi "2" #\J))
                         '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH")
                           (:csi "8;50" #\H))
                         '((:csi "6;1" #\H) (:text "ABCD FGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH"))
                         '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH")
                           (:csi "12;1" #\H) (:text "X"))
                         (list '(:csi "6;1" #\H) '(:text "ABCDEFGH") '(:csi "8;1" #\H) '(:esc "#6")
                               (list :text (make-string 40 :initial-element #\A)))))
      (refused (dwl-with forms)))
    (refused (dwl-with *scaled-test-dwl-forms* :restore '((:send (:csi "2" #\J)))))
    (refused (dwl-with *scaled-test-dwl-forms* :restore '((:send (:csi "?25" #\h)))))
    (refused (scaled-test-case `((:send (:text ,(make-string 80 :initial-element #\A)))
                                 (:via (:glyph-scaled (:expect-glyph ,*scaled-test-dwl*))))))
    (dolist (clause '((:block ((:row 6 "ABCDEFGH") (:row 7 "") (:row 8 "ABCX" :scale :double-width))
                       :versus (:single :spaced) :about :visible :attribute-before-write t)
                      (:block ((:row 8 "A-B" :scale :top) (:row 9 "A-B" :scale :bottom))
                       :versus (:single :spaced) :about :visible :attribute-before-write t)))
      (refused (dwl-with '((:csi "8;1" #\H) (:esc "#6") (:text "ABCX")) :clause clause)))
    (refused (scaled-test-block-case *scaled-test-dwl* *scaled-test-dwl-forms* :geometry '(:probe)))
    (refused (scaled-test-case (append *scaled-test-dwl-payload* (list (cons :send *scaled-test-dwl-forms*))
                                       (list '(:snapshot))
                                       (list `(:via (:glyph-scaled (:expect-glyph ,*scaled-test-dwl*)))))))
    (refused (scaled-test-case (append *scaled-test-dwl-payload* (list (cons :send *scaled-test-dwl-forms*))
                                       (list `(:via (:grid (:expect-grid (:row 6 "ABCDEFGH")))
                                                    (:glyph-scaled (:expect-glyph ,*scaled-test-dwl*)))))))
    (refused (scaled-test-case (append *scaled-test-dwl-payload* (list (cons :send *scaled-test-dwl-forms*))
                                       (list `(:expect-glyph ,*scaled-test-dwl*)))))
    (refused (scaled-test-case (append *scaled-test-dwl-payload* (list (cons :send *scaled-test-dwl-forms*))
                                       (list `(:via (:glyph-scaled (:expect-glyph ,*scaled-test-dwl* ,*scaled-test-dwl*)))))))
    (refused (scaled-test-case (append *scaled-test-dwl-payload* (list (cons :send *scaled-test-dwl-forms*))
                                       (list `(:via (:glyph-scaled (:witness-glyph ,*scaled-test-witness*)
                                                                   (:send (:csi "1;1" #\H))
                                                                   (:expect-glyph ,*scaled-test-dwl*)))))))
    (let ((first '((:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "BIG"))))
      (refused (scaled-test-restore-case first *scaled-test-witness* '((:text "Z"))))
      (refused (scaled-test-restore-case first *scaled-test-witness* '((:esc "#5") (:csi "5;30" #\H) (:text "Z"))))
      (refused (scaled-test-restore-case first *scaled-test-wide* '((:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z"))))
      (refused (scaled-test-restore-case first *scaled-test-witness* '((:csi "5;2" #\H) (:csi "0" #\J))))
      (refused (scaled-test-restore-case '((:csi "2" #\J) (:csi "5;1" #\H) (:text "BIG")) *scaled-test-witness*
                                         '((:csi "5;30" #\H) (:text "Z"))))
      (refused (scaled-test-case `((:send ,@first)
                                   (:via (:glyph-scaled (:witness-glyph ,*scaled-test-witness*)
                                                        (:expect-glyph ,*scaled-test-restore*))))))
      (refused (scaled-test-case `((:send ,@first (:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z"))
                                   (:via (:glyph-scaled (:expect-glyph ,*scaled-test-restore*)))))))))

(define-test glyph-scaled-route-absence
  :parent glyph-scaled
  (let ((t::*glyph-environment* nil) (t::*glyph-context* (list :subject "xterm-420")))
    (multiple-value-bind (ready absence)
        (t::calibrate-glyph-scaled (make-fake-session) (first (first (scaled-test-catalogue-cases))) '(24 80))
      (false ready)
      (is eq :absent (getf absence :report-class))
      (true (search "integral UTF-8" (getf absence :note)))
      (is eq :unobservable (t::glyph-scaled-conformance-outcome absence))
      (true (search "no route" (t::glyph-scaled-note absence))))
    (multiple-value-bind (ready absence)
        (t::calibrate-glyph-scaled (make-fake-session) (scaled-test-block-case *scaled-test-dwl* '((:esc "#8"))) '(24 80))
      (false ready)
      (true (search "invalid scaled glyph test" (getf absence :note)))))
  (let ((good '(:color-class :two-level :box-drawing :font :reference-encoding :utf-8)))
    (false (t::glyph-scaled-subject-problem "xterm-420" good))
    (false (t::glyph-scaled-subject-problem "xterm-220-udk" good))
    (dolist (subject '("xterm-220-8bit" "xterm-220-nrcs" "kitty" "ghostty" "wezterm" "tmux-xterm" "st"))
      (true (t::glyph-scaled-subject-problem subject good)))
    (true (t::glyph-scaled-subject-problem "xterm-420" '(:color-class :multilevel :box-drawing :font :reference-encoding :utf-8)))
    (true (t::glyph-scaled-subject-problem "xterm-420" '(:color-class :two-level :box-drawing :builtin :reference-encoding :utf-8)))
    (true (t::glyph-scaled-subject-problem "xterm-420" '(:color-class :two-level :box-drawing :font :reference-encoding :8-bit))))
  (let* ((session (make-fake-session))
         (groups `((:glyph-scaled (:expect-glyph ,*scaled-test-dwl*)))))
    (false (member :glyph-scaled (t::session-routes session)))
    (multiple-value-bind (outcome observed expected note tier)
        (t::perform-via session groups (t::make-step-env :geometry '(24 80)))
      (is eq :unobservable outcome)
      (is eq :glyph-scaled (first observed))
      (is eq :absent (getf (rest observed) :report-class))
      (is equal (list :glyph-scaled *scaled-test-dwl*) expected)
      (true (search "no route" note))
      (false tier)
      (is eq (rest observed) (t::validate-glyph-scaled-observation (rest observed) nil nil)))
    (let ((t::*delivery-mutation* :drop-double-width)
          (t::*glyph-scaled-absence* (t::glyph-scaled-absent ":glyph-scaled needs one of the eight UTF-8 xterm subjects")))
      (let ((record (rest (nth-value 1 (t::perform-via session groups (t::make-step-env :geometry '(24 80)))))))
        (is eq t (getf record :fixture))
        (is eq :drop-double-width (getf record :mutation))
        (true (search "xterm subjects" (getf record :note)))))))

(define-test glyph-scaled-delivery-mutations
  :parent glyph-scaled
  (let ((dwl (t::encode-forms *scaled-test-dwl-forms*))
        (dhl (t::encode-forms *scaled-test-dhl-forms*)))
    (flet ((mutated (bytes mutation &rest options)
             (coerce (apply #'t::glyph-scaled-mutate-bytes bytes mutation options) 'list))
           (forms (forms) (coerce (t::encode-forms forms) 'list)))
      (is equal (forms '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:text "ABCDEFGH")))
          (mutated dwl :drop-double-width))
      (is equal (forms '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#4") (:text "ABCDEFGH")
                         (:csi "9;1" #\H) (:esc "#3") (:text "ABCDEFGH")))
          (mutated dhl :swap-halves))
      (is equal (forms '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#3") (:text "ABCDEFGH")
                         (:csi "9;1" #\H) (:text "ABCDEFGH")))
          (mutated dhl :drop-bottom))
      (is equal (forms '((:csi "5;1" #\H) (:csi "5;30" #\H) (:text "Z")))
          (mutated (t::encode-forms '((:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z"))) :drop-single-width))
      (let ((after '((:csi "2" #\J) (:csi "5;1" #\H) (:text "BIG"))))
        (is equal (forms after) (mutated (t::encode-forms after) :erase-row-not-display :row 5))
        (is equal (forms '((:csi "5;1" #\H) (:csi "2" #\K) (:csi "5;1" #\H) (:text "BIG")))
            (mutated (t::encode-forms after) :erase-row-not-display :after-witness t :row 5))
        (is equal (forms '((:csi "4;1" #\H) (:csi "5;1" #\H) (:csi "2" #\K)))
            (mutated (t::encode-forms '((:csi "4;1" #\H) (:csi "0" #\J))) :erase-row-not-display
                     :after-witness t :row 5)))
      (is equal (append (coerce dwl 'list) (forms '((:csi "?25" #\l)))) (mutated dwl :hide-cursor))
      (is equal (coerce dwl 'list) (mutated dwl :control-row-double-width))
      (multiple-value-bind (head tail) (t::glyph-scaled-split-last-print dwl)
        (is equal (forms '((:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFG")))
            (coerce head 'list))
        (is equal '(72) (coerce tail 'list)))
      (let ((cup (t::encode-forms '((:text "AB") (:csi "5;1" #\H)))))
        (is equal (coerce cup 'list) (coerce (t::glyph-scaled-split-last-print cup) 'list))
        (is = 0 (length (nth-value 1 (t::glyph-scaled-split-last-print cup)))))
      (dolist (mutation t::*glyph-scaled-delivery-mutations*)
        (true (vectorp (t::glyph-scaled-mutate-bytes dwl mutation)))))))

(define-test glyph-scaled-fixture-hooks-stay-off-in-production
  :parent glyph-scaled
  (let ((sources (loop for file in (append (directory (merge-pathnames "src/**/*.lisp" (t::system-root)))
                                           (list (merge-pathnames "bin/ttest" (t::system-root))))
                       collect (uiop:read-file-string file))))
    (dolist (binding '("(*delivery-mutation*" "(setf *delivery-mutation*" "(setq *delivery-mutation*"
                       "\"*DELIVERY-MUTATION*\"" "\"*delivery-mutation*\"" "TTEST_SCALED_MUTATION"
                       "\"delivery-mutation\""))
      (false (some (lambda (text) (search binding text)) sources)))
    (is = 1 (count-if (lambda (text) (search "(defvar *delivery-mutation* nil)" text)) sources)))
  (false t::*delivery-mutation*)
  (with-results-directory (root)
    (let ((calls 0))
      (flet ((resources (mutation)
               (let ((t::*delivery-mutation* mutation))
                 (remove-if (lambda (r) (uiop:string-prefix-p "*printerCommand:" r))
                            (t::e2e-xterm-resources nil (t::make-e2e-context
                                                         :work-directory (merge-pathnames (format nil "~D/" (incf calls)) root)
                                                         :render-profile :m4-glyph))))))
        (let ((production (resources nil)))
          (dolist (resource '("*renderFont: true" "*fontDoublesize: true" "*faceName: DejaVu Sans Mono"))
            (true (member resource production :test #'equal)))
          (dolist (mutation (set-difference t::*glyph-scaled-delivery-mutations* '(:core-font :no-font-doublesize :substituted-font)))
            (is equal production (resources mutation)))
          (loop for (mutation . overrides) in t::*glyph-scaled-launch-mutations*
                for mutated = (resources mutation)
                do (true (member mutation t::*glyph-scaled-delivery-mutations*))
                   (is equal overrides (last mutated (length overrides)))
                   (is = (length (remove-duplicates (mapcar #'t::glyph-scaled-resource-name mutated) :test #'string=))
                       (length mutated))
                   (is equal (remove-if (lambda (r) (member (t::glyph-scaled-resource-name r) overrides
                                                            :key #'t::glyph-scaled-resource-name :test #'string=))
                                        production)
                       (butlast mutated (length overrides))))
          (false (member "*renderFont: true" (resources :core-font) :test #'equal))
          (false (member "*fontDoublesize: true" (resources :no-font-doublesize) :test #'equal))
          (false (member "*faceName: DejaVu Sans Mono" (resources :substituted-font) :test #'equal))))))
  (let ((image (t::make-pixel-image :width 3 :height 2
                                    :rgba (coerce (loop for n below 24 collect n) '(vector (unsigned-byte 8)))))
        (bg '(0 0 0 255)))
    (is equalp (coerce '(4 5 6 7 8 9 10 11 0 0 0 255 16 17 18 19 20 21 22 23 0 0 0 255) '(vector (unsigned-byte 8)))
        (t::pixel-image-rgba (t::glyph-scaled-shift-frame image bg)))
    (let ((t::*glyph-environment* '(:background "000000")))
      (is eq image (t::glyph-scaled-capture-mutation image "glyph-s1"))
      (let ((t::*delivery-mutation* :shifted-crop))
        (is eq image (t::glyph-scaled-capture-mutation image "glyph-s1"))
        (let ((t::*glyph-scaled-case-state* '(:geometry (24 80))))
          (dolist (name '("glyph-blank" "glyph-park" "glyph-fiducial" "glyph-tofu"))
            (is eq image (t::glyph-scaled-capture-mutation image name)))
          (dolist (name '("glyph-s0" "glyph-k1" "glyph-s1" "glyph-s2"))
            (is equalp (t::pixel-image-rgba (t::glyph-scaled-shift-frame image bg))
                (t::pixel-image-rgba (t::glyph-scaled-capture-mutation image name))))
          (let ((t::*delivery-mutation* :shifted-crop-s2))
            (dolist (name '("glyph-s0" "glyph-k1" "glyph-s1"))
              (is eq image (t::glyph-scaled-capture-mutation image name)))
            (is equalp (t::pixel-image-rgba (t::glyph-scaled-shift-frame image bg))
                (t::pixel-image-rgba (t::glyph-scaled-capture-mutation image "glyph-s2"))))
          (loop for (mutation) in t::*glyph-scaled-shifted-frames*
                do (true (member mutation t::*glyph-scaled-delivery-mutations*))))))))

(define-test glyph-scaled-stale-target-holds-last-write
  :parent glyph-scaled
  (let* ((session (make-fake-session))
         (t::*delivery-mutation* :stale-target)
         (t::*glyph-scaled-case-state* (list :geometry '(24 80) :case-id "fixture#glyph"))
         (payload (coerce (t::encode-forms *scaled-test-dwl-forms*) 'list)))
    (t::glyph-scaled-send session *scaled-test-dwl-forms*)
    (is equal (butlast payload) (coerce (t::session-transcript-octets session :out) 'list))
    (t::glyph-scaled-flush-held session)
    (is equal payload (coerce (t::session-transcript-octets session :out) 'list))
    (t::glyph-scaled-flush-held session)
    (is equal payload (coerce (t::session-transcript-octets session :out) 'list)))
  (let* ((session (make-fake-session))
         (t::*delivery-mutation* :stale-target)
         (t::*glyph-scaled-case-state* (list :geometry '(24 80) :case-id "fixture#glyph" :phase :after-witness))
         (forms '((:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z"))))
    (t::glyph-scaled-send session forms)
    (is equal (butlast (coerce (t::encode-forms forms) 'list))
        (coerce (t::session-transcript-octets session :out) 'list)))
  (let ((session (make-fake-session)) (t::*delivery-mutation* nil)
        (t::*glyph-scaled-case-state* (list :geometry '(24 80) :case-id "fixture#glyph")))
    (t::perform-step session (cons :send *scaled-test-dwl-forms*) (t::make-step-env :geometry '(24 80)))
    (is equal (coerce (t::encode-forms *scaled-test-dwl-forms*) 'list)
        (coerce (t::session-transcript-octets session :out) 'list))))

(defun scaled-test-result (observation outcome &key leaked)
  (t::make-result :test-id "fixture/rendering/scaled#glyph" :behaviour-id "fixture/rendering/scaled"
                  :outcome outcome :tier 4 :observed (cons :glyph-scaled observation)
                  :conformance (list :outcome outcome :tier 4) :leaked leaked))

(define-test glyph-scaled-results-stay-observational
  :parent glyph-scaled
  (let* ((absent (t::glyph-scaled-absent ":glyph-scaled is not advertised"))
         (decided (append (list :report-class :decided :decision :pass :reading :expected :executed t
                                :route :glyph-scaled :method :scaled-atlas :claims '(:appearance))
                          (list :profile :m4-glyph :calibration-id (make-string 64 :initial-element #\a)
                                :references "glyph-references/shard.lisp"))))
    (t::validate-result-axes (scaled-test-result absent :unobservable) nil nil)
    (t::validate-result-axes (scaled-test-result absent :error :leaked t) nil nil)
    (fail (t::validate-result-axes (scaled-test-result absent :pass) nil nil) 't::data-error)
    (fail (t::validate-result-axes (scaled-test-result absent :fail) nil nil) 't::data-error)
    (fail (t::validate-glyph-scaled-observation decided nil nil) 't::data-error)
    (fail (t::validate-glyph-scaled-observation (append absent '(:owner :top)) nil nil) 't::data-error)
    (fail (t::validate-glyph-scaled-observation (list* :decision :pass (t::remove-plist-key absent :decision)) nil nil)
          't::data-error)
    (fail (t::validate-glyph-scaled-observation (append absent '(:fixture t)) nil nil) 't::data-error)
    (fail (t::validate-glyph-scaled-observation (append absent '(:fixture t :mutation :invented)) nil nil)
          't::data-error)
    (false (t::glyph-scaled-fixture-run-p (t::make-run :results (list (scaled-test-result absent :unobservable)))))
    (dolist (mutation t::*glyph-scaled-delivery-mutations*)
      (let* ((marked (append absent (list :fixture t :mutation mutation)))
             (fixture (t::make-run :results (list (scaled-test-result marked :unobservable)))))
        (t::validate-glyph-scaled-observation marked nil nil)
        (true (t::glyph-scaled-fixture-run-p fixture))
        (setf (t::run-e2e fixture) '(:admitted t :cleanup :verified))
        (true (search "fixture runs cannot be published"
                      (handler-case (progn (t::publish-e2e-generation fixture nil #p"/nonexistent/out.lisp" nil nil) "")
                        (t::ttest-error (condition) (t::ttest-error-message condition)))))))
    (is equal '(:absent 1 :gate-failed 1 :undecided 0 :decided 1)
        (t::glyph-scaled-counts (list absent (t::glyph-scaled-plan-failure :no-room)
                                      (list :report-class :decided))))))

(define-test glyph-scaled-real-atlas-route
  :parent glyph-scaled
  (when (uiop:getenv "TTEST_E2E_GLYPH_FONTCONFIG")
    (let* ((fonts (t::glyph-atlas-fonts (uiop:ensure-directory-pathname (uiop:getenv "TTEST_E2E_FONT_DIR"))))
           (root (merge-pathnames "goldens/glyph-atlas/" (t::system-root)))
           (single-directory (t::glyph-atlas-directory root (t::glyph-atlas-profile fonts)))
           (scaled-directory (t::glyph-atlas-directory root (t::glyph-scaled-atlas-profile fonts)))
           (supplement-directory (t::glyph-atlas-directory root (t::glyph-scaled-single-atlas-profile fonts)))
           (single (t::glyph-atlas-lookup single-directory
                                          (getf (first (t::read-data-file (merge-pathnames "atlas.lisp" single-directory)))
                                                :entries)))
           (without (t::glyph-scaled-atlas-lookup single scaled-directory))
           (lookup (t::glyph-scaled-atlas-lookup single scaled-directory supplement-directory))
           (fg '(255 255 255 255)) (bg '(0 0 0 255)) (size '(10 19))
           (blank (t::solid-pixel-image 800 456 bg)))
      (t::glyph-atlas-check-review scaled-directory)
      (t::glyph-atlas-check-review supplement-directory)
      (flet ((plan (clause &optional witness) (t::plan-glyph-scaled clause '(24 80) size blank bg :witness witness))
             (missing-letters (missing)
               (true (every (lambda (need) (eq :single (second need))) missing))
               (sort (mapcar #'first missing) #'string<)))
        (is equal '("D" "E" "F" "G" "H")
            (missing-letters (t::glyph-scaled-missing-rasters (plan *scaled-test-dwl*) without)))
        (is equal '("G" "I" "Z")
            (missing-letters (t::glyph-scaled-missing-rasters (plan *scaled-test-restore* *scaled-test-witness*) without)))
        (false (t::glyph-scaled-missing-rasters (plan *scaled-test-dwl*) lookup))
        (false (t::glyph-scaled-missing-rasters (plan *scaled-test-dhl*) lookup))
        (false (t::glyph-scaled-missing-rasters (plan *scaled-test-restore* *scaled-test-witness*) lookup))
        (is eq (funcall single "A") (funcall lookup "A" :single))
        (false (funcall lookup "K" :single))
        (true (funcall lookup "Z" :double-width))
        (true (funcall lookup "Z" :double-height))
        (false (funcall lookup "q" :double-width))
        (let* ((dwl '(:block ((:row 6 "ABC") (:row 7 "") (:row 8 "ABC" :scale :double-width))
                      :versus (:single :spaced) :about :visible :attribute-before-write t))
               (dhl '(:block ((:row 6 "ABC") (:row 7 "") (:row 8 "ABC" :scale :top) (:row 9 "ABC" :scale :bottom))
                      :versus (:single :spaced) :about :visible :attribute-before-write t))
               (cases (list (cons dwl (scaled-test-block-case
                                       dwl '((:csi "6;1" #\H) (:text "ABC") (:csi "8;1" #\H) (:esc "#6") (:text "ABC"))))
                            (cons dhl (scaled-test-block-case
                                       dhl '((:csi "6;1" #\H) (:text "ABC") (:csi "8;1" #\H) (:esc "#3") (:text "ABC")
                                             (:csi "9;1" #\H) (:esc "#4") (:text "ABC")))))))
          (loop for (clause . case) in cases do
            (false (t::glyph-scaled-case-problem case))
            (false (t::glyph-scaled-missing-rasters (plan clause) lookup))
            (multiple-value-bind (ok reason margins)
                (t::glyph-scaled-reachable-gate clause (scaled-test-timeline-of case) '(24 80) size lookup fg bg)
              (true ok)
              (false reason)
              (true (plusp (getf margins :margin)))
              (format t "~&SCALED-ABC-MARGIN ~S~%" margins))))))))

(define-test glyph-scaled-runner-path
  :parent glyph-scaled
  (let* ((behaviour (t::make-behaviour :id "fixture/rendering/scaled" :home "fixture" :status :draft
                                       :observability '(:glyph-scaled)))
         (case (scaled-test-block-case *scaled-test-dwl* *scaled-test-dwl-forms*
                                       :restore '((:send (:csi "8;1" #\H) (:esc "#5")))))
         (entry (t::make-resolved :behaviour behaviour :tests (list case)))
         (marker (coerce (t::encode-forms '((:esc "#6"))) 'list)))
    (flet ((run () (first (t::run-behaviour (make-fake-session) entry '(:geometry (24 80))
                                            (make-hash-table :test 'equal) nil nil)))
           (sent-p (result) (search marker (coerce (t::result-transcript result) 'list))))
      (let ((result (run)))
        (is eq :unobservable (t::result-conformance-outcome result))
        (is eq :absent (getf (t::glyph-scaled-result-observation result) :report-class))
        (false (getf (t::glyph-scaled-result-observation result) :fixture))
        (true (sent-p result))
        (t::validate-result-axes result nil nil))
      (let* ((result (let ((t::*delivery-mutation* :drop-double-width)) (run)))
             (observation (t::glyph-scaled-result-observation result)))
        (is eq :unobservable (t::result-conformance-outcome result))
        (is eq t (getf observation :fixture))
        (is eq :drop-double-width (getf observation :mutation))
        (false (sent-p result))
        (t::validate-result-axes result nil nil)))))

(define-test glyph-scaled-decided-record-proof
  :parent glyph-scaled
  (flet ((record (evaluation frames)
           (append (list :profile :m4-glyph :calibration-id (make-string 64 :initial-element #\a)
                         :references "glyph-references/shard.lisp" :strip "captures/x-glyph.png"
                         :epochs (mapcar (constantly 0) frames)
                         :captures (loop for frame in frames for digit across "0123"
                                         collect (list :frame frame :path (format nil "captures/x-glyph-~(~A~).png" frame)
                                                       :rgba-sha256 (make-string 64 :initial-element digit))))
                   evaluation)))
    (let ((pass (scaled-test-observe *scaled-test-dwl*))
          (fail (scaled-test-observe *scaled-test-dwl* :target :single))
          (restore (scaled-test-observe *scaled-test-restore* :witness *scaled-test-witness*)))
      (is eq :pass (getf pass :decision))
      (is eq :fail (getf fail :decision))
      (is eq :pass (getf restore :decision))
      (fail (t::validate-glyph-scaled-observation (record restore '(:s0 :s1 :s2)) nil nil) 't::data-error)
      (let ((item (copy-list (record pass '(:s0 :s1 :s2)))))
        (setf (getf item :decision) :fail)
        (fail (t::validate-glyph-scaled-observation item nil nil) 't::data-error))
      (dolist (sample (list (list pass '(:s0 :s1 :s2)) (list fail '(:s0 :s1 :s2)) (list restore '(:s0 :k1 :s1 :s2))))
        (destructuring-bind (evaluation frames) sample
          (let ((item (record evaluation frames)))
            (is eq item (t::validate-glyph-scaled-observation item nil nil))
            (fail (t::validate-glyph-scaled-observation (t::remove-plist-key item :strip) nil nil) 't::data-error)
            (fail (t::validate-glyph-scaled-observation (record evaluation (rest frames)) nil nil) 't::data-error)
            (let ((wrong (copy-list item)))
              (setf (getf wrong :reading) (if (eq :expected (getf item :reading)) :spaced :expected))
              (fail (t::validate-glyph-scaled-observation wrong nil nil) 't::data-error))))))))

(define-test glyph-scaled-review-phase-boundaries
  :parent glyph-scaled
  (dolist (setup '(((:send (:csi "1;1" #\H) (:esc "#5")))
                   ((:send (:csi "5;1" #\H) (:esc "#5")))
                   ((:send (:csi "6;1" #\H) (:esc "#5")))))
    (let ((case (scaled-test-block-case *scaled-test-dwl* *scaled-test-dwl-forms*)))
      (setf (t::ttest-case-setup case) setup)
      (true (t::glyph-scaled-case-problem case))))
  (dolist (restore '(((:send (:text "A"))) ((:snapshot)) ((:send (:esc "#5")))))
    (let ((case (scaled-test-block-case *scaled-test-dwl* *scaled-test-dwl-forms* :restore restore)))
      (true (t::glyph-scaled-case-problem case))
      (let* ((session (make-fake-session)) (result (t::run-case session case '(:geometry (24 80)))))
        (is eq :error (t::result-outcome result))
        (is = 0 (length (t::session-transcript-octets session))))))
  (let ((head '((:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE")))
        (tail '((:csi "5;1" #\H) (:text "BIG") (:csi "5;30" #\H) (:text "Z"))))
    (dolist (erase '(((:csi "5;1" #\H) (:csi "0" #\J)) ((:csi "4;1" #\H) (:csi "2" #\J))))
      (true (t::glyph-scaled-case-problem (scaled-test-restore-case head *scaled-test-wide* (append erase tail)))))))

(define-test glyph-scaled-review-subject-admission
  :parent glyph-scaled
  (let ((case (first (first (scaled-test-catalogue-cases))))
        (t::*glyph-environment* '(:render-profile :m4-glyph :color-class :two-level :box-drawing :font :reference-encoding :utf-8)))
    (dolist (subject '("kitty" "ghostty" "alacritty" "wezterm" "xterm-220-8bit" "xterm-220-nrcs" "tmux-in-xterm"))
      (let ((t::*glyph-context* (list :subject subject)))
        (multiple-value-bind (ready absence) (t::calibrate-glyph-scaled (make-fake-session) case '(24 80))
          (false ready)
          (is eq :absent (getf absence :report-class))
          (true (search "UTF-8 xterm subjects" (getf absence :note))))))))

(define-test glyph-scaled-review-clean-band
  :parent glyph-scaled
  (let* ((raster (glyph-test-frame '(1 2))) (band (glyph-test-frame '(1 2)))
         (cells (list (list "A" 1 (glyph-test-picture :blank)))))
    (false (t::glyph-scaled-reference-disagreements raster band cells *glyph-test-cell-size*))
    (glyph-test-dot band '(1 2) 0 0)
    (fail (t::glyph-scaled-reference-disagreements raster band cells *glyph-test-cell-size*) 'error)))

(define-test glyph-scaled-review-reductions
  :parent glyph-scaled
  (let* ((observation (t::glyph-scaled-absent "no route"))
         (scaled (scaled-test-result observation :unobservable))
         (pass (t::make-result :test-id "fixture/rendering/scaled#scored" :behaviour-id (t::result-behaviour-id scaled)
                               :outcome :pass :tier 1))
         (base (t::make-run :subject "xterm" :results (list pass)))
         (mixed (t::make-run :subject "xterm" :results (list pass scaled))))
    (is eq :unobservable (t::combined-prerequisite-outcome (list scaled)))
    (is eq :pass (t::combined-prerequisite-outcome (t::run-results mixed)))
    (is eq :pass (t::combined-conformance-outcome (t::run-results mixed)))
    (is equal (t::behaviour-outcomes base) (t::behaviour-outcomes mixed))
    (is equal (t::reference-entries-from-run base "run") (t::reference-entries-from-run mixed "run"))
    (is equal (t::known-entries (t::known-from-run base)) (t::known-entries (t::known-from-run mixed)))
    (is eq :error (t::combined-conformance-outcome (list pass (scaled-test-result observation :error :leaked t))))))

(define-test glyph-scaled-review-current-selection
  :parent glyph-scaled
  (let* ((id "fixture/rendering/scaled") (groups (make-hash-table :test #'equal))
         (old (list :run (t::make-run :id "1")))
         (new (list :run (t::make-run :id "2") :observational-only (list id))))
    (setf (gethash id groups) (list (list new) (list old)))
    (is eq old (second (first (t::current-selections groups))))
    (setf (gethash id groups) (list (list new) (cons old t)))
    (is eq new (second (first (t::current-selections groups))))))

(define-test glyph-scaled-observational-card-wording
  :parent glyph-scaled
  (let ((scaled (scaled-test-result '(:report-class :decided :decision :pass) :unobservable))
        (demo (t::make-result :test-id "fixture/rendering/scaled#demo" :outcome :unobservable)))
    (dolist (result (list scaled demo))
      (setf (t::result-evidence result) '((:kind :png :path "picture.png"))))
    (flet ((wording (result)
             (with-output-to-string (out)
               (dolist (block (t::unscored-blocks nil (list result)))
                 (princ (t::render-markdown-block block nil) out)))))
      (true (search "Not scored" (wording scaled)))
      (false (search "No automatic check" (wording scaled)))
      (true (search "No automatic check" (wording demo))))))

(define-test glyph-scaled-observational-headline
  :parent glyph-scaled
  (let* ((score (scorecard-fixture-score :tmux-like t :da1 "?1;2;4c"))
         (result (scaled-test-result '(:report-class :decided :decision :pass) :unobservable))
         (row (list :id (t::result-behaviour-id result) :outcome :unobservable :results (list result))))
    (push row (getf score :behaviours))
    (let ((markdown (scorecard-markdown-of score)))
      (true (search "This run recorded outcomes for 10 behaviours: 6 pass, 3 fail, 1 unobservable." markdown))
      (true (search "Not scored: this comparison is observational" markdown)))))
