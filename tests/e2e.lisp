(in-package #:ttest/tests)

(define-test e2e)
(define-test e2e-case-isolation :parent e2e)
(define-test e2e-evidence-finalization :parent e2e)

(define-test e2e-scheduler-replay
  :parent e2e-case-isolation
  (let ((launches nil) (cleaned nil) (counter 0))
    (let ((results
            (t::e2e-schedule-cases
             '((:id "first" :source-hash "h1") (:id "second" :source-hash "h2" :assumes ("first")))
             '("second") "run" '(:catalog "pin")
             (lambda (plan) (push plan launches) (incf counter))
             (lambda (instance plan)
               (is = instance (length launches))
               (when (equal "second" (getf plan :case))
                 (is = 1 (length (getf plan :prerequisites)))
                 (is equal (format nil "run/~D/1" (getf plan :replay))
                     (getf (first (getf plan :prerequisites)) :instance)))
               (list :case (getf plan :case) :instance (getf plan :instance) :outcome :pass :shard-hash "hash"))
             (lambda (instance plan) (declare (ignore plan)) (push instance cleaned) t))))
      (is = 4 (length results))
      (is equal '(4 3 2 1) cleaned)
      (is equal '("run/1/1" "run/1/2" "run/2/1" "run/2/2") (mapcar (lambda (r) (getf r :instance)) results)))))

(define-test e2e-scheduler-faults
  :parent e2e-case-isolation
  (fail (t::e2e-order-cases '((:id "a" :source-hash "x" :assumes ("b")) (:id "b" :source-hash "y" :assumes ("a"))) '("a")) t::protocol-error)
  (fail (t::e2e-order-cases '((:id "a" :source-hash "x" :assumes ("missing"))) '("a")) t::protocol-error)
  (let ((cleaned nil) (launches 0))
    (fail (t::e2e-schedule-cases
           '((:id "a" :source-hash "x") (:id "b" :source-hash "y")) '("a" "b") "run" nil
           (lambda (plan) (declare (ignore plan)) (incf launches))
           (lambda (instance plan) (declare (ignore instance plan)) (t::control-fail "Child died"))
           (lambda (instance plan) (declare (ignore plan)) (push instance cleaned) t)) t::protocol-error)
    (is = 1 launches)
    (is equal '(1) cleaned))
  (fail (t::e2e-validate-shards '((:instance "a") (:instance "a")) '("a" "b")) t::protocol-error))

(define-test e2e-resistant-descendant-cleanup
  :parent e2e-case-isolation
  (with-results-directory (root)
    (let* ((file (ensure-directories-exist (merge-pathnames "child.pid" root)))
           (sibling (uiop:launch-program '("sleep" "60") :output nil :error-output nil))
           (process (uiop:launch-program
                     (list "bash" "-c" "bash -c 'trap \"\" HUP TERM; echo $BASHPID > \"$1\"; exec sleep 60' child \"$1\" & wait"
                           "parent" (namestring file)) :output nil :error-output nil))
           (child nil))
      (unwind-protect
           (progn
             (loop with deadline = (t::deadline-after 5)
                   until (and (probe-file file) (plusp (length (uiop:read-file-string file))))
                   do (unless (plusp (t::seconds-until deadline)) (error "Child did not start")) (sleep 0.01))
             (setf child (t::e2e-process-identity
                          (parse-integer (string-trim '(#\Newline) (uiop:read-file-string file)))))
             (true (t::e2e-process-live-p child))
             (t::e2e-stop-process process :grace 0.05)
             (false (t::e2e-process-live-p child))
             (false (uiop:process-alive-p process))
             (true (uiop:process-alive-p sibling))
             (t::e2e-stop-process process :grace 0.05))
        (when child (t::e2e-signal-process child sb-posix:sigkill))
        (t::e2e-stop-process process :grace 0.05)
        (t::e2e-stop-process sibling :grace 0.05)))))

(define-test e2e-geometry-tokens
  :parent e2e
  (let* ((rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19))
         (wide '(:x 0 :y 0 :width 1320 :height 456 :cell-width 10 :cell-height 19))
         (context (t::make-e2e-context :geometry '(24 80) :geometry-epoch 0 :text-rectangle rectangle :display-width 1920)))
    (let ((token (getf (t::e2e-geometry-begin context "two-writes" 0 '((nil 132) (nil 80))) :token)))
      (fail (t::e2e-geometry-begin context "nested" 0 '((nil 132))) t::protocol-error)
      (is = 1 (t::e2e-observe-geometry context '(24 132) wide '(0 0 1320 456)))
      (is = 2 (getf (t::e2e-geometry-end context token '(24 80) '(24 80) rectangle '(0 0 800 456)) :geometry-epoch)))
    (fail (t::e2e-observe-geometry context '(24 132) wide '(0 0 1320 456)) t::protocol-error)
    (fail (t::e2e-geometry-begin context "stale" 0 '((nil 132))) t::protocol-error)
    (setf (t::e2e-context-value context :display-width) 1280)
    (fail (t::e2e-geometry-begin context "too-wide" 2 '((nil 132))) t::protocol-error)
    (setf (t::e2e-context-value context :display-width) 1920)
    (let ((token (getf (t::e2e-geometry-begin context "no-op" 2 '((nil 132))) :token)))
      (is = 2 (getf (t::e2e-geometry-end context token '(24 80) '(24 80) rectangle '(0 0 800 456)) :geometry-epoch)))
    (let ((token (getf (t::e2e-geometry-begin context "disagrees" 2 '((nil 132))) :token)))
      (fail (t::e2e-geometry-end context token '(24 132) '(24 80) rectangle '(0 0 800 456)) t::protocol-error))))

(define-test e2e-media-copy
  :parent e2e-evidence-finalization
  (let* ((root (merge-pathnames (format nil "e2e-media-~A/" (t::e2e-random-nonce))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
         (work (merge-pathnames "private/" root)) (out (merge-pathnames "public/run.lisp" root))
         (source (merge-pathnames "captures/test.png" work))
         (context (t::make-e2e-context :work-directory work)))
    (unwind-protect
         (progn
           (ensure-directories-exist source)
           (with-open-file (stream source :direction :output :element-type '(unsigned-byte 8))
             (write-sequence #(137 80 78 71) stream))
           (fail (t::e2e-finalize-evidence context '((:kind :png :path "captures/test.png")) out "instance-1") t::protocol-error)
           (t::e2e-register-capture-file context "captures/test.png")
           (let* ((evidence (t::e2e-finalize-evidence context '((:kind :png :path "captures/test.png")) out "instance-1"))
                  (record (first evidence))
                  (published (merge-pathnames (getf record :path) (uiop:pathname-directory-pathname out))))
             (true (probe-file published))
             (is equal (t::e2e-sha256-file source) (getf record :sha256))
             (uiop:delete-directory-tree work :validate t)
             (true (probe-file published))
             (is equal (getf record :sha256) (t::e2e-sha256-file published))))
      (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore))))

(define-test e2e-media-paths
  :parent e2e-evidence-finalization
  (dolist (path '("/etc/passwd" "../outside.png" "captures/../out.png" "captures//x.png" "captures/x;bad.png"))
    (false (t::e2e-safe-relative-path-p path)))
  (true (t::e2e-safe-relative-path-p "captures/demo.png")))

(define-test e2e-publication-faults :parent e2e)

(define-test e2e-completion-fault-boundary
  :parent e2e-publication-faults
  (let* ((root (merge-pathnames (format nil "e2e-publication-~A/" (t::e2e-random-nonce))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
         (out (merge-pathnames "run.lisp" root)))
    (unwind-protect
         (progn
           (ensure-directories-exist out)
           (fail (t::e2e-read-completion out) t::protocol-error)
           (with-open-file (stream out :direction :output) (write-line "(:outcome :fail)" stream))
           (fail (t::e2e-read-completion out) t::protocol-error)
           (fail (t::e2e-write-completion out "r" '("a") '("run.lisp")
                                         :before-rename (lambda () (t::control-fail "Injected interruption"))) t::protocol-error)
           (false (probe-file (t::e2e-completion-path out)))
           (is equal "r" (getf (t::e2e-write-completion out "r" '("a") '("run.lisp")) :run))
           (is equal '("a") (getf (t::e2e-read-completion out) :results))
           (fail (t::e2e-write-completion out "r" '("a") '("run.lisp")) t::protocol-error)
           (with-open-file (stream out :direction :output :if-exists :append) (write-line "changed" stream))
           (fail (t::e2e-read-completion out) t::protocol-error)
           (delete-file out)
           (fail (t::e2e-read-completion out) t::protocol-error))
      (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore))))

(define-test e2e-media-symlinks
  :parent e2e-evidence-finalization
  (let* ((root (merge-pathnames (format nil "e2e-links-~A/" (t::e2e-random-nonce))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
         (work (merge-pathnames "work/" root))
         (other (merge-pathnames "other/" root))
         (file (merge-pathnames "x.png" other)))
    (unwind-protect
         (progn
           (ensure-directories-exist work) (ensure-directories-exist file)
           (with-open-file (stream file :direction :output) (write-string "image" stream))
           (sb-posix:symlink (namestring other) (namestring (merge-pathnames "link" work)))
           (sb-posix:symlink (namestring file) (namestring (merge-pathnames "image.png" work)))
           (fail (t::e2e-owned-file work "link/x.png") t::protocol-error)
           (fail (t::e2e-owned-file work "image.png") t::protocol-error)
           (fail (t::e2e-ensure-media-directories work "link/x.png") t::protocol-error))
      (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore))))

(define-test e2e-geometry-admission
  :parent e2e
  (t::register-e2e-adapter :test-18t)
  (t::register-e2e-adapter :st :geometry-policy :cpr-and-winsize)
  (fail (t::register-e2e-adapter :test-exception :geometry-policy :cpr-and-winsize) t::protocol-error)
  (let ((context (t::make-e2e-context))
        (rectangle '(:x 2 :y 2 :width 800 :height 456 :cell-width 10 :cell-height 19))
        (winsize '(:rows 24 :cols 80 :pixel-width 800 :pixel-height 456)))
    (true (t::e2e-admit-geometry :st context '(:geometry (24 80) :geometry-source :cpr)
                                winsize rectangle '(0 0 804 460)))
    (fail (t::e2e-admit-geometry :test-18t context '(:geometry (24 80) :geometry-source :cpr)
                                winsize rectangle '(0 0 804 460)) t::protocol-error)
    (fail (t::e2e-admit-geometry :st context '(:geometry (24 80) :geometry-source :cpr)
                                '(:rows 25 :cols 80) rectangle '(0 0 804 460)) t::protocol-error)))
