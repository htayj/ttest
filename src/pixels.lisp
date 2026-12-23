(in-package #:ttest)

(defun sha256-octets (octets)
  (ironclad:byte-array-to-hex-string
   (ironclad:digest-sequence :sha256
                             (if (typep octets '(vector (unsigned-byte 8))) octets
                                 (map '(simple-array (unsigned-byte 8) (*)) #'identity octets)))))

(defun raw-file-sha256 (path)
  (ironclad:byte-array-to-hex-string (ironclad:digest-file :sha256 path)))

(defvar *read-memo* nil)

(defstruct read-memo
  (hashes (make-hash-table :test 'equal))
  (runs (make-hash-table :test 'equal))
  (strings (make-hash-table :test 'equal))
  (pin-lists (make-hash-table :test 'equal))
  (forms (make-hash-table :test 'equal))
  (contents (make-hash-table :test 'equal))
  (checks (make-hash-table :test 'eq :weakness :key)))

(defmacro with-read-memo (&body body)
  `(let ((*read-memo* (or *read-memo* (make-read-memo)))) ,@body))

(defun memo-file-name (path)
  (uiop:native-namestring (merge-pathnames path)))

(defun memo-identity-from-stat (name stat)
  (list (sb-posix:stat-dev stat) (sb-posix:stat-ino stat) (sb-posix:stat-size stat)
        (sb-posix:stat-mtime stat) (sb-posix:stat-ctime stat) name
        (and (> (sb-posix:stat-nlink stat) 1) (sb-posix:s-isreg (sb-posix:stat-mode stat)))))

(defun memo-file-identity (path)
  (handler-case (let ((name (memo-file-name path)))
                  (memo-identity-from-stat name (sb-posix:stat name)))
    (sb-posix:syscall-error () nil)))

(defun memo-settled-identity-p (identity started)
  (< (max (fourth identity) (fifth identity)) (1- started)))

(defun memo-file-value (table path compute &optional (before (memo-file-identity path)) (key before))
  (multiple-value-bind (value found) (when before (gethash key table))
    (if found
        (values value before t)
        (let* ((started (sb-ext:get-time-of-day))
               (value (funcall compute))
               (settled (and before (memo-settled-identity-p before started)
                             (equal before (memo-file-identity path)))))
          (when settled (setf (gethash key table) value))
          (values value before settled)))))

(defun memo-file-sha256 (path &optional (before (memo-file-identity path)))
  ;; Materialized recordings hard-link the same image into many runs.
  ;; Only byte digests can share a key across names. Retain the device,
  ;; inode, size and both timestamps, and recheck each path as usual.
  (memo-file-value (read-memo-hashes *read-memo*) path (lambda () (raw-file-sha256 path))
                   before (if (seventh before) (subseq before 0 5) before)))

(defun media-sha256 (path)
  (if *read-memo* (copy-seq (memo-file-sha256 path)) (raw-file-sha256 path)))

(defun sha256-string-p (value)
  (and (stringp value) (= 64 (length value))
       (every (lambda (character) (digit-char-p character 16)) value)))

(defun canonical-data (value)
  (cond ((and (consp value) (proper-list-p value) (evenp (length value))
              (loop for (key nil) on value by #'cddr always (keywordp key))
              (not (every #'keywordp value)))
         (unless (and (proper-list-p value) (evenp (length value))
                      (loop for (key nil) on value by #'cddr always (keywordp key))
                      (= (/ (length value) 2)
                         (length (remove-duplicates (loop for (key nil) on value by #'cddr collect key)))))
           (error "Invalid canonical property list"))
         (loop for key in (sort (loop for (key nil) on value by #'cddr collect key)
                               #'string< :key #'symbol-name)
               append (list key (canonical-data (getf value key)))))
        ((consp value) (mapcar #'canonical-data value))
        ((or (null value) (eq t value) (keywordp value) (stringp value) (rationalp value)) value)
        (t (error "Nonportable canonical value ~S" value))))

(defun canonical-data-string (value)
  (with-standard-io-syntax
    (let ((*package* (find-package :keyword)) (*print-case* :downcase)
          (*print-pretty* nil) (*print-readably* t))
      (write-to-string (canonical-data value)))))

(defun canonical-fingerprint (value)
  (sha256-octets (sb-ext:string-to-octets (canonical-data-string value) :external-format :utf-8)))

(defparameter *semantic-config-fields*
  '(:schema :terminal :adapter-rev :template-rev :font-files :font-faces :font-size :font-features
    :palette :foreground :background :geometry :dpi :scale :locale :keyboard-layout :render-profile
    :terminal-flags :input-policy :render-policy :printer-policy :printer-helper :helper-pins
    :run-id :window-class :app-id :work-root :home :socket :printer-sink))

(defparameter *semantic-transient-fields*
  '(:run-id :window-class :app-id :work-root :home :socket :printer-sink))

(defun glyph-profile-metrics-p (value)
  (and (eql 12 (getf value :font-size)) (eql 96 (getf value :dpi)) (eql 1 (getf value :scale))))

(defun vt100-profile-metrics-p (value)
  (and (eql 10 (getf value :font-size)) (eql 96 (getf value :dpi)) (eql 1 (getf value :scale))))

(defun canonical-semantic-config (config)
  (unless (and (recognized-plist-p config (cons :glyph-profile-sha256 *semantic-config-fields*))
               (if (eq :m4-glyph (getf config :render-profile))
                   (and (sha256-string-p (getf config :glyph-profile-sha256))
                        (if (eq :vt100 (getf config :terminal))
                            (and (vt100-profile-metrics-p config) (equal (getf config :foreground) "bdbdbd"))
                            (and (glyph-profile-metrics-p config)
                                 (equal (getf config :foreground) (if (eq :st (getf config :terminal)) "e5e5e5" "ffffff"))))
                        (equal (getf config :background) "000000"))
                   (and (not (member :glyph-profile-sha256 config)) (not (eq :vt100 (getf config :terminal))))))
    (error "Unclassified semantic configuration field"))
  (canonical-data
   (loop for (key value) on config by #'cddr
         append (list key (if (member key *semantic-transient-fields*) key value)))))

(defun semantic-config-fingerprint (config)
  (canonical-fingerprint (canonical-semantic-config config)))

(defparameter *environment-fields*
  '(:schema :terminal :version :package-store :nixpkgs :adapter-rev :semantic-config-sha256
    :display :display-version :renderer :driver-store :font-files :font-size :dpi :scale :palette
    :locale :keyboard-layout :render-profile :cell-size :geometry :crop))

(defparameter *glyph-environment-fields*
  '(:antialias :hintstyle :freetype-version :box-drawing :reference-encoding :buffer-scale :color-class))

(defun glyph-environment-p (value)
  (if (eq :vt100 (getf value :terminal))
      (and (vt100-profile-metrics-p value) (equal '(10 20) (getf value :cell-size))
           (equal '(24 80) (getf value :geometry)) (equal '(5 5 800 480) (getf value :crop))
           (null (getf value :antialias)) (null (getf value :hintstyle))
           (null (getf value :freetype-version)) (eq :rom (getf value :box-drawing))
           (eq :dec-vt100 (getf value :reference-encoding)) (null (getf value :buffer-scale))
           (eq :xvfb (getf value :display)) (member (getf value :color-class) '(:two-level :multilevel)))
      (font-glyph-environment-p value)))

(defun font-glyph-environment-p (value)
  (and (glyph-profile-metrics-p value) (null (getf value :antialias)) (eq :hintfull (getf value :hintstyle))
       (let ((version (getf value :freetype-version))) (and (stringp version) (plusp (length version))))
       (member (getf value :box-drawing) '(:font :builtin :unknown))
       (member (getf value :reference-encoding) '(:utf-8 :8-bit))
       (let ((scale (getf value :buffer-scale)))
         (or (null scale) (and (eq :sway (getf value :display)) (typep scale '(integer 1)))))
       (member (getf value :color-class) '(:two-level :multilevel))))

(defun positive-integer-list-p (value count)
  (and (proper-list-p value) (= count (length value))
       (every (lambda (number) (typep number '(integer 1 65536))) value)))

(defun rgb24-string-p (color)
  (and (stringp color) (= 6 (length color)) (every (lambda (c) (digit-char-p c 16)) color)))

(defun palette16-p (palette)
  (and (proper-list-p palette) (= 16 (length palette)) (every #'rgb24-string-p palette)))

(defun wire-palette-p (record)
  (and (recognized-plist-p record '(:palette :foreground :background))
       (palette16-p (getf record :palette))
       (every (lambda (k) (rgb24-string-p (getf record k))) '(:foreground :background))))

(defparameter *environment-pixel-fields* '(:font-files :font-size :dpi :scale :palette :cell-size :crop))

(defun pixel-less-environment-p (value)
  (and (eq :none (getf value :display)) (eq :m3-static (getf value :render-profile))
       (notany (lambda (key) (getf value key)) *environment-pixel-fields*)))

(defun environment-pixels-p (value)
  (and (every (lambda (key) (let ((number (getf value key))) (and (rationalp number) (plusp number))))
              '(:font-size :dpi :scale))
       (positive-integer-list-p (getf value :cell-size) 2)
       (let ((crop (getf value :crop)))
         (and (proper-list-p crop) (= 4 (length crop))
              (every (lambda (number) (typep number '(integer 0 65536))) crop)
              (plusp (third crop)) (plusp (fourth crop))))
       (let ((fonts (getf value :font-files)))
         (and (proper-list-p fonts) fonts
              (every (lambda (font) (and (proper-list-p font) (= 2 (length font))
                                        (stringp (first font)) (not (find #\/ (first font)))
                                        (sha256-string-p (second font)))) fonts)))
       (let ((palette (getf value :palette)))
         (if (eq :vt100 (getf value :terminal))
             (and (eq :m4-glyph (getf value :render-profile)) (null palette))
             (palette16-p palette)))))

(defun environment-p (value)
  (and (recognized-plist-p value (list* :wire-palette (append *environment-fields* *glyph-environment-fields*)))
       (let* ((glyph (eq :m4-glyph (getf value :render-profile)))
              (bitmap (eq :common-term (getf value :terminal)))
              (fields (append *environment-fields* (when glyph *glyph-environment-fields*) (when bitmap '(:wire-palette)))))
         (and (= (length value) (* 2 (length fields)))
              (loop for (key nil) on value by #'cddr always (member key fields))
              (or (not bitmap) (wire-palette-p (getf value :wire-palette)))
              (or (not glyph) (glyph-environment-p value))))
       (eql 1 (getf value :schema)) (keywordp (getf value :terminal))
       (every (lambda (key) (let ((text (getf value key)))
                              (and (stringp text) (plusp (length text)))))
              '(:version :package-store :nixpkgs :adapter-rev :display-version :renderer :driver-store
                :locale :keyboard-layout))
       (sha256-string-p (getf value :semantic-config-sha256))
       (member (getf value :display) '(:xvfb :sway :none))
       (member (getf value :render-profile) '(:m3-static :m3-blink :m4-glyph))
       (positive-integer-list-p (getf value :geometry) 2)
       (or (pixel-less-environment-p value) (environment-pixels-p value))))

(defun environment-fingerprint (environment)
  (unless (environment-p environment) (error "Incomplete or invalid capture environment"))
  (canonical-fingerprint environment))

(defstruct pixel-image width height rgba)

(defun load-pixel-image (path)
  (let* ((header (pngload:load-file path :decode nil))
         (width (pngload:width header)) (height (pngload:height header)))
    (unless (and (<= 1 width 8192) (<= 1 height 8192) (<= (* width height) 16777216)
                 (<= (pngload:bit-depth header) 8))
      (error "PNG exceeds pixel limits or is not 8-bit"))
    (let* ((png (pngload:load-file path :flatten t))
           (data (pngload:data png))
           (channels (/ (length data) (* width height))))
      (unless (and (= width (pngload:width png)) (= height (pngload:height png))
                   (= (pngload:bit-depth header) (pngload:bit-depth png)))
        (error "PNG dimensions or depth changed while reading"))
      (unless (member channels '(1 2 3 4)) (error "Invalid PNG channels"))
      ;; PNGLOAD already returns a fresh, flat RGBA buffer for the
      ;; usual controller screenshots. Only convert other formats.
      (when (and (= channels 4) (eq :truecolour-alpha (pngload:color-type png))
                 (typep data 'octet-vector))
        (return-from load-pixel-image (make-pixel-image :width width :height height :rgba data)))
      (let ((gray-scale (if (eq :greyscale (pngload:color-type png))
                            (/ 255 (1- (ash 1 (pngload:bit-depth png)))) 1))
            (rgba (make-array (* width height 4) :element-type 'octet)))
        (dotimes (pixel (* width height))
          (let ((source (* pixel channels)) (target (* pixel 4)))
            (dotimes (channel 3)
              (setf (aref rgba (+ target channel))
                    (* gray-scale (aref data (+ source (if (<= channels 2) 0 channel))))))
            (setf (aref rgba (+ target 3))
                  (if (evenp channels) (aref data (+ source (1- channels))) 255))))
        (make-pixel-image :width width :height height :rgba rgba)))))

(defun checked-pixel-region (image region)
  (destructuring-bind (x y width height) region
    (unless (and (every #'integerp region) (<= 0 x) (<= 0 y) (plusp width) (plusp height)
                 (<= (+ x width) (pixel-image-width image))
                 (<= (+ y height) (pixel-image-height image)))
      (error "Pixel region is outside the image")))
  region)

(defun pixel-region (image region)
  (destructuring-bind (x y width height) (checked-pixel-region image region)
    (let ((data (make-array (* width height 4) :element-type '(unsigned-byte 8))))
      (dotimes (row height)
        (let ((start (* 4 (+ x (* (+ y row) (pixel-image-width image))))))
          (replace data (pixel-image-rgba image) :start1 (* row width 4)
                                                :start2 start :end2 (+ start (* width 4)))))
      (make-pixel-image :width width :height height :rgba data))))

(defun pixels-fingerprint (image)
  (sha256-octets (pixel-image-rgba image)))

(defun nearest-palette-index (rgba offset palette)
  (let ((best 0) (distance most-positive-fixnum))
    (loop for color in palette for index from 0
          for candidate = (loop for channel below 3
                                sum (expt (- (aref rgba (+ offset channel)) (nth channel color)) 2))
          when (< candidate distance) do (setf best index distance candidate))
    best))

(defun palette-cell-indices (image cell-size palette)
  (destructuring-bind (width height) cell-size
    (unless (and (positive-integer-list-p cell-size 2) (= 16 (length palette))
                 (zerop (mod (pixel-image-width image) width))
                 (zerop (mod (pixel-image-height image) height))
                 (loop for offset from 3 below (length (pixel-image-rgba image)) by 4
                       always (= 255 (aref (pixel-image-rgba image) offset))))
      (error "Palette comparison requires integral opaque cells"))
    (loop for row below (/ (pixel-image-height image) height)
          append (loop for col below (/ (pixel-image-width image) width)
                       collect (let ((counts (make-array 16 :initial-element 0)))
                                 (dotimes (y height)
                                   (dotimes (x width)
                                     (incf (aref counts
                                                 (nearest-palette-index
                                                  (pixel-image-rgba image)
                                                  (* 4 (+ (* col width) x
                                                          (* (+ (* row height) y) (pixel-image-width image))))
                                                  palette)))))
                                 (position (reduce #'max counts) counts))))))

(defun rgba-at-equal-p (left right offset &optional (right-offset offset))
  (loop for channel below 4
        always (= (aref left (+ offset channel)) (aref right (+ right-offset channel)))))

(defun compare-pixel-images (baseline actual method &key cell-size palette)
  (unless (and (= (pixel-image-width baseline) (pixel-image-width actual))
               (= (pixel-image-height baseline) (pixel-image-height actual)))
    (return-from compare-pixel-images (values :visual-unconfirmed "image dimensions differ")))
  (ecase method
    (:rgba-exact
     (let ((different (loop for offset from 0 below (length (pixel-image-rgba baseline)) by 4
                            unless (rgba-at-equal-p (pixel-image-rgba baseline) (pixel-image-rgba actual) offset)
                              collect (/ offset 4))))
       (values (if different :visual-mismatch :visual-match) different)))
    (:palette-cells
     (let ((left (palette-cell-indices baseline cell-size palette))
           (right (palette-cell-indices actual cell-size palette)))
       (let ((different (loop for a in left for b in right for index from 0
                              unless (= a b) collect index)))
         (values (if different :visual-mismatch :visual-match) different))))))

(defun cell-region-pixels (region cell-size)
  (destructuring-bind (kind top left bottom right) region
    (unless (and (eq kind :cells) (every #'integerp (rest region))
                 (<= 1 top bottom) (<= 1 left right) (positive-integer-list-p cell-size 2))
      (error "Invalid cell region"))
    (destructuring-bind (width height) cell-size
      (list (* (1- left) width) (* (1- top) height)
            (* (1+ (- right left)) width) (* (1+ (- bottom top)) height)))))

(defun portable-media-path-p (path)
  (and (stringp path) (plusp (length path))
       (not (find #\\ path)) (not (find #\: path))
       (every (lambda (part) (and (plusp (length part)) (not (member part '("." "..") :test #'equal))))
              (uiop:split-string path :separator "/"))
       (not (char= #\/ (char path 0)))))

(defun checked-media-path (directory relative &optional hash)
  (unless (portable-media-path-p relative) (error "Nonportable evidence path"))
  (let* ((root (truename directory))
         (path (truename (merge-pathnames (uiop:parse-unix-namestring relative) root))))
    (unless (and (uiop:subpathp path root) (not (uiop:directory-pathname-p path))
                 (sb-posix:s-isreg (sb-posix:stat-mode (sb-posix:stat (namestring path)))))
      (error "Evidence escapes its run directory"))
    (when (and hash (not (equalp hash (media-sha256 path)))) (error "Evidence hash mismatch"))
    path))

(defparameter *media-byte-ceilings* '((:png . 262144) (:gif . 524288) (:svg . 524288)))

(defun check-media-budget (path kind)
  (let ((ceiling (cdr (assoc kind *media-byte-ceilings*))))
    (when ceiling
      (with-open-file (stream path :element-type '(unsigned-byte 8))
        (when (> (file-length stream) ceiling) (error "Media exceeds the ~A byte ceiling" kind)))))
  t)

(defun read-pages-budget ()
  (with-open-file (stream (asdf:system-relative-pathname "ttest" "src/pages-budget.txt"))
    (loop for line = (read-line stream nil)
          while line
          for fields = (remove "" (uiop:split-string line) :test #'string=)
          when fields
            collect (cons (first fields) (parse-integer (second fields))))))

(defparameter *pages-budget* (read-pages-budget))

(defun pages-budget (name)
  (or (cdr (assoc name *pages-budget* :test #'string=))
      (error "src/pages-budget.txt has no ~A" name)))

(defparameter *site-byte-limit* (pages-budget "site-bytes"))

(defun check-storage-admission (new-unique-bytes site-bytes)
  (unless (and (typep new-unique-bytes '(integer 0)) (<= new-unique-bytes (* 100 1024 1024)))
    (error "Evidence storage admission: ~A new unique bytes exceed the 100 MiB new-media budget" new-unique-bytes))
  (unless (and (typep site-bytes '(integer 0)) (<= site-bytes *site-byte-limit*))
    (error "Evidence storage admission: the site would be ~A bytes, over the Pages site budget of ~D bytes (site-bytes in src/pages-budget.txt)"
           site-bytes *site-byte-limit*))
  t)

(defun pixel-image-nonblank-p (image background &optional region)
  ;; Read the original rows in place. The calibration ruler alone
  ;; checks over two hundred small rectangles on every launch.
  (let ((data (coerce (pixel-image-rgba image) 'octet-vector))
        (stride (* 4 (pixel-image-width image))))
    (destructuring-bind (red green blue alpha) background
      (declare (type octet red green blue alpha))
      (destructuring-bind (x y width height)
          (if region (checked-pixel-region image region)
              (list 0 0 (pixel-image-width image) (pixel-image-height image)))
        (loop repeat height for start from (+ (* stride y) (* 4 x)) by stride
              thereis (loop for i from start below (+ start (* width 4)) by 4
                            thereis (or (/= red (aref data i)) (/= green (aref data (+ i 1)))
                                        (/= blue (aref data (+ i 2))) (/= alpha (aref data (+ i 3))))))))))

(defun settle-pixel-capture (acquire &key (settle :stable) (nonblank t) region
                                         (background '(0 0 0 255))
                                         (now (lambda () (* 1000 (/ (get-internal-real-time) internal-time-units-per-second))))
                                         (pause (lambda (ms) (sleep (/ ms 1000)))) diagnose)
  (unless (member settle '(:stable :immediate)) (error "Unknown capture settle policy"))
  (let ((start (funcall now)) (attempt 0))
    (labels ((grab ()
               (multiple-value-bind (image descriptor) (funcall acquire)
                 (unless (pixel-image-p image) (error "Capture did not return decoded pixels"))
                 (when diagnose (funcall diagnose descriptor image))
                 (values image descriptor)))
             (stable ()
               (let ((begin (funcall now)) (previous nil) (consecutive 0))
                 (loop
                   (multiple-value-bind (image descriptor) (grab)
                     (when (eq settle :immediate) (return (values image descriptor)))
                     (let ((hash (pixels-fingerprint image)))
                       (setf consecutive (if (equal hash previous) (1+ consecutive) 1) previous hash))
                     (when (and (>= consecutive 3) (>= (- (funcall now) begin) 200))
                       (return (values image descriptor)))
                     (when (>= (- (funcall now) begin) 2000) (error "Capture did not stabilize within two seconds"))
                     (funcall pause 50))))))
      (loop
        (multiple-value-bind (image descriptor) (stable)
          (when (or (eq settle :immediate) (not nonblank) (pixel-image-nonblank-p image background region))
            (return (values descriptor image (list :elapsed-ms (ceiling (- (funcall now) start))
                                                  :retry-count attempt :settle settle))))
          (when (= attempt 3) (error "Capture remained blank after bounded retries"))
          (funcall pause (nth attempt '(100 200 400)))
          (incf attempt))))))

(defun pixel-image-size-equal-p (left right)
  (and (= (pixel-image-width left) (pixel-image-width right))
       (= (pixel-image-height left) (pixel-image-height right))))

(defun pixel-images-equal-p (left right)
  (and (pixel-image-size-equal-p left right)
       (equalp (pixel-image-rgba left) (pixel-image-rgba right))))

(defun differing-pixel-count (left right &optional region)
  (when region
    (setf left (pixel-region left region) right (pixel-region right region)))
  (unless (pixel-image-size-equal-p left right) (error "Image dimensions differ"))
  (let ((a (pixel-image-rgba left)) (b (pixel-image-rgba right)))
    (loop for offset from 0 below (length a) by 4 count (not (rgba-at-equal-p a b offset)))))

(defun cell-window-pixels (image window cell-size)
  (pixel-region image (cell-region-pixels window cell-size)))

(defun background-only-p (image background &optional region)
  (not (pixel-image-nonblank-p image background region)))

(defun two-level-p (image foreground background)
  (let ((rgba (pixel-image-rgba image))
        (fg (coerce foreground 'vector)) (bg (coerce background 'vector)))
    (loop for offset from 0 below (length rgba) by 4
          always (or (rgba-at-equal-p rgba fg offset 0) (rgba-at-equal-p rgba bg offset 0)))))

(defun solid-pixel-image (width height color)
  (let ((rgba (make-array (* 4 width height) :element-type 'octet))
        (pixel (coerce color 'vector)))
    (loop for offset from 0 below (length rgba) by 4 do (replace rgba pixel :start1 offset))
    (make-pixel-image :width width :height height :rgba rgba)))

(defun read-pbm-mask (stream)
  (labels ((white-p (byte) (member byte '(9 10 11 12 13 32)))
           (content-byte ()
             (loop for byte = (read-byte stream nil) do
               (cond ((null byte) (return nil))
                     ((= byte 35)
                      (loop for next = (read-byte stream nil) until (or (null next) (= next 10))))
                     ((not (white-p byte)) (return byte)))))
           (token ()
             (let ((first (or (content-byte) (error "Incomplete PBM header"))))
               (coerce (loop for byte = first then (read-byte stream nil)
                             until (or (null byte) (white-p byte)) collect (code-char byte)) 'string))))
    (let* ((magic (token))
           (width (parse-integer (token))) (height (parse-integer (token))))
      (unless (and (member magic '("P1" "P4") :test #'string=)
                   (<= 1 width 8192) (<= 1 height 8192) (<= (* width height) 16777216))
        (error "Invalid PBM format or dimensions"))
      (let ((mask (make-array (list height width) :element-type 'bit))
            (plain (string= magic "P1")))
        (dotimes (y height)
          (if plain
              (dotimes (x width)
                (setf (aref mask y x) (case (content-byte) (48 0) (49 1) (otherwise (error "Invalid PBM bit")))))
              (loop for start from 0 below width by 8 for byte = (read-byte stream)
                    do (loop for x from start below (min width (+ start 8))
                             do (setf (aref mask y x) (ldb (byte 1 (- 7 (- x start))) byte))))))
        (when (if plain (content-byte) (read-byte stream nil)) (error "Trailing PBM raster data"))
        mask))))

(defun load-pbm (path)
  (with-open-file (stream path :element-type 'octet)
    (read-pbm-mask stream)))

(defun pixel-rgba (image x y)
  (let ((offset (* 4 (+ x (* y (pixel-image-width image))))))
    (loop for index from offset below (+ offset 4) collect (aref (pixel-image-rgba image) index))))

(defun rgb-placement-boxes (cell-size)
  (loop for column in '(10 20 30)
        for color in '(#(255 0 0 255) #(0 255 0 255) #(0 0 255 255))
        collect (list (list (* (1- column) (first cell-size)) (* 11 (second cell-size)) 16 16) color)))

(defun rgb-placement-marker-bits (nonce)
  (list* nil t (loop for bit from 63 downto 0 collect (logbitp bit nonce))))

(defun rgb-placement-marker-region (cell-size)
  (cell-region-pixels '(:cells 18 1 18 66) cell-size))

(defun rgb-placement-marker-colors (image cell-size nonce &key scanlines)
  (destructuring-bind (cw ch) cell-size
    (let* ((y (* 17 ch)) (background (pixel-rgba image 0 y)) (foreground (pixel-rgba image cw y)))
      (unless (and (= 255 (fourth background) (fourth foreground)) (not (equalp background foreground))
                   (or (not scanlines) (equal cell-size '(10 20)))
                   (loop for bit in (rgb-placement-marker-bits nonce) for x from 0 by cw
                         always (if (and bit scanlines)
                                    ;; On the flat VT100 even scan lines carry
                                    ;; ink and every odd line stays dark.
                                    (loop for dy below ch always
                                      (background-only-p image (if (evenp dy) foreground background)
                                                         (list x (+ y dy) cw 1)))
                                    (background-only-p image (if bit foreground background) (list x y cw ch)))))
        (error "RGB placement frame marker is missing, stale or not aligned to the measured grid"))
      (values background foreground))))

(defun pixel-in-rectangle-p (x y rectangle)
  (destructuring-bind (left top width height) rectangle
    (and (<= left x) (< x (+ left width)) (<= top y) (< y (+ top height)))))

(defun compare-rgb-placement (reference actual cell-size background)
  (let* ((boxes (rgb-placement-boxes cell-size)) (marker (rgb-placement-marker-region cell-size))
         (a (pixel-image-rgba reference)) (b (pixel-image-rgba actual))
         (inside (list 0 0 0)) (outside 0) (changed 0))
    (unless (and (pixel-image-size-equal-p reference actual)
                 (loop for (region color) in boxes
                       always (and (not (equal background (coerce color 'list))) (background-only-p reference background region))))
      (error "RGB placement reference is not clean or its dimensions or colors are ambiguous"))
    (loop for y below (pixel-image-height actual) do
      (loop for x below (pixel-image-width actual)
            for offset = (* 4 (+ x (* y (pixel-image-width actual))))
            unless (pixel-in-rectangle-p x y marker) do
              (let ((box (position-if (lambda (entry) (pixel-in-rectangle-p x y (first entry))) boxes))
                    (same (rgba-at-equal-p a b offset)))
                (unless same (incf changed))
                (if box
                    (unless (rgba-at-equal-p b (second (nth box boxes)) offset 0)
                      (incf (nth box inside)))
                    (unless same (incf outside))))))
    (values inside outside changed)))

(defun rgb-placement-presentation-p (proof presentation size background)
  (let ((marker (rgb-placement-marker-region size))
        (a (pixel-image-rgba proof)) (b (pixel-image-rgba presentation)))
    (and (pixel-image-size-equal-p proof presentation)
         (background-only-p presentation background marker)
         (loop for y below (pixel-image-height proof)
               always (loop for x below (pixel-image-width proof)
                            for offset = (* 4 (+ x (* y (pixel-image-width proof))))
                            always (or (pixel-in-rectangle-p x y marker) (rgba-at-equal-p a b offset)))))))
