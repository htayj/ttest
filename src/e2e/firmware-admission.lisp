(in-package #:ttest)

(defparameter *firmware-programs*
  '((:mame-ttest
     :argv ("/nix/store/fbrw6mf0bzg4kynp6p6ncjsf2v2d0041-mame-ttest-0-unstable-2026-11-15/bin/mame-ttest")
     :file "/nix/store/fbrw6mf0bzg4kynp6p6ncjsf2v2d0041-mame-ttest-0-unstable-2026-11-15/bin/mame-ttest"
     :store "/nix/store/fbrw6mf0bzg4kynp6p6ncjsf2v2d0041-mame-ttest-0-unstable-2026-11-15"
     :sha256 "6dba1d9c852bcd3598c850c66e6689d610bf30b815b416e8a58e7b261d5bdbae"
     :revision "a5bb8e9e5a75124df7ac2e9b980b0090f52da0a8" :version "0.289 (unknown)"
     :subject-program "mame-ttest"
     :synthetic nil :screen :raster :screen-script "scripts/mame-firmware-screen.lua"
     :identify ((:mame-vt52 . "1b2f4b")))))

(defparameter *firmware-routes*
  '((:mame-vt52 :subject "mame-vt52" :driver "vt52" :bios nil :slot "eia" :sets ("vt52")
     :config-files (("vt52.cfg" . "<?xml version=\"1.0\"?>
<mameconfig version=\"10\">
    <system name=\"vt52\">
        <input>
            <port tag=\":BAUD\" type=\"DIPSWITCH\" mask=\"15374\" defvalue=\"7182\" value=\"15372\" />
            <port tag=\":BAUD\" type=\"DIPSWITCH\" mask=\"1009\" defvalue=\"497\" value=\"753\" />
            <port tag=\":eia:null_modem:RS232_TXBAUD\" type=\"CONFIG\" mask=\"255\" defvalue=\"7\" value=\"5\" />
            <port tag=\":eia:null_modem:RS232_RXBAUD\" type=\"CONFIG\" mask=\"255\" defvalue=\"7\" value=\"5\" />
        </input>
    </system>
</mameconfig>
")))
    (:mame-vt240 :subject "mame-vt240" :driver "vt240" :bios "vt240" :slot "host" :sets ("vt240" "lk201" "upd7220")
     :config-files ())))

(defparameter *firmware-known-undumped*
  '(("vt240" ("23-351a1.e149" 32) ("23-352a1.e187" 32) ("23-369a1.e53" 32) ("23-370a1.e188" 32)
     ("23-994a9.e74" 512) ("23-087j5.e182.e183.jed" 4096))))

(defparameter *firmware-benign-stderr* '("Warning: osd_subst_env variable HOME not found."))

(defun firmware-program (name)
  (or (rest (assoc name *firmware-programs*)) (control-fail "No reviewed firmware program ~S" name)))

(defun firmware-route (adapter)
  (or (rest (assoc adapter *firmware-routes*)) (control-fail "No firmware route profile for ~S" adapter)))

(defun firmware-path-key (path)
  (let ((name (uiop:native-namestring path)))
    (if (uiop:string-suffix-p name "/") name (concatenate 'string name "/"))))

(defun firmware-linked-worktrees (root)
  (when (probe-file (merge-pathnames ".git" root))
    (multiple-value-bind (output error status)
        (uiop:run-program (list "git" "-C" (uiop:native-namestring root) "worktree" "list" "--porcelain")
                          :output :string :error-output :string :ignore-error-status t)
      (declare (ignore error))
      (unless (eql 0 status) (control-fail "Cannot list the linked worktrees of the checkout"))
      (loop for line in (uiop:split-string output :separator '(#\Newline))
            when (uiop:string-prefix-p "worktree " line)
              collect (subseq line 9)))))

(defun firmware-forbidden-roots (&key catalog-root work-root)
  (let ((root (system-root)))
    (remove-duplicates
     (remove nil (append (list (uiop:native-namestring root)
                               (uiop:native-namestring (merge-pathnames "results/" root))
                               (and catalog-root (uiop:native-namestring (uiop:ensure-directory-pathname catalog-root)))
                               (and catalog-root (uiop:native-namestring
                                                  (merge-pathnames "results/" (uiop:ensure-directory-pathname catalog-root))))
                               (and work-root (uiop:native-namestring (uiop:ensure-directory-pathname work-root))))
                         (firmware-linked-worktrees root)))
     :test #'equal)))

(defun firmware-existing-key (path)
  (firmware-path-key (or (probe-file (uiop:ensure-directory-pathname path)) path)))

(defun firmware-excluded-paths (forbidden-roots)
  (cons "/nix/store/" (mapcar #'firmware-existing-key forbidden-roots)))

(defvar *firmware-mountinfo* "/proc/self/mountinfo")

(defun firmware-path-trim (path)
  (let ((trimmed (string-right-trim "/" path)))
    (if (equal trimmed "") "/" trimmed)))

(defun firmware-path-within-p (path base)
  (or (equal path base) (equal base "/") (uiop:string-prefix-p (concatenate 'string base "/") path)))

(defun firmware-mount-unescape (text)
  (with-output-to-string (out)
    (loop with index = 0
          while (< index (length text))
          do (let ((char (char text index)))
               (if (and (char= char #\\) (<= (+ index 4) (length text))
                        (every (lambda (digit) (digit-char-p digit 8)) (subseq text (1+ index) (+ index 4))))
                   (progn (write-char (code-char (parse-integer text :start (1+ index) :end (+ index 4) :radix 8)) out)
                          (incf index 4))
                   (progn (write-char char out) (incf index)))))))

(defun firmware-mounts (&optional (file *firmware-mountinfo*))
  (let ((mounts (loop for line in (firmware-lines (uiop:read-file-string file))
                      for fields = (uiop:split-string line :separator " ")
                      unless (and (>= (length fields) 7) (member "-" (nthcdr 6 fields) :test #'equal)
                                  (uiop:string-prefix-p "/" (fourth fields)) (uiop:string-prefix-p "/" (fifth fields)))
                        do (control-fail "Unreadable mount table")
                      collect (list :device (third fields) :root (firmware-mount-unescape (fourth fields))
                                    :point (firmware-path-trim (firmware-mount-unescape (fifth fields)))))))
    (unless mounts (control-fail "Unreadable mount table"))
    mounts))

(defun firmware-mount-identities (path mounts)
  (let* ((candidates (remove-if-not (lambda (mount) (firmware-path-within-p path (getf mount :point))) mounts))
         (deepest (reduce #'max candidates :key (lambda (mount) (length (getf mount :point))) :initial-value -1)))
    (unless candidates (control-fail "No mount holds a firmware path"))
    (loop for mount in candidates
          for point = (getf mount :point)
          when (= deepest (length point))
            collect (let ((rest (if (equal point "/") path (subseq path (length point)))))
                      (cons (getf mount :device)
                            (firmware-path-trim (if (equal (getf mount :root) "/")
                                                    rest
                                                    (concatenate 'string (getf mount :root) rest))))))))

(defun firmware-mount-overlap-p (a b)
  (and (equal (car a) (car b))
       (or (firmware-path-within-p (cdr a) (cdr b)) (firmware-path-within-p (cdr b) (cdr a)))))

(defun firmware-check-mounts (input excluded)
  (let* ((mounts (firmware-mounts))
         (input (firmware-path-trim input))
         (identities (firmware-mount-identities input mounts)))
    (dolist (path excluded)
      (let* ((path (firmware-path-trim path))
             (others (firmware-mount-identities path mounts))
             (beneath (loop for mount in mounts
                            when (firmware-path-within-p (getf mount :point) path)
                              collect (cons (getf mount :device) (firmware-path-trim (getf mount :root))))))
        (when (some (lambda (identity) (some (lambda (other) (firmware-mount-overlap-p identity other)) others))
                    identities)
          (control-fail "Firmware input directory is a mounted view of an excluded location"))
        (when (some (lambda (identity) (some (lambda (source) (firmware-mount-overlap-p identity source)) beneath))
                    identities)
          (control-fail "Firmware input directory is mounted beneath an excluded location"))))
    (when (some (lambda (mount) (let ((point (getf mount :point)))
                                  (and (not (equal point input)) (firmware-path-within-p point input))))
                mounts)
      (control-fail "Firmware input directory contains a mount point"))
    t))

(defun firmware-input-snapshot (input-directory &key forbidden-roots)
  (unless (and (stringp input-directory) (plusp (length input-directory))
               (char= (char input-directory 0) #\/)
               (notany (lambda (char) (find char input-directory)) '(#\Null #\; #\Newline)))
    (control-fail "Expected one absolute firmware input directory"))
  (unless forbidden-roots (control-fail "Missing firmware input path exclusions"))
  (handler-case
      (let ((stat (sb-posix:lstat (string-right-trim "/" input-directory))))
        (unless (sb-posix:s-isdir (sb-posix:stat-mode stat)) (control-fail "Firmware input path is not a directory")))
    (sb-posix:syscall-error () (control-fail "Firmware input path is not a directory")))
  (handler-case
      (let* ((root (firmware-path-key (truename (uiop:ensure-directory-pathname input-directory))))
             (excluded (firmware-excluded-paths forbidden-roots))
             (uid (sb-posix:geteuid))
             (regular-files 0)
             (seen (make-hash-table :test #'equal)))
        (unless (equal root (firmware-path-key input-directory))
          (control-fail "Firmware input directory is an alias"))
        (when (some (lambda (path) (or (uiop:string-prefix-p path root) (uiop:string-prefix-p root path))) excluded)
          (control-fail "Firmware input directory overlaps an excluded location"))
        (firmware-check-mounts root excluded)
        (labels ((walk (path relative)
                   (let* ((stat (sb-posix:lstat path))
                          (mode (sb-posix:stat-mode stat))
                          (directory-p (sb-posix:s-isdir mode))
                          (file-id (list (sb-posix:stat-dev stat) (sb-posix:stat-ino stat))))
                     (when (sb-posix:s-islnk mode) (control-fail "Firmware input contains a symbolic link"))
                     (unless (and (= uid (sb-posix:stat-uid stat)) (zerop (logand #o022 mode)))
                       (control-fail "Firmware input is not privately controlled"))
                     (when (gethash file-id seen) (control-fail "Aliased firmware input"))
                     (setf (gethash file-id seen) t)
                     (unless (or directory-p (sb-posix:s-isreg mode))
                       (control-fail "Firmware input is not a directory or regular file"))
                     (unless (or directory-p (= 1 (sb-posix:stat-nlink stat)))
                       (control-fail "Firmware input is a hard link shared with another path"))
                     (unless directory-p (incf regular-files))
                     (cons (list relative (if directory-p :directory :file) file-id
                                 (sb-posix:stat-size stat) (sb-posix:stat-mtime stat) (sb-posix:stat-ctime stat))
                           (when directory-p
                             (loop for name in (sort (directory-entry-names path) #'string<)
                                   append (walk (concatenate 'string path "/" name)
                                                (if (equal relative "") name (concatenate 'string relative "/" name)))))))))
          (let ((entries (walk (string-right-trim "/" root) "")))
            (when (zerop regular-files) (control-fail "No firmware input files"))
            (list :input-directory root :entries entries))))
    ((or file-error sb-posix:syscall-error) () (control-fail "Cannot inspect firmware input paths"))))

(defun firmware-program-argv (program)
  (copy-list (getf program :argv)))

(defun firmware-audit-argv (program rompath set)
  (append (firmware-program-argv program) (list "-noreadconfig" "-rompath" (string-right-trim "/" rompath) "-verifyroms" set)))

(defun firmware-manifest-argv (program driver)
  (append (firmware-program-argv program) (list "-noreadconfig" "-listroms" driver)))

(defun firmware-launch-arguments (route rompath vault port)
  (let ((v (string-right-trim "/" vault)))
    (append (list (getf route :driver))
            (when (getf route :bios) (list "-bios" (getf route :bios)))
            (list "-noreadconfig" "-rompath" (string-right-trim "/" rompath)
                  "-homepath" (concatenate 'string v "/home")
                  "-cfg_directory" (concatenate 'string v "/cfg")
                  "-nvram_directory" (concatenate 'string v "/nvram")
                  "-input_directory" (concatenate 'string v "/input")
                  "-state_directory" (concatenate 'string v "/state")
                  "-snapshot_directory" (concatenate 'string v "/snap")
                  "-diff_directory" (concatenate 'string v "/diff")
                  "-comment_directory" (concatenate 'string v "/comment")
                  (concatenate 'string "-" (getf route :slot)) "null_modem"
                  "-bitb" (format nil "socket.127.0.0.1:~D" port)
                  "-video" "none" "-sound" "none" "-skip_gameinfo"))))

(defun firmware-screen-arguments (program)
  (let ((script (getf program :screen-script)))
    (when script
      (list "-autoboot_script" (uiop:native-namestring (merge-pathnames script (system-root)))))))

(defun firmware-launch-argv (program route rompath vault port)
  (append (firmware-program-argv program) (firmware-launch-arguments route rompath vault port)
          (firmware-screen-arguments program)))

(defun firmware-lines (text)
  (let ((lines (uiop:split-string text :separator '(#\Newline))))
    (if (and lines (equal "" (car (last lines)))) (butlast lines) lines)))

(defun firmware-undumped-line (set name size)
  (format nil "~12A: ~A (~D bytes) - NOT FOUND - NO GOOD DUMP KNOWN" set name size))

(defun firmware-audit-verdict (set stdout stderr exit)
  (flet ((hold (reason) (return-from firmware-audit-verdict (values :hold reason))))
    (unless (every (lambda (line) (member line *firmware-benign-stderr* :test #'equal)) (firmware-lines stderr))
      (hold :unexpected-stderr))
    (unless (eql 0 exit) (hold :failed-exit))
    (let* ((lines (firmware-lines stdout))
           (summary (and (>= (length lines) 2) (last lines 2)))
           (detail (and summary (butlast lines 2))))
      (unless (and summary (equal (second summary) "1 romsets found, 1 were OK."))
        (hold :unrecognized-summary))
      (cond ((equal (first summary) (format nil "romset ~A is good" set))
             (if detail (hold :unexpected-detail) (values :good nil)))
            ((equal (first summary) (format nil "romset ~A is best available" set))
             (let ((known (mapcar (lambda (entry) (firmware-undumped-line set (first entry) (second entry)))
                                  (rest (assoc set *firmware-known-undumped* :test #'equal)))))
               (if (and known (= (length detail) (length known) (length (remove-duplicates detail :test #'equal)))
                        (null (set-exclusive-or detail known :test #'equal)))
                   (values :best-available :known-undumped)
                   (hold :unaccepted-best-available))))
            (t (hold :unrecognized-verdict))))))

(defun firmware-audit-coverage (route records)
  (let ((required (getf route :sets)))
    (unless (and (= (length records) (length required))
                 (every (lambda (set) (= 1 (count set records :key (lambda (r) (getf r :set)) :test #'equal))) required))
      (control-fail "Firmware audit does not cover exactly the required sets"))
    (dolist (record records)
      (unless (or (member (getf record :verdict) '(:good :best-available))
                  (and (eq :covered-by-machine (getf record :verdict))
                       (not (equal (getf record :set) (getf route :driver)))
                       (equal (getf record :covered-by) (getf route :driver))))
        (control-fail "Firmware set ~A did not pass its audit (~(~A~))" (getf record :set) (getf record :reason))))
    (mapcar (lambda (set) (let ((record (find set records :key (lambda (r) (getf r :set)) :test #'equal)))
                            (list set (getf record :verdict) (getf record :limitation))))
            required)))

(defun firmware-run-captured (argv environment)
  (handler-case (uiop:run-program (append (list "env" "-i") environment argv)
                                  :input nil :output :string :error-output :string :ignore-error-status t
                                  :external-format :latin-1)
    (error () (control-fail "Cannot run the firmware program"))))

(defun firmware-audit-environment (home)
  (list (concatenate 'string "HOME=" (uiop:native-namestring home)) "LC_ALL=C" "LANG=C"))

(defun firmware-octets-sha256 (text)
  (sha256-octets (sb-ext:string-to-octets text :external-format :latin-1)))

(defun firmware-parent-members (program sets rompath environment)
  (let ((listings
          (loop for set in sets collect
            (multiple-value-bind (stdout stderr exit)
                (firmware-run-captured (firmware-manifest-argv program set) environment)
              (unless (and (eql 0 exit) (not (find #\Null stdout))
                           (every (lambda (line) (member line *firmware-benign-stderr* :test #'equal)) (firmware-lines stderr)))
                (control-fail "Cannot establish firmware manifest for ~A" set))
              stdout))))
    (multiple-value-bind (out err status)
        (uiop:run-program (append (list *serve-python* "-I" "-B"
                                        (namestring (merge-pathnames "scripts/mame-firmware-coverage.py" (system-root))) rompath)
                                  sets)
                          :input (make-string-input-stream (with-output-to-string (stream)
                                                             (loop for (listing . more) on listings
                                                                   do (write-string listing stream)
                                                                   when more do (write-char #\Null stream))))
                          :output :string :error-output :string :ignore-error-status t)
      (let ((covered (firmware-lines out)))
        (unless (and (eql 0 status) (equal err "") (subsetp covered (rest sets) :test #'equal))
          (control-fail "Firmware inventory does not match the required sets' manifests"))
        covered))))

(defun firmware-absent-verdict-p (set stdout stderr exit)
  (and (eql 2 exit) (equal stdout "")
       (equal (remove-if (lambda (line) (member line *firmware-benign-stderr* :test #'equal)) (firmware-lines stderr))
              (list (format nil "romset \"~A\" not found!" set)))))

(defun firmware-audit-sets (program route rompath home)
  (let* ((sets (getf route :sets)) (environment (firmware-audit-environment home))
         (covered (and (rest sets) (firmware-parent-members program sets rompath environment))))
    (loop for set in sets collect
      (multiple-value-bind (stdout stderr exit)
          (firmware-run-captured (firmware-audit-argv program rompath set) environment)
        (multiple-value-bind (verdict reason) (firmware-audit-verdict set stdout stderr exit)
          (when (and (member set covered :test #'equal) (firmware-absent-verdict-p set stdout stderr exit))
            (setf verdict :covered-by-machine reason nil))
          (list :set set :exit exit :verdict verdict
                :covered-by (when (eq verdict :covered-by-machine) (getf route :driver))
                :limitation (when (eq verdict :best-available) reason)
                :reason (when (eq verdict :hold) reason)
                :stdout-sha256 (firmware-octets-sha256 stdout)
                :stderr-sha256 (firmware-octets-sha256 stderr)))))))

(defun firmware-print-manifest (program route home)
  (multiple-value-bind (stdout stderr exit)
      (firmware-run-captured (firmware-manifest-argv program (getf route :driver)) (firmware-audit-environment home))
    (declare (ignore stderr))
    (format *error-output* "Firmware files the ~A driver expects (~A -listroms, exit ~D):~%~A"
            (getf route :driver) (file-namestring (getf program :file)) exit stdout)
    (finish-output *error-output*)))

(defun firmware-refuse (program route home format-control &rest arguments)
  (ignore-errors (firmware-print-manifest program route home))
  (apply #'control-fail format-control arguments))

(defun firmware-check-program (program)
  (let ((file (getf program :file)))
    (unless (and (stringp file) (uiop:absolute-pathname-p file) (probe-file file)
                 (equal (getf program :sha256) (e2e-sha256-file file)))
      (control-fail "Firmware program is absent or differs from its reviewed pin"))
    (unless (or (getf program :synthetic) (uiop:string-prefix-p "/nix/store/" file))
      (control-fail "Reviewed firmware program is not store pinned"))
    t))

(defun firmware-plist-alist (plist)
  (when (and (proper-list-p plist) (evenp (length plist)))
    (let ((alist (loop for (key value) on plist by #'cddr collect (cons key value))))
      (when (and (every #'keywordp (mapcar #'car alist))
                 (= (length alist) (length (remove-duplicates alist :key #'car))))
        (sort alist #'string< :key (lambda (entry) (symbol-name (car entry))))))))

(defun firmware-config-equal (a b)
  (let ((left (firmware-plist-alist a)) (right (firmware-plist-alist b)))
    (and left (equal left right))))

(defun firmware-subject-binding (adapter subject)
  (let* ((route (firmware-route adapter))
         (config (subject-config subject))
         (id (catalog-id (subject-id subject)))
         (name (getf config :firmware-program :mame-ttest))
         (program (firmware-program name)))
    (unless (and (equal (getf config :driver) (getf route :driver))
                 (equal (getf config :slot) (getf route :slot))
                 (equal (getf config :bios) (getf route :bios)))
      (control-fail "Subject ~A does not bind the reviewed ~(~A~) driver, BIOS and slot" (subject-id subject) adapter))
    (if (getf program :synthetic)
        (unless (and (stringp (getf program :subject)) (equal id (getf program :subject))
                     (firmware-config-equal config (getf program :subject-config))
                     (notany (lambda (entry) (equal id (getf (rest entry) :subject))) *firmware-routes*))
          (control-fail "Synthetic firmware program ~(~A~) is confined to its authored fixture subject; ~A is not it"
                        name id))
        (unless (equal id (getf route :subject))
          (control-fail "Subject ~A does not bind the reviewed ~(~A~) route" id adapter)))
    (values name program route)))

(defun firmware-subject-program-p (adapter subject)
  (let ((program (nth-value 1 (firmware-subject-binding adapter subject))))
    (and (stringp (getf program :subject-program))
         (equal (subject-program subject) (getf program :subject-program))
         (firmware-check-program program))))

(defun firmware-bind (adapter subject rompath &key home catalog-root work-root)
  (multiple-value-bind (name program route) (firmware-subject-binding adapter subject)
    (firmware-check-program program)
    (let ((forbidden (firmware-forbidden-roots :catalog-root catalog-root :work-root work-root)))
      (flet ((snapshot ()
               (handler-case (firmware-input-snapshot rompath :forbidden-roots forbidden)
                 (protocol-error (condition)
                   (firmware-refuse program route home "Firmware input refused: ~A" condition)))))
        (unless (and (stringp rompath) (plusp (length rompath)))
          (firmware-refuse program route home
                           "TTEST_MAME_ROMPATH is not set; point it at a private directory of ROM sets outside every checkout"))
        (let* ((before (snapshot))
               (records (firmware-audit-sets program route (getf before :input-directory) home))
               (after (snapshot)))
          (unless (equal before after) (control-fail "Firmware inputs changed during their audit"))
          (let ((verdicts (handler-case (firmware-audit-coverage route records)
                            (protocol-error (condition)
                              (firmware-refuse program route home "Firmware audit refused: ~A" condition)))))
            (list :program name :file (getf program :file) :sha256 (getf program :sha256)
                  :revision (getf program :revision) :synthetic (getf program :synthetic)
                  :route adapter :driver (getf route :driver) :bios (getf route :bios) :slot (getf route :slot)
                  :sets (copy-list (getf route :sets)) :verdicts verdicts
                  :input-directory (getf after :input-directory) :entries (getf after :entries)
                  :excluded (mapcar #'firmware-path-trim (firmware-excluded-paths forbidden))
                  :audit records)))))))

(defun firmware-binding-public (binding)
  (list :program (getf binding :program) :file (getf binding :file) :sha256 (getf binding :sha256)
        :revision (getf binding :revision) :synthetic (getf binding :synthetic)
        :driver (getf binding :driver) :bios (getf binding :bios) :slot (getf binding :slot)
        :sets (copy-list (getf binding :sets)) :verdicts (copy-tree (getf binding :verdicts))
        :binding-sha256 (e2e-data-hash (list (getf binding :input-directory) (getf binding :entries)
                                             (getf binding :audit)))))

(defun firmware-recheck (binding &key catalog-root work-root)
  (firmware-check-program (firmware-program (getf binding :program)))
  (unless (equal (list :input-directory (getf binding :input-directory) :entries (getf binding :entries))
                 (firmware-input-snapshot (getf binding :input-directory)
                                          :forbidden-roots (firmware-forbidden-roots :catalog-root catalog-root
                                                                                     :work-root work-root)))
    (control-fail "Audited firmware inputs changed before launch"))
  t)
