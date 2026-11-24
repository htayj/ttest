(in-package #:ttest)

(defparameter *common-term-engine-attribute* "packages.x86_64-linux.common-term-engine.outPath")
(defparameter *common-term-engine-line-limit* (* 4 1024 1024))
(defparameter *common-term-maintainer-disclosure* "The same person owns and maintains ttest and common-term.")
(defvar *locked-engine-packages* (make-hash-table :test 'equal))

(defparameter *common-term-engine-disclosure*
  "These results come from common-term's terminal engine, run by ttest in a separate process without common-term's window, keyboard handling, font or renderer. They are a development aid, not results for the common-term terminal application, and they never stand in for, upgrade or vote for its results.")

(defclass common-term-engine-transport ()
  ((rows :initarg :rows :initform 24 :reader engine-rows)
   (cols :initarg :cols :initform 80 :reader engine-cols)
   (source :initarg :source :initform nil :reader engine-source)
   (locked-package :initarg :locked-package :initform nil :reader engine-locked-package-directory)
   (lock-root :initarg :lock-root :initform nil :reader engine-lock-root)
   (cache :initarg :cache :initform nil :reader engine-cache)
   (log :initarg :log :initform nil :reader engine-log)
   (dev :initarg :dev :initform nil :reader engine-dev-p)
   (startup-timeout :initarg :startup-timeout :initform 30 :reader engine-startup-timeout)
   (request-timeout :initarg :request-timeout :initform 30 :reader engine-request-timeout)
   (process :initform nil :accessor engine-process)
   (replies :initform '() :accessor engine-replies-reversed)
   (provenance :initform nil :accessor engine-provenance)))

(defmethod transport-provenance ((transport common-term-engine-transport))
  (engine-provenance transport))

(defun octets-hex (octets)
  (with-output-to-string (stream)
    (loop for octet across octets do (format stream "~(~2,'0X~)" octet))))

(defun hex-octets (text)
  (unless (and (evenp (length text)) (every (lambda (char) (digit-char-p char 16)) text))
    (error 'protocol-error :message (format nil "the engine sent malformed hex ~S" text)))
  (let ((octets (make-array (floor (length text) 2) :element-type '(unsigned-byte 8))))
    (dotimes (index (length octets) octets)
      (setf (aref octets index)
            (parse-integer text :start (* 2 index) :end (+ 2 (* 2 index)) :radix 16)))))

(defun hex-text (text)
  (handler-case (sb-ext:octets-to-string (hex-octets text) :external-format :utf-8)
    (sb-int:character-decoding-error ()
      (error 'protocol-error :message (format nil "the engine sent invalid UTF-8 ~S" text)))))

(defun nix-locked-output-path (root attribute)
  (multiple-value-bind (output error-output status)
      (handler-case
          (uiop:run-program (list "nix" "--extra-experimental-features" "nix-command flakes"
                                  "eval" "--offline" "--raw" "--no-write-lock-file"
                                  (format nil "~A#~A" (uiop:native-namestring (uiop:ensure-directory-pathname root))
                                          attribute))
                            :output :string :error-output :string :ignore-error-status t)
        (error (condition)
          (transport-failure "Cannot evaluate locked output ~A: ~A" attribute condition)))
    (let ((path (string-trim '(#\Newline #\Space) (or output ""))))
      (unless (and (eql 0 status) (uiop:string-prefix-p "/nix/store/" path)
                   (notany (lambda (char) (member char '(#\Newline #\Space))) path))
        (transport-failure "Cannot evaluate ~A from ~A's locked inputs: ~A" attribute
                           (uiop:native-namestring root) (string-trim '(#\Newline #\Space) (or error-output ""))))
      path)))

(defun nix-engine-out-path (root)
  (nix-locked-output-path root *common-term-engine-attribute*))

(defun locked-engine-package (root)
  (let* ((key (namestring (uiop:ensure-directory-pathname root)))
         (path (or (gethash key *locked-engine-packages*)
                   (setf (gethash key *locked-engine-packages*) (nix-engine-out-path root))))
         (directory (uiop:ensure-directory-pathname path))
         (found (probe-file directory)))
    (unless found
      (transport-failure "~A, the common-term engine package selected by ~Aflake.lock, is not built; run nix build .#common-term-engine (or enter nix develop)"
                         path key))
    (unless (equal (namestring found) (namestring directory))
      (transport-failure "~A, the locked common-term engine package, resolves to ~A" path (namestring found)))
    directory))

(defun engine-package (transport)
  (if (engine-locked-package-directory transport)
      (uiop:ensure-directory-pathname (engine-locked-package-directory transport))
      (locked-engine-package (or (engine-lock-root transport) (system-root)))))

(defun engine-json-field (object &rest path)
  (loop for key in path
        do (setf object (and (hash-table-p object) (gethash key object))))
  object)

(defun engine-package-provenance (package)
  (let ((file (merge-pathnames "share/common-term-engine/provenance.json" package)))
    (unless (probe-file file)
      (transport-failure "~A has no share/common-term-engine/provenance.json" (namestring package)))
    (handler-case (com.inuoe.jzon:parse file)
      (error (condition)
        (transport-failure "Cannot read ~A: ~A" (namestring file) condition)))))

(defun locked-common-term (root)
  (let* ((file (merge-pathnames "flake.lock" root))
         (lock (and (probe-file file) (com.inuoe.jzon:parse file)))
         (node-name (engine-json-field lock "nodes" (engine-json-field lock "root") "inputs" "common-term"))
         (locked (and (stringp node-name) (engine-json-field lock "nodes" node-name "locked"))))
    (unless (hash-table-p locked)
      (transport-failure "~A does not lock a common-term input" (namestring file)))
    locked))

(defun engine-pin-mismatches (provenance locked)
  (loop for key in '("rev" "narHash" "lastModified")
        for built = (engine-json-field provenance "source" key)
        for pinned = (gethash key locked)
        unless (and built (equal built pinned))
          collect (format nil "~A ~A, but flake.lock pins ~A" key built pinned)))

(defun check-engine-package (provenance locked)
  (let ((mismatches (engine-pin-mismatches provenance locked)))
    (when mismatches
      (transport-failure "The common-term engine package was not built from the pinned source: ~{~A~^; ~}"
                         mismatches)))
  (unless (eql *common-term-engine-protocol* (engine-json-field provenance "engine" "protocol"))
    (transport-failure "The common-term engine package speaks protocol ~A, not ~D"
                       (engine-json-field provenance "engine" "protocol") *common-term-engine-protocol*)))

(defun engine-checkout-directory (source)
  (let ((directory (probe-file (uiop:ensure-directory-pathname source))))
    (unless (and directory (probe-file (merge-pathnames "scripts/bootstrap.lisp" directory)))
      (transport-failure "~A is not a common-term checkout (no scripts/bootstrap.lisp)" (namestring source)))
    directory))

(defun engine-cache-directory (transport)
  (uiop:ensure-directory-pathname
   (or (engine-cache transport)
       (transport-failure "A checkout engine needs a scratch directory for its compile cache"))))

(defun engine-command (transport package provenance)
  (if (engine-source transport)
      (list (format nil "~A/bin/sbcl" (engine-json-field provenance "runtime" "deps"))
            "--noinform" "--disable-ldb" "--lose-on-corruption" "--end-runtime-options"
            "--no-userinit" "--no-sysinit" "--non-interactive"
            "--load" (namestring (merge-pathnames "share/common-term-engine/child.lisp" package))
            "--eval" (format nil "(ttest-engine-child:main ~S)"
                             (namestring (engine-checkout-directory (engine-source transport)))))
      (list (namestring (merge-pathnames "bin/common-term-engine" package)))))

(defun directory-entry-names (directory)
  (let ((handle (sb-posix:opendir directory)))
    (unwind-protect
         (loop for entry = (sb-posix:readdir handle)
               until (sb-alien:null-alien entry)
               for name = (sb-posix:dirent-name entry)
               unless (member name '("." "..") :test #'string=) collect name)
      (sb-posix:closedir handle))))

(defun check-owned-scratch-tree (directory)
  (let ((uid (sb-posix:getuid)))
    (labels ((refuse (path why)
               (transport-failure "The scratch directory ~A cannot be reused: ~A ~A" (uiop:native-namestring directory) path why))
             (walk (path)
               (let* ((stat (handler-case (sb-posix:lstat path)
                              (sb-posix:syscall-error () (refuse path "disappeared while it was checked"))))
                      (mode (sb-posix:stat-mode stat)))
                 (unless (= uid (sb-posix:stat-uid stat))
                   (refuse path "is owned by another user"))
                 (cond ((sb-posix:s-isdir mode)
                        (dolist (name (directory-entry-names path))
                          (walk (concatenate 'string path "/" name))))
                       ((not (sb-posix:s-isreg mode))
                        (refuse path "is a link or special file, so later writes could leave the scratch directory"))))))
      (walk (string-right-trim "/" (uiop:native-namestring directory)))
      directory)))

(defun engine-environment (transport)
  (if (engine-source transport)
      (let ((scratch (engine-cache-directory transport)))
        (ensure-directories-exist (merge-pathnames "home/" scratch))
        (ensure-directories-exist (merge-pathnames "cache/" scratch))
        (check-owned-scratch-tree scratch)
        (list (format nil "HOME=~A" (namestring (merge-pathnames "home/" scratch)))
              (format nil "XDG_CACHE_HOME=~A" (namestring (merge-pathnames "cache/" scratch)))))
      '()))

(defun engine-stderr (transport)
  (let ((file (engine-log transport)))
    (when file
      (ensure-directories-exist file)
      file)))

(defun live-engine-process (transport)
  (or (engine-process transport)
      (transport-failure "The common-term engine is not running")))

(defun engine-death (transport what)
  (let* ((process (engine-process transport))
         (code (and process (not (sb-ext:process-alive-p process)) (sb-ext:process-exit-code process))))
    (transport-failure "The common-term engine ~A~@[ (exit status ~D)~]" what code)))

(defun engine-read-line (transport timeout)
  (let* ((stream (sb-ext:process-output (live-engine-process transport)))
         (fd (sb-sys:fd-stream-fd stream))
         (deadline (deadline-after timeout))
         (count 0)
         (line (make-string-output-stream)))
    (loop
      (let ((char (handler-case (read-char-no-hang stream nil :eof)
                    (stream-error () :eof))))
        (cond ((eq char :eof) (engine-death transport "closed its output"))
              ((null char)
               (let ((remaining (seconds-until deadline)))
                 (unless (and (plusp remaining) (sb-sys:wait-until-fd-usable fd :input remaining nil))
                   (transport-failure "The common-term engine did not answer within ~A s" timeout))))
              ((char= char #\Newline) (return (get-output-stream-string line)))
              ((> (incf count) *common-term-engine-line-limit*)
               (error 'protocol-error :message "the engine sent an over-long line"))
              (t (write-char char line)))))))

(defun engine-fields (line)
  (uiop:split-string line :separator " "))

(defun engine-request (transport line &optional (timeout (engine-request-timeout transport)))
  (let ((stream (sb-ext:process-input (live-engine-process transport))))
    (handler-case (progn (write-string line stream) (terpri stream) (finish-output stream))
      (stream-error () (engine-death transport "stopped reading requests")))
    (let ((reply (engine-read-line transport timeout)))
      (destructuring-bind (verb &rest arguments) (engine-fields reply)
        (cond ((string= verb "ERROR")
               (transport-failure "The common-term engine failed: ~A" (hex-text (or (first arguments) ""))))
              ((string= verb "FATAL")
               (engine-death transport (format nil "stopped: ~A" (hex-text (or (first arguments) "")))))
              (t (values verb arguments)))))))

(defun expect-engine-verb (expected verb arguments)
  (unless (string= expected verb)
    (error 'protocol-error :message (format nil "the engine answered ~A ~{~A~^ ~} where ~A was expected"
                                            verb arguments expected))))

(defun engine-hello (transport provenance)
  (multiple-value-bind (verb arguments)
      (destructuring-bind (verb &rest arguments)
          (engine-fields (engine-read-line transport (engine-startup-timeout transport)))
        (if (string= verb "FATAL")
            (engine-death transport (format nil "could not load: ~A" (hex-text (or (first arguments) ""))))
            (values verb arguments)))
    (expect-engine-verb "HELLO" verb arguments)
    (destructuring-bind (&optional protocol version root) arguments
      (unless (equal protocol (princ-to-string *common-term-engine-protocol*))
        (error 'protocol-error :message (format nil "the engine speaks protocol ~A" protocol)))
      (let ((version (hex-text (or version ""))) (root (hex-text (or root "")))
            (expected-root (if (engine-source transport)
                               (namestring (engine-checkout-directory (engine-source transport)))
                               (or (engine-json-field provenance "engine" "sourceRoot") ""))))
        (unless (or (engine-source transport)
                    (equal version (engine-json-field provenance "engine" "version")))
          (transport-failure "The engine reports version ~A, but its package records ~A"
                             version (engine-json-field provenance "engine" "version")))
        (unless (plusp (length version))
          (transport-failure "The engine reported no version"))
        (unless (equal (string-right-trim "/" root) (string-right-trim "/" expected-root))
          (transport-failure "The engine was loaded from ~A, not from ~A" root expected-root))
        (values version root)))))

(defun engine-checkout-git (directory)
  (let ((rev (git-output directory "rev-parse" "HEAD"))
        (changes (git-output directory "--no-optional-locks" "status" "--porcelain")))
    (list :git-rev rev :git-dirty (and changes (plusp (length changes))))))

(defun engine-run-provenance (transport package provenance version)
  (append (list :source (if (engine-source transport) :checkout :pinned))
          (if (engine-source transport)
              (append (list :path (namestring (engine-checkout-directory (engine-source transport))))
                      (engine-checkout-git (engine-checkout-directory (engine-source transport)))
                      (list :runtime-package (string-right-trim "/" (namestring package))
                            :runtime-rev (engine-json-field provenance "source" "rev")
                            :runtime-nar-hash (engine-json-field provenance "source" "narHash")))
              (list :rev (engine-json-field provenance "source" "rev")
                    :nar-hash (engine-json-field provenance "source" "narHash")
                    :last-modified (engine-json-field provenance "source" "lastModified")
                    :flake-version (engine-json-field provenance "engine" "flakeVersion")
                    :package (string-right-trim "/" (namestring package))))
          (list :driver-sha256 (engine-json-field provenance "engine" "driverSha256"))
          (and (engine-dev-p transport) (list :dev t))
          (list :engine-version version
                :protocol *common-term-engine-protocol*
                :disclosure *common-term-engine-disclosure*)))

(defun stop-engine-process (process)
  (when (sb-ext:process-alive-p process)
    (let ((deadline (deadline-after 2)))
      (loop while (and (sb-ext:process-alive-p process) (plusp (seconds-until deadline)))
            do (sleep 0.01))))
  (when (sb-ext:process-alive-p process)
    (sb-ext:process-kill process 9)
    (sb-ext:process-wait process))
  (sb-ext:process-close process))

(defmethod transport-open ((transport common-term-engine-transport))
  (when (engine-process transport)
    (transport-failure "The common-term engine is already running"))
  (let* ((locked (locked-common-term (or (engine-lock-root transport) (system-root))))
         (package (engine-package transport))
         (provenance (engine-package-provenance package)))
    (check-engine-package provenance locked)
    (let ((command (engine-command transport package provenance))
          (opened nil))
      (setf (engine-process transport)
            (handler-case
                (sb-ext:run-program (first command) (rest command)
                                    :environment (engine-environment transport)
                                    :input :stream :output :stream
                                    :error (or (engine-stderr transport) nil)
                                    :if-error-exists :supersede
                                    :external-format :latin-1 :wait nil)
              (error (condition)
                (transport-failure "Cannot start the common-term engine ~A: ~A" (first command) condition))))
      (unwind-protect
           (let ((version (engine-hello transport provenance)))
             (multiple-value-bind (verb arguments)
                 (engine-request transport (format nil "OPEN ~D ~D" (engine-rows transport) (engine-cols transport)))
               (expect-engine-verb "OK" verb arguments))
             (setf (engine-provenance transport) (engine-run-provenance transport package provenance version)
                   opened t))
        (unless opened
          (let ((process (shiftf (engine-process transport) nil)))
            (ignore-errors (sb-ext:process-kill process 9))
            (ignore-errors (stop-engine-process process))))))
    transport))

(defmethod transport-close ((transport common-term-engine-transport))
  (let ((process (engine-process transport)))
    (when process
      (unwind-protect
           (ignore-errors (engine-request transport "QUIT" 2))
        (setf (engine-process transport) nil)
        (ignore-errors (close (sb-ext:process-input process)))
        (stop-engine-process process)))
    transport))

(defmethod transport-write ((transport common-term-engine-transport) octets)
  (let ((buffer (coerce octets '(simple-array (unsigned-byte 8) (*)))))
    (live-engine-process transport)
    (when (plusp (length buffer))
      (multiple-value-bind (verb arguments) (engine-request transport (format nil "FEED ~A" (octets-hex buffer)))
        (expect-engine-verb "OK" verb arguments)
        (let ((replies (hex-octets (or (first arguments) ""))))
          (when (plusp (length replies))
            (push replies (engine-replies-reversed transport))))))
    (length buffer)))

(defmethod transport-read ((transport common-term-engine-transport) timeout)
  (declare (ignore timeout))
  (live-engine-process transport)
  (join-octets (reverse (shiftf (engine-replies-reversed transport) '()))))

(defun engine-cell (token)
  (if (string= token "-") "" (hex-text token)))

(defun engine-integer (text)
  (or (and text (plusp (length text)) (every #'digit-char-p text) (parse-integer text))
      (error 'protocol-error :message (format nil "the engine sent ~S where a number was expected" text))))

(defmethod transport-grid ((transport common-term-engine-transport))
  (live-engine-process transport)
  (multiple-value-bind (verb arguments) (engine-request transport "GRID")
    (expect-engine-verb "GRID" verb arguments)
    (destructuring-bind (rows columns cursor-row cursor-column)
        (mapcar #'engine-integer (if (= 4 (length arguments)) arguments (list nil nil nil nil)))
      (make-grid :rows (coerce (loop repeat rows
                                     collect (destructuring-bind (verb &rest cells)
                                                 (engine-fields (engine-read-line transport (engine-request-timeout transport)))
                                               (expect-engine-verb "ROW" verb cells)
                                               (unless (= columns (length cells))
                                                 (error 'protocol-error
                                                        :message (format nil "the engine sent ~D cells for a ~D-column row"
                                                                         (length cells) columns)))
                                               (map 'simple-vector #'engine-cell cells)))
                               'simple-vector)
                 :cursor (list cursor-row cursor-column)))))

(defmethod transport-grid-label ((transport common-term-engine-transport))
  "Drawn by ttest from common-term's engine screen contents (the engine runs without its window); not a screenshot of the common-term terminal.")

(defun engine-run-staleness (run root)
  (let* ((engine (run-engine run))
         (locked (locked-common-term root))
         (driver (merge-pathnames "nix/common-term-engine-child.lisp" root))
         (driver-sha256 (and (probe-file driver) (media-sha256 driver))))
    (append (loop for (key name) in '((:rev "rev") (:nar-hash "narHash") (:last-modified "lastModified"))
                  unless (equal (getf engine key) (gethash name locked))
                    collect (format nil "common-term ~A ~A, but flake.lock pins ~A" name (getf engine key) (gethash name locked)))
            (unless (equal (getf engine :driver-sha256) driver-sha256)
              (list (format nil "engine driver ~A, but this tree's nix/common-term-engine-child.lisp is ~A"
                            (getf engine :driver-sha256) (or driver-sha256 "missing"))))
            (unless (eql (getf engine :protocol) *common-term-engine-protocol*)
              (list (format nil "engine protocol ~A, not ~D" (getf engine :protocol) *common-term-engine-protocol*))))))

(defun refuse-stale-engine-run (run path root)
  (when (eq :common-term-engine (run-backend run))
    (let ((reasons (engine-run-staleness run root)))
      (when reasons
        (error 'ttest-error
               :message (format nil "~A is a common-term engine run that does not match this tree's pin (~{~A~^; ~}); re-acquire it before publishing"
                                path reasons))))))
