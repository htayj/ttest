(require :asdf)
(asdf:load-asd (merge-pathnames "../ttest.asd" *load-truename*))
(asdf:load-system :ttest)
(asdf:load-system :ironclad)
(unless (fboundp 'ttest::unicode-scalar-width)
  (load (merge-pathnames "../src/unicode-width.lisp" *load-truename*)))

(in-package #:ttest)

(defun unicode-width-candidates (&optional (tables (default-unicode-width-tables)))
  (let ((scalars (make-hash-table)) (sequences '()))
    (labels ((add (code category)
               (when (unicode-scalar-p code)
                 (pushnew category (gethash code scalars) :test #'equal)))
             (sequence-case (category &rest codes)
               (push (list codes (list category)) sequences)))
      (loop for code from 32 to 126 do (add code "ASCII"))
      (loop for property in '("EAW:W" "EAW:F" "EAW:A" "EAW:Na" "EAW:N" "EAW:H"
                              "GC:Mn" "GC:Me" "GC:Mc" "GC:Cf" "Default_Ignorable_Code_Point"
                              "Emoji_Modifier" "Emoji_Modifier_Base" "ISC:Virama" "ISC:Consonant" "Age:18.0")
            for boundaries = (remove-duplicates
                               (loop for range across (gethash property (unicode-width-tables-properties tables))
                                     append (list (car range) (cdr range))))
            for ranked = (sort
                           (loop for code in boundaries
                                 when (unicode-scalar-p code)
                                   collect (cons code
                                     (ironclad:byte-array-to-hex-string
                                       (ironclad:digest-sequence :sha256
                                         (map '(vector (unsigned-byte 8)) #'char-code
                                              (format nil "~A|~A|~D" +unicode-width-version+ property code))))))
                           #'string< :key #'cdr)
            do (loop for (code . hash) in ranked for n below 12 do (add code property)))
      (dolist (code '(#x1f6d9 #x1fa8b #x1fa8c #x1fa8d #x1facc #x1fadd #x1faeb #x1faf9 #x1fafa))
        (add code "Emoji-18.0"))
      (dolist (code '(0 1 31 127 128 159 160 173 #x61c #x115f #x1160 #x11ff #xd7b0 #xd7ff
                      #x200c #x200d #x200e #x200f #x2028 #x2029 #x202a #x202e #x2066 #x2069 #x206a #x206f
                      #xfe0e #xfe0f #xfeff #x1f1e6 #x1f1ff #x1f3fb #x1f3ff #x1fae8 #x1f6d8))
        (add code "boundary"))
      (sequence-case "base-mark" #x61 #x301)
      (sequence-case "multiple-marks" #x61 #x301 #x308)
      (sequence-case "isolated-mark" #x301)
      (dolist (base '(#x41 #x2764 #x231a #x263a #x1f600))
        (dolist (selector '(#xfe0e #xfe0f)) (sequence-case "variation" base selector)))
      (loop for n from 1 to 4 do
        (push (list (loop for i below n collect (+ #x1f1e6 i)) '("regional-indicator")) sequences))
      (sequence-case "modifier" #x1f44d #x1f3fb)
      (sequence-case "modifier-without-base" #x41 #x1f3fb)
      (sequence-case "emoji-zwj" #x1f469 #x200d #x1f4bb)
      (sequence-case "nonemoji-zwj" #x61 #x200d #x62)
      (sequence-case "hangul" #x1100 #x1161 #x11a8)
      (dolist (codes '((#x915 #x94d #x937) (#x915 #x93c #x94d #x200d #x937)
                       (#x915 #x93e) (#x915 #x93c #x93e) (#xb95 #xbcd #xb95)
                       (#xc95 #xccd #xc95) (#xd9a #xdca #xd9a) (#x915 #x94d #x200c #x937)))
        (push (list codes '("indic")) sequences))
      (let ((candidates
              (append (loop for code being the hash-keys of scalars using (hash-value categories)
                            collect (list (list code) (sort (copy-list categories) #'string<)))
                      sequences)))
        (sort (remove-duplicates candidates :test #'equal :key #'first)
              (lambda (a b)
                (loop for x in (first a) for y in (first b)
                      when (/= x y) return (< x y)
                      finally (return (< (length (first a)) (length (first b)))))))))))

(defun write-unicode-width-samples (path &optional (tables (default-unicode-width-tables)))
  (let* ((candidates (unicode-width-candidates tables))
         (manifest (with-open-file (in (merge-pathnames "manifest.lisp" (unicode-width-tables-root tables)))
                     (let ((*read-eval* nil)) (read in)))))
    (assert (<= (count-if (lambda (entry) (= 1 (length (first entry)))) candidates) 384))
    (assert (<= (length candidates) 512))
    (ensure-directories-exist path)
    (with-open-file (out path :direction :output :if-exists :supersede :external-format :utf-8)
      (let ((*print-pretty* nil) (*print-case* :downcase) (*print-base* 10))
        (write (list :schema 1 :profile :core-18 :unicode +unicode-width-version+
                     :generator +unicode-width-generator-version+ :spec +unicode-width-spec-revision+
                     :ucd-files (getf manifest :files) :candidate-count (length candidates)
                     :scalar-count (count-if (lambda (entry) (= 1 (length (first entry)))) candidates)
                     :sequence-count (count-if (lambda (entry) (> (length (first entry)) 1)) candidates)
                     :oracle-only-count (count-if (lambda (entry) (eq :oracle-only (unicode-emission-policy (first entry) tables))) candidates)
                     :selection '(:boundary-quota 12 :ranking :sha256 :input "version|property|decimal-codepoint")
                     :excluded-families '((:leading-virama :oracle-source-discrepancy))) :stream out)
        (terpri out)
        (dolist (entry candidates)
          (destructuring-bind (codes categories) entry
            (multiple-value-bind (emission reason) (unicode-emission-policy codes tables)
              (write (list :id (if (equal codes '(#x61 #x301)) :latin-combining-acute
                                  (intern (format nil "U~{~6,'0X~^-~}" codes) :keyword))
                           :codepoints codes :categories categories
                           :expected (unicode-string-width codes tables)
                           :emission emission :reason reason) :stream out)
              (terpri out))))))))

(when (uiop:command-line-arguments)
  (write-unicode-width-samples (first (uiop:command-line-arguments))))
