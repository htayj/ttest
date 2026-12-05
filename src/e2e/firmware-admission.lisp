(in-package #:ttest)

(defun firmware-path-key (path)
  (let ((name (uiop:native-namestring path)))
    (if (uiop:string-suffix-p name "/") name (concatenate 'string name "/"))))

(defun firmware-input-snapshot (input-directory &key program pin driver bios slot forbidden-roots)
  "Capture private launch identity before the audit. FORBIDDEN-ROOTS must cover
all checkouts, linked worktrees, results and job state; the Nix store is always
excluded. The complete input search tree is inventoried, not the driver manifest."
  (unless (and (stringp program) (plusp (length program)) (char= (char program 0) #\/)
               (not (find #\Null program))
               (stringp pin) (plusp (length pin))
               (every #'control-basename-p (list driver bios slot)))
    (control-fail "Missing or invalid firmware launch identity"))
  (unless (and (stringp input-directory) (plusp (length input-directory))
               (char= (char input-directory 0) #\/)
               (notany (lambda (char) (find char input-directory)) '(#\Null #\;)))
    (control-fail "Expected one absolute firmware input directory"))
  (unless forbidden-roots (control-fail "Missing firmware input path exclusions"))
  (handler-case
      (let* ((root (firmware-path-key (truename (uiop:ensure-directory-pathname input-directory))))
             (excluded (cons "/nix/store/"
                             (loop for path in forbidden-roots collect
                               (firmware-path-key (truename (uiop:ensure-directory-pathname path))))))
             (uid (sb-posix:geteuid))
             (regular-files 0)
             (seen (make-hash-table :test #'equal)))
        (unless (equal root (firmware-path-key input-directory))
          (control-fail "Firmware input directory is an alias"))
        (when (some (lambda (path) (or (uiop:string-prefix-p path root)
                                      (uiop:string-prefix-p root path)))
                    excluded)
          (control-fail "Firmware input directory overlaps an excluded location"))
        (labels ((walk (path relative)
                   (let* ((stat (sb-posix:lstat path))
                          (mode (sb-posix:stat-mode stat))
                          (directory-p (sb-posix:s-isdir mode))
                          (file-id (list (sb-posix:stat-dev stat) (sb-posix:stat-ino stat))))
                     (unless (and (= uid (sb-posix:stat-uid stat))
                                  (zerop (logand #o022 mode)))
                       (control-fail "Firmware input is not privately controlled"))
                     (when (gethash file-id seen) (control-fail "Aliased firmware input"))
                     (setf (gethash file-id seen) t)
                     (unless (or directory-p
                                 (and (plusp (length relative)) (sb-posix:s-isreg mode)
                                      (= 1 (sb-posix:stat-nlink stat))))
                       (control-fail "Firmware input is not a directory or single-link regular file"))
                     (unless directory-p (incf regular-files))
                     (cons (list relative (if directory-p :directory :file) file-id
                                 (sb-posix:stat-size stat) (sb-posix:stat-mtime stat) (sb-posix:stat-ctime stat))
                           (when directory-p
                             (loop for name in (sort (directory-entry-names path) #'string<)
                                   append (walk (concatenate 'string path "/" name)
                                                (if (equal relative "") name
                                                    (concatenate 'string relative "/" name)))))))))
          (let ((entries (walk (string-right-trim "/" root) "")))
            (when (zerop regular-files) (control-fail "No firmware input files"))
            (list :program (copy-seq program) :pin (copy-seq pin) :driver (copy-seq driver)
                  :bios (copy-seq bios) :slot (copy-seq slot) :input-directory root :entries entries))))
    ((or file-error sb-posix:syscall-error) () (control-fail "Cannot inspect firmware input paths"))))

(defun validate-firmware-audit (audited-inputs operation exit-code verdict input-directory &rest identity)
  "Recheck the pre-audit snapshot after a trusted set audit and before each launch.
The caller owns audit execution, verdict interpretation and private retention.
This check reads no input bytes and returns no publication record."
  (unless (and (eq operation :verifyroms) (eql exit-code 0) audited-inputs
               (stringp verdict) (plusp (length (string-trim '(#\Space #\Tab #\Newline #\Return) verdict))))
    (control-fail "Successful firmware set audit required"))
  (unless (equal audited-inputs (apply #'firmware-input-snapshot input-directory identity))
    (control-fail "Audited firmware input identity does not match"))
  t)
