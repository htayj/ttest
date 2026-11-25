(in-package #:ttest/tests)

(define-test common-term-engine-live)

(defun live-engine-package ()
  (let ((built-by-the-check (uiop:getenv "TTEST_LIVE_COMMON_TERM_ENGINE")))
    (when built-by-the-check
      (setf (gethash (namestring (uiop:ensure-directory-pathname (t::system-root))) t::*locked-engine-packages*)
            built-by-the-check))
    (t::locked-engine-package (t::system-root))))

(defun live-engine-provenance ()
  (com.inuoe.jzon:parse (merge-pathnames "share/common-term-engine/provenance.json" (live-engine-package))))

(defmacro with-live-engine ((var &rest initargs) &body body)
  `(progn
     (live-engine-package)
     (t::with-transport (,var (make-instance 't::common-term-engine-transport ,@initargs))
       ,@body)))

(define-test live-engine-package-comes-from-the-lock
  :parent common-term-engine-live
  (let ((package (live-engine-package)))
    (true (uiop:string-prefix-p "/nix/store/" (namestring package)))
    (true (probe-file (merge-pathnames "share/common-term-engine/cache/" package)))
    (if (uiop:getenv "TTEST_LIVE_COMMON_TERM_ENGINE")
        (skip "the build sandbox has no nix evaluator; the check derivation supplies the evaluated path"
          (true t))
        (let ((evaluated (t::nix-engine-out-path (t::system-root))))
          (is equal (string-right-trim "/" (namestring package)) evaluated)
          (when (uiop:getenv "TTEST_COMMON_TERM_ENGINE")
            (is equal evaluated (string-right-trim "/" (uiop:getenv "TTEST_COMMON_TERM_ENGINE"))))))))

(defun live-feed (transport &rest forms)
  (t::transport-write transport (t::encode-forms forms)))

(defun live-text (octets)
  (sb-ext:octets-to-string (coerce octets '(vector (unsigned-byte 8))) :external-format :utf-8))

(define-test live-engine-replies-and-grid
  :parent common-term-engine-live
  (with-live-engine (engine :rows 5 :cols 10)
    (live-feed engine '(:csi "3;7" #\H) '(:csi "6" #\n) '(:csi "" #\c) '(:csi ">" #\c))
    (is string= (format nil "~C[3;7R~:*~C[?1;2c~:*~C[>1;10;0c" #\Esc) (live-text (t::transport-read engine 0)))
    (live-feed engine '(:csi "2" #\J) '(:csi "1;1" #\H) '(:text "hello") '(:csi "3;9" #\H) '(:text "漢"))
    (let ((grid (t::transport-grid engine)))
      (is = 5 (length (t::grid-rows grid)))
      (is = 10 (length (svref (t::grid-rows grid) 0)))
      (is string= "hello" (t::grid-row-text grid 1))
      (is string= "漢" (t::grid-cell grid 3 9))
      (is string= "" (t::grid-cell grid 3 10))
      (is equal '(3 10) (t::grid-cursor grid)))))

(define-test live-engine-records-the-pin
  :parent common-term-engine-live
  (let* ((provenance (live-engine-provenance))
         (locked (t::locked-common-term (t::system-root))))
    (with-live-engine (engine)
      (let ((recorded (t::transport-provenance engine)))
        (is eq :pinned (getf recorded :source))
        (is equal (gethash "rev" locked) (getf recorded :rev))
        (is equal (gethash "narHash" locked) (getf recorded :nar-hash))
        (is equal (t::engine-json-field provenance "engine" "version") (getf recorded :engine-version))
        (is equal (t::engine-json-field provenance "engine" "flakeVersion") (getf recorded :flake-version))
        (is equal (string-right-trim "/" (namestring (live-engine-package))) (getf recorded :package))
        (is equal (t::engine-json-field provenance "engine" "driverSha256") (getf recorded :driver-sha256))
        (true (uiop:string-prefix-p "lispterm/nerimux-" (getf recorded :engine-version)))))))

(define-test live-engine-never-loads-into-ttest
  :parent common-term-engine-live
  (with-live-engine (engine)
    (live-feed engine '(:text "x"))
    (let ((process (t::engine-process engine)))
      (true (sb-ext:process-alive-p process))
      (is /= (sb-posix:getpid) (sb-ext:process-pid process))))
  (dolist (name '("COMMON-TERM.ENGINE" "LISPTERM.ENGINE" "NERIMUX/TERMINAL" "TTEST-ENGINE-CHILD"))
    (is eq nil (find-package name) "~A is loaded into ttest's image" name))
  (is eq nil (asdf:registered-system "lispterm/engine"))
  (is eq nil (asdf:registered-system "common-term/engine")))

(define-test live-engine-refuses-a-stale-package
  :parent common-term-engine-live
  (with-capture-directory (directory)
    (let* ((package (merge-pathnames "stale/" directory))
           (provenance (live-engine-provenance)))
      (setf (gethash "rev" (gethash "source" provenance)) "0000000000000000000000000000000000000000")
      (t::write-text-file (merge-pathnames "share/common-term-engine/provenance.json" package)
                          (com.inuoe.jzon:stringify provenance))
      (ensure-directories-exist (merge-pathnames "bin/" package))
      (sb-posix:symlink (uiop:native-namestring (merge-pathnames "bin/common-term-engine" (live-engine-package)))
                        (uiop:native-namestring (merge-pathnames "bin/common-term-engine" package)))
      (let ((transport (make-instance 't::common-term-engine-transport :locked-package (namestring package))))
        (true (search "not built from the pinned source"
                      (transport-error-text (lambda () (t::transport-open transport)))))
        (is eq nil (t::engine-process transport))))))

(defun live-runnable-case-ids (catalog standard-id)
  (loop for entry in (t::effective-behaviours catalog standard-id)
        when (t::runnable-p (t::resolved-behaviour entry) t)
          append (mapcar #'t::ttest-case-id (t::resolved-tests entry))))

(define-test live-engine-keeps-unobservable-cases
  :parent common-term-engine-live
  (let ((catalog (t::load-catalog (t::system-root))))
    (dolist (standard-id '("xterm-mouse" "in-band-resize-2048"))
      (let ((run (with-live-engine (engine)
                   (t::run-standard catalog "common-term-engine" standard-id
                                    (make-instance 't::session :transport engine)
                                    :include-draft t :run-id "live" :nixpkgs "n" :catalog-rev "c"))))
        (is equal (sort (live-runnable-case-ids catalog standard-id) #'string<)
            (sort (mapcar #'t::result-test-id (t::run-results run)) #'string<))
        (true (find :unobservable (t::run-results run) :key #'t::result-conformance-outcome))))))

(defun copy-tree-to (from to)
  (uiop:run-program (list "cp" "-R" "--no-preserve=mode" (uiop:native-namestring from) (uiop:native-namestring to))))

(define-test live-engine-runs-a-checkout
  :parent common-term-engine-live
  (with-capture-directory (directory)
    (let* ((checkout (merge-pathnames "checkout/" directory))
           (compat (merge-pathnames "src/engine/compat.lisp" checkout)))
      (copy-tree-to (t::engine-json-field (live-engine-provenance) "engine" "sourceRoot")
                    (string-right-trim "/" (uiop:native-namestring checkout)))
      (let* ((text (uiop:read-file-string compat))
             (old "(defun version-string () \"lispterm/nerimux-0.4.0\")")
             (start (search old text)))
        (true start)
        (t::write-text-file compat (concatenate 'string (subseq text 0 start)
                                                "(defun version-string () \"lispterm/nerimux-checkout\")"
                                                (subseq text (+ start (length old))))))
      (with-live-engine (engine :source (namestring checkout) :cache (namestring (merge-pathnames "cache/" directory))
                                :log (merge-pathnames "engine.log" directory) :dev t :startup-timeout 300)
        (live-feed engine '(:csi "6" #\n))
        (is string= (format nil "~C[1;1R" #\Esc) (live-text (t::transport-read engine 0)))
        (let ((recorded (t::transport-provenance engine)))
          (is eq :checkout (getf recorded :source))
          (is equal "lispterm/nerimux-checkout" (getf recorded :engine-version))
          (is equal (namestring (probe-file checkout)) (getf recorded :path))
          (is eq t (getf recorded :dev))
          (is eq nil (getf recorded :rev))
          (is equal (string-right-trim "/" (namestring (live-engine-package))) (getf recorded :runtime-package))
          (is equal (gethash "rev" (t::locked-common-term (t::system-root))) (getf recorded :runtime-rev))))
      (true (directory (merge-pathnames "cache/**/*.fasl" directory)))
      (is eq nil (directory (merge-pathnames "**/*.fasl" checkout))))))

(define-test live-dev-command-stays-in-scratch
  :parent common-term-engine-live
  (with-capture-directory (directory)
    (let ((out (merge-pathnames "dev/" directory))
          (before (t::git-output (t::system-root) "status" "--porcelain" "--untracked-files=all" "--" "results" "library")))
      (multiple-value-bind (code output)
          (let ((t::*catalog-root* nil))
            (let ((stream (make-string-output-stream)))
              (values (let ((*standard-output* stream))
                        (t:main (list "dev" "common-term-engine" "--behaviour" "ecma-48/cursor/cup"
                                      "--out" (namestring out) "--cache" (namestring (merge-pathnames "cache/" directory)))))
                      (get-output-stream-string stream))))
        (is = 0 code output)
        (true (search "ecma-48: " output))
        (true (search "These results come from common-term's terminal engine" output)))
      (let ((run (t::read-run (merge-pathnames "ecma-48.lisp" out))))
        (is eq :common-term-engine (t::run-backend run))
        (is eq t (getf (t::run-engine run) :dev))
        (true (t::dev-run-p run))
        (true (find "ecma-48/cursor/cup" (t::run-results run) :key #'t::result-behaviour-id :test #'string=)))
      (true (probe-file (merge-pathnames "ecma-48.lisp.card.md" out)))
      (is equal before (t::git-output (t::system-root) "status" "--porcelain" "--untracked-files=all" "--" "results" "library")))))
