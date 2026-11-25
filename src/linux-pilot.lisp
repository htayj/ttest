(in-package #:ttest)

(defparameter *linux-pilot-manifest*
  '(("pilot/linux-vt/bracketed-paste"
     :marker-cpr-before :tioclinux-on :paste-bytes-on :decrqm-on
     :tioclinux-off :paste-bytes-off :decrqm-off :marker-cpr-after)
    ("pilot/linux-vt/alternate-screen"
     :marker-cpr-before :main-grid-and-cursor :alternate-on-entry :alternate-after-write
     :main-grid-and-cursor-after-return :marker-cpr-after)
    ("pilot/linux-vt/colon-colour"
     :marker-cpr-before :calibrated-palette :default-attributes-and-pixels
     :unknown-attributes-and-pixels :semicolon-fg :colon-fg :semicolon-bg :colon-bg
     :marker-cpr-after)))

(defun linux-pilot-release-p (release)
  (and (control-basename-p release)
       (destructuring-bind (&optional major minor patch &rest tail)
           (uiop:split-string release :separator ".")
         (and patch (not tail)
              (member (list major minor) '(("5" "15") ("6" "15") ("6" "16") ("6" "17")
                                           ("6" "18") ("7" "0") ("7" "1")) :test #'equal)
              (or (equal patch "0")
                  (and (equal major "5") (plusp (length patch))
                       (char/= #\0 (char patch 0))
                       (every #'digit-char-p patch)))))))

(defun resolve-linux-pilot-case (image case-id)
  (check-plist image '(:kernel-release :image-sha256 :config-sha256) nil image)
  (unless (and (linux-pilot-release-p (getf image :kernel-release))
               (every (lambda (key) (sha256-string-p (getf image key)))
                      '(:image-sha256 :config-sha256)))
    (data-fail nil image "invalid Linux pilot image identity"))
  (or (copy-list (assoc case-id *linux-pilot-manifest* :test #'equal))
      (data-fail nil case-id "unknown Linux pilot discriminator")))

(defun validate-linux-pilot-receipt (form file)
  (let ((fields (data-form-plist form "LINUX-PILOT-RECEIPT" file)))
    (check-plist fields '(:schema :image :case :generation :replay :observations) file form)
    (unless (and (eql 1 (getf fields :schema)) (control-basename-p (getf fields :generation))
                 (member (getf fields :replay) '(1 2)))
      (data-fail file form "invalid Linux pilot receipt version, generation or replay"))
    (let ((keys (rest (resolve-linux-pilot-case (getf fields :image) (getf fields :case))))
          (observations (getf fields :observations)))
      (check-plist observations keys file form)
      (require-keys observations keys file form))
    fields))

(defun read-linux-pilot-receipt (file)
  (let ((forms (read-data-file file)))
    (unless (= 1 (length forms)) (data-fail file nil "expected one Linux pilot receipt"))
    (validate-linux-pilot-receipt (first forms) file)))

(defun write-linux-pilot-receipt (directory image case-id generation replay observations)
  (let* ((root (truename (uiop:ensure-directory-pathname directory)))
         (form (list :linux-pilot-receipt :schema 1 :image image :case case-id
                     :generation generation :replay replay :observations observations)))
    (when (member "results" (pathname-directory root) :test #'equal)
      (data-fail root nil "pilot receipts must be written outside results/"))
    (validate-linux-pilot-receipt form root)
    (write-data-forms (list form) (merge-pathnames (format nil "~A.lisp" generation) root)
                      :if-exists :error)))
