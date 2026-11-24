(in-package #:ttest)

(defparameter *glyph-atlas-codepoints*
  (sort (map 'list #'char-code "#1ABCjklmnqtuvwx£─│┌┐└┘├┤┬┴┼") #'<))

(defparameter *glyph-atlas-load-flags*
  (logior (ash 2 16) (ash 1 12) (ash 1 3))) ; FT_LOAD_TARGET_MONO | FT_LOAD_MONOCHROME | FT_LOAD_NO_BITMAP

(defun glyph-raster-output (&rest arguments)
  (uiop:run-program (cons "ttest-e2e-glyph-raster" arguments)
                    :output '(:string :stripped t) :error-output *error-output*))

(defun glyph-atlas-profile (fonts &key (load-flags *glyph-atlas-load-flags*))
  (list :schema 1 :render-profile :m4-glyph :font-files fonts :face "DejaVuSansMono.ttf"
        :font-size 12 :dpi 96 :antialias nil :hinting t :hintstyle :hintfull
        :rgba :none :lcdfilter :lcdnone :embeddedbitmap nil
        :foreground "ffffff" :background "000000"
        :freetype-version (glyph-raster-output "--version") :load-flags load-flags :render-mode :mono
        :placement :ascender :cell-size '(10 19) :codepoints (copy-list *glyph-atlas-codepoints*)))

(defun glyph-atlas-fonts (directory)
  (loop for name in '("DejaVuSansMono-Bold.ttf" "DejaVuSansMono-BoldOblique.ttf"
                      "DejaVuSansMono-Oblique.ttf" "DejaVuSansMono.ttf")
        collect (list name (media-sha256 (merge-pathnames name directory)))))

(defparameter *glyph-scaled-atlas-codepoints* (map 'list #'char-code "ABCDEFGHIWZ"))

(defun glyph-scaled-atlas-profile (fonts &key (load-flags *glyph-atlas-load-flags*))
  (let ((profile (glyph-atlas-profile fonts :load-flags load-flags)))
    (setf (getf profile :codepoints) (copy-list *glyph-scaled-atlas-codepoints*)
          (getf profile :placement) :fixed-baseline-per-cell)
    (append profile
            '(:scales ((:double-width :suffix "dwl" :point-size (24 12) :ppem (32 16)
                        :canvas (20 19) :baseline 15)
                       (:double-height :suffix "dhl" :point-size (24 24) :ppem (32 32)
                        :canvas (20 38) :baseline 30 :split-y 19))))))

(defun glyph-scaled-single-atlas-profile (fonts &key (load-flags *glyph-atlas-load-flags*))
  (let ((profile (glyph-atlas-profile fonts :load-flags load-flags)))
    (setf (getf profile :codepoints) (remove-if (lambda (code) (member code *glyph-atlas-codepoints*))
                                                *glyph-scaled-atlas-codepoints*)
          (getf profile :placement) :fixed-baseline-per-cell)
    (append profile
            '(:scales ((:single :suffix "sgl" :point-size (12 12) :ppem (16 16) :canvas (10 19) :baseline 15))))))

(defun glyph-atlas-scaled-profile (fonts scaled &key (load-flags *glyph-atlas-load-flags*))
  (funcall (case scaled
             ((nil) #'glyph-atlas-profile)
             (:single #'glyph-scaled-single-atlas-profile)
             (t #'glyph-scaled-atlas-profile))
           fonts :load-flags load-flags))

(defun glyph-atlas-directory (root profile)
  (merge-pathnames (format nil "~A~A/" (if (getf profile :scales) "scaled/" "") (canonical-fingerprint profile)) root))

(defun glyph-atlas-render-entry (font profile codepoint directory scale)
  (let* ((hex (format nil "~4,'0X" codepoint))
         (recipe (rest scale))
         (name (format nil "U+~A~@[.~A~].pbm" hex (getf recipe :suffix)))
         (path (merge-pathnames name directory))
         (size-options (when scale
                         (cons "--char-size" (mapcar #'princ-to-string
                                                     (append (getf recipe :point-size) (getf recipe :canvas)
                                                             (list (getf recipe :baseline)))))))
         (output (apply #'glyph-raster-output (namestring font) (princ-to-string (getf profile :font-size))
                        (princ-to-string (getf profile :dpi)) (princ-to-string (getf profile :load-flags))
                        hex (namestring path) size-options))
         (metrics (with-standard-io-syntax
                    (let ((*read-eval* nil)) (read-from-string output)))))
    (append (list :codepoint codepoint :file name :sha256 (media-sha256 path))
            (when scale (list :scale (first scale))) metrics)))

(defun glyph-atlas-build (root font-directory &key (load-flags *glyph-atlas-load-flags*) scaled)
  (let* ((profile (glyph-atlas-scaled-profile (glyph-atlas-fonts font-directory) scaled :load-flags load-flags))
         (fingerprint (canonical-fingerprint profile))
         (directory (glyph-atlas-directory root profile))
         (manifest (merge-pathnames "atlas.lisp" directory))
         (font (merge-pathnames (getf profile :face) font-directory)))
    (ensure-directories-exist (if scaled (merge-pathnames "scaled/" root) root))
    (sb-posix:mkdir directory #o755)
    (let ((entries
            (loop for codepoint in (getf profile :codepoints)
                  append (loop for scale in (or (getf profile :scales) '(nil))
                               collect (glyph-atlas-render-entry font profile codepoint directory scale)))))
      (unless (equal (getf profile :font-files) (glyph-atlas-fonts font-directory))
        (error "Font bytes changed while building atlas"))
      (write-data-forms (list (list :fingerprint fingerprint :profile profile :entries entries))
                        manifest :if-exists :error))
    directory))

(defun glyph-atlas-generated-files (directory)
  (sort (loop for path in (uiop:directory-files directory)
              for name = (file-namestring path)
              unless (string= name "review.lisp") collect name)
        #'string<))

(defun glyph-atlas-file-bytes (path)
  (with-open-file (stream path :element-type '(unsigned-byte 8))
    (let ((bytes (make-array (file-length stream) :element-type '(unsigned-byte 8))))
      (unless (= (length bytes) (read-sequence bytes stream)) (error "Short read: ~A" path))
      bytes)))

(defun glyph-atlas-check-review (directory)
  (let* ((manifest (merge-pathnames "atlas.lisp" directory))
         (entries (getf (first (read-data-file manifest)) :entries))
         (forms (read-data-file (merge-pathnames "review.lisp" directory)))
         (review (first forms))
         (glyphs (getf review :glyphs)))
    (unless (and (= 1 (length forms))
                 (recognized-plist-p review '(:schema :reviewer :method :atlas-sha256 :sources :scope :glyphs))
                 (eql 1 (getf review :schema)) (keywordp (getf review :reviewer))
                 (eq :visual-chart-comparison (getf review :method))
                 (equal (media-sha256 manifest) (getf review :atlas-sha256))
                 entries (= (length entries) (length glyphs))
                 (every (lambda (entry glyph)
                          (and (recognized-plist-p glyph (if (getf entry :scale)
                                                            '(:codepoint :scale :chart :cell :verdict :sha256 :notes)
                                                            '(:codepoint :chart :cell :verdict :sha256 :notes)))
                               (eq (getf entry :scale) (getf glyph :scale))
                               (eq :matches (getf glyph :verdict))
                               (eql (getf entry :codepoint) (getf glyph :codepoint))
                               (equal (getf entry :sha256) (getf glyph :sha256))
                               (if (getf entry :scale)
                                   (and (eq :rom-sheet-2 (getf glyph :chart))
                                        (eql (getf entry :codepoint) (getf glyph :cell)))
                                   (getf glyph :cell))
                               (getf glyph :notes)
                               (second (assoc (getf glyph :chart) (getf review :sources)))))
                        entries glyphs))
      (error "Missing, incomplete or stale atlas review: ~A" directory))
    (dolist (entry entries)
      (when (getf entry :scale)
        (let ((hash (getf entry :sha256)))
          (unless (sha256-string-p hash) (error "Invalid atlas PBM hash: ~A" (getf entry :file)))
          (checked-media-path directory (getf entry :file) hash))))))

(defun glyph-atlas-check (root font-directory &key scaled)
  (if (eq scaled t)
      (prog1 (glyph-atlas-check-one root font-directory t)
        (glyph-atlas-check-one root font-directory :single))
      (glyph-atlas-check-one root font-directory scaled)))

(defun glyph-atlas-check-one (root font-directory scaled)
  (let ((temporary (uiop:ensure-directory-pathname
                    (sb-posix:mkdtemp (merge-pathnames "ttest-glyph-atlas-XXXXXX" (uiop:temporary-directory))))))
    (unwind-protect
         (let* ((generated (glyph-atlas-build temporary font-directory :scaled scaled))
                (fingerprint (car (last (pathname-directory generated))))
                (expected (merge-pathnames (format nil "~A~A/" (if scaled "scaled/" "") fingerprint) root))
                (files (glyph-atlas-generated-files generated)))
           (unless (uiop:directory-exists-p expected) (error "No atlas for fingerprint ~A" fingerprint))
           (unless (equal files (glyph-atlas-generated-files expected)) (error "Atlas file set differs: ~A" expected))
           (dolist (file files)
             (unless (equalp (glyph-atlas-file-bytes (merge-pathnames file expected))
                             (glyph-atlas-file-bytes (merge-pathnames file generated)))
               (error "Atlas byte mismatch: ~A" (merge-pathnames file expected))))
           (glyph-atlas-check-review expected)
           expected)
      (when (uiop:directory-exists-p temporary)
        (uiop:delete-directory-tree temporary :validate t)))))
