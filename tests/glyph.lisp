(in-package #:ttest/tests)

(define-test glyph)

(defparameter *glyph-test-background* '(0 0 0 255))
(defparameter *glyph-test-foreground* '(255 255 255 255))
(defparameter *glyph-test-cell-size* '(4 4))

(defun glyph-test-frame (&optional (geometry '(24 40)))
  (pixel-fixture (* 4 (second geometry)) (* 4 (first geometry))))

(defun glyph-test-dot (image cell x y &optional (color *glyph-test-foreground*))
  (destructuring-bind (row col) cell
    (replace (t::pixel-image-rgba image) (coerce color 'vector)
             :start1 (* 4 (+ (* 4 (1- col)) x (* (+ (* 4 (1- row)) y) (t::pixel-image-width image)))))))

(defun glyph-test-paint (image cell shape)
  (dolist (point (ecase shape
                   (:p '((0 1) (1 1) (2 1) (3 1))) (:n '((1 2) (2 2) (2 3)))
                   (:j '((1 0) (1 1) (1 2))) (:x '((0 0) (1 1) (2 2) (3 3)))
                   (:park '((0 0) (0 1) (0 2) (0 3))) (:fiducial '((0 0) (0 1) (0 2) (0 3)))
                   (:tofu '((0 0) (0 3) (3 0) (3 3))) (:pua '((0 0) (0 3) (3 0)))
                   (:blank nil)))
    (apply #'glyph-test-dot image cell point)))

(defun glyph-test-picture (shape)
  (let ((image (glyph-test-frame '(1 1)))) (glyph-test-paint image '(1 1) shape) image))

(defun glyph-test-writes (image candidate shapes)
  (loop for write in (t::glyph-candidate-writes candidate) for row-shapes in shapes
        do (loop for cell in (t::glyph-write-cells write) for shape in row-shapes
                 do (glyph-test-paint image cell shape))))

(defun glyph-test-observation (&key (clause '(:cell 3 1 "─" :versus ("q")))
                                    (shapes '(((:p)) ((:n)))) (target (first shapes)) mutate
                                    (oracles '(:in-frame)) raster-maker (epochs '(0 0 0))
                                    bad-park-cpr bad-fiducial-cpr bad-width allow-multilevel-p
                                    (park-picture (glyph-test-picture :park)) (fiducial-picture (glyph-test-picture :fiducial))
                                    (tofu (mapcar #'glyph-test-picture '(:tofu :pua))))
  (let* ((s0 (glyph-test-frame)) (s1 (glyph-test-frame)) (s2 (glyph-test-frame)) (clean (glyph-test-frame))
         (bg *glyph-test-background*) (fg *glyph-test-foreground*) (size *glyph-test-cell-size*)
         (plan (t::plan-glyph (list clause) '(24 40) size s0 bg))
         (block (first (t::glyph-plan-blocks plan))) (controls (t::glyph-block-controls block))
         (park (t::glyph-plan-park plan)) (fiducial (t::glyph-plan-fiducial plan))
         (references (make-hash-table :test #'equal))
         (cprs (loop for (nil . candidate) in controls
                     collect (mapcar #'t::glyph-write-cpr (t::glyph-candidate-writes candidate)))))
    (loop for (region . candidate) in controls for candidate-shapes in shapes for cpr in cprs
          do (glyph-test-writes clean candidate candidate-shapes)
             (glyph-test-writes s2 candidate candidate-shapes)
             (setf (gethash (t::glyph-reference-key region candidate) references)
                   (t::record-glyph-reference clean s0 region candidate cpr size bg tofu)))
    (dolist (image (list s1 s2))
      (glyph-test-writes image (first (t::glyph-block-candidates block)) target)
      (glyph-test-paint image park :park))
    (glyph-test-paint s2 fiducial :fiducial)
    (when mutate (funcall mutate s0 s1 s2 plan))
    (when bad-width (incf (second (caar cprs))))
    (t::evaluate-glyph plan s0 s1 s2 :foreground fg :background bg :tofu tofu
                      :references references :cprs (list cprs) :oracles oracles :epochs epochs
                      :rasters (when raster-maker (list (funcall raster-maker clean controls)))
                      :allow-multilevel-p allow-multilevel-p
                      :park-picture park-picture :fiducial-picture fiducial-picture
                      :fiducial-cpr (list (first fiducial) (+ (second fiducial) (if bad-fiducial-cpr 2 1)))
                      :park-cprs (list park (if bad-park-cpr (list (1- (first park)) (second park)) park)))))

(defun glyph-test-block (observation) (first (getf observation :blocks)))

(defun glyph-test-control-cell (plan index)
  (first (t::glyph-write-cells
          (first (t::glyph-candidate-writes (cdr (nth index (t::glyph-block-controls (first (t::glyph-plan-blocks plan))))))))))

(defun glyph-test-replace-cell (image cell shape)
  (dotimes (x 4) (dotimes (y 4) (glyph-test-dot image cell x y *glyph-test-background*)))
  (glyph-test-paint image cell shape))

(define-test glyph-planner
  :parent glyph
  (let* ((s0 (glyph-test-frame '(36 40))) (s1 (glyph-test-frame '(36 40)))
         (geometry '(36 40)) (size *glyph-test-cell-size*) (bg *glyph-test-background*)
         (clauses '((:cell 1 1 "q" :versus ("─")) (:row 5 "─│" :versus ("qx"))
                    (:block ((:row 9 "───") (:row 10 "│")) :versus ((("qqq") ("x"))))))
         (initial (t::plan-glyph clauses geometry size s0 bg)))
    (is equal '((:cells 1 1 2 2) (:cells 4 1 6 40) (:cells 8 1 11 40))
        (mapcar #'t::glyph-block-window (t::glyph-plan-blocks initial)))
    (glyph-test-paint s0 (glyph-test-control-cell initial 0) :x)
    (glyph-test-paint s1 (glyph-test-control-cell initial 1) :x)
    (let* ((plan (t::plan-glyph clauses geometry size s0 bg :s1 s1))
           (blocks (t::glyph-plan-blocks plan))
           (control-regions (loop for block in blocks append (mapcar #'car (t::glyph-block-controls block))))
           (windows (append control-regions (mapcar #'t::glyph-block-window blocks)
                            (loop for marker in (list (t::glyph-plan-park plan) (t::glyph-plan-fiducial plan))
                                  collect (t::glyph-ring (t::glyph-cell-window marker) geometry))))
           (footprint (t::glyph-control-footprint plan)))
      (is equal (t::glyph-plan-park initial) (t::glyph-plan-park plan))
      (true (every (lambda (region) (and (t::glyph-window-blank-p s0 region size bg)
                                        (t::glyph-window-blank-p s1 region size bg))) control-regions))
      (true (loop for (region . others) on windows never
                  (some (lambda (other) (t::glyph-windows-overlap-p region other)) others)))
      (is = 15 (length footprint))
      (is = (length footprint) (length (remove-duplicates footprint :test #'equal)))
      (true (every (lambda (cell) (<= (first cell) 34)) (rest footprint)))
      (true (< (second (first footprint)) 40)))
    (is eq :no-room (nth-value 1 (t::plan-glyph '((:row 2 "q" :versus ("─"))) '(5 40) size
                                               (glyph-test-frame '(5 40)) bg)))
    (fail (t::plan-glyph '((:row 3 "───") (:row 4 "│")) geometry size s0 bg))
    (true (t::plan-glyph '((:cell 3 1 "q") (:cell 3 10 "q")) geometry size (glyph-test-frame geometry) bg))))

(define-test glyph-control-encoding
  :parent glyph
  (let ((prefix '(27 91 48 109 15 27 40 66 27 41 66)) (cpr '(27 91 54 110)))
    (dolist (sample '(("q" (113)) ("─" (226 148 128)) ("─q£" (226 148 128 113 194 163))))
      (is equal (append prefix '(27 91 49 50 59 52 72) (second sample) cpr)
          (coerce (t::glyph-control-bytes (t::make-glyph-write :row 12 :column 4 :text (first sample))) 'list)))
    (let* ((block (t::glyph-compile-block '(:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x")))) '(24 40)))
           (joint (second (t::glyph-block-candidates block))))
      (is equal (list (append prefix '(27 91 51 59 49 72 113 113 113) cpr)
                      (append prefix '(27 91 52 59 49 72 120) cpr))
          (mapcar (lambda (write) (coerce (t::glyph-control-bytes write) 'list)) (t::glyph-candidate-writes joint))))
    (is equal (append '(27 91 50 52 59 51 57 72 27 91 55 109 32 27 91 48 109) cpr)
        (coerce (t::glyph-fiducial-bytes '(24 39)) 'list))
    (is equal (append '(27 91 50 52 59 49 72) cpr) (coerce (t::glyph-park-bytes '(24 1)) 'list))))

(define-test glyph-verdict-table
  :parent glyph
  (let ((pass (glyph-test-observation)) (wrong (glyph-test-observation :target '((:n)))))
    (is eq :pass (getf pass :decision))
    (is = 4 (getf pass :tier))
    (false (getf pass :anchored))
    (is eq :fail (getf wrong :decision))
    (is equal "q" (getf (glyph-test-block wrong) :candidate))
    (is eq :unobservable (t::glyph-conformance-outcome pass :u1-d))
    (is eq :unobservable (t::glyph-conformance-outcome pass :u1-c))
    (is eq :pass (t::glyph-cold-agreement pass (copy-tree pass)))
    (let ((different (copy-tree pass)))
      (setf (getf (getf (first (getf different :blocks)) :hashes) :target) "different")
      (is eq :cold-disagreement (nth-value 1 (t::glyph-cold-agreement pass different))))
    (is eq :unobservable (t::glyph-cold-agreement pass wrong)))
  (let ((out (t::evaluate-glyph nil nil nil nil)))
    (is eq :route-absent (getf out :gate))
    (false (getf out :executed)))
  (dolist (target '(((:p)) ((:n))))
    (let ((obs (glyph-test-observation :clause '(:cell 3 1 "─") :shapes '(((:p))) :target target)))
      (is eq (if (equal target '((:p))) :pass :unobservable) (getf obs :decision))))
  (let* ((clause '(:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x")) (("xxx") ("q")))))
         (shapes '(((:p :p :p) (:j)) ((:n :n :n) (:x)) ((:x :x :x) (:n)))))
    (is = 2 (getf (glyph-test-block (glyph-test-observation :clause clause :shapes shapes :target (third shapes))) :index))
    (is eq :no-match (getf (glyph-test-block (glyph-test-observation :clause clause :shapes shapes
                                                                    :target '((:p :p :p) (:x)))) :finding)))
  (is eq :distinguishable (getf (glyph-test-block (glyph-test-observation :shapes '(((:p)) ((:p))))) :gate)))

(define-test glyph-pixel-and-isolation-negatives
  :parent glyph
  (flet ((observed (mutate &rest opts) (apply #'glyph-test-observation :mutate mutate opts))
         (local-gate (observation) (getf (glyph-test-block observation) :gate)))
    (let* ((obs (observed (lambda (s0 s1 s2 plan)
                            (declare (ignore s0 plan))
                            (dolist (image (list s1 s2)) (glyph-test-dot image '(3 1) 0 1 '(254 255 255 255))))
                          :allow-multilevel-p t))
           (block (glyph-test-block obs)))
      (is eq :no-match (getf block :finding))
      (is = 1 (getf (getf block :diff-pixels) :tp))
      (is eq :multilevel (getf obs :class)))
    (is eq :context (local-gate (observed (lambda (s0 s1 s2 plan)
                                          (declare (ignore s0 plan))
                                          (dolist (image (list s1 s2)) (glyph-test-dot image '(3 2) 0 0))))))
    (is eq :unperturbed (local-gate (observed (lambda (s0 s1 s2 plan)
                                              (declare (ignore s0 s1 plan)) (glyph-test-dot s2 '(3 1) 0 0)))))
    (is eq :blank-before (local-gate (observed (lambda (s0 s1 s2 plan)
                                               (declare (ignore s1 s2 plan)) (glyph-test-dot s0 '(3 1) 0 0)))))
    (dolist (shape '(:blank :p :j :x))
      (let* ((obs (observed (lambda (s0 s1 s2 plan)
                             (declare (ignore s0 s1)) (glyph-test-replace-cell s2 (glyph-test-control-cell plan 1) shape))))
             (block (glyph-test-block obs)))
        (is eq :control-reference (getf block :gate))
        (true (plusp (getf (first (getf block :control-mismatches)) :different-pixels)))))
    (dolist (shape '(:tofu :pua))
      (is eq :ink (local-gate (observed (lambda (s0 s1 s2 plan)
                                        (declare (ignore s0 s1)) (glyph-test-replace-cell s2 (glyph-test-control-cell plan 0) shape))))))
    (is eq :parked (getf (observed (lambda (s0 s1 s2 plan)
                                    (declare (ignore s0 s1 plan)) (glyph-test-replace-cell s2 '(3 1) :park))) :gate))
    (is eq :parked (getf (glyph-test-observation :bad-park-cpr t) :gate))
    (is eq :fiducial (getf (observed (lambda (s0 s1 s2 plan)
                                      (declare (ignore s0 s1))
                                      (let ((cell (t::glyph-plan-fiducial plan)))
                                        (glyph-test-replace-cell s2 cell :blank)
                                        (dotimes (y 4) (glyph-test-dot s2 cell 1 y))))) :gate))
    (is eq :two-level (getf (observed (lambda (s0 s1 s2 plan)
                                       (declare (ignore s0 s1 plan)) (glyph-test-dot s2 '(3 2) 2 2 '(12 12 12 255)))) :gate))
    (is eq :width (local-gate (glyph-test-observation :bad-width t)))
    (is eq :geometry-epoch (getf (glyph-test-observation :epochs '(0 0 1)) :gate))))

(define-test glyph-remote-x-and-presentation
  :parent glyph
  (dolist (row '(1 3 8))
    (let* ((obs (glyph-test-observation :clause `(:row ,row "─│" :versus ("qx"))
                                       :shapes '(((:p :j)) ((:n :x)))
                                       :mutate (lambda (s0 s1 s2 plan)
                                                 (declare (ignore s0 plan))
                                                 (dolist (image (list s1 s2)) (glyph-test-paint image (list row 40) :x)))))
           (block (glyph-test-block obs)))
      (is eq :unobservable (getf obs :decision))
      (is eq :no-match (getf block :finding))
      (is = 4 (getf (getf block :diff-pixels) :tp))))
  (dolist (target '(((:blank :blank)) ((:p :blank))))
    (is eq :no-match (getf (glyph-test-block (glyph-test-observation :clause '(:row 3 "─│" :versus ("qx"))
                                                                    :shapes '(((:p :j)) ((:n :x))) :target target)) :finding)))
  (dolist (missing '(:blank :pua :tofu))
    (let ((obs (glyph-test-observation :clause '(:row 3 "£1£" :versus ("#1#"))
                                       :shapes `(((,missing :n ,missing)) ((:x :n :x))))))
      (is eq :unobservable (getf obs :decision))
      (false (getf (getf (glyph-test-block obs) :gates) :ink)))))

(defun glyph-test-clean-rasters (clean controls)
  (mapcar (lambda (control) (t::cell-window-pixels clean (car control) *glyph-test-cell-size*)) controls))

(define-test glyph-anchor-and-oracle-agreement
  :parent glyph
  (let ((both '(:in-frame :raster)))
    (is equal both (t::glyph-admission-oracles :utf-8 t :two-level :font))
    (is equal '(:in-frame) (t::glyph-admission-oracles :utf-8 t :two-level :builtin))
    (false (t::glyph-admission-oracles :utf-8 nil :two-level :font :require-raster-p t))
    (false (t::glyph-admission-oracles :8-bit t :two-level :font))
    (false (t::glyph-admission-oracles nil nil nil nil))
    (let ((obs (glyph-test-observation :oracles both :raster-maker #'glyph-test-clean-rasters)))
      (true (getf obs :anchored))
      (is eq :pass (getf obs :decision))
      (is eq :pass (t::glyph-conformance-outcome obs :u1-c :subject-id "xterm-102"))
      (dolist (subject '(nil "kitty" "xterm-220-8bit"))
        (is eq :unobservable (t::glyph-conformance-outcome obs :u1-c :subject-id subject))))
    (let* ((opts '(:clause (:cell 3 1 "┘" :versus ("j")) :shapes (((:j)) ((:n)))))
           (unanchored (apply #'glyph-test-observation opts))
           (cross-checked (apply #'glyph-test-observation :oracles both
                                 :raster-maker (lambda (clean controls)
                                                 (let ((windows (glyph-test-clean-rasters clean controls)))
                                                   (glyph-test-dot (first windows) '(1 1) 0 0) windows)) opts)))
      (is eq :pass (getf unanchored :decision))
      (false (getf unanchored :anchored))
      (is eq :raster-abstained (getf (glyph-test-block cross-checked) :finding)))
    (let* ((obs (glyph-test-observation :clause '(:cell 3 1 "─" :versus ("q" "┘")) :shapes '(((:p)) ((:n)) ((:j)))
                                        :target '((:n)) :oracles both :raster-maker
                                        (lambda (clean controls) (destructuring-bind (p n j) (glyph-test-clean-rasters clean controls)
                                                                   (list p j n)))))
           (block (glyph-test-block obs)))
      (is = 1 (getf block :decision-a))
      (is = 2 (getf block :decision-b))
      (is eq :oracles-disagree (getf block :finding)))
    (is eq :in-frame-abstained (nth-value 1 (t::glyph-agreement nil 0 both)))
    (is eq :raster-abstained (getf (glyph-test-block (glyph-test-observation :oracles both)) :finding))
    (let ((obs (glyph-test-observation :oracles both :raster-maker #'glyph-test-clean-rasters
                                       :mutate (lambda (s0 s1 s2 plan)
                                                 (declare (ignore s0 s1))
                                                 (glyph-test-dot s2 (t::glyph-plan-fiducial plan) 1 0 '(1 1 1 255))))))
      (is eq :multilevel (getf obs :class))
      (is eq :unobservable (getf obs :decision)))))

(define-test glyph-calibration-addresses
  :parent glyph
  (let* ((geometry '(4 7)) (size *glyph-test-cell-size*)
         (bg *glyph-test-background*) (fg *glyph-test-foreground*)
         (phase (glyph-test-frame geometry)) (fid (glyph-test-frame geometry))
         (expected '((1 1) (1 2) (1 4) (1 7) (2 7) (4 1) (4 5) (4 7))))
    (labels ((fill-cell (image cell)
               (dotimes (y 4) (dotimes (x 4) (glyph-test-dot image cell x y)))))
      (loop for (r c) in (t::glyph-window-cells '(:cells 1 1 4 7))
            when (evenp (+ r c)) do (fill-cell phase (list r c)))
      (dolist (cell expected) (fill-cell fid cell))
      (true (t::glyph-ruler-p phase geometry size fg bg))
      (true (t::glyph-addressed-fiducials-p fid geometry size expected expected fg bg))
      (false (t::glyph-addressed-fiducials-p fid geometry size expected (reverse expected) fg bg))
      (fill-cell fid '(2 1))
      (false (t::glyph-addressed-fiducials-p fid geometry size expected expected fg bg))
      (glyph-test-dot phase '(1 1) 0 0 bg)
      (false (t::glyph-ruler-p phase geometry size fg bg))
      (false (t::plan-glyph '((:cell 2 1 "q")) geometry nil fid bg)))))

(define-test glyph-atlas-pixel-placement
  :parent glyph
  (let* ((block (t::glyph-compile-block '(:cell 3 3 "─") '(24 40)))
         (window (t::glyph-block-window block)) (candidate (first (t::glyph-block-candidates block)))
         (bg *glyph-test-background*) (fg *glyph-test-foreground*) (size '(10 10))
         (line (make-array '(1 10) :element-type 'bit :initial-element 1)))
    (labels ((place (mask left top)
               (t::glyph-atlas-window window candidate size
                                     (lambda (cluster) (declare (ignore cluster))
                                       (t::make-glyph-raster :mask mask :bitmap-left left :bitmap-top top :ascender 8)) fg bg)))
      (let* ((actual (place line -1 7)) (expected (t::solid-pixel-image 30 30 bg)))
        (loop for x from 9 to 18 do (replace (t::pixel-image-rgba expected) fg :start1 (* 4 (+ x (* 11 30)))))
        (true (t::pixel-images-equal-p expected actual))
        (is = 2 (t::differing-pixel-count actual (place line 0 7)))
        (is = 20 (t::differing-pixel-count actual (place line -1 8)))
        (false (place line -11 7))
        (false (t::glyph-atlas-window window candidate size (constantly nil) fg bg))
        (is = 5 (t::differing-pixel-count actual (place #2A((1 1 1 1 1)) -1 7)))
        (is = 4 (t::differing-pixel-count (place #2A((0 0 1 1 1) (0 0 1 0 0)) 0 7)
                                            (place #2A((1 1 1 1 1) (0 0 1 0 0) (0 0 1 0 0) (0 0 1 0 0)) 0 7)))
        (is = 4 (t::differing-pixel-count (place #2A((1 1 1 1 1 1 1 1)) 0 7)
                                            (place #2A((1 1 1 1)) 2 7)))))))

(define-test glyph-local-shape-rejections
  :parent glyph
  (dolist (clause '((:row 3 "──" :versus ("q")) (:cell 3 1 "界") (:row 3 "q x")
                    (:cell 3 40 "q") (:cell 3 1 "q" :versus ("q"))
                    (:cell 3 1 "q" :versus ("─" "─"))
                    (:block ((:row 3 "─") (:row 5 "│")) :versus ((("q") ("x"))))))
    (fail (t::glyph-compile-block clause '(24 40)))))

(define-test glyph-grid-only-overwrite
  :parent glyph
  (destructuring-bind (behaviour)
      (t::read-data-file (merge-pathnames "standards/terminal-unicode-core/behaviours/overwrite.lisp" (t::system-root)))
    (let ((scored (find :scored (getf (rest behaviour) :tests) :key (lambda (test) (getf (rest test) :slug)))))
      (is equal '(:via (:grid (:expect-grid (:cell 10 10 "B") (:cursor 10 11))))
          (first (last (getf (rest scored) :steps)))))))

(define-test glyph-pbm-and-atlas-lookup
  :parent glyph
  (let* ((directory (merge-pathnames (format nil "glyph-test-~A/" (t::make-run-id)) (uiop:temporary-directory)))
         (name "U+2500.pbm") (path (merge-pathnames name directory))
         (expected #2A((1 0 1) (0 1 0))))
    (unwind-protect
         (progn
           (ensure-directories-exist path)
           (with-open-file (stream path :direction :output :if-exists :error)
             (format stream "P1~%# compact rows from the raster helper~%3 2~%101~%010~%"))
           (is equalp expected (t::load-pbm path))
           (let* ((entry (list :codepoint #x2500 :file name :sha256 (t::media-sha256 path) :size '(3 2)
                               :bitmap-left -1 :bitmap-top 7 :ascender 8))
                  (lookup (t::glyph-atlas-lookup directory (list entry))))
             (is equalp expected (t::glyph-raster-mask (funcall lookup "─")))
             (false (funcall lookup "q"))
             (false (funcall lookup "á"))
             (setf (getf entry :size) '(2 3))
             (fail (t::glyph-atlas-lookup directory (list entry)))
             (setf (getf entry :size) '(3 2) (getf entry :sha256) (make-string 64 :initial-element #\0))
             (fail (t::glyph-atlas-lookup directory (list entry))))
           (with-open-file (stream path :direction :output :if-exists :supersede :element-type '(unsigned-byte 8))
             (write-sequence (t::utf8-octets (format nil "P4~%3 2~%")) stream)
             (write-byte #xa0 stream)
             (write-byte #x40 stream))
           (is equalp expected (t::load-pbm path)))
      (when (uiop:directory-exists-p directory) (uiop:delete-directory-tree directory :validate t)))))

(define-test glyph-review-row-window
  :parent glyph
  (let ((image (pixel-fixture 800 456)) (size '(10 19)))
    (dolist (sample
             '((((3 1) (10 1)) 8
                 "2c2c2c2c2c2c2c2c2c23"
                 "ffffffffffffffffffcc"
                 "2c2c2c2c2c2c2c2c2c23")
               (((3 2) (10 2)) 0
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000"
                 "00000000d07000000000")
               (((3 40)) 3
                 "17f0a700000000bde10b"
                 "006eff39000051ff4e00"
                 "0003d1c80107ddb00000"
                 "00003dff5a78f41d0000"
                 "000000a3e3f274000000"
                 "0000001effe504000000"
                 "0000007bfbff41000000"
                 "000021f688b1d3030000"
                 "0000b5e40b28fb6d0000"
                 "0053ff56000096ef1400"
                 "0ce3bd00000016f29a00"
                 "8dfa29000000007bfd33")
               (((17 1)) 6
                 "00004ed6f9d273ff4000"
                 "0029fb871242edff4000"
                 "009be402000083ff4000"
                 "00cdae0000004bff4000"
                 "00e49d0000003aff4000"
                 "00ceae0000004bff4000"
                 "009ee302000083ff4000"
                 "002bfc851141edff4000"
                 "000050d7f9d272ff4000"
                 "00000000000034ff4000"
                 "00000000000034ff4000"
                 "00000000000034ff4000")
               (((17 2)) 6
                 "01bad20800003efd5e00"
                 "0018e9910010e1a50000"
                 "000049fd48a7dd0e0000"
                 "0000008ff4fb37000000"
                 "0000002effce02000000"
                 "000007cfc7f57a000000"
                 "000093ed1a67fb3a0000"
                 "004fff530000b0e01100"
                 "1ced9e00000014e6ad00")))
      (destructuring-bind (cells start &rest rows) sample
        (dolist (cell cells)
          (destructuring-bind (row col) cell
            (loop for bits in rows for dy from start
                  do (dotimes (dx 10)
                       (let* ((offset (* dx 2))
                              (gray (parse-integer bits :start offset :end (+ offset 2) :radix 16)))
                         (replace (t::pixel-image-rgba image) (vector gray gray gray 255)
                                  :start1 (* 4 (+ (* (+ (* (1- row) 19) dy) 800) (* (1- col) 10) dx))))))))))
    (let ((prefix-crops (loop for row in '(3 10 17)
                              collect (t::cell-window-pixels image (list :cells (1- row) 1 (1+ row) 3) size)))
          (full-crops (loop for row in '(3 10 17)
                            collect (t::cell-window-pixels image (list :cells row 1 row 80) size))))
      (is equal '("fcc724205459" "fcc724205459" "6e3e6c514917")
          (mapcar (lambda (crop) (subseq (t::pixels-fingerprint crop) 0 12)) prefix-crops))
      (is equal '("4a273705217b" "c40bf6aa0863")
          (mapcar (lambda (crop) (subseq (t::pixels-fingerprint crop) 0 12)) (subseq full-crops 0 2)))
      (is = 0 (t::glyph-reference-index (first prefix-crops) (rest prefix-crops)))
      (false (t::glyph-reference-index (first full-crops) (rest full-crops))))))

(define-test glyph-calibration-counterexamples
  :parent glyph
  (is eq :fiducial (getf (glyph-test-observation :bad-fiducial-cpr t) :gate))
  (false (t::glyph-reference-set-distinct-p nil))
  (let ((obs (glyph-test-observation :oracles '(:in-frame :raster)
                                     :raster-maker (lambda (clean controls)
                                                     (let ((windows (glyph-test-clean-rasters clean controls)))
                                                       (glyph-test-dot (second windows) '(1 1) 0 0) windows)))))
    (is eq :unobservable (getf obs :decision))
    (is eq :raster-reference-mismatch (getf (glyph-test-block obs) :finding)))
  (is eq :unobservable (t::glyph-cold-agreement '(:decision :pass) '(:decision :pass)))
  (let* ((blank (glyph-test-picture :blank))
         (obs (glyph-test-observation :fiducial-picture blank
                                      :mutate (lambda (s0 s1 s2 plan)
                                                (declare (ignore s0 s1))
                                                (glyph-test-replace-cell s2 (t::glyph-plan-fiducial plan) :blank)))))
    (is eq :fiducial (getf obs :gate))
    (is eq :unobservable (getf obs :decision)))
  (let* ((cursor (glyph-test-picture :park)) (grey '(127 127 127 255)))
    (glyph-test-dot cursor '(1 1) 0 0 grey)
    (let ((obs (glyph-test-observation :park-picture cursor :oracles '(:in-frame :raster)
                                       :raster-maker #'glyph-test-clean-rasters
                                       :mutate (lambda (s0 s1 s2 plan) (declare (ignore s0))
                                                 (dolist (frame (list s1 s2))
                                                   (glyph-test-dot frame (t::glyph-plan-park plan) 0 0 grey))))))
      (is eq :multilevel (getf obs :class))
      (is eq :unobservable (getf obs :decision))))
  (let ((obs (glyph-test-observation :shapes '(((:tofu)) ((:n)))
                                     :tofu (list (glyph-test-frame '(1 2)) (glyph-test-picture :pua)))))
    (is eq :unobservable (getf obs :decision)))
  (let* ((obs (glyph-test-observation :clause '(:cell 1 1 "─" :versus ("q"))
                                      :mutate (lambda (s0 s1 s2 plan)
                                                (declare (ignore s0 s1))
                                                (destructuring-bind (row col) (glyph-test-control-cell plan 1)
                                                  (glyph-test-dot s2 (list (1- row) col) 0 0))))))
    (is eq :context (getf (glyph-test-block obs) :gate))
    (is eq :unobservable (getf obs :decision)))
  (let ((one (glyph-test-observation :target '((:n))))
        (other (glyph-test-observation :target '((:n)) :clause '(:cell 3 1 "─" :versus ("j")))))
    (is eq :cold-disagreement (nth-value 1 (t::glyph-cold-agreement one other))))
  (let ((frame (glyph-test-frame '(4 7))) (outside '((5 8))))
    (false (t::glyph-addressed-fiducials-p frame '(4 7) *glyph-test-cell-size* outside outside
                                           *glyph-test-foreground* *glyph-test-background*))))

(define-test glyph-catalogue-contract :parent glyph
  (let* ((clause '(:cell 3 1 "─" :versus ("q") :about :visible :written-once t))
         (grid '(:grid (:expect-grid (:cell 3 1 "─") (:cursor 3 2))))
         (branch `(:glyph (:expect-cursor 3 2) (:expect-glyph ,clause))))
    (flet ((problem (steps &optional restore)
             (t::glyph-case-problem (t::make-ttest-case :steps steps :restore restore :geometry '(24 80)))))
      (is eq nil (problem `((:via ,grid ,branch))))
      (true (problem `((:via ,grid (:glyph (:expect-glyph ,clause))))))
      (true (problem `((:via ,branch ,grid))))
      (true (problem `((:via ,branch))))
      (true (problem `((:expect-glyph ,clause))))
      (true (problem `((:via ,grid ,branch) (:snapshot))))
      (true (problem `((:via ,grid ,branch)) '((:send (:bytes 27 91 63) (:text "6h"))))))
    (dolist (clause '((:cell 3 1 "─" :versus ("q" "q") :about :visible :written-once t)
                      (:cell 3 1 "─" :versus ("─") :about :visible :written-once t)
                      (:cell 3 1 "─" :versus ("qq") :about :visible :written-once t)
                      (:cell 3 1 "─" :versus (" ") :about :visible :written-once t)
                      (:cell 3 1 "界" :versus ("q") :about :visible :written-once t)
                      (:cell 3 80 "─" :versus ("q") :about :visible :written-once t)
                      (:cell 3 1 "─" :versus ("q") :written-once t)
                      (:cell 3 1 "─" :versus ("q") :about :visible)
                      (:cell 3 1 "─" :versus ("q") :about :visible :written-once t :attrs nil)))
      (true (t::glyph-clauses-problem (list clause) '(24 80))))
    (true (t::glyph-clauses-problem (list clause clause) '(24 80)))
    (is eq nil (t::glyph-clauses-problem '((:block ((:row 3 "───") (:row 4 "│"))
                                          :versus ((("qqq") ("x"))) :about :visible :written-once t)) '(24 80)))
    (dolist (form '((:esc "#6") (:csi "1;22" #\r) (:csi "?3" #\h) (:csi "?3" #\l) (:csi "?5;7" #\h)))
      (true (t::glyph-forbidden-send-p (list form))))
    (false (t::glyph-forbidden-send-p '((:esc "(0") (:text "q"))))))

(define-test glyph-route-contract :parent glyph
  (let* ((steps '((:grid (:expect-grid (:cell 3 1 "q")))
                  (:glyph (:expect-glyph (:cell 3 1 "q" :versus () :about :visible :written-once t)))))
         (session (make-fake-session)))
    (false (member :glyph (t::session-routes session)))
    (false (t::glyph-ready-environment-p session '(24 80) '(:render-profile :m4-glyph :reference-encoding :8-bit)))
    (multiple-value-bind (outcome observed expected note)
        (t::perform-via session steps (t::make-step-env :geometry '(24 80)))
      (declare (ignore expected))
      (is eq :unobservable outcome)
      (is eq nil observed)
      (is string= "no route: needs one of :grid, :glyph" note))
    (let* ((grid (grid-from-lines '(" " " " "q") '(3 2)))
           (library (make-gridded-session grid))
           (env (t::default-step-env library '(24 80) t nil)))
      (multiple-value-bind (outcome observed expected note tier) (t::perform-via library steps env)
        (declare (ignore expected note))
        (is eq :pass outcome)
        (is = 2 tier)
        (false (eq :glyph (first observed)))))
    (let* ((t::*glyph-calibration* (t::make-glyph-ready :cell-size '(4 4) :oracles '(:in-frame)
                                                       :path "glyph-references/fixture.lisp"
                                                       :id (make-string 64 :initial-element #\0)))
           (t::*glyph-case-state* (list '(24 80) (t::make-ttest-case :id "fixture#glyph") nil nil nil)))
      (multiple-value-bind (outcome observed expected note tier route)
          (t::perform-via session steps (t::default-step-env session '(24 80) t nil))
        (declare (ignore expected note tier))
        (is eq :unobservable outcome)
        (is eq :glyph (first observed))
        (is eq :s0 (getf (rest observed) :gate))
        (is string= "(:route :glyph)" route)
        (is equal (rest observed) (t::validate-glyph-observation (rest observed) nil nil))
        (fail (t::validate-glyph-observation (list* :unknown t (rest observed)) nil nil) 't::data-error)))))

(define-test glyph-evidence-strip-layout :parent glyph
  (let ((panel (t::make-pixel-image :width 20 :height 57))
        (row (t::make-pixel-image :width 800 :height 57)))
    (multiple-value-bind (panels width height)
        (t::glyph-strip-layout (list (list t (list (list panel "Target") (list panel "Pinned font: expected")))))
      (is = 374 height)
      (true (>= (- width (third (second panels))) (* 10 (length "Pinned font: expected"))))
      (is eq panel (fifth (second panels))))
    (multiple-value-bind (panels width height)
        (t::glyph-strip-layout (list (list nil (list (list row "Target") (list row "Expected")))))
      (true (<= width 8192))
      (is = 748 height)
      (is = 374 (fourth (second panels))))))

(define-test glyph-diagnostic-pair :parent glyph
  (load (merge-pathnames "tests/fixtures/m4-glyph/pair.lisp" (t::system-root)))
  (let* ((result (t::make-result :test-id "fixture#case"))
         (primary (t::make-run :id "initial" :subject "xterm" :results (list result)
                               :e2e '(:cleanup :verified :instances ((:id "initial/1/1")))))
         (replay (t::make-run :id "repeat" :subject "xterm" :results (list result)
                              :e2e (list :paired-run "initial" :cleanup :verified :instances '((:id "initial/2/1"))))))
    (true (t::diagnostic-cold-pair-p primary replay))
    (false (t::diagnostic-cold-pair-p primary primary))
    (setf (getf (t::run-e2e replay) :instances) (getf (t::run-e2e primary) :instances))
    (false (t::diagnostic-cold-pair-p primary replay)))
  (is = 8 (length (t::diagnostic-required-slugs "slice" "xterm-102")))
  (is = 6 (length (t::diagnostic-required-slugs "native-slice" "foot"))))

(define-test glyph-calibration-evidence-integrity :parent glyph
  (let ((session (make-fake-session))
        (t::*glyph-environment* '(:cell-size (10 19) :foreground "ffffff" :background "000000")))
    (with-test-function (t::glyph-ready-environment-p (constantly t))
      (with-test-function (t::glyph-window-report-p (constantly t))
        (with-test-function (t::glyph-capture-frame
                             (lambda (session test-id name)
                               (declare (ignore session test-id))
                               (error 't::glyph-evidence-error :message name)))
          (fail (t::calibrate-glyph session "fixture#case" '(24 80) nil) 't::glyph-evidence-error))))))

(define-test glyph-capture-integrity :parent glyph
  (let ((path (merge-pathnames (format nil "glyph-frame-~A.png" (t::make-run-id)) (uiop:temporary-directory))))
    (fail (t::glyph-read-frame path nil "glyph-s2") 't::glyph-evidence-error)
    (unwind-protect
         (progn
           (write-pixel-fixture path)
           (let* ((image (t::load-pixel-image path)) (hash (t::pixels-fingerprint image)))
             (true (t::pixel-images-equal-p image (t::glyph-read-frame path hash "glyph-s2")))
             (fail (t::glyph-read-frame path (make-string 64 :initial-element #\0) "glyph-s2")
                   't::glyph-evidence-error)))
      (when (probe-file path) (delete-file path)))))

(define-test glyph-xterm-box-resource :parent glyph
  (flet ((box-drawing (resources)
           (let ((context (t::make-e2e-context)))
             (setf (t::e2e-context-value context :launch-prefix)
                   (loop for resource in resources append (list "-xrm" resource)))
             (getf (t::e2e-glyph-environment :xterm context (list :terminal-flags (list :resources resources)))
                   :box-drawing))))
    (is eq :font (box-drawing '("*utf8: 2" "*forceBoxChars: false")))
    (is eq :builtin (box-drawing '("*utf8: 2" "*forceBoxChars: false" "*forceBoxChars: true")))
    (is eq :builtin (box-drawing '("*utf8: 0" "*forceBoxChars: false")))
    (is eq :unknown (box-drawing '("*utf8: 2")))))

(define-test glyph-foot-capture-coordinates :parent glyph
  (is equal '(0 0 800 456)
      (t::foot-e2e-capture-metadata-crop '(:global (560 372 800 456) :client (0 0 800 456))))
  (fail (t::foot-e2e-capture-metadata-crop '(:global (560 372 799 456) :client (0 0 800 456)))
        't::protocol-error))

(define-test glyph-runtime-admission :parent glyph
  (let* ((policy (list :render-profile :m4-glyph :glyph-profile-sha256 (make-string 64 :initial-element #\a)
                       :terminal :xterm :foreground "ffffff" :background "000000" :font-size 12 :dpi 96 :scale 1))
         (env (append (pixel-environment-fixture)
                      '(:antialias nil :hintstyle :hintfull :freetype-version "2.14.3" :reference-encoding :utf-8
                        :buffer-scale nil :color-class :two-level :box-drawing :font))))
    (setf (getf env :render-profile) :m4-glyph)
    (false (t::glyph-capture-environment env policy))
    (setf (getf env :semantic-config-sha256) (t::semantic-config-fingerprint policy))
    (is equal "ffffff" (getf (t::glyph-capture-environment env policy) :foreground))
    (is equal '(:in-frame :raster) (t::glyph-subject-oracles "xterm-102" env t))
    (false (t::glyph-subject-oracles "xterm-102" env nil))
    (false (t::glyph-subject-oracles "xterm-220-8bit" env t))
    (setf (getf env :box-drawing) :builtin (getf env :color-class) :multilevel)
    (is equal '(:in-frame) (t::glyph-subject-oracles "kitty" env nil))
    (false (t::glyph-subject-oracles "xterm-420" env t)))
  (true (t::glyph-case-problem (t::make-ttest-case :geometry '(24 80) :steps '((:via ((:glyph) (:expect-cursor 1 1)))))))
  (when (uiop:getenv "TTEST_E2E_GLYPH_FONTCONFIG")
    (let* ((t::*glyph-context* (list :goldens-directory (merge-pathnames "goldens/" (t::system-root))))
           (manifest (first (t::read-data-file (first (directory (merge-pathnames "goldens/glyph-atlas/*/atlas.lisp" (t::system-root)))))))
           (profile (getf manifest :profile)))
      (true (funcall (t::glyph-reviewed-lookup profile) "─"))
      (fail (t::glyph-reviewed-lookup (list* :font-files nil profile))))))

(defun glyph-proof-fixture ()
  (let (plan frames)
    (let ((item (glyph-test-observation :oracles '(:in-frame :raster) :raster-maker #'glyph-test-clean-rasters
                  :mutate (lambda (s0 s1 s2 layout) (setf plan layout frames (list s0 s1 s2))))))
      (setf (getf (first (getf item :blocks)) :cprs)
            (loop for (nil . candidate) in (t::glyph-block-controls (first (t::glyph-plan-blocks plan)))
                  collect (mapcar #'t::glyph-write-cpr (t::glyph-candidate-writes candidate))))
      (list* :profile :m4-glyph :references "refs/shard.lisp" :calibration-id (make-string 64 :initial-element #\a)
             :plan (t::glyph-plan-evidence plan) :strip "strip.png" :epochs '(0 0 0)
             :park-cpr (make-list 2 :initial-element (t::glyph-plan-park plan))
             :captures (loop for key in '(:s0 :s1 :s2) for frame in frames
                             collect (list :frame key :path (format nil "~(~A~).png" key) :rgba-sha256 (t::pixels-fingerprint frame)))
             item))))

(define-test glyph-scoring-proof :parent glyph
  (flet ((result (obs &optional (subject "xterm-102"))
           (t::make-result :subject subject :behaviour-id "fixture" :outcome :pass :tier 4
                           :conformance '(:outcome :pass :tier 4) :observed (cons :glyph obs))))
    (let ((item (glyph-proof-fixture)))
      (true (t::validate-result-axes (result item) nil nil))
      (is eq :pass (t::prerequisite-outcome (result item)))
      (dolist (key '(:anchored :class :oracles :strip :park-cpr :calibration-id))
        (let ((bad (copy-tree item)))
          (setf (getf bad key) (case key (:class :multilevel) (:oracles '(:in-frame))))
          (fail (t::validate-result-axes (result bad) nil nil) 't::data-error)
          (is eq :unobservable (t::prerequisite-outcome (result bad)))))
      (dolist (key '(:decision-b :gates :cprs))
        (let ((bad (copy-tree item)))
          (remf (first (getf bad :blocks)) key)
          (fail (t::validate-glyph-observation bad nil nil) 't::data-error)))
      (let ((bad (copy-tree item)))
        (setf (getf (second (getf bad :captures)) :rgba-sha256) (getf (third (getf bad :captures)) :rgba-sha256))
        (fail (t::validate-glyph-observation bad nil nil) 't::data-error))
      (dolist (subject '("kitty" "tmux-in-xterm" "st" "urxvt" "xterm-220-nrcs" "xterm-220-8bit"))
        (let* ((r (result item subject)) (run (t::make-run :subject subject :results (list r))))
          (fail (t::validate-result-axes r nil nil) 't::data-error)
          (is eq :unobservable (t::prerequisite-outcome r))
          (false (getf (second (first (t::reference-entries-from-run run "fixture"))) :glyph-anchor))))
      (with-results-directory (root)
        (false (t::passing-entry-p '(:subject "xterm-102" :run "missing" :glyph-anchor t :outcome :pass :tier 4)
                                   (t::make-catalog :root root) (t::make-verification-record :behaviour "fixture")))))))

(define-test glyph-card-wording :parent glyph
  (flet ((result (observation outcome &optional (conformance outcome))
           (t::make-result :subject "xterm-102" :behaviour-id "fixture" :test-id "fixture#cell" :outcome outcome :tier 4
                           :conformance (list :outcome conformance :tier (and (member conformance '(:pass :fail)) 4))
                           :expected '(:glyph ((:cell 3 1 "─" :versus ("q") :about :visible :written-once t)))
                           :observed (cons :glyph observation)))
         (has (text &rest parts) (every (lambda (part) (search part text)) parts)))
    (let* ((pass (glyph-test-observation))
           (anchored (list* :anchored t (copy-list pass)))
           (fail (glyph-test-observation :target '((:n))))
           (nothing (glyph-test-observation :target '((:x))))
           (parked (glyph-test-observation :bad-park-cpr t)))
      (true (has (t::glyph-result-text (result anchored :pass))
                 "The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q."
                 "checked against the pinned font"))
      (true (has (t::glyph-result-text (result pass :unobservable))
                 "The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q."
                 "has not been reviewed" "It is not scored."))
      (true (has (t::glyph-result-text (result fail :unobservable))
                 "The cell shows the same picture this terminal draws for q, where ─ was expected." "not scored"))
      (true (has (t::glyph-result-text (result (list* :anchored t (copy-list fail)) :fail))
                 "where ─ was expected. The pinned font agrees."))
      (true (has (t::glyph-result-text (result nothing :unobservable))
                 "The cell matches neither this terminal's ─ nor its q; this needs a look"))
      (true (has (t::glyph-result-text (result parked :unobservable))
                 "The check could not run: the cursor was not where the check parked it."))
      (let ((blocks (prin1-to-string (t::glyph-card-blocks (list (result anchored :pass))))))
        (true (has blocks "looks exactly like" t::*glyph-scope-sentence*)))
      (is equal (t::glyph-result-text (result fail :unobservable))
          (format nil "~{~A~}" (remove-if-not #'stringp (t::result-problem-inlines (result fail :unobservable)))))
      (false (search "looks exactly" (prin1-to-string (t::glyph-card-blocks (list (result fail :fail))))))
      (true (search "are scored" (t::glyph-route-sentence (list :behaviours (list (list :results (list (result anchored :pass))))))))
      (true (search "not scored" (t::glyph-route-sentence (list :behaviours (list (list :results (list (result pass :unobservable))))))))
      (let* ((source (list :directory "pairs/test/" :run (t::make-run :id "test")))
             (entries (list (list :source source :results (list (result anchored :unobservable)))))
             (text (prin1-to-string (t::composite-runs-blocks (list :sources (list source) :behaviours entries)))))
        (true (has text "character-set checks" "did not yield a scored result")))
      (false (t::glyph-route-sentence (list :behaviours (list (list :results (list (t::make-result :outcome :pass))))))))
    (is equal '(("───" "│") ("qqq" "x"))
        (first (t::glyph-clause-labels
                (t::make-result :expected '(:glyph ((:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x"))))))))))
    (let* ((observation (list :strip "c/strip.png" :anchored t :blocks '((:decision :fail))
                              :captures '((:frame :s0 :path "c/s0.png") (:frame :s1 :path "c/s1.png") (:frame :s2 :path "c/s2.png"))))
           (evidence (mapcar (lambda (path) (list :kind :png :path path)) '("c/s0.png" "c/s1.png" "c/s2.png" "c/strip.png")))
           (blocks (t::evidence-blocks (list (t::make-result :test-id "fixture#cell" :observed (cons :glyph observation)
                                                             :evidence evidence))
                                       "Fixture" nil "results/x/")))
      (is = 1 (count :image blocks :key #'first))
      (true (has (prin1-to-string blocks) "first panel" "following panels" "Red outlines"))
      (true (search "as the test left it" (prin1-to-string blocks)))
      (is = 3 (let ((text (prin1-to-string blocks)))
                (loop for start = 0 then (1+ position)
                      for position = (search "(:THUMBNAIL " text :start2 start)
                      while position count t)))
      (false (search "(:LINK " (prin1-to-string blocks)))
      (is equal "c/strip.png" (third (second (find :image blocks :key #'first)))))))

(define-test glyph-vt100-encoding
  :parent glyph
  (let ((prefix '(27 91 48 109 15 27 40 66 27 41 66)) (cpr '(27 91 54 110)))
    (flet ((bytes (text) (coerce (t::glyph-control-bytes (t::make-glyph-write :row 1 :column 1 :text text) :dec-vt100) 'list)))
      (is equal (append prefix '(27 91 49 59 49 72 113) cpr) (bytes "q"))
      (is equal (append prefix '(27 91 49 59 49 72 27 40 48 113 120 27 40 66) cpr) (bytes "─│"))
      (is equal (append prefix '(27 91 49 59 49 72 27 40 65 35 27 40 66 49 27 40 65 35 27 40 66) cpr) (bytes "£1£"))
      (is equal (append prefix '(27 91 49 59 49 72 35 27 40 48 106 27 40 66 65) cpr) (bytes "#┘A"))
      (fail (bytes "é")))
    (is equal (append prefix '(27 91 49 59 49 72 226 148 128) cpr)
        (coerce (t::glyph-control-bytes (t::make-glyph-write :row 1 :column 1 :text "─")) 'list))))

(define-test glyph-vt100-oracles
  :parent glyph
  (let ((rom '(:terminal :vt100 :reference-encoding :dec-vt100 :color-class :two-level :box-drawing :rom))
        (font '(:terminal :xterm :reference-encoding :utf-8 :color-class :two-level :box-drawing :font)))
    (is equal '(:in-frame :raster) (t::glyph-subject-oracles "terminal-simulator-vt100" rom t))
    (false (t::glyph-subject-oracles "xterm-102" rom t))
    (false (t::glyph-subject-oracles "terminal-simulator-vt100" font t)))
  (is equal '(:in-frame :raster) (t::glyph-admission-oracles :dec-vt100 t :two-level :rom))
  (false (t::glyph-admission-oracles :dec-vt100 nil :two-level :rom))
  (false (t::glyph-admission-oracles :dec-vt100 t :multilevel :rom))
  (false (t::glyph-admission-oracles :dec-vt100 t :two-level :font))
  (is equal '(:in-frame :raster) (t::glyph-admission-oracles :utf-8 t :two-level :font))
  (is equal '(:in-frame) (t::glyph-admission-oracles :utf-8 nil :two-level :font))
  (false (t::glyph-admission-oracles :utf-8 nil :two-level :font :require-raster-p t)))

(define-test glyph-vt100-fixed-geometry :parent glyph
  (let ((env '(:terminal :vt100 :font-size 10 :dpi 96 :scale 1 :box-drawing :rom :reference-encoding :dec-vt100
               :display :xvfb :color-class :two-level :cell-size (10 20) :geometry (24 80) :crop (5 5 800 480))))
    (true (t::glyph-environment-p env))
    (dolist (change '((:cell-size (11 20)) (:geometry (24 79)) (:crop (6 5 800 480))))
      (false (t::glyph-environment-p (append change env))))))

(defun glyph-test-interleaved-lit (image cell)
  (destructuring-bind (row col) cell
    (dotimes (y 4)
      (when (evenp y)
        (dotimes (x 4) (glyph-test-dot image (list row col) x y))))))

(define-test glyph-interleaved-lit-cells
  :parent glyph
  (let* ((geometry '(4 6)) (size *glyph-test-cell-size*) (fg *glyph-test-foreground*) (bg *glyph-test-background*)
         (solid (glyph-test-frame geometry)) (interleaved (glyph-test-frame geometry)))
    (loop for row from 1 to 4 do
      (loop for col from 1 to 6
            when (evenp (+ row col))
              do (glyph-test-interleaved-lit interleaved (list row col))
                 (dotimes (y 4) (dotimes (x 4) (glyph-test-dot solid (list row col) x y)))))
    (true (t::glyph-ruler-p solid geometry size fg bg))
    (false (t::glyph-ruler-p interleaved geometry size fg bg))
    (true (t::glyph-ruler-p interleaved geometry size fg bg :interleave t))
    (false (t::glyph-ruler-p solid geometry size fg bg :interleave t))
    (true (t::glyph-lit-cell-p interleaved '(1 1) size fg bg t))
    (false (t::glyph-lit-cell-p interleaved '(1 1) size fg bg nil))
    (glyph-test-dot interleaved '(1 1) 2 1)
    (false (t::glyph-lit-cell-p interleaved '(1 1) size fg bg t))
    (false (t::glyph-ruler-p interleaved geometry size fg bg :interleave t))))

(define-test glyph-blink-pairs
  :parent glyph
  (let* ((geometry '(4 6)) (size *glyph-test-cell-size*) (fg *glyph-test-foreground*) (bg *glyph-test-background*)
         (dark (glyph-test-frame geometry)) (lit (glyph-test-frame geometry)) (stray (glyph-test-frame geometry))
         (frames nil))
    (glyph-test-interleaved-lit lit '(2 3))
    (glyph-test-interleaved-lit stray '(2 3))
    (glyph-test-dot stray '(4 6) 0 0)
    (true (t::glyph-blink-pair-p dark lit '(2 3) size fg bg))
    (false (t::glyph-blink-pair-p lit dark '(2 3) size fg bg))
    (false (t::glyph-blink-pair-p dark stray '(2 3) size fg bg))
    (false (t::glyph-blink-pair-p dark lit '(2 4) size fg bg))
    (setf frames (list lit dark lit dark))
    (multiple-value-bind (chosen other)
        (t::glyph-blink-frames (lambda () (pop frames)) '(2 3) size fg bg)
      (true (t::pixel-images-equal-p dark chosen))
      (true (t::pixel-images-equal-p lit other)))
    (setf frames (list lit stray dark dark))
    (fail (t::glyph-blink-frames (lambda () (pop frames)) '(2 3) size fg bg))
    (setf frames (list lit dark stray))
    (fail (t::glyph-blink-frames (lambda () (pop frames)) '(2 3) size fg bg))
    (setf frames (list dark dark dark))
    (fail (t::glyph-blink-frames (lambda () (or (pop frames) dark)) '(2 3) size fg bg :seconds 0.2))))

(defun glyph-observe-transcript (encoding &key neutral-reply)
  (let* ((session (make-fake-session)) (marks nil) (calls 0) (cpr #'t::session-cpr)
         (blank (t::solid-pixel-image 800 456 *glyph-test-background*))
         (case (t::make-ttest-case :id "fixture#case" :geometry '(24 80)))
         (t::*glyph-environment* (list :reference-encoding encoding))
         (t::*glyph-case-state* (list '(24 80) case nil nil nil))
         (t::*glyph-calibration*
           (t::make-glyph-ready :id (make-string 64 :initial-element #\0) :path "glyph-references/fixture.lisp" :cell-size '(10 19)
                                :foreground *glyph-test-foreground* :background *glyph-test-background*
                                :tofu :none :references (make-hash-table :test #'equal)
                                :oracles '(:in-frame) :epoch 0)))
    (with-test-function (t::session-cpr
                         (lambda (session)
                           (if (and neutral-reply (= 2 (incf calls)))
                               (progn (funcall cpr session) (values-list neutral-reply))
                               (funcall cpr session))))
      (with-test-function (t::glyph-capture-frame
                           (lambda (session test-id name)
                             (declare (ignore test-id))
                             (push (cons name (length (t::session-transcript-octets session :out))) marks)
                             (values blank 0 (list :path (format nil "captures/~A.png" name)
                                                   :pixels-sha256 (make-string 64 :initial-element #\a)))))
        (let* ((record (t::observe-glyph session case '((:row 6 "──q" :versus ("qqq"))) blank 0 nil))
               (sent (coerce (t::session-transcript-octets session :out) 'list))
               (s1 (or (cdr (assoc "glyph-s1" marks :test #'equal)) (length sent))))
          (values record (subseq sent 0 s1) (subseq sent s1) (mapcar #'car marks)))))))

(defun glyph-octets-count (needle haystack)
  (loop for start = (search needle haystack) then (search needle haystack :start2 (1+ start))
        while start count t))

(define-test glyph-neutral-designation :parent glyph
  (is equal '(27 42 66 27 43 66) (coerce (t::glyph-neutral-bytes) 'list))
  (is equal '(27 42 66 27 43 66) (coerce (t::glyph-neutral-bytes :utf-8) 'list))
  (false (t::glyph-neutral-bytes :dec-vt100))
  (multiple-value-bind (record before after marks) (glyph-observe-transcript :utf-8)
    (false (search '(27 42 66) before))
    (false (search '(27 43 66) before))
    (is equal '(27 42 66 27 43 66 27 91 54 110) (subseq after 0 10))
    (is = 1 (glyph-octets-count '(27 42 66 27 43 66) after))
    (is = 0 (glyph-octets-count '(27 43 66) (subseq after 6)))
    (true (search '(27 91 48 109 15 27 40 66 27 41 66) after))
    (true (member "glyph-s2" marks :test #'equal))
    (is equal '((24 1) (24 1)) (getf record :park-cpr)))
  (multiple-value-bind (record before after) (glyph-observe-transcript :dec-vt100)
    (false (search '(27 42 66) before))
    (false (search '(27 42 66) after))
    (false (search '(27 43 66) after))
    (is equal '(27 91 48 109 15 27 40 66 27 41 66) (subseq after 0 11))
    (is equal '((24 1) (24 1)) (getf record :park-cpr))))

(define-test glyph-neutral-designation-must-park :parent glyph
  (dolist (reply '((23 1) (24 2) (nil)))
    (multiple-value-bind (record before after marks) (glyph-observe-transcript :utf-8 :neutral-reply reply)
      (declare (ignore before))
      (is eq :unobservable (getf record :decision))
      (is eq :parked (getf record :gate))
      (true (getf record :executed))
      (is equal '(:s1) (mapcar (lambda (capture) (getf capture :frame)) (getf record :captures)))
      (is equal '("glyph-s1") marks)
      (is equal '(27 42 66 27 43 66 27 91 54 110) (subseq after 0 10))
      (false (search '(27 91 48 109 15) after))
      (false (search '(27 91 50 49 59) after))
      (is equal '((24 1)) (getf record :park-cpr))
      (false (getf record :blocks))
      (is equal record (t::validate-glyph-observation record nil nil)))))

(define-test glyph-calibration-sends-no-neutral-designation :parent glyph
  (let ((session (make-fake-session)) (drawn nil)
        (t::*glyph-environment* '(:cell-size (10 19) :foreground "ffffff" :background "000000"
                                  :reference-encoding :utf-8)))
    (with-test-function (t::glyph-ready-environment-p (constantly t))
      (with-test-function (t::glyph-calibration-frames
                           (lambda (session test-id geometry cell-size fg bg epoch prepare record)
                             (declare (ignore session test-id geometry cell-size fg epoch))
                             (let ((blank (t::solid-pixel-image 800 456 bg)))
                               (funcall prepare blank)
                               (setf drawn t)
                               (funcall record (lambda (name park) (declare (ignore name park)) blank) blank :none)
                               (values blank :none blank blank))))
        (multiple-value-bind (ready reason)
            (t::calibrate-glyph session "fixture#case" '(24 80) '((:row 6 "──q" :versus ("qqq"))))
          (false ready)
          (true (search "reference" reason)))))
    (let ((sent (coerce (t::session-transcript-octets session :out) 'list)))
      (true drawn)
      (true (search '(27 91 48 109 15 27 40 66 27 41 66) sent))
      (true (search '(226 148 128) sent))
      (false (search '(27 42 66) sent))
      (false (search '(27 43 66) sent)))))

(defun glyph-recorded-fixture ()
  (let* ((directory (merge-pathnames "tests/fixtures/m4-glyph/a1b-ls2/" (t::system-root)))
         (record (first (t::read-data-file (merge-pathnames "record.lisp" directory)))))
    (values record
            (loop for (key hash) on (getf record :frames) by #'cddr
                  collect (t::glyph-read-frame (merge-pathnames (format nil "~(~A~).png" key) directory) hash (string key))))))

(defun glyph-recorded-lookup ()
  (let ((directory (find-if-not (lambda (path) (equal "scaled" (car (last (pathname-directory path)))))
                                (directory (merge-pathnames "goldens/glyph-atlas/*/" (t::system-root))))))
    (t::glyph-atlas-check-review directory)
    (t::glyph-atlas-lookup directory (getf (first (t::read-data-file (merge-pathnames "atlas.lisp" directory))) :entries))))

(defun glyph-recorded-copy (image)
  (t::make-pixel-image :width (t::pixel-image-width image) :height (t::pixel-image-height image)
                       :rgba (copy-seq (t::pixel-image-rgba image))))

(defun glyph-recorded-place (image source window size &key (from-window t))
  (destructuring-bind (x y w h) (t::cell-region-pixels window size)
    (let ((to (t::pixel-image-rgba image)) (from (t::pixel-image-rgba source))
          (stride (* 4 (t::pixel-image-width image))) (source-stride (* 4 (t::pixel-image-width source))))
      (dotimes (row h image)
        (let ((start (+ (* 4 x) (* (+ y row) stride)))
              (source-start (if from-window (+ (* 4 x) (* (+ y row) stride)) (* row source-stride))))
          (replace to from :start1 start :end1 (+ start (* 4 w)) :start2 source-start))))))

(define-test glyph-recorded-control-state :parent glyph
  (multiple-value-bind (record frames) (glyph-recorded-fixture)
    (destructuring-bind ((s0 s1 s2) (geometry size)) (list frames (getf record :layout))
      (let* ((lookup (glyph-recorded-lookup)) (fg *glyph-test-foreground*) (bg *glyph-test-background*)
             (plan (t::plan-glyph (getf record :clauses) geometry size s0 bg :s1 s1))
             (block (first (t::glyph-plan-blocks plan))) (controls (t::glyph-block-controls block))
             (blank (t::solid-pixel-image (t::pixel-image-width s0) (t::pixel-image-height s0) bg))
             (clean (glyph-recorded-copy blank)) (references (make-hash-table :test #'equal))
             (park (t::glyph-plan-park plan)) (fiducial (t::glyph-plan-fiducial plan))
             (rasters (loop for candidate in (t::glyph-block-candidates block)
                            collect (t::glyph-atlas-window (t::glyph-block-window block) candidate size lookup fg bg))))
        (is equal '("──q" "qqq" "───") (mapcar (lambda (control) (t::glyph-candidate-label (cdr control))) controls))
        (loop for (window . candidate) in controls for cprs in (first (getf record :cprs))
              do (glyph-recorded-place clean (t::glyph-atlas-window window candidate size lookup fg bg) window size :from-window nil)
                 (setf (gethash (t::glyph-reference-key window candidate) references)
                       (t::record-glyph-reference clean blank window candidate cprs size bg :none)))
        (is equal (getf record :references)
            (loop for (window . candidate) in controls
                  collect (getf (t::glyph-reference-evidence (gethash (t::glyph-reference-key window candidate) references)) :sha256)))
        (labels ((evaluate (frame &optional (block-rasters rasters))
                   (t::evaluate-glyph plan s0 s1 frame :foreground fg :background bg :tofu :none :references references
                                      :cprs (getf record :cprs) :rasters (list block-rasters) :oracles (getf record :oracles)
                                      :park-picture (t::cell-window-pixels s1 (t::glyph-cell-window park) size)
                                      :fiducial-picture (t::cell-window-pixels s2 (t::glyph-cell-window fiducial) size)
                                      :fiducial-cpr (list (first fiducial) (1+ (second fiducial)))
                                      :park-cprs (getf record :park-cpr) :epochs (getf record :epochs)))
                 (constructed (&rest dirty)
                   (let ((frame (glyph-recorded-copy s2)))
                     (loop for (window . candidate) in controls
                           unless (member (t::glyph-candidate-label candidate) dirty :test #'equal)
                             do (glyph-recorded-place frame clean window size))
                     frame))
                 (local (observation) (first (getf observation :blocks))))
          (let ((dirty (evaluate s2)))
            (is eq (getf record :decision) (getf dirty :decision))
            (is eq :control-reference (getf (local dirty) :gate))
            (is equal (getf record :control-mismatches) (getf (local dirty) :control-mismatches))
            (is eq :unobservable (t::glyph-conformance-outcome dirty :u1-c :subject-id "xterm-525")))
          (let ((one-dirty (local (evaluate (constructed "──q")))))
            (is eq :control-reference (getf one-dirty :gate))
            (is equal '((:label "──q" :different-pixels 92)) (getf one-dirty :control-mismatches)))
          (let* ((neutral (evaluate (constructed))) (decided (local neutral)))
            (is eq :pass (getf neutral :decision))
            (is eql 0 (getf decided :decision-a))
            (is eql 0 (getf decided :decision-b))
            (is eql 0 (getf decided :index))
            (true (getf neutral :anchored))
            (is eq :pass (t::glyph-conformance-outcome neutral :u1-c :subject-id "xterm-525"))
            (is eq :unobservable (t::glyph-conformance-outcome neutral :u1-c :subject-id "kitty"))
            (is equal (getf record :references) (getf (getf decided :hashes) :controls)))
          (let ((swapped (local (evaluate (constructed) (list (second rasters) (first rasters) (third rasters))))))
            (is eql 0 (getf swapped :decision-a))
            (is eql 1 (getf swapped :decision-b))
            (is eq :oracles-disagree (getf swapped :finding))
            (false (eq :pass (getf swapped :decision))))
          (let* ((damaged (glyph-recorded-copy (first rasters))))
            (replace (t::pixel-image-rgba damaged) #(255 255 255 255))
            (let ((abstained (local (evaluate (constructed) (list* damaged (rest rasters))))))
              (is eq :raster-abstained (getf abstained :finding))
              (false (eq :pass (getf abstained :decision))))))))))
