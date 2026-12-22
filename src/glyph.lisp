(in-package #:ttest)

(defstruct glyph-write row column text width)
(defstruct glyph-candidate label writes)
(defstruct glyph-block body window candidates controls)
(defstruct glyph-plan geometry cell-size blocks fiducial park)
(defstruct glyph-reference window cells cprs blank evidence)
(defstruct glyph-raster mask bitmap-left bitmap-top ascender)

(defun glyph-text-clusters (text)
  (unless (and (stringp text) (plusp (length text))
               (every (lambda (character) (let ((code (char-code character)))
                                            (and (> code 32) (not (<= 127 code 159))))) text))
    (error "Glyph text must be nonempty and contain no ASCII spaces or terminal controls: ~S" text))
  (let* ((codes (map 'vector #'char-code text)) (bounds (unicode-grapheme-boundaries codes)))
    (loop for (start end) on bounds while end
          do (unless (= 1 (unicode-string-width (subseq codes start end)))
               (error "Glyph cluster must occupy one cell: ~S" (subseq text start end)))
          collect (subseq text start end))))

(defun glyph-ring (body geometry)
  (destructuring-bind (rows columns) geometry
    (destructuring-bind (kind top left bottom right) body
      (declare (ignore kind))
      (list :cells (max 1 (1- top)) (max 1 (1- left)) (min rows (1+ bottom)) (min columns (1+ right))))))

(defun glyph-windows-overlap-p (a b)
  (destructuring-bind (kind top left bottom right) a
    (declare (ignore kind))
    (destructuring-bind (other-kind t2 l2 b2 r2) b
      (declare (ignore other-kind))
      (and (<= top b2) (<= t2 bottom) (<= left r2) (<= l2 right)))))

(defun glyph-window-cells (window)
  (destructuring-bind (kind top left bottom right) window
    (declare (ignore kind))
    (loop for row from top to bottom append
          (loop for column from left to right collect (list row column)))))

(defun glyph-cell-window (cell)
  (cons :cells (append cell cell)))

(defun glyph-position-in-window-p (cell window)
  (glyph-windows-overlap-p (glyph-cell-window cell) window))

(defun glyph-translate-window (window rows)
  (destructuring-bind (kind top left bottom right) window
    (list kind (+ top rows) left (+ bottom rows) right)))

(defun glyph-make-write (row column text geometry)
  (destructuring-bind (rows columns) geometry
    (let ((width (length (glyph-text-clusters text))))
      (unless (and (integerp row) (integerp column) (<= 1 row rows) (<= 1 column)
                   (<= (+ column width) columns))
        (error "Glyph write is outside the grid or has no CPR width proof: ~S" (list row column text)))
      (make-glyph-write :row row :column column :text text :width width))))

(defun glyph-write-cpr (write)
  (list (glyph-write-row write) (+ (glyph-write-column write) (glyph-write-width write))))

(defun glyph-write-cells (write)
  (loop for column from (glyph-write-column write) below (second (glyph-write-cpr write))
        collect (list (glyph-write-row write) column)))

(defun glyph-compile-block (clause geometry)
  (destructuring-bind (kind &rest args) clause
    (multiple-value-bind (rows options)
        (ecase kind
          (:cell (values (list (subseq args 0 3)) (nthcdr 3 args)))
          (:row (values (list (list (first args) 1 (second args))) (cddr args)))
          (:block (values (mapcar (lambda (row)
                                    (destructuring-bind (tag number text) row
                                      (unless (eq tag :row) (error "Expected a glyph row: ~S" row))
                                      (list number 1 text))) (first args)) (rest args))))
      (unless (and rows (loop for (a b) on rows while b always (= (1+ (first a)) (first b))))
        (error "Joint glyph rows must be contiguous in increasing order"))
      (let* ((writes (loop for (row column text) in rows collect (glyph-make-write row column text geometry)))
             (body (if (eq kind :cell) (glyph-cell-window (list (caar rows) (cadar rows)))
                       (list :cells (caar rows) 1 (first (car (last rows))) (second geometry))))
             (expected (mapcar #'third rows))
             (labels (cons expected
                           (loop for alternative in (getf options :versus)
                                 collect (if (eq kind :block) (mapcar (lambda (text)
                                                                      (destructuring-bind (string) text string))
                                                                    alternative)
                                             (list alternative))))))
        (when (and (eq kind :cell) (/= 1 (glyph-write-width (first writes))))
          (error "Glyph cell needs exactly one cluster"))
        (unless (= (length labels) (length (remove-duplicates labels :test #'equal)))
          (error "Glyph candidate labels must be distinct"))
        (make-glyph-block
         :body body :window (glyph-ring body geometry)
         :candidates (loop for texts in labels
                           collect (progn
                                     (unless (= (length texts) (length writes))
                                       (error "Wrong number of rows in a glyph alternative"))
                                     (make-glyph-candidate
                                      :label (if (eq kind :block) texts (first texts))
                                      :writes (loop for text in texts for write in writes
                                                    for alternative = (glyph-make-write (glyph-write-row write)
                                                                                       (glyph-write-column write)
                                                                                       text geometry)
                                                    unless (= (glyph-write-width alternative) (glyph-write-width write))
                                                      do (error "Glyph alternative changes the cell span")
                                                    collect alternative)))))))))

(defun glyph-grid-image-p (image geometry cell-size)
  (and image (= (pixel-image-width image) (* (second geometry) (first cell-size)))
       (= (pixel-image-height image) (* (first geometry) (second cell-size)))))

(defun glyph-window-blank-p (image window cell-size background)
  (background-only-p image background (cell-region-pixels window cell-size)))

(defun glyph-context-blank-p (image window body cell-size background)
  (loop for cell in (glyph-window-cells window)
        always (or (glyph-position-in-window-p cell body)
                   (glyph-window-blank-p image (glyph-cell-window cell) cell-size background))))

(defun glyph-shift-candidate (candidate shift)
  (make-glyph-candidate :label (glyph-candidate-label candidate)
                        :writes (loop for write in (glyph-candidate-writes candidate)
                                       collect (let ((copy (copy-glyph-write write)))
                                                 (incf (glyph-write-row copy) shift) copy))))

(defun glyph-control-guard (region candidate rows)
  (let ((writes (glyph-candidate-writes candidate)))
    (list :cells (max 1 (1- (glyph-write-row (first writes)))) (third region)
          (min rows (1+ (glyph-write-row (car (last writes))))) (fifth region))))

(defun plan-glyph (clauses geometry cell-size s0 background &key s1)
  (unless (and (positive-integer-list-p geometry 2) (positive-integer-list-p cell-size 2)
               (glyph-grid-image-p s0 geometry cell-size) (or (not s1) (glyph-grid-image-p s1 geometry cell-size)))
    (return-from plan-glyph (values nil :geometry)))
  (let* ((blocks (mapcar (lambda (clause) (glyph-compile-block clause geometry)) clauses))
         (occupied (mapcar #'glyph-block-window blocks))
         (rows (first geometry)))
    (unless blocks (error "A glyph plan needs at least one clause"))
    (when (loop for (window . rest) on occupied thereis (some (lambda (other)
                                                               (glyph-windows-overlap-p window other)) rest))
      (error "Overlapping glyph windows must be authored as a joint block"))
    (unless (every (lambda (window) (glyph-window-blank-p s0 window cell-size background)) occupied)
      (return-from plan-glyph (values nil :blank-before)))
    (labels ((free-p (window)
               (notany (lambda (other) (glyph-windows-overlap-p window other)) occupied))
             (blank-p (window image) (glyph-window-blank-p image window cell-size background))
             (reserve-marker (columns)
               (loop for column in columns for cell = (list rows column)
                     for ring = (glyph-ring (glyph-cell-window cell) geometry)
                     when (and (free-p ring) (blank-p ring s0))
                       do (push ring occupied) and return cell)))
      (let ((park (reserve-marker (loop for col from 1 to (second geometry) collect col)))
            (fiducial (reserve-marker (loop for col from (1- (second geometry)) downto 1 collect col))))
        (unless (and park fiducial
                     (or (not s1)
                         (and (blank-p (glyph-ring (glyph-cell-window fiducial) geometry) s1)
                              (glyph-context-blank-p s1 (glyph-ring (glyph-cell-window park) geometry)
                                                     (glyph-cell-window park) cell-size background))))
          (return-from plan-glyph (values nil :no-room)))
        (loop for index below (reduce #'max blocks :key (lambda (block) (length (glyph-block-candidates block)))) do
          (dolist (block blocks)
            (let ((candidate (nth index (glyph-block-candidates block))) (target (glyph-block-window block)))
              (when candidate
                (loop for shift downfrom (- rows 2 (fourth (glyph-block-body block))) to (- 1 (second target))
                      for window = (glyph-translate-window target shift)
                      for shifted = (glyph-shift-candidate candidate shift)
                      for guard = (glyph-control-guard window shifted rows)
                      when (and (<= (fourth guard) (- rows 2)) (free-p guard)
                                (blank-p guard s0) (or (not s1) (blank-p guard s1)))
                        do (push guard occupied) (push (cons window shifted) (glyph-block-controls block)) (return)
                      finally (return-from plan-glyph (values nil :no-room)))))))
        (dolist (block blocks) (setf (glyph-block-controls block) (nreverse (glyph-block-controls block))))
        (make-glyph-plan :geometry geometry :cell-size cell-size :blocks blocks :park park :fiducial fiducial)))))

(defun glyph-cup-form (cell)
  (destructuring-bind (row column) cell `(:csi ,(format nil "~D;~D" row column) #\H)))

(defparameter *glyph-vt100-special-graphics*
  '((#\BOX_DRAWINGS_LIGHT_UP_AND_LEFT . #\j) (#\BOX_DRAWINGS_LIGHT_DOWN_AND_LEFT . #\k)
    (#\BOX_DRAWINGS_LIGHT_DOWN_AND_RIGHT . #\l) (#\BOX_DRAWINGS_LIGHT_UP_AND_RIGHT . #\m)
    (#\BOX_DRAWINGS_LIGHT_VERTICAL_AND_HORIZONTAL . #\n) (#\BOX_DRAWINGS_LIGHT_HORIZONTAL . #\q)
    (#\BOX_DRAWINGS_LIGHT_VERTICAL_AND_RIGHT . #\t) (#\BOX_DRAWINGS_LIGHT_VERTICAL_AND_LEFT . #\u)
    (#\BOX_DRAWINGS_LIGHT_UP_AND_HORIZONTAL . #\v) (#\BOX_DRAWINGS_LIGHT_DOWN_AND_HORIZONTAL . #\w)
    (#\BOX_DRAWINGS_LIGHT_VERTICAL . #\x)))

(defun glyph-vt100-code (character)
  (let ((graphic (cdr (assoc character *glyph-vt100-special-graphics*))))
    (cond (graphic (cons "0" graphic))
          ((char= character #\POUND_SIGN) (cons "A" #\#))
          ((<= #x21 (char-code character) #x7e) (cons "B" character))
          (t (error "No VT100 character set shows ~S" character)))))

(defun glyph-text-forms (text encoding)
  (ecase encoding
    (:utf-8 `((:text ,text)))
    (:dec-vt100
     (let ((forms nil) (current "B"))
       (loop for character across text
             for (set . code) = (glyph-vt100-code character)
             do (unless (equal set current)
                  (push (list :esc (concatenate 'string "(" set)) forms)
                  (setf current set))
                (push (list :text (string code)) forms))
       (unless (equal current "B") (push '(:esc "(B") forms))
       (nreverse forms)))))

(defun glyph-control-bytes (write &optional (encoding :utf-8))
  (encode-forms `((:csi "0" #\m) (:c0 :si) (:esc "(B") (:esc ")B")
                  ,(glyph-cup-form (list (glyph-write-row write) (glyph-write-column write)))
                  ,@(glyph-text-forms (glyph-write-text write) encoding) (:csi "6" #\n))))

(defun glyph-neutral-bytes (&optional (encoding :utf-8))
  (when (eq encoding :utf-8) (encode-forms '((:esc "*B") (:esc "+B")))))

(defun glyph-fiducial-bytes (cell)
  (encode-forms `(,(glyph-cup-form cell) (:csi "7" #\m) (:text " ") (:csi "0" #\m) (:csi "6" #\n))))

(defun glyph-park-bytes (cell)
  (encode-forms `(,(glyph-cup-form cell) (:csi "6" #\n))))

(defun glyph-control-footprint (plan)
  (cons (glyph-plan-fiducial plan)
        (loop for block in (glyph-plan-blocks plan) append
              (loop for (nil . candidate) in (glyph-block-controls block) append
                    (mapcan #'glyph-write-cells (glyph-candidate-writes candidate))))))

(defun glyph-color-class (windows foreground background)
  (if (every (lambda (window) (two-level-p window foreground background)) windows) :two-level :multilevel))

(defun glyph-candidate-pixels (image candidate cell-size)
  (loop for write in (glyph-candidate-writes candidate) append
        (loop for cell in (glyph-write-cells write)
              collect (cell-window-pixels image (glyph-cell-window cell) cell-size))))

(defun glyph-ink-p (cells background tofu)
  (and cells (or (eq tofu :none) (= (length tofu) 2))
       (every (lambda (image)
                (and (not (background-only-p image background))
                     (or (eq tofu :none)
                         (every (lambda (sentinel)
                                  (and (pixel-image-p sentinel) (pixel-image-size-equal-p image sentinel)
                                       (not (pixel-images-equal-p image sentinel)))) tofu)))) cells)))

(defun glyph-reference-key (window candidate)
  (list (glyph-candidate-label candidate) (third window) (fifth window)
        (- (fourth window) (second window))
        (loop for write in (glyph-candidate-writes candidate)
              collect (list (- (glyph-write-row write) (second window))
                            (glyph-write-column write) (glyph-write-width write) (glyph-write-text write)))))

(defun record-glyph-reference (image blank-image window candidate cprs cell-size background tofu)
  (let* ((guard (glyph-control-guard window candidate (/ (pixel-image-height image) (second cell-size))))
         (pixels (cell-window-pixels image window cell-size))
         (blank (cell-window-pixels blank-image window cell-size))
         (cells (glyph-candidate-pixels image candidate cell-size))
         (footprint (mapcan #'glyph-write-cells (glyph-candidate-writes candidate))))
    (cond ((not (equal cprs (mapcar #'glyph-write-cpr (glyph-candidate-writes candidate)))) (values nil :width))
          ((not (glyph-ink-p cells background tofu)) (values nil :ink))
          ((not (and (glyph-window-blank-p blank-image guard cell-size background)
                     (loop for cell in (glyph-window-cells guard)
                           always (or (member cell footprint :test #'equal)
                                      (glyph-window-blank-p image (glyph-cell-window cell) cell-size background)))))
           (values nil :context))
          (t (make-glyph-reference :window pixels :cells cells :cprs cprs :blank blank
                                   :evidence (list :sha256 (pixels-fingerprint pixels)
                                                   :cells (mapcar #'pixels-fingerprint cells)
                                                   :cpr cprs :blank (pixels-fingerprint blank)))))))

(defun glyph-distinguishable-p (windows)
  (loop for (window . others) on windows
        always (notany (lambda (other) (pixel-images-equal-p window other)) others)))

(defun glyph-reference-set-distinct-p (references)
  (and references (every #'glyph-reference-p references)
       (glyph-distinguishable-p (mapcar #'glyph-reference-window references))))

(defun glyph-atlas-lookup (directory entries)
  (let ((rasters (make-hash-table)))
    (dolist (entry entries)
      (let* ((code (getf entry :codepoint))
             (name (getf entry :file))
             (hash (getf entry :sha256))
             (left (getf entry :bitmap-left)) (top (getf entry :bitmap-top)) (ascender (getf entry :ascender)))
        (unless (and (unicode-scalar-p code) (not (gethash code rasters))
                     (equal name (format nil "U+~4,'0X.pbm" code)) (sha256-string-p hash)
                     (every #'integerp (list left top ascender)))
          (error "Invalid glyph atlas entry: ~S" entry))
        (let* ((path (checked-media-path directory name hash)) (mask (load-pbm path)))
          (unless (equal (getf entry :size) (reverse (array-dimensions mask)))
            (error "Glyph atlas metrics disagree with bitmap size: ~A" name))
          (setf (gethash code rasters) (make-glyph-raster :mask mask :bitmap-left left :bitmap-top top :ascender ascender)))))
    (lambda (cluster)
      (and (= 1 (length cluster)) (gethash (char-code (char cluster 0)) rasters)))))

(defun glyph-atlas-window (window candidate cell-size lookup foreground background)
  (destructuring-bind (x y width height) (cell-region-pixels window cell-size)
    (let ((canvas (solid-pixel-image width height background)) (fg (coerce foreground 'vector)))
      (dolist (write (glyph-candidate-writes candidate) canvas)
        (loop for cluster in (glyph-text-clusters (glyph-write-text write))
              for column from (glyph-write-column write)
              for raster = (funcall lookup cluster)
              do (unless raster (return-from glyph-atlas-window nil))
                 (let* ((mask (glyph-raster-mask raster))
                        (left (+ (- (* (1- column) (first cell-size)) x) (glyph-raster-bitmap-left raster)))
                        (top (+ (- (* (1- (glyph-write-row write)) (second cell-size)) y)
                                (- (glyph-raster-ascender raster) (glyph-raster-bitmap-top raster)))))
                   (dotimes (dy (array-dimension mask 0))
                     (dotimes (dx (array-dimension mask 1))
                       (when (= 1 (aref mask dy dx))
                         (let ((px (+ left dx)) (py (+ top dy)))
                           (unless (and (<= 0 px (1- width)) (<= 0 py (1- height)))
                             (return-from glyph-atlas-window nil))
                           (replace (pixel-image-rgba canvas) fg :start1 (* 4 (+ px (* py width))))))))))))))

(defun glyph-admission-oracles (reference-encoding atlas-agrees-p color-class box-drawing &key require-raster-p)
  (case reference-encoding
    (:utf-8
     (cond ((and atlas-agrees-p (eq color-class :two-level) (eq box-drawing :font)) '(:in-frame :raster))
           ((not require-raster-p) '(:in-frame))))
    (:dec-vt100
     (when (and atlas-agrees-p (eq color-class :two-level) (eq box-drawing :rom)) '(:in-frame :raster)))))

(defun glyph-raster-agrees-p (references rasters)
  (and references (= (length references) (length rasters))
       (every (lambda (reference raster)
                (and reference raster (pixel-images-equal-p (glyph-reference-window reference) raster)))
              references rasters)))

(defun glyph-reference-index (target windows)
  (and windows (every #'pixel-image-p windows) (glyph-distinguishable-p windows)
       (position target windows :test #'pixel-images-equal-p)))

(defun glyph-agreement (a b oracles)
  (cond ((null oracles) (values nil :route-absent))
        ((equal oracles '(:in-frame)) (values a (unless a :no-match)))
        ((equal oracles '(:in-frame :raster))
         (cond ((and (null a) (null b)) (values nil :no-match))
               ((null a) (values nil :in-frame-abstained))
               ((null b) (values nil :raster-abstained))
               ((/= a b) (values nil :oracles-disagree))
               (t a)))
        (t (error "Unsupported glyph oracle policy: ~S" oracles))))

(defun glyph-index-outcome (index)
  (cond ((null index) :unobservable) ((zerop index) :pass) (t :fail)))

(defun glyph-cold-agreement (a b)
  (flet ((signature (sample)
           (list (getf sample :decision) (getf sample :class) (getf sample :oracles) (getf sample :anchored)
                 (getf sample :layout) (getf sample :gate) (getf sample :marker-hashes) (getf sample :frame-hashes)
                 (loop for block in (getf sample :blocks)
                       collect (list (getf block :candidate) (getf block :index) (getf block :decision-a) (getf block :decision-b)
                                     (getf block :gate) (getf block :hashes))))))
    (if (and (equal (signature a) (signature b))
             (or (eq (getf a :decision) :unobservable)
                 (and (member (getf a :decision) '(:pass :fail)) (getf a :blocks) (getf a :frame-hashes))))
        (values (getf a :decision) nil)
        (values :unobservable :cold-disagreement))))

(defun glyph-observed-record (observed)
  (when (and (consp observed) (eq :glyph (first observed))) (rest observed)))

(defun glyph-scene-capture (observation)
  (find :s1 (getf observation :captures) :key (lambda (capture) (getf capture :frame))))

(defun glyph-scoring-subject-p (subject-id)
  (member subject-id '("xterm" "xterm-102" "xterm-220" "xterm-320" "xterm-420" "xterm-520"
                       "xterm-525" "xterm-220-udk" "terminal-simulator-vt100") :test #'equal))

(defun glyph-scaled-eight-bit-p (subject-id)
  (member subject-id '("xterm-220-8bit" "xterm-220-nrcs") :test #'equal))

(defun glyph-scaled-subject-p (subject-id)
  (or (glyph-scaled-eight-bit-p subject-id)
      (and (glyph-scoring-subject-p subject-id) (not (equal subject-id "terminal-simulator-vt100")))))

(defun glyph-conformance-outcome (observation policy &key subject-id)
  (ecase policy
    (:u1-d :unobservable)
    (:u1-c (if (and (glyph-scoring-subject-p subject-id)
                    (eq :two-level (getf observation :class)) (getf observation :anchored)
                    (equal '(:in-frame :raster) (getf observation :oracles)))
               (getf observation :decision) :unobservable))))

(defun glyph-block-observation (block s0 s1 s2 cell-size background tofu references cprs rasters oracles blocked-by)
  (let* ((window (glyph-block-window block)) (body (glyph-block-body block))
         (target (cell-window-pixels s2 window cell-size))
         (before (cell-window-pixels s0 window cell-size))
         (unperturbed (cell-window-pixels s1 window cell-size))
         (controls (glyph-block-controls block))
         (guards (loop for (region . candidate) in controls
                       collect (glyph-control-guard region candidate (/ (pixel-image-height s2) (second cell-size)))))
         (pixels (loop for control in controls collect (cell-window-pixels s2 (car control) cell-size)))
         (control-cells (loop for (nil . candidate) in controls collect (glyph-candidate-pixels s2 candidate cell-size)))
         (hashes (list :target (pixels-fingerprint target) :s0 (pixels-fingerprint before) :s1 (pixels-fingerprint unperturbed)
                       :controls (mapcar #'pixels-fingerprint pixels)
                       :references (loop for (region . candidate) in controls
                                         for ref = (and references (gethash (glyph-reference-key region candidate) references))
                                         collect (and ref (getf (glyph-reference-evidence ref) :sha256)))
                       :raster (mapcar (lambda (raster) (and raster (pixels-fingerprint raster))) rasters)))
         (diagnostics (loop for (region . candidate) in controls for img in pixels for cells in control-cells
                            for ref = (and references (gethash (glyph-reference-key region candidate) references))
                            unless (and ref (pixel-images-equal-p img (glyph-reference-window ref))
                                        (= (length cells) (length (glyph-reference-cells ref)))
                                        (every #'pixel-images-equal-p cells (glyph-reference-cells ref)))
                              collect (list :label (glyph-candidate-label candidate)
                                            :different-pixels (and ref (pixel-image-size-equal-p img (glyph-reference-window ref))
                                                                   (differing-pixel-count img (glyph-reference-window ref))))))
         (gates (list :blank-before (background-only-p before background)
                      :unperturbed (pixel-images-equal-p target unperturbed)
                      :context (and (glyph-context-blank-p s1 window body cell-size background)
                                    (glyph-context-blank-p s2 window body cell-size background)
                                    (loop for guard in guards for (region) in controls
                                          for shift = (- (second region) (second window))
                                          always (glyph-context-blank-p s2 guard (glyph-translate-window body shift)
                                                                        cell-size background)))
                      :control-destination (every (lambda (guard)
                                                    (and (glyph-window-blank-p s0 guard cell-size background)
                                                         (glyph-window-blank-p s1 guard cell-size background))) guards)
                      :control-reference (null diagnostics)
                      :ink (every (lambda (cells) (glyph-ink-p cells background tofu)) control-cells)
                      :distinguishable (glyph-distinguishable-p pixels)
                      :width (equal cprs (loop for (nil . candidate) in controls
                                               collect (mapcar #'glyph-write-cpr (glyph-candidate-writes candidate))))))
         (tofu-hit (loop for cells in control-cells thereis
                         (loop for cell in cells thereis (some (lambda (sentinel) (and (pixel-image-p sentinel) (pixel-images-equal-p cell sentinel)))
                                                               (unless (eq tofu :none) tofu)))))
         (failure (loop for (key value) on gates by #'cddr unless value
                        return (if (and (eq key :control-reference) tofu-hit) :ink key))))
    (let* ((blocked (or blocked-by failure))
           (raster-required (member :raster oracles))
           (raster-ready (and raster-required (= (length rasters) (length pixels))
                              (every (lambda (raster) (and raster (pixel-image-size-equal-p target raster))) rasters)
                              (glyph-distinguishable-p rasters)))
           (a (unless blocked (glyph-reference-index target pixels)))
           (b (when (and (not blocked) raster-ready) (glyph-reference-index target rasters))))
      (multiple-value-bind (index finding)
          (unless blocked
            (if (and raster-required (not raster-ready)) (values nil :raster-abstained)
                (glyph-agreement a b oracles)))
        (when (and index raster-required (not (every #'pixel-images-equal-p pixels rasters)))
          (setf index nil finding :raster-reference-mismatch))
        (list :decision (glyph-index-outcome index) :index index :decision-a a :decision-b b
              :candidate (and index (glyph-candidate-label (nth index (glyph-block-candidates block))))
              :finding (or finding (and diagnostics :control-reference)) :gate failure :gates gates
              :control-mismatches diagnostics :hashes hashes
              :diff-pixels (list :tp (differing-pixel-count target (first pixels))
                                 :tn (mapcar (lambda (pixel) (differing-pixel-count target pixel)) (rest pixels))
                                 :pn (mapcar (lambda (pixel) (differing-pixel-count (first pixels) pixel)) (rest pixels))))))))

(defun evaluate-glyph (plan s0 s1 s2 &key foreground background tofu references cprs rasters oracles
                                      reviewed-references-p allow-multilevel-p park-picture fiducial-picture fiducial-cpr park-cprs epochs)
  (unless oracles (return-from evaluate-glyph (list :decision :unobservable :executed nil :gate :route-absent)))
  (let* ((cell-size (glyph-plan-cell-size plan)) (geometry (glyph-plan-geometry plan))
         (blocks (glyph-plan-blocks plan)) (park (glyph-plan-park plan)) (fiducial (glyph-plan-fiducial plan))
         (park-cell (glyph-cell-window park)) (fiducial-cell (glyph-cell-window fiducial)))
    (unless (and (= 3 (length epochs)) (every #'integerp epochs) (apply #'= epochs)
                 (every (lambda (image) (glyph-grid-image-p image geometry cell-size)) (list s0 s1 s2)))
      (return-from evaluate-glyph (list :decision :unobservable :executed t :gate :geometry-epoch)))
    (labels ((crop (image window) (cell-window-pixels image window cell-size))
             (marker-ring (image body)
               (glyph-context-blank-p image (glyph-ring body geometry) body cell-size background))
             (cursor-outside-park-p (image windows)
               (loop for window in windows thereis
                     (loop for cell in (glyph-window-cells window)
                           thereis (pixel-images-equal-p park-picture (crop image (glyph-cell-window cell)))))))
      (let* ((target-windows (mapcar #'glyph-block-window blocks))
             (control-windows (loop for block in blocks append
                                    (loop for (region . candidate) in (glyph-block-controls block)
                                          collect (glyph-control-guard region candidate (first geometry)))))
             (windows (append target-windows control-windows))
             (fiducial-s2 (crop s2 fiducial-cell))
             (park-s1 (crop s1 park-cell)) (park-s2 (crop s2 park-cell))
             (all-windows (append windows (list (glyph-ring park-cell geometry) (glyph-ring fiducial-cell geometry))))
             (frames (loop for frame in (list s0 s1 s2) collect
                           (loop for window in all-windows collect (crop frame window))))
             (class (glyph-color-class (append (apply #'append frames)
                                               (when (member :raster oracles)
                                                 (loop for group in rasters append (remove nil group))))
                                       foreground background))
             (gates (list :parked (and park-picture (not (background-only-p park-picture background)) (equal park-cprs (list park park))
                                      (pixel-images-equal-p park-picture park-s1) (pixel-images-equal-p park-picture park-s2)
                                      (marker-ring s1 park-cell) (marker-ring s2 park-cell)
                                      (not (cursor-outside-park-p s1 windows)) (not (cursor-outside-park-p s2 windows)))
                          :fiducial (and fiducial-picture (not (background-only-p fiducial-picture background))
                                         (equal fiducial-cpr (list (first fiducial) (1+ (second fiducial))))
                                         (pixel-images-equal-p fiducial-picture fiducial-s2)
                                         (glyph-window-blank-p s1 (glyph-ring fiducial-cell geometry) cell-size background)
                                         (marker-ring s2 fiducial-cell))
                          :two-level (eq class :two-level)))
             (failure (cond ((not (getf gates :parked)) :parked) ((not (getf gates :fiducial)) :fiducial)
                            ((and (eq class :multilevel) (or (member :raster oracles) (not allow-multilevel-p))) :two-level)))
             (observations (loop for block in blocks for i from 0
                                 collect (glyph-block-observation block s0 s1 s2 cell-size background tofu references
                                                                  (nth i cprs) (nth i rasters) oracles failure)))
             (outcome (cond (failure :unobservable)
                            ((find :fail observations :key (lambda (item) (getf item :decision))) :fail)
                            ((find :unobservable observations :key (lambda (item) (getf item :decision))) :unobservable)
                            (t :pass))))
        (list :decision outcome :tier (unless (eq outcome :unobservable) 4) :executed t :class class :oracles oracles
              :anchored (not (null (or (member :raster oracles) reviewed-references-p)))
              :layout (list geometry cell-size target-windows control-windows park fiducial
                            (loop for block in blocks collect (mapcar #'glyph-candidate-label (glyph-block-candidates block))))
              :gate failure :gates gates :blocks observations
              :finding (and (eq failure :two-level) (member :raster oracles) :raster-abstained)
              :frame-hashes (loop for frame in frames collect (mapcar #'pixels-fingerprint frame))
              :marker-hashes (mapcar #'pixels-fingerprint (list park-s1 park-s2 fiducial-s2)))))))

(defun glyph-lit-region-p (image region foreground background interleave)
  (if interleave
      (destructuring-bind (x y w h) region
        (loop for row below h
              always (background-only-p image (if (evenp row) foreground background) (list x (+ y row) w 1))))
      (background-only-p image foreground region)))

(defun glyph-lit-cell-p (image cell cell-size foreground background interleave)
  (glyph-lit-region-p image (cell-region-pixels (glyph-cell-window cell) cell-size) foreground background interleave))

(defun glyph-blink-pair-p (dark lit cell cell-size foreground background)
  (let ((region (cell-region-pixels (glyph-cell-window cell) cell-size)))
    (and (pixel-image-size-equal-p dark lit)
         (glyph-window-blank-p dark (glyph-cell-window cell) cell-size background)
         (glyph-lit-region-p lit region foreground background t)
         (= (differing-pixel-count dark lit) (differing-pixel-count dark lit region)))))

(defun glyph-ruler-p (image geometry cell-size foreground background &key interleave)
  (when (glyph-grid-image-p image geometry cell-size)
    (let ((cells (glyph-window-cells (list :cells 1 1 (first geometry) (second geometry)))))
      (and (loop for (row col) in cells
                 always (if (evenp (+ row col))
                            (glyph-lit-cell-p image (list row col) cell-size foreground background interleave)
                            (glyph-window-blank-p image (glyph-cell-window (list row col)) cell-size background)))
           (loop for (dx dy) in '((-1 0) (1 0) (0 -1) (0 1))
                 always (loop for cell in cells
                              for (x y w h) = (cell-region-pixels (glyph-cell-window cell) cell-size)
                              for shifted-x = (+ x dx) for shifted-y = (+ y dy)
                              thereis (and (<= 0 shifted-x (- (pixel-image-width image) w))
                                           (<= 0 shifted-y (- (pixel-image-height image) h))
                                           (not (glyph-lit-region-p image (list shifted-x shifted-y w h)
                                                                    foreground background interleave))
                                           (not (background-only-p image background (list shifted-x shifted-y w h))))))))))

(defun glyph-addressed-fiducials-p (image geometry cell-size expected cprs foreground background &key interleave)
  (and (glyph-grid-image-p image geometry cell-size) expected (equal expected cprs) (not (equalp foreground background))
       (every (lambda (cell) (and (positive-integer-list-p cell 2) (<= (first cell) (first geometry))
                                  (<= (second cell) (second geometry)))) expected)
       (= (length expected) (length (remove-duplicates expected :test #'equal)))
       (loop for axis below 2 for limit in geometry always
             (and (find 1 expected :key (lambda (cell) (nth axis cell)))
                  (find limit expected :key (lambda (cell) (nth axis cell)))
                  (loop for shift from 1 below limit never
                        (every (lambda (cell)
                                 (let ((shifted (copy-list cell)))
                                   (setf (nth axis shifted) (1+ (mod (+ (1- (nth axis cell)) shift) limit)))
                                   (member shifted expected :test #'equal))) expected))))
       (loop for cell in (glyph-window-cells (list :cells 1 1 (first geometry) (second geometry)))
             always (if (member cell expected :test #'equal)
                        (glyph-lit-cell-p image cell cell-size foreground background interleave)
                        (glyph-window-blank-p image (glyph-cell-window cell) cell-size background)))))
