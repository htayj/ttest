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

(defun glyph-atlas-build (root font-directory &key (load-flags *glyph-atlas-load-flags*))
  (let* ((profile (glyph-atlas-profile (glyph-atlas-fonts font-directory) :load-flags load-flags))
         (fingerprint (canonical-fingerprint profile))
         (directory (merge-pathnames (format nil "~A/" fingerprint) root))
         (manifest (merge-pathnames "atlas.lisp" directory))
         (font (merge-pathnames (getf profile :face) font-directory)))
    (ensure-directories-exist root)
    (sb-posix:mkdir directory #o755)
    (let ((entries
            (loop for codepoint in (getf profile :codepoints)
                  for hex = (format nil "~4,'0X" codepoint)
                  for name = (format nil "U+~A.pbm" hex)
                  for path = (merge-pathnames name directory)
                  for output = (glyph-raster-output (namestring font) (princ-to-string (getf profile :font-size))
                                                    (princ-to-string (getf profile :dpi))
                                                    (princ-to-string load-flags) hex (namestring path))
                  for metrics = (with-standard-io-syntax
                                  (let ((*read-eval* nil)) (read-from-string output)))
                  collect (list* :codepoint codepoint :file name :sha256 (media-sha256 path) metrics))))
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
                          (and (recognized-plist-p glyph '(:codepoint :chart :cell :verdict :sha256 :notes))
                               (eq :matches (getf glyph :verdict))
                               (eql (getf entry :codepoint) (getf glyph :codepoint))
                               (equal (getf entry :sha256) (getf glyph :sha256))
                               (getf glyph :cell) (getf glyph :notes)
                               (second (assoc (getf glyph :chart) (getf review :sources)))))
                        entries glyphs))
      (error "Missing, incomplete or stale atlas review: ~A" directory))))

(defun glyph-atlas-check (root font-directory)
  (let ((temporary (uiop:ensure-directory-pathname
                    (sb-posix:mkdtemp (merge-pathnames "ttest-glyph-atlas-XXXXXX" (uiop:temporary-directory))))))
    (unwind-protect
         (let* ((generated (glyph-atlas-build temporary font-directory))
                (fingerprint (car (last (pathname-directory generated))))
                (expected (merge-pathnames (format nil "~A/" fingerprint) root))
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
