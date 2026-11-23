(in-package #:ttest)

(defstruct glyph-scaled-row number spans scale)
(defstruct glyph-scaled-control keyword band guards)
(defstruct glyph-scaled-plan geometry cell-size rows window varying versus diagnostics controls witness park fiducial)

(defparameter *glyph-scaled-modes* '((:single . :single) (:double-width . :double-width)
                                     (:top . :top-half) (:bottom . :bottom-half)))
(defparameter *glyph-scaled-negatives* '(:single :spaced))
(defparameter *glyph-scaled-diagnostics* '(:swapped :top-twice :bottom-twice :double-width))
(defparameter *glyph-scaled-fail-classes* '((:single . :f1) (:spaced . :f2) (:swapped . :f3) (:top-twice . :f3)
                                            (:bottom-twice . :f3) (:double-width . :f3) (:stayed-wide . :f4)))
(defparameter *glyph-scaled-park-column* 20)
(defparameter *glyph-scaled-fiducial-column* 5)
(defparameter *glyph-scaled-first-guard-row* 11)
(defparameter *glyph-scaled-gate-order*
  '(:parked :fiducial :blank-before :control-destination :unperturbed :context :width :raster
    :control-reference :ink :context-reference :witness :two-level :distinguishable))

(defun glyph-scaled-plist-keys (plist allowed what)
  (unless (and (listp plist) (evenp (length plist))
               (loop for (key) on plist by #'cddr always (member key allowed)))
    (error "Unsupported ~A options: ~S" what plist)))

(defun glyph-scaled-parse-row (form row-keys)
  (unless (and (consp form) (eq :row (first form)) (integerp (second form)))
    (error "Expected a scaled glyph row: ~S" form))
  (let* ((rest (cddr form)) (text (when (stringp (first rest)) (first rest)))
         (options (if text (rest rest) rest)))
    (glyph-scaled-plist-keys options row-keys "glyph row")
    (when (and text (getf options :spans)) (error "A glyph row has either text or :spans: ~S" form))
    (unless (or text (getf options :spans)) (error "A glyph row needs text or :spans: ~S" form))
    (values (make-glyph-scaled-row :number (second form)
                                   :spans (if text (unless (string= text "") (list (list 1 text))) (getf options :spans))
                                   :scale (getf options :scale :single))
            options)))

(defun glyph-scaled-cells (spans)
  (loop for span in spans append
        (destructuring-bind (column text) span
          (loop for cluster in (glyph-text-clusters text) for offset from 0
                collect (cons (+ column offset) cluster)))))

(defun glyph-scaled-check-spans (spans limit what)
  (let ((next 1))
    (dolist (span spans)
      (unless (and (consp span) (= 2 (length span)) (integerp (first span)) (stringp (second span)))
        (error "Invalid glyph span: ~S" span))
      (destructuring-bind (column text) span
        (unless (<= next column) (error "Glyph spans must be ordered and disjoint: ~S" spans))
        (setf next (+ column (length (glyph-text-clusters text))))
        (unless (< (1- next) limit)
          (error "~A glyph span reaches the last logical column ~D: ~S" what limit span))))))

(defun glyph-scaled-check-row (row columns)
  (let ((scale (glyph-scaled-row-scale row)) (spans (glyph-scaled-row-spans row)))
    (unless (assoc scale *glyph-scaled-modes*) (error "Unknown glyph scale: ~S" scale))
    (glyph-scaled-check-spans spans (if (eq scale :single) columns (floor columns 2)) scale)
    (unless (or (eq scale :single)
                (and (= 1 (length spans)) (= 1 (first (first spans)))
                     (<= 2 (length (glyph-text-clusters (second (first spans)))))))
      (error "A scaled glyph row needs one span of at least two glyphs from column 1: ~S" spans))
    row))

(defun glyph-scaled-compile (clause geometry)
  (destructuring-bind (rows-count columns) geometry
    (multiple-value-bind (rows options)
        (ecase (first clause)
          (:block (unless (and (consp (rest clause)) (listp (second clause))) (error "Invalid glyph block: ~S" clause))
           (values (mapcar (lambda (form) (glyph-scaled-parse-row form '(:spans :scale))) (second clause))
                   (cddr clause)))
          (:row (multiple-value-bind (row all)
                    (glyph-scaled-parse-row clause '(:spans :scale :versus :about :attribute-before-write))
                  (values (list row) (loop for (key value) on all by #'cddr
                                           unless (member key '(:spans :scale)) append (list key value))))))
      (glyph-scaled-plist-keys options '(:versus :about :attribute-before-write) "glyph clause")
      (dolist (row rows) (glyph-scaled-check-row row columns))
      (let ((numbers (mapcar #'glyph-scaled-row-number rows)) (versus (getf options :versus)))
        (unless (and numbers (loop for (a b) on numbers while b always (= (1+ a) b)))
          (error "Scaled glyph rows must be contiguous in increasing order"))
        (unless (and (<= 2 (first numbers)) (<= (car (last numbers)) (- rows-count 3)))
          (error "A scaled glyph window must leave its guard rows and the last two rows free"))
        (unless (eq :visible (getf options :about)) (error "Scaled glyph clauses need :about :visible"))
        (unless (and (consp versus) (every #'keywordp versus)
                     (= (length versus) (length (remove-duplicates versus))))
          (error "Scaled glyph alternatives are distinct keywords: ~S" versus))
        (loop for (row next) on rows for scale = (glyph-scaled-row-scale row)
              for previous = nil then current for current = scale
              do (when (and (eq scale :top)
                            (not (and next (eq :bottom (glyph-scaled-row-scale next))
                                      (equal (glyph-scaled-row-spans row) (glyph-scaled-row-spans next)))))
                   (error "A :top row needs an adjacent :bottom row with identical text"))
                 (when (and (eq scale :bottom) (not (eq previous :top)))
                   (error "A :bottom row needs the :top row directly above it")))
        (let* ((stayed (member :stayed-wide versus))
               (varying (if stayed rows (remove :single rows :key #'glyph-scaled-row-scale))))
          (cond (stayed
                 (unless (and (eq :row (first clause)) (equal versus '(:stayed-wide))
                              (eq :single (glyph-scaled-row-scale (first rows))) (glyph-scaled-row-spans (first rows)))
                   (error ":stayed-wide needs one single-width :row clause with spans and no other alternative"))
                 (unless (= 1 (first (first (glyph-scaled-row-spans (first rows)))))
                   (error "The first scaled span starts at column 1"))
                 (glyph-scaled-check-spans (glyph-scaled-row-spans (first rows)) (floor columns 2) :stayed-wide))
                (t (unless varying (error "A scaled glyph clause needs a scaled row"))
                   (unless (subsetp versus *glyph-scaled-negatives*)
                     (error "Scaled glyph alternatives are keywords from ~S: ~S" *glyph-scaled-negatives* versus))
                   (unless (eq t (getf options :attribute-before-write))
                     (error "Scaled glyph blocks need :attribute-before-write t"))))
          (values rows varying versus
                  (when (find :top varying :key #'glyph-scaled-row-scale) *glyph-scaled-diagnostics*)
                  (list :cells (1- (first numbers)) 1 (1+ (car (last numbers))) columns)
                  stayed))))))

(defun glyph-scaled-band (row columns)
  (list :cells row 1 row columns))

(defun glyph-scaled-control-mode (keyword)
  (ecase keyword ((:single :pass) :single) (:spaced :spaced)))

(defun glyph-scaled-compile-witness (witness row geometry)
  (multiple-value-bind (parsed options) (glyph-scaled-parse-row witness '(:spans :scale))
    (declare (ignore options))
    (glyph-scaled-check-row parsed (second geometry))
    (unless (and (eq :double-width (glyph-scaled-row-scale parsed)) (= row (glyph-scaled-row-number parsed)))
      (error "The witness is a :double-width row on the asserted row: ~S" witness))
    parsed))

(defun plan-glyph-scaled (clause geometry cell-size s0 background &key s1 witness)
  (unless (and (positive-integer-list-p geometry 2) (positive-integer-list-p cell-size 2)
               (<= (* 2 *glyph-scaled-park-column*) (second geometry))
               (glyph-grid-image-p s0 geometry cell-size) (or (not s1) (glyph-grid-image-p s1 geometry cell-size)))
    (return-from plan-glyph-scaled (values nil :geometry)))
  (multiple-value-bind (rows varying versus diagnostics window stayed) (glyph-scaled-compile clause geometry)
    (unless (eq (not witness) (not stayed))
      (error "A :witness-glyph belongs exactly to a :stayed-wide clause"))
    (destructuring-bind (rows-count columns) geometry
      (flet ((blank-p (region) (and (glyph-window-blank-p s0 region cell-size background)
                                    (or (not s1) (glyph-window-blank-p s1 region cell-size background)))))
        (let ((witness-row (when witness (glyph-scaled-compile-witness witness (glyph-scaled-row-number (first varying))
                                                                       geometry)))
              (park (list rows-count *glyph-scaled-park-column*))
              (fiducial (list rows-count *glyph-scaled-fiducial-column*))
              (keywords (if stayed '(:pass) versus)) (height (length varying)))
          (unless (glyph-window-blank-p s0 window cell-size background)
            (return-from plan-glyph-scaled (values nil :blank-before)))
          (unless (and (blank-p (glyph-ring (glyph-cell-window fiducial) geometry))
                       (let* ((body (glyph-cell-window park)) (ring (glyph-ring body geometry)))
                         (and (glyph-window-blank-p s0 ring cell-size background)
                              (or (not s1) (glyph-context-blank-p s1 ring body cell-size background)))))
            (return-from plan-glyph-scaled (values nil :no-room)))
          (let ((controls
                  (loop for start from (max *glyph-scaled-first-guard-row* (1+ (fourth window)))
                        for last = (+ start (* (length keywords) (1+ height)))
                        while (<= last (- rows-count 2))
                        when (loop for row from start to last always (blank-p (glyph-scaled-band row columns)))
                          return (loop for keyword in keywords for guard from start by (1+ height)
                                       collect (make-glyph-scaled-control
                                                :keyword keyword
                                                :band (loop for row in varying for offset from 1
                                                            collect (cons (glyph-scaled-row-number row) (+ guard offset)))
                                                :guards (list guard (+ guard height 1))))
                        finally (return-from plan-glyph-scaled (values nil :no-room)))))
            (make-glyph-scaled-plan :geometry geometry :cell-size cell-size :rows rows :window window
                                    :varying varying :versus versus :diagnostics diagnostics :controls controls
                                    :witness witness-row :park park :fiducial fiducial)))))))

(defun glyph-scaled-stayed-p (plan)
  (equal '(:stayed-wide) (glyph-scaled-plan-versus plan)))

(defun glyph-scaled-control-placements (mode spans)
  (ecase mode
    (:single (loop for (column text) in spans collect (list column text)))
    (:spaced (loop for (column . cluster) in (glyph-scaled-cells spans) collect (list (1- (* 2 column)) cluster)))))

(defun glyph-scaled-control-rows (plan control)
  (let ((mode (glyph-scaled-control-mode (glyph-scaled-control-keyword control))))
    (loop for (source . row) in (glyph-scaled-control-band control)
          for spans = (glyph-scaled-row-spans (find source (glyph-scaled-plan-varying plan) :key #'glyph-scaled-row-number))
          collect (list row mode spans))))

(defun glyph-scaled-control-bytes (plan control)
  (loop for (row mode spans) in (glyph-scaled-control-rows plan control)
        collect (encode-forms `((:csi "0" #\m) (:c0 :si) (:esc "(B") (:esc ")B")
                                ,@(loop for (column text) in (glyph-scaled-control-placements mode spans)
                                        append (list (glyph-cup-form (list row column)) `(:text ,text)))
                                (:csi "6" #\n)))))

(defun glyph-scaled-control-cprs (plan control)
  (loop for (row mode spans) in (glyph-scaled-control-rows plan control)
        collect (destructuring-bind (column text) (car (last (glyph-scaled-control-placements mode spans)))
                  (list row (+ column (length (glyph-text-clusters text)))))))

(defun glyph-scaled-control-cells (plan control)
  (loop for (row mode spans) in (glyph-scaled-control-rows plan control)
        append (ecase mode
                 (:single (loop for (column) in (glyph-scaled-cells spans) collect (list row column)))
                 (:spaced (loop for (column) in (glyph-scaled-cells spans) collect (list row (1- (* 2 column))))))))

(defun glyph-scaled-reference-key (mode spans)
  (list mode spans))

(defun glyph-scaled-context-rows (plan)
  (remove-if (lambda (row) (or (member row (glyph-scaled-plan-varying plan)) (null (glyph-scaled-row-spans row))))
             (glyph-scaled-plan-rows plan)))

(defun glyph-scaled-reference-requests (plan)
  (remove-duplicates
   (append (loop for row in (glyph-scaled-context-rows plan)
                 collect (glyph-scaled-reference-key :single (glyph-scaled-row-spans row)))
           (loop for control in (glyph-scaled-plan-controls plan) append
                 (loop for (nil mode spans) in (glyph-scaled-control-rows plan control)
                       collect (glyph-scaled-reference-key mode spans))))
   :test #'equal))

(defun glyph-scaled-draw (canvas raster box-x box-y box-width box-height visible-top visible-bottom foreground)
  (let* ((mask (glyph-raster-mask raster))
         (left (+ box-x (glyph-raster-bitmap-left raster)))
         (top (+ box-y (- (glyph-raster-ascender raster) (glyph-raster-bitmap-top raster))))
         (width (pixel-image-width canvas)) (fg (coerce foreground 'vector)))
    (dotimes (dy (array-dimension mask 0) t)
      (dotimes (dx (array-dimension mask 1))
        (when (= 1 (aref mask dy dx))
          (let ((px (+ left dx)) (py (+ top dy)))
            (unless (and (<= box-x px (+ box-x box-width -1)) (<= box-y py (+ box-y box-height -1)))
              (return-from glyph-scaled-draw nil))
            (when (and (<= (max 0 visible-top) py) (< py (min visible-bottom (pixel-image-height canvas)))
                       (<= 0 px (1- width)))
              (replace (pixel-image-rgba canvas) fg :start1 (* 4 (+ px (* py width)))))))))))

(defun glyph-scaled-render-row (canvas y mode cells cell-size columns lookup foreground)
  (destructuring-bind (cw ch) cell-size
    (loop for (column . cluster) in cells
          for physical = (if (eq mode :single) column (1- (* 2 column)))
          for kind = (ecase mode ((:single :spaced) :single) (:double-width :double-width)
                       ((:top-half :bottom-half) :double-height))
          for raster = (unless (> (+ physical (if (member mode '(:single :spaced)) 0 1)) columns)
                         (or (funcall lookup cluster kind) (return nil)))
          for x = (* (1- physical) cw)
          always (or (null raster)
                     (ecase mode
                       ((:single :spaced) (glyph-scaled-draw canvas raster x y cw ch y (+ y ch) foreground))
                       (:double-width (glyph-scaled-draw canvas raster x y (* 2 cw) ch y (+ y ch) foreground))
                       (:top-half (glyph-scaled-draw canvas raster x y (* 2 cw) (* 2 ch) y (+ y ch) foreground))
                       (:bottom-half (glyph-scaled-draw canvas raster x (- y ch) (* 2 cw) (* 2 ch) y (+ y ch)
                                                        foreground)))))))

(defun glyph-scaled-render-window (window specs cell-size lookup foreground background)
  (destructuring-bind (x y width height) (cell-region-pixels window cell-size)
    (declare (ignore x))
    (let ((canvas (solid-pixel-image width height background)))
      (loop for (row mode cells) in specs
            when (and (<= (second window) row (fourth window)) cells
                      (not (glyph-scaled-render-row canvas (- (* (1- row) (second cell-size)) y) mode cells cell-size
                                                    (fifth window) lookup foreground)))
              do (return-from glyph-scaled-render-window nil))
      canvas)))

(defun glyph-scaled-row-spec (row mode)
  (list (glyph-scaled-row-number row) mode (glyph-scaled-cells (glyph-scaled-row-spans row))))

(defun glyph-scaled-reading-mode (scale reading)
  (let ((mode (cdr (assoc scale *glyph-scaled-modes*))))
    (cond ((member reading '(:correct :stuck)) mode)
          ((eq scale :single) :single)
          ((member reading '(:single :spaced)) reading)
          ((or (eq reading :double-width) (eq scale :double-width)) :double-width)
          (t (ecase reading (:swapped (if (eq scale :top) :bottom-half :top-half))
                    (:top-twice :top-half) (:bottom-twice :bottom-half))))))

(defun glyph-scaled-candidate-specs (plan)
  (let* ((varying (glyph-scaled-plan-varying plan))
         (context (loop for row in (glyph-scaled-plan-rows plan) unless (member row varying)
                        collect (glyph-scaled-row-spec row :single)))
         (stayed (glyph-scaled-stayed-p plan)))
    (flet ((with-modes (modes) (append context (loop for row in varying for mode in modes
                                                     collect (glyph-scaled-row-spec row mode))))
           (uniform (mode) (mapcar (constantly mode) varying)))
      (append (list (cons :expected (with-modes (if stayed (uniform :single)
                                                     (loop for row in varying collect
                                                           (cdr (assoc (glyph-scaled-row-scale row) *glyph-scaled-modes*)))))))
              (loop for keyword in (glyph-scaled-plan-versus plan)
                    collect (cons keyword (with-modes (ecase keyword
                                                        (:single (uniform :single)) (:spaced (uniform :spaced))
                                                        (:stayed-wide (uniform :double-width))))))
              (loop for label in (glyph-scaled-plan-diagnostics plan)
                    collect (cons label (with-modes (loop for row in varying
                                                               collect (glyph-scaled-reading-mode
                                                                        (glyph-scaled-row-scale row) label)))))))))

(defun glyph-scaled-atlas-candidates (plan lookup foreground background)
  (loop for (label . specs) in (glyph-scaled-candidate-specs plan)
        collect (cons label (glyph-scaled-render-window (glyph-scaled-plan-window plan) specs
                                                        (glyph-scaled-plan-cell-size plan) lookup foreground background))))

(defun glyph-scaled-witness-picture (plan lookup foreground background)
  (let ((row (glyph-scaled-plan-witness plan)))
    (glyph-scaled-render-window (glyph-scaled-plan-window plan) (list (glyph-scaled-row-spec row :double-width))
                                (glyph-scaled-plan-cell-size plan) lookup foreground background)))

(defun glyph-scaled-k1-cells (plan)
  (let* ((row (first (glyph-scaled-plan-varying plan)))
         (relative (1+ (- (glyph-scaled-row-number row) (second (glyph-scaled-plan-window plan))))))
    (loop for (column) in (glyph-scaled-cells (list (first (glyph-scaled-row-spans row))))
          collect (list :cells relative (1- (* 2 column)) relative (* 2 column)))))

(defun glyph-scaled-k1-agrees-p (plan target k1-window)
  (let ((cells (glyph-scaled-k1-cells plan)) (cell-size (glyph-scaled-plan-cell-size plan)))
    (and cells (loop for region in cells
                     always (pixel-images-equal-p (cell-window-pixels target region cell-size)
                                                  (cell-window-pixels k1-window region cell-size))))))

(defun glyph-scaled-splice (base image window cell-size pairs)
  (let ((result (make-pixel-image :width (pixel-image-width base) :height (pixel-image-height base)
                                  :rgba (copy-seq (pixel-image-rgba base))))
        (stride (* 4 (pixel-image-width base))) (ch (second cell-size)))
    (loop for (target . source) in pairs
          for band = (cell-window-pixels image (glyph-scaled-band source (fifth window)) cell-size)
          do (replace (pixel-image-rgba result) (pixel-image-rgba band)
                      :start1 (* stride ch (- target (second window)))))
    result))

(defun glyph-scaled-gate-failure (gates &optional tofu-hit)
  (let ((failure (loop for key in *glyph-scaled-gate-order* unless (getf gates key t) return key)))
    (if (and (eq failure :control-reference) tofu-hit) :ink failure)))

(defun glyph-scaled-observation-base (plan)
  (list :route :glyph-scaled :method :scaled-atlas :claims '(:appearance) :executed t
        :layout (list (glyph-scaled-plan-geometry plan) (glyph-scaled-plan-cell-size plan)
                      (glyph-scaled-plan-window plan)
                      (loop for control in (glyph-scaled-plan-controls plan)
                            collect (list (glyph-scaled-control-keyword control) (glyph-scaled-control-band control)
                                          (glyph-scaled-control-guards control)))
                      (glyph-scaled-plan-park plan) (glyph-scaled-plan-fiducial plan)
                      (and (glyph-scaled-plan-witness plan) (glyph-scaled-row-number (glyph-scaled-plan-witness plan))))))

(defun glyph-scaled-plan-failure (reason)
  (list :route :glyph-scaled :method :scaled-atlas :claims '(:appearance) :executed t :report-class :gate-failed
        :decision :unobservable :gate reason))

(defun glyph-scaled-absent (reason)
  (list :route :glyph-scaled :executed nil :report-class :absent :decision :unobservable :gate :route-absent
        :note reason))

(defun evaluate-glyph-scaled (plan s0 s1 s2 &key k1 foreground background tofu references cprs lookup
                                             park-picture fiducial-picture fiducial-cpr park-cprs epochs)
  (let* ((geometry (glyph-scaled-plan-geometry plan)) (cell-size (glyph-scaled-plan-cell-size plan))
         (columns (second geometry)) (window (glyph-scaled-plan-window plan))
         (witness (glyph-scaled-plan-witness plan))
         (frames (if witness (list s0 s1 s2 k1) (list s0 s1 s2)))
         (base (glyph-scaled-observation-base plan)))
    (unless (and (= (length epochs) (length frames)) (every #'integerp epochs) (apply #'= epochs)
                 (every (lambda (image) (glyph-grid-image-p image geometry cell-size)) frames))
      (return-from evaluate-glyph-scaled
        (append (list :report-class :gate-failed :decision :unobservable :gate :geometry-epoch) base)))
    (labels ((crop (image region) (cell-window-pixels image region cell-size))
             (band (row) (glyph-scaled-band row columns))
             (blank-p (image region) (glyph-window-blank-p image region cell-size background))
             (ring (cell) (glyph-ring (glyph-cell-window cell) geometry))
             (marker-ring-p (image cell) (glyph-context-blank-p image (ring cell) (glyph-cell-window cell)
                                                                cell-size background))
             (cursor-elsewhere-p (image regions)
               (loop for region in regions thereis
                     (loop for cell in (glyph-window-cells region)
                           thereis (pixel-images-equal-p park-picture (crop image (glyph-cell-window cell)))))))
      (let* ((park (glyph-scaled-plan-park plan)) (fiducial (glyph-scaled-plan-fiducial plan))
             (controls (glyph-scaled-plan-controls plan))
             (control-rows (loop for control in controls append (mapcar #'cdr (glyph-scaled-control-band control))))
             (guard-rows (remove-duplicates (loop for control in controls append (glyph-scaled-control-guards control))))
             (parked-frames (if witness (list s1 s2 k1) (list s1 s2)))
             (target (crop s2 window))
             (atlas (glyph-scaled-atlas-candidates plan lookup foreground background))
             (context-specs (loop for row in (glyph-scaled-plan-rows plan)
                                  unless (member row (glyph-scaled-plan-varying plan))
                                    collect (glyph-scaled-row-spec row :single)))
             (context (glyph-scaled-render-window window context-specs cell-size lookup foreground background))
             (control-atlas (loop for control in controls collect
                                  (loop for (row mode spans) in (glyph-scaled-control-rows plan control)
                                        collect (glyph-scaled-render-window
                                                 (band row) (list (list row mode (glyph-scaled-cells spans)))
                                                 cell-size lookup foreground background))))
             (control-mismatches
               (loop for control in controls for expected in control-atlas append
                     (loop for (row mode spans) in (glyph-scaled-control-rows plan control) for raster in expected
                           for observed = (crop s2 (band row))
                           for reference = (and references (gethash (glyph-scaled-reference-key mode spans) references))
                           unless (and reference raster (pixel-images-equal-p observed reference)
                                       (pixel-images-equal-p observed raster))
                             collect (list :control (glyph-scaled-control-keyword control) :row row
                                           :different-pixels (and reference (pixel-image-size-equal-p observed reference)
                                                                  (differing-pixel-count observed reference))))))
             (witness-picture (when witness (glyph-scaled-witness-picture plan lookup foreground background)))
             (compared (append (loop for frame in frames collect (crop frame window))
                               (loop for row in (append control-rows guard-rows) collect (crop s2 (band row)))
                               (loop for frame in (list s1 s2) append (list (crop frame (ring park)) (crop frame (ring fiducial))))))
             (class (glyph-color-class compared foreground background))
             (gates
               (list :parked (and park-picture (not (background-only-p park-picture background))
                                  (equal park-cprs (mapcar (constantly park) parked-frames))
                                  (every (lambda (frame) (and (pixel-images-equal-p park-picture (crop frame (glyph-cell-window park)))
                                                              (marker-ring-p frame park)))
                                         parked-frames)
                                  (notany (lambda (frame) (cursor-elsewhere-p frame (cons window (mapcar #'band control-rows))))
                                          parked-frames))
                     :fiducial (and fiducial-picture (not (background-only-p fiducial-picture background))
                                    (equal fiducial-cpr (list (first fiducial) (1+ (second fiducial))))
                                    (pixel-images-equal-p fiducial-picture (crop s2 (glyph-cell-window fiducial)))
                                    (blank-p s1 (ring fiducial)) (marker-ring-p s2 fiducial))
                     :blank-before (blank-p s0 window)
                     :control-destination (every (lambda (row) (and (blank-p s0 (band row)) (blank-p s1 (band row))))
                                                 (append control-rows guard-rows))
                     :unperturbed (pixel-images-equal-p (crop s1 window) target)
                     :context (every (lambda (row) (blank-p s2 (band row))) guard-rows)
                     :width (equal cprs (loop for control in controls collect (glyph-scaled-control-cprs plan control)))
                     :ink (and (= 2 (length tofu))
                               (every (lambda (control)
                                        (glyph-ink-p (loop for cell in (glyph-scaled-control-cells plan control)
                                                           collect (crop s2 (glyph-cell-window cell)))
                                                     background tofu))
                                      controls))
                     :raster (and context (every #'cdr atlas) (every (lambda (rows) (every #'identity rows)) control-atlas)
                                  (or (not witness) witness-picture))
                     :control-reference (null control-mismatches)
                     :context-reference (loop for row in (glyph-scaled-context-rows plan)
                                              for key = (glyph-scaled-reference-key :single (glyph-scaled-row-spans row))
                                              for reference = (and references (gethash key references))
                                              always (and reference context
                                                          (pixel-images-equal-p
                                                           reference
                                                           (glyph-scaled-render-window
                                                            (band (glyph-scaled-row-number row))
                                                            (list (glyph-scaled-row-spec row :single))
                                                            cell-size lookup foreground background))))
                     :witness (or (not witness)
                                  (and witness-picture (pixel-images-equal-p witness-picture (crop k1 window))))
                     :two-level (eq class :two-level)))
             (tofu-hit (loop for control in controls thereis
                             (loop for cell in (glyph-scaled-control-cells plan control)
                                   for image = (crop s2 (glyph-cell-window cell))
                                   thereis (some (lambda (sentinel) (and (pixel-image-p sentinel)
                                                                         (pixel-images-equal-p image sentinel)))
                                                 tofu))))
             (failure (glyph-scaled-gate-failure gates tofu-hit))
             (candidates (unless (member failure '(:parked :fiducial :blank-before :control-destination :unperturbed
                                                   :context :width :ink :raster :control-reference :context-reference))
                           (loop for (label . image) in atlas
                                 collect (cons label
                                               (if (member label *glyph-scaled-negatives*)
                                                   (glyph-scaled-splice
                                                    context s2 window cell-size
                                                    (glyph-scaled-control-band (find label controls :key #'glyph-scaled-control-keyword)))
                                                   image)))))
             (distinct (and candidates (glyph-distinguishable-p (mapcar #'cdr candidates))))
             (failure (or failure (unless distinct :distinguishable)))
             (gates (append gates (list :distinguishable distinct)))
             (distances (loop for (label . image) in candidates collect (cons label (differing-pixel-count target image))))
             (hashes (list :target (pixels-fingerprint target) :s0 (pixels-fingerprint (crop s0 window))
                           :s1 (pixels-fingerprint (crop s1 window))
                           :k1 (and witness (pixels-fingerprint (crop k1 window)))
                           :controls (loop for row in control-rows collect (pixels-fingerprint (crop s2 (band row))))
                           :candidates (loop for (label . image) in candidates collect (cons label (pixels-fingerprint image)))
                           :markers (mapcar #'pixels-fingerprint
                                            (append (loop for frame in parked-frames collect (crop frame (glyph-cell-window park)))
                                                    (list (crop s2 (glyph-cell-window fiducial)))))))
             (common (list :gates gates :class class :distances distances :hashes hashes
                           :control-mismatches control-mismatches)))
        (when failure
          (return-from evaluate-glyph-scaled
            (append (list :report-class :gate-failed :decision :unobservable :gate failure
                          :finding (if (eq failure :witness) :double-width-pre-state-not-seen failure))
                    common base)))
        (let* ((label (car (find target candidates :key #'cdr :test #'pixel-images-equal-p)))
               (pass-splice (when (glyph-scaled-stayed-p plan)
                              (glyph-scaled-splice context s2 window cell-size
                                                   (glyph-scaled-control-band (first controls)))))
               (finding (cond ((null label) :matched-nothing)
                              ((and (eq label :expected) pass-splice (not (pixel-images-equal-p target pass-splice)))
                               :pass-control-mismatch)
                              ((and (eq label :stayed-wide) (not (glyph-scaled-k1-agrees-p plan target (crop k1 window))))
                               :k1-span-mismatch))))
          (if finding
              (append (list :report-class :undecided :decision :unobservable :finding finding :nearest label)
                      common base)
              (append (list :report-class :decided :decision (if (eq label :expected) :pass :fail) :reading label
                            :fail-class (cdr (assoc label *glyph-scaled-fail-classes*))
                            :finding (when (member label *glyph-scaled-diagnostics*) :diagnostic-reading))
                      common base)))))))

(defun glyph-scaled-reading-words (reading)
  (ecase reading
    (:expected "looks like the pinned font drawn at twice the size")
    (:single "drawn at normal width")
    (:spaced "letters spaced out, not enlarged")
    (:swapped "upper row shows the lower halves and lower row the upper halves")
    (:top-twice "both rows show the upper halves")
    (:bottom-twice "both rows show the lower halves")
    (:double-width "both rows drawn double width, not double height")
    (:stayed-wide "the row stayed double width")))

(defun glyph-scaled-note (observation)
  (case (getf observation :report-class)
    (:absent (format nil "no route: ~A" (or (getf observation :note) ":glyph-scaled is not advertised")))
    (:gate-failed (format nil "glyph-scaled gate failed: ~(~A~)" (getf observation :gate)))
    (:undecided (format nil "~A (~{~A~^, ~})"
                        (if (eq (getf observation :finding) :k1-span-mismatch)
                            "target looks stayed-wide, but its full text span differs from the pre-state witness"
                            "target compared and matched no candidate")
                        (loop for (label . count) in (getf observation :distances)
                              collect (format nil "T~~~(~A~) ~D px" label count))))
    (:decided (format nil "glyph route decided ~(~A~)~@[: ~A~] (observational, scaled class not admitted)"
                      (getf observation :decision)
                      (unless (eq :expected (getf observation :reading))
                        (glyph-scaled-reading-words (getf observation :reading)))))
    (t (error "Unknown scaled glyph report class: ~S" (getf observation :report-class)))))

(defun glyph-scaled-conformance-outcome (observation &optional (policy :observational))
  (ecase policy
    (:observational (values :unobservable (glyph-scaled-note observation)))))

(defun glyph-scaled-counts (observations)
  (let ((counts (list :absent 0 :gate-failed 0 :undecided 0 :decided 0)))
    (dolist (observation observations counts)
      (let ((class (getf observation :report-class)))
        (unless (member class '(:absent :gate-failed :undecided :decided))
          (error "Unknown scaled glyph report class: ~S" class))
        (incf (getf counts class))))))

(defun glyph-scaled-cold-agreement (a b)
  (flet ((signature (sample)
           (list (getf sample :report-class) (getf sample :decision) (getf sample :reading) (getf sample :fail-class)
                 (getf sample :gate) (getf sample :finding) (getf sample :class) (getf sample :layout)
                 (getf sample :hashes))))
    (if (and (equal (signature a) (signature b))
             (or (and (eq :unobservable (getf a :decision))
                      (member (getf a :report-class) '(:absent :undecided :gate-failed)))
                 (and (eq :decided (getf a :report-class)) (member (getf a :decision) '(:pass :fail))
                      (getf a :reading) (getf a :layout) (getf (getf a :hashes) :target)
                      (getf (getf a :hashes) :candidates))))
        (values (getf a :decision) nil)
        (values :unobservable :cold-disagreement))))

(defun glyph-scaled-timeline-clusters (text)
  (loop for start = 0 then (1+ space)
        for space = (position #\Space text :start start)
        append (let ((run (subseq text start (or space (length text)))))
                 (when (plusp (length run)) (glyph-text-clusters run)))
        when space collect nil
        while space))

(defun glyph-scaled-simulate (timeline kind geometry window)
  (destructuring-bind (rows-count columns) geometry
    (let ((scales (make-array (1+ rows-count) :initial-element :single))
          (cells (make-array (1+ rows-count) :initial-element nil))
          (states '()) (witness nil) (admitted t) (written (make-hash-table :test #'equal)))
      (labels ((snapshot ()
                 (push (loop for row from (second window) to (fourth window)
                             collect (list row (aref scales row) (copy-list (aref cells row))))
                       states))
               (erase (row from)
                 (setf (aref cells row) (remove-if (lambda (cell) (>= (car cell) from)) (aref cells row)))
                 (when (and (= from 1) (not (eq kind :stuck))) (setf (aref scales row) :single))))
        (snapshot)
        (dolist (event timeline)
          (ecase (first event)
            (:erase-display (loop for row from 1 to rows-count do (erase row 1)) (snapshot))
            (:erase-below (destructuring-bind (row column) (rest event)
                            (erase row column)
                            (loop for below from (1+ row) to rows-count do (erase below 1))
                            (snapshot)))
            (:attribute (destructuring-bind (row scale) (rest event)
                          (unless (assoc scale *glyph-scaled-modes*) (error "Unknown line attribute: ~S" scale))
                          (when (and (not (eq scale :single)) (or (aref cells row) (not (eq :single (aref scales row)))))
                            (setf admitted nil))
                          (unless (and (eq kind :stuck) (eq scale :single))
                            (setf (aref scales row) scale))
                          (snapshot)))
            (:write (destructuring-bind (row column text) (rest event)
                      (loop for cluster in (glyph-scaled-timeline-clusters text) for col from column
                            do (when (> col columns) (error "Timeline write leaves the row: ~S" event))
                               (when (and (<= (second window) row (fourth window)) (gethash (list row col) written))
                                 (setf admitted nil))
                               (setf (gethash (list row col) written) t
                                     (aref cells row) (let ((others (remove col (aref cells row) :key #'car)))
                                                        (if cluster (sort (acons col cluster others) #'< :key #'car) others)))
                               (snapshot))))
            (:witness (when witness (error "At most one witness per timeline"))
             (setf witness (length states)))))
        (values (nreverse states) witness admitted)))))

(defun glyph-scaled-state-specs (state kind)
  (loop for (row scale cells) in state
        collect (list row (glyph-scaled-reading-mode scale kind) cells)))

(defun glyph-scaled-distinct-run (pictures)
  (loop for (picture . rest) on pictures
        unless (and rest (pixel-images-equal-p picture (first rest))) collect picture))

(defun glyph-scaled-reachable-gate (clause timeline geometry cell-size lookup foreground background &key witness)
  (let* ((rows-count (first geometry))
         (blank (solid-pixel-image (* (second geometry) (first cell-size)) (* rows-count (second cell-size)) background))
         (plan (plan-glyph-scaled clause geometry cell-size blank background :witness witness)))
    (unless plan (return-from glyph-scaled-reachable-gate (values nil :geometry)))
    (let* ((window (glyph-scaled-plan-window plan)) (stayed (glyph-scaled-stayed-p plan))
           (candidates (glyph-scaled-atlas-candidates plan lookup foreground background))
           (kinds (if stayed '((:correct . :expected) (:stuck . :stayed-wide))
                      (cons '(:correct . :expected) (loop for keyword in (append (glyph-scaled-plan-versus plan)
                                                                                     (glyph-scaled-plan-diagnostics plan))
                                                          collect (cons keyword keyword)))))
           (margin nil) (witness-margin nil))
      (unless (every #'cdr candidates) (return-from glyph-scaled-reachable-gate (values nil :raster)))
      (unless (glyph-distinguishable-p (mapcar #'cdr candidates))
        (return-from glyph-scaled-reachable-gate (values nil :indistinguishable)))
      (loop for (kind . label) in kinds do
        (multiple-value-bind (states witness-index admitted) (glyph-scaled-simulate timeline kind geometry window)
          (let* ((pictures (loop for state in states
                                 collect (or (glyph-scaled-render-window window (glyph-scaled-state-specs state kind)
                                                                         cell-size lookup foreground background)
                                             (return-from glyph-scaled-reachable-gate (values nil :raster)))))
                 (distinct (glyph-scaled-distinct-run pictures))
                 (final (car (last distinct))))
            (unless (pixel-images-equal-p final (cdr (assoc label candidates)))
              (return-from glyph-scaled-reachable-gate (values nil :model-mismatch (list :kind kind :candidate label))))
            (dolist (picture (butlast distinct))
              (loop for (other . image) in candidates
                    for distance = (differing-pixel-count picture image)
                    do (when (zerop distance)
                         (return-from glyph-scaled-reachable-gate
                           (values nil :prefix-equals-candidate (list :kind kind :candidate other))))
                       (setf margin (if margin (min margin distance) distance))))
            (when (and (eq kind :correct) (not stayed) (not admitted))
              (return-from glyph-scaled-reachable-gate (values nil :not-attribute-before-write)))
            (when (and (rest pictures) (pixel-images-equal-p final (car (last pictures 2))))
              (return-from glyph-scaled-reachable-gate
                (values nil :prefix-equals-candidate (list :kind kind :candidate label))))
            (when (and witness (eq kind :correct))
              (unless witness-index (return-from glyph-scaled-reachable-gate (values nil :witness-missing)))
              (let ((expected (glyph-scaled-witness-picture plan lookup foreground background))
                    (seen (subseq pictures 0 witness-index)))
                (unless (and expected seen (pixel-images-equal-p expected (car (last seen))))
                  (return-from glyph-scaled-reachable-gate (values nil :witness-mismatch)))
                (dolist (picture (butlast seen))
                  (let ((distance (differing-pixel-count picture expected)))
                    (when (zerop distance) (return-from glyph-scaled-reachable-gate (values nil :witness-stale)))
                    (setf witness-margin (if witness-margin (min witness-margin distance) distance)))))))))
      (values t nil (list :margin margin :witness-margin witness-margin)))))
