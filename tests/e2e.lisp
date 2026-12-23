(in-package #:ttest/tests)

(define-test e2e)
(define-test e2e-evidence-finalization :parent e2e)

(define-test e2e-gc-budget :parent e2e
  (let ((saved (sb-ext:bytes-consed-between-gcs)))
    (unwind-protect
         (dolist (initial '(32 64 128 256 256))
           (sb-ext:gc)
           (setf (sb-ext:bytes-consed-between-gcs) (ash initial 20))
           (is equal (list (ash (min initial 64) 20) :returned)
               (multiple-value-list
                (t::call-with-e2e-gc-budget
                 (lambda () (values (sb-ext:bytes-consed-between-gcs) :returned)))))
           (is = (ash initial 20) (sb-ext:bytes-consed-between-gcs))
           (fail (t::call-with-e2e-gc-budget
                  (lambda () (error "Interrupted E2E child"))) simple-error)
           (is = (ash initial 20) (sb-ext:bytes-consed-between-gcs)))
      (sb-ext:gc)
      (setf (sb-ext:bytes-consed-between-gcs) saved)
      (sb-ext:gc))))

(defparameter *policy-input-manifest* "tests/fixtures/policy-inputs.lisp")

(defun source-string-literals (file)
  ;; Scan tokens without resolving packages, evaluating reader forms, or skipping feature branches.
  (with-open-file (stream file :external-format :utf-8)
    (with-standard-io-syntax
      (let ((*read-eval* nil))
        (loop for char = (read-char stream nil)
              while char
              when (char= char #\") collect (progn (unread-char char stream) (read stream))
              when (char= char #\;) do (read-line stream nil)
              when (char= char #\\) do (read-char stream)
              when (char= char #\|)
                do (loop for escaped = (read-char stream)
                         until (char= escaped #\|)
                         when (char= escaped #\\) do (read-char stream))
              when (char= char #\#)
                do (case (peek-char nil stream nil)
                     (#\\ (read-char stream) (read-char stream))
                     (#\| (read-char stream)
                          (funcall (get-dispatch-macro-character #\# #\|) stream #\| nil))))))))

(defun policy-input-literal-p (value)
  (or (member value '("ttest.asd" "flake.lock" "flake.nix") :test #'string=)
      (let ((slash (position #\/ value)))
        (and slash
             (member (subseq value 0 slash)
                     '("src" "scripts" "tests" "nix" "goldens" "subjects" "bin" ".githooks")
                     :test #'string=)
             (not (intersection (uiop:split-string value :separator "/") '("" "." "..")
                                :test #'string=))
             (not (find #\Null value))))))

(defun policy-input-regular-file-p (path)
  (handler-case (sb-posix:s-isreg (sb-posix:stat-mode (sb-posix:stat path)))
    (sb-posix:syscall-error (condition)
      (unless (member (sb-posix:syscall-errno condition) (list sb-posix:enoent sb-posix:enotdir))
        (error condition)))))

(defun policy-input-problems (root manifest)
  (let ((pinned (getf manifest :pinned))
        (not-pinned (getf manifest :not-pinned))
        (problems nil))
    (flet ((rooted (path) (concatenate 'string (namestring (uiop:ensure-directory-pathname root)) path)))
      (loop for (path . properties) in pinned
            for file = (rooted path)
            for routes = (getf properties :routes)
            do (when (assoc path not-pinned :test #'equal)
                 (push (format nil "~A is both :pinned and :not-pinned in ~A" path *policy-input-manifest*) problems))
               (cond ((not (policy-input-regular-file-p file))
                      (push (format nil "~A is missing; required by ~{~A~^, ~} (~A)"
                                    path routes *policy-input-manifest*) problems))
                     ((not (equal (getf properties :sha256) (t::raw-file-sha256 file)))
                      (push (format nil "~A changed; this moves ~{~A~^, ~}; if approved, update ~A in the same change"
                                    path routes *policy-input-manifest*) problems))))
      (labels ((scan (directory)
                 (dolist (file (uiop:directory-files directory "*.lisp"))
                   (dolist (literal (remove-duplicates (source-string-literals file) :test #'equal))
                     (when (and (policy-input-literal-p literal)
                                (not (assoc literal pinned :test #'equal))
                                (not (assoc literal not-pinned :test #'equal))
                                (policy-input-regular-file-p (rooted literal)))
                       (push (format nil "~A is named in ~A; decide whether to add it to :pinned or :not-pinned in ~A"
                                     literal (enough-namestring file root) *policy-input-manifest*) problems))))
                 (dolist (child (uiop:subdirectories directory))
                   (scan child))))
        (scan (merge-pathnames "src/" root))))
    (nreverse problems)))

(define-test e2e-policy-input-inventory
  :parent e2e
  (let* ((root (t::system-root))
         (manifest (first (t::read-data-file (merge-pathnames *policy-input-manifest* root)))))
    (is equal nil (policy-input-problems root manifest))))

(define-test e2e-policy-input-guard
  :parent e2e-policy-input-inventory
  (with-results-directory (root)
    (flet ((put (path content)
             (with-open-file (stream (ensure-directories-exist (merge-pathnames path root))
                                     :direction :output :if-exists :supersede)
               (write-string content stream))))
      (let* ((path "nix/wrapper.sh")
             (helper "scripts/e2e-printer.sh")
             (extra "tests/other.txt")
             (routes '("dump:m3-blink" "dump:m3-static" "dump:m4-glyph"))
             (manifest (list :pinned
                             (loop for (name . names) in (list (list path "bitmap-cpu:wrapper") (cons helper routes))
                                   do (put name "original")
                                   collect (list name :class :explicit :routes names :sha256
                                                 (t::raw-file-sha256 (merge-pathnames name root)))))))
        (flet ((problems () (policy-input-problems root manifest))
               (diagnostic (messages &rest fragments)
                 (is = 1 (length messages))
                 (dolist (fragment fragments)
                   (true (search fragment (or (first messages) ""))))))
          (is equal nil (problems))
          (put path "changed")
          (diagnostic (problems) path "changed" "bitmap-cpu:wrapper" *policy-input-manifest*)
          (delete-file (merge-pathnames path root))
          (diagnostic (problems) path "missing" "bitmap-cpu:wrapper")
          (put path "original")
          (put helper "changed")
          (apply #'diagnostic (problems) helper "changed" *policy-input-manifest* routes)
          (put helper "original")
          (put extra "fixture")
          (put "src/nested/readers.lisp"
               (format nil "; ~S~%#| #| ~S |# |#~%#~C~C~%|~S|~%" extra extra #\\ #\" extra))
          (is equal nil (problems))
          (put "src/nested/readers.lisp" (format nil "#+some-feature (load ~S)" extra))
          (diagnostic (problems) extra "src/nested/readers.lisp" ":not-pinned")
          (setf (getf manifest :not-pinned) (list (list extra "Used by a test, not pinned")))
          (is equal nil (problems))
          (push (list path "Conflicting entry") (getf manifest :not-pinned))
          (diagnostic (problems) path "both :pinned and :not-pinned"))))))

(define-test e2e-case-isolation
  :parent e2e
  (let* ((catalog (runner-catalog))
         (case-id "ecma-48/cursor/cup#positions")
         (session (make-fake-session))
         (shard (t::run-selected-case catalog "xterm-102" "dec-vt102" session case-id
                                      :include-draft t :run-id "r/1/1"
                                      :nixpkgs "pin" :catalog-rev "rev")))
    (is = 1 (length (t::run-results shard)))
    (is equal case-id (t::result-test-id (first (t::run-results shard))))
    (let ((aggregate (t::aggregate-case-shards (list shard) (list case-id) :run-id "aggregate")))
      (is equal "aggregate" (t::result-run-id (first (t::run-results aggregate))))
      (is equal "r/1/1" (getf (first (getf (t::run-e2e aggregate) :instances)) :id)))
    (fail (t::aggregate-case-shards (list shard shard) (list case-id)) 't::protocol-error)
    (fail (t::aggregate-case-shards (list shard) (list case-id "missing")) 't::protocol-error)
    (fail (t::selected-case-entry catalog "dec-vt102" "not-present" :include-draft t)
        't::protocol-error)))

(define-test e2e-case-shard-declaration-scopes
  :parent e2e
  (let* ((catalog (runner-catalog))
         (shards (loop for (case-id run-id) in '(("ecma-48/cursor/cup#positions" "r/1/1") ("ecma-48/cursor/cup#demo" "r/1/2"))
                       collect (t::run-selected-case catalog "xterm-102" "dec-vt102" (make-fake-session) case-id
                                                     :include-draft t :run-id run-id :nixpkgs "pin" :catalog-rev "rev")))
         (ids (mapcar (lambda (shard) (t::result-test-id (first (t::run-results shard)))) shards))
         (expected (assoc "ecma-48/cursor/cup"
                          (t::declaration-scopes catalog (t::find-subject catalog "xterm-102") "dec-vt102") :test #'equal))
         (bare (t::copy-run (second shards)))
         (conflicting (t::copy-run (second shards))))
    (true expected)
    (is equal (list expected) (t::run-declaration-scopes (t::aggregate-case-shards shards ids)))
    (setf (t::run-declaration-scopes bare) nil
          (t::run-declaration-scopes conflicting)
          (list (list (first expected) (second expected) (make-string 64 :initial-element #\0))))
    (fail (t::aggregate-case-shards (list (first shards) bare) ids) 't::protocol-error)
    (fail (t::aggregate-case-shards (list bare (first shards)) ids) 't::protocol-error)
    (fail (t::aggregate-case-shards (list (first shards) conflicting) ids) 't::protocol-error)))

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

(define-test e2e-independent-device-cleanup
  :parent e2e-case-isolation
  (let ((command (symbol-function 't::e2e-x11-command))
        (state '(:mask 0 :keys-held 0 :primary 0 :clipboard 0)))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-x11-command)
                 (lambda (argv &key ignore-error-status)
                   (declare (ignore ignore-error-status))
                   (assert (equal argv '("ttest-e2e-xevent" "--state")))
                   (prin1-to-string state)))
           (is equal state (t::e2e-x11-assert-input-released))
           (dolist (key '(:mask :keys-held :primary :clipboard))
             (setf (getf state key) 1)
             (fail (t::e2e-x11-assert-input-released) t::protocol-error)
             (setf (getf state key) 0))
           (setf state '(:mask 0))
           (fail (t::e2e-x11-assert-input-released) t::protocol-error))
      (setf (symbol-function 't::e2e-x11-command) command))))

(defun release-fixture-process (process)
  (write-line "go" (uiop:process-info-input process))
  (finish-output (uiop:process-info-input process)))

(defun acquire-with-fixture-deadline (context owner text scenario reader)
  (let ((remaining (symbol-function 't::seconds-until))
        (drain (symbol-function 't::e2e-primary-drain))
        (command (symbol-function 't::e2e-primary-command))
        (expired nil) (released nil) (completed 0) (full-streams nil))
    (labels ((time-left (deadline)
               (if (eq deadline :fixture) (if expired 0 1) (funcall remaining deadline)))
             (observe-drain (stream buffer &optional (limit 1024))
               (funcall drain stream buffer limit)
               (case scenario
                 (:stalled (when (find #\Newline buffer) (setf expired t)))
                 (:dies-during (when (and (not released) (find #\Newline buffer))
                                 (release-fixture-process owner) (setf released t)))
                 (:late-exact (when (string= buffer text) (setf expired t)))
                 (:flood (when (= 1024 (length buffer))
                           (pushnew stream full-streams)
                           (when (= 2 (length full-streams)) (setf expired t))))))
             (observe-command (argv deadline &rest arguments)
               (is eq :fixture deadline)
               (false expired)
               (prog1 (apply command argv deadline arguments)
                 (when (and (equal argv reader) (member scenario '(:wrong :nonzero))
                            (= 9 (incf completed)))
                   (setf expired t)))))
      (with-test-function (t::seconds-until #'time-left)
        (with-test-function (t::e2e-primary-drain #'observe-drain)
          (with-test-function (t::e2e-primary-command #'observe-command)
            (sb-ext:with-timeout 10
              (t::e2e-x11-acquire-primary context owner text :deadline :fixture
                                          :reader reader :state-reader '("printf" "(:primary 42)")))))))))

(define-test e2e-primary-acquisition-deadline
  :parent e2e
  (dolist (scenario '(:stalled :exited :dies-during :late-exact :flood :wrong :nonzero :exact :large))
    (let* ((context (t::make-e2e-context))
           (text (if (eq scenario :large) (make-string 5000 :initial-element #\x) "exact"))
           (reader (case scenario
                     ((:stalled :dies-during) '("sh" "-c" "echo stalled >&2; exec sleep 60"))
                     (:flood '("sh" "-c" "while :; do printf 1234567890; printf 1234567890 >&2; done"))
                     (:wrong '("sh" "-c" "printf wrong; printf reader-error >&2"))
                     (:nonzero '("sh" "-c" "printf exact; exit 9"))
                     (otherwise (list "printf" "%s" text))))
           (owner (t::e2e-launch-owned-program
                   (case scenario
                     (:exited '("sh" "-c" "echo owner-exited >&2; exit 7"))
                     (:dies-during '("sh" "-c" "read -r go; echo owner-exited >&2; exit 7"))
                     (otherwise '("sleep" "60")))
                   :input :stream :output nil :error-output :stream)))
      (unwind-protect
           (flet ((acquire () (acquire-with-fixture-deadline context owner text scenario reader)))
             (when (eq scenario :exited) (uiop:wait-process owner))
             (if (member scenario '(:exact :large)) (true (acquire)) (fail (acquire) t::protocol-error))
             (let* ((diagnostic (t::e2e-context-value context :primary-diagnostic))
                    (readers (getf diagnostic :readers))
                    (first (first readers)))
               (is eq (not (null (member scenario '(:exact :large)))) (getf diagnostic :success))
               (true (<= (length readers) 8))
               (true (every (lambda (reader) (and (<= (length (getf reader :stdout)) 1024)
                                                  (<= (length (getf reader :stderr)) 1024))) readers))
               (case scenario
                 (:stalled (is eq :deadline (getf first :status))
                           (is equal (format nil "stalled~%") (getf first :stderr)))
                 ((:exited :dies-during) (false (getf diagnostic :owner-live))
                                        (is = 7 (getf diagnostic :owner-status))
                                        (true (search "owner-exited" (getf diagnostic :owner-stderr)))
                                        (if (eq scenario :exited) (false readers)
                                            (is eq :owner-exited (getf first :status))))
                 (:late-exact (is eq :deadline (getf first :status)) (is equal text (getf first :stdout)))
                 (:flood (is eq :deadline (getf first :status))
                         (is = 1024 (length (getf first :stdout))) (is = 1024 (length (getf first :stderr))))
                 (:wrong (is = 8 (length readers)) (is equal "wrong" (getf first :stdout)))
                 (:nonzero (is = 8 (length readers)) (is = 9 (getf first :status)))
                 (otherwise (is equal "(:primary 42)" (getf (getf diagnostic :selection-state) :stdout))))))
        (close (uiop:process-info-input owner))
        (t::e2e-stop-process owner)))))

(define-test e2e-owned-mount-boundary
  :parent e2e-case-isolation
  (let ((mountinfo (format nil "1 2 0:3 / /owned/runtime/doc rw - fuse.portal portal rw~%2 3 0:4 / /owned-other/runtime/doc rw - fuse.portal portal rw~%3 4 0:5 / /owned/with\\040space/doc rw - fuse.portal portal rw~%")))
    (is equal '("/owned/runtime/doc" "/owned/with space/doc")
        (t::e2e-owned-mounts #P"/owned/" mountinfo))
    (is equal nil (t::e2e-owned-mounts #P"/unrelated/" mountinfo))
    (fail (t::e2e-owned-mounts #P"/owned/" "invalid") t::protocol-error)))

(define-test e2e-font-observation-context
  :parent e2e
  (let ((x11 (symbol-function 't::e2e-x11-command))
        (wayland (symbol-function 't::e2e-wayland-run))
        (hash (symbol-function 't::media-sha256))
        (context (t::make-e2e-context))
        (observed nil))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-x11-command)
                 (lambda (command &key ignore-error-status)
                   (declare (ignore command ignore-error-status))
                   (error "Caller font environment must not be observed"))
                 (symbol-function 't::e2e-wayland-run)
                 (lambda (owned command &key input)
                   (declare (ignore input))
                   (is eq context owned)
                   (is equal "fc-list" (first command))
                   (setf observed t)
                   (format nil "/p/DejaVuSansMono.ttf~%/p/DejaVuSansMono-Bold.ttf~%/p/DejaVuSansMono-Oblique.ttf~%/p/DejaVuSansMono-BoldOblique.ttf~%"))
                 (symbol-function 't::media-sha256) (lambda (file) (declare (ignore file)) (make-string 64 :initial-element #\a)))
           (is = 4 (length (t::e2e-observed-fonts :foot context)))
           (true observed))
      (setf (symbol-function 't::e2e-x11-command) x11
            (symbol-function 't::e2e-wayland-run) wayland
            (symbol-function 't::media-sha256) hash))))

(define-test e2e-geometry-pretoken-drain
  :parent e2e
  (let* ((rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19))
         (wide '(:x 0 :y 0 :width 1320 :height 456 :cell-width 10 :cell-height 19))
         (context (t::make-e2e-context :geometry '(24 80) :geometry-epoch 0 :text-rectangle rectangle
                                      :observe-geometry-events
                                      (lambda (owned)
                                        (t::e2e-observe-geometry owned '(24 132) wide '(0 0 1320 456))))))
    (fail (t::e2e-geometry-begin context "must-not-own-earlier-event" 0 '((nil 132))) t::protocol-error)
    (false (t::e2e-context-value context :geometry-token))))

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

(define-test e2e-geometry-height-and-restoration
  :parent e2e
  (let* ((rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19))
         (tall '(:x 0 :y 0 :width 800 :height 570 :cell-width 10 :cell-height 19))
         (context (t::make-e2e-context :geometry '(24 80) :geometry-epoch 0 :text-rectangle rectangle
                                      :startup-geometry '(24 80) :display-width 1920)))
    (let ((token (getf (t::e2e-geometry-begin context "height-and-restore" 0 '((30 nil) (24 nil))) :token)))
      (is = 1 (t::e2e-observe-geometry context '(30 80) tall '(0 0 800 570)))
      (is = 2 (t::e2e-observe-geometry context '(24 80) rectangle '(0 0 800 456)))
      (is = 2 (getf (t::e2e-geometry-end context token '(24 80) '(24 80) rectangle '(0 0 800 456))
                    :geometry-epoch)))
    (false (t::e2e-context-value context :geometry-token))
    (is equal '(24 80) (t::e2e-context-value context :startup-geometry))
    (fail (t::e2e-observe-geometry context '(30 80) tall '(0 0 800 570)) t::protocol-error)
    (is = 2 (t::e2e-context-value context :geometry-epoch))))

(define-test e2e-urxvt-text-child
  :parent e2e
  (let* ((rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19))
         (context (t::make-e2e-context :geometry '(24 80) :geometry-epoch 0 :text-rectangle rectangle
                                       :window '(:id "123") :display-width 1920))
         (reply '(:id 456 :width 800 :height 456 :client-width 800 :client-height 456))
         (pending nil))
    (with-test-function (t::e2e-x11-request-form
                          (lambda (ctx args)
                            (assert (and (eq context ctx) (equal '("text-child" "123") args)))
                            (if pending (pop pending) reply)))
      (with-test-function (t::e2e-x11-window-geometry
                            (lambda (ctx id) (declare (ignore ctx id)) '(0 0 800 456)))
        (is equal rectangle (t::e2e-text-rectangle :urxvt context '(:geometry (24 80)))))
      (is = 456 (t::e2e-context-value context :x11-text-child))
      (fail (t::e2e-x11-size-observation context 800 1200) t::protocol-error)
      (let ((token (getf (t::e2e-geometry-begin context "height" 0 '((36 nil))) :token)))
        (with-test-function (t::seconds-until (lambda (deadline) (declare (ignore deadline)) 0))
          (dolist (invalid '(nil (:id 457 :width 800 :height 1197 :client-width 800 :client-height 1200)
                            (:id 456 :width 799 :height 1197 :client-width 800 :client-height 1200)
                            (:id 456 :width 800 :height 1197 :client-width 810 :client-height 1200)
                            (:id 456 :width 800 :height 1197 :client-width 800 :client-height 1197)
                            (:id 456 :width 800 :height 1178 :client-width 800 :client-height 1200)
                            (:id 456 :width 800 :height 1198 :client-width 800 :client-height 1200)
                            (:id 456 :width 800 :height 1216 :client-width 800 :client-height 1200)))
            (setf reply invalid)
            (fail (t::e2e-x11-size-observation context 800 1200) t::protocol-error)))
        (setf pending '((:id 456 :width 800 :height 456 :client-width 800 :client-height 1200))
              reply '(:id 456 :width 800 :height 1197 :client-width 800 :client-height 1200)
              (t::e2e-context-value context :xgeometry-token) token)
        (let* ((record (t::e2e-xgeometry-record context
                         "(:type :configure :boundary 0 :sequence 1 :ns 1 :width 800 :height 1200 :synthetic nil)"))
               (measured (t::e2e-x11-size-observation context 800 1200))
               (rect (getf measured :rectangle))
               (client (getf measured :client)))
          (is equal reply (getf record :text-child))
          (is equal '(0 0 800 1200) client)
          (is = 1197 (getf rect :height))
          (is equal '(63 80) (getf measured :geometry))
          (fail (t::e2e-geometry-end context token '(36 80) '(63 80) rect client) t::protocol-error)
          (is = 1 (getf (t::e2e-geometry-end context token '(63 80) '(63 80) rect client) :geometry-epoch))
          (is equal measured (t::e2e-x11-size-observation context 800 1200 :live t))))
      (t::e2e-geometry-begin context "external-resize" 1 '((24 80)))
      (setf pending '((:id 456 :width 800 :height 1197 :client-width 800 :client-height 456))
            reply '(:id 456 :width 800 :height 456 :client-width 800 :client-height 456))
      (is equal rectangle (getf (t::e2e-x11-size-observation context 800 456 :live t) :rectangle))
      (false pending))))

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
  (t::register-e2e-adapter :st :geometry-policy :cpr-and-winsize :session-class 't::iofile-print-session)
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

(define-test e2e-route-policy-validators
  :parent e2e
  (let ((context (t::make-e2e-context)))
    (is eq :wayland (getf (t::find-e2e-adapter :foot) :display))
    (false (t::e2e-validate-route-policy :wayland :foot nil context))
    (fail (t::e2e-validate-route-policy :none :xterm nil context) t::protocol-error)
    (fail (t::e2e-validate-route-policy :tty :xterm nil context) t::protocol-error)
    (fail (t::e2e-build-route-policy :none :xterm nil context nil) t::protocol-error)))

(defun launch-containment-fixture (scenario)
  (let* ((resistant "(trap '' HUP TERM; echo $BASHPID; exec sleep 60) &")
         (script (ecase scenario
                   (:resistant (uiop:strcat resistant " wait"))
                   (:orphan (uiop:strcat resistant " read -r release; exit 0"))
                   (:parent-death "ttest-e2e-supervisor -- bash -c 'trap \"\" HUP TERM; echo $BASHPID; exec sleep 60' & wait")
                   (:signal-fork (format nil "set -m; spawn() { trap '' TERM; ~A wait; }; trap spawn TERM; echo ready; sleep 60 & wait" resistant))))
         (argv (list "bash" "-c" script)))
    (flet ((launch () (t::e2e-launch-owned-program argv :input :stream :output :stream :error-output nil)))
      (case scenario
        (:parent-death (uiop:launch-program argv :input :stream :output :stream :error-output nil))
        (:signal-fork (with-test-function (t::e2e-supervised-command
                                           (lambda (command &optional root)
                                             (declare (ignore root))
                                             (list* "ttest-test-gated-supervisor" "--" command)))
                        (launch)))
        (otherwise (launch))))))

(define-test e2e-owned-containment
  :parent e2e-case-isolation
  (if (zerop (nth-value 2 (uiop:run-program '("bash" "-c" "command -v ttest-e2e-supervisor")
                                           :output nil :error-output nil :ignore-error-status t)))
      (let ((sibling (uiop:launch-program '("sleep" "60") :output nil :error-output nil)))
        (unwind-protect
             (dolist (scenario '(:resistant :orphan :signal-fork :parent-death))
               (let* ((process (launch-containment-fixture scenario))
                      (output (uiop:process-info-output process))
                      (parent (t::e2e-process-identity (uiop:process-info-pid process)))
                      (child nil))
                 (unwind-protect
                      (sb-ext:with-timeout 10
                        (when (eq scenario :signal-fork)
                          (let ((receipt (read-line output))) (is equal "ready" receipt))
                          (t::e2e-signal-process parent sb-posix:sigterm))
                        (setf child (t::e2e-process-identity (parse-integer (read-line output))))
                        (true (t::e2e-process-live-p child))
                        (ecase scenario
                          (:parent-death (t::e2e-signal-process parent sb-posix:sigkill))
                          (:orphan (release-fixture-process process)
                                   (is = 0 (uiop:wait-process process)))
                          (:signal-fork (release-fixture-process process) (t::e2e-stop-process process))
                          (:resistant (t::e2e-stop-process process)))
                        (loop while (t::e2e-process-live-p child) do (sleep 0.01))
                        (false (t::e2e-process-live-p child))
                        (true (uiop:process-alive-p sibling))
                        (format t "~&CONTAINMENT ~A PASSED~%" scenario))
                   (close (uiop:process-info-input process))
                   (when child (t::e2e-signal-process child sb-posix:sigkill))
                   (t::e2e-stop-process process))))
          (t::e2e-stop-process sibling)))
      (skip "Supervisor package is not present in the pure unit environment" (true nil))))

(define-test session-keyboard-reset
  :parent e2e
  (let* ((press '(:direction :control :ms 0 :data (:action (:kind :press :key :f))))
         (first (t::make-result :test-id "first" :io (list press)))
         (clean (t::make-result :test-id "clean" :io (list (list* :cleanup t press))))
         (skipped (t::make-result :test-id "skipped" :outcome :unobservable))
         (second (t::make-result :test-id "second" :io (list press)))
         (results (list first clean skipped second first))
         (receipt '(:after "first" :key :a :actual #(97)))
         (checks (list receipt '(:after "second" :key :a :actual #(97)))))
    (true (t::session-key-input-p first))
    (false (t::session-key-input-p clean))
    (false (t::session-key-input-p skipped))
    (true (t::session-key-checks-p results checks))
    (true (t::session-key-checks-p (list clean first) nil))
    (dolist (bad (list nil (rest checks) (reverse checks) (append checks (list receipt))
                       (cons '(:after "first" :key :a :actual #(65)) (rest checks))
                       (cons '(:after "first" :key :b :actual #(97)) (rest checks))
                       (cons '(:after "first" :key :a :actual #(97 97)) (rest checks))
                       (cons '(:after "first" :key :a :actual #(97) :actual #()) (rest checks))))
      (false (t::session-key-checks-p results bad)))
    (let ((session (make-fake-session)) (observed #(97)) (outcome :pass) (finishes 0))
      (with-test-function (t::perform-measured-input-block
                           (lambda (s steps env)
                             (declare (ignore env))
                             (is eq session s)
                             (is equal '(:press :a :event :tap) (first steps))
                             (is equal '(:bytes 97) (second (second steps)))
                             (false (t::session-io s))
                             (t::session-observe-io s :rx :octets observed nil)
                             (values outcome (list :input :actual observed))))
        (with-test-function (t::session-finish-case (lambda (s) (is eq session s) (incf finishes)))
          (t::session-observe-io session :rx :octets #(66) nil)
          (is equalp receipt (t::e2e-session-check-keyboard session "first"))
          (false (t::session-io session))
          (setf observed #())
          (fail (t::e2e-session-check-keyboard session "first") t::protocol-error)
          (false (t::session-io session))
          (setf observed #(97) outcome :fail)
          (fail (t::e2e-session-check-keyboard session "first") t::protocol-error)
          (setf outcome :pass (t::session-input-fault session) t)
          (fail (t::e2e-session-check-keyboard session "first") t::protocol-error)
          (is = 1 finishes)
          (false (t::session-io session)))))))

(define-test (e2e standard-session-plan)
  (let* ((catalog (t::load-catalog))
         (subject (t::find-subject catalog "xterm-102"))
         (standard "ecma-48")
         (roots '("ecma-48/controls/bs-moves-back-one-position#interior"
                  "ecma-48/controls/bs-moves-back-one-position#demo"))
         (cases (t::e2e-resolve-cases catalog standard :include-draft t :subject subject :selected roots))
         (ordered (t::e2e-selected-cases cases roots))
         (options (list :subject "xterm-102" :standard standard :case (getf (first ordered) :id)
                        :include-draft t))
         (pins (t::e2e-catalog-pins catalog subject standard options))
         (plan (append (t::e2e-case-plan (first ordered) "session" 1 1 pins nil)
                       (list :adapter :xterm :session-cases (t::e2e-session-cases ordered)))))
    (true (> (length ordered) (length roots)))
    (is equal ordered (t::e2e-validate-session-plan plan catalog options))
    (dolist (selection (list (rest (getf plan :session-cases))
                             (reverse (getf plan :session-cases))
                             (append (getf plan :session-cases) (getf plan :session-cases))))
      (let ((bad (copy-list plan)))
        (setf (getf bad :session-cases) selection)
        (fail (t::e2e-validate-session-plan bad catalog options) t::protocol-error)))
    (let ((bad (copy-tree plan)))
      (setf (third (second (getf bad :session-cases))) "changed")
      (fail (t::e2e-validate-session-plan bad catalog options) t::protocol-error))
    (fail (t::e2e-check-session-selection catalog subject standard :xterm ordered 2 :m3-static)
          t::usage-error)
    (fail (t::e2e-check-session-selection catalog subject standard :xterm ordered 1 :m4-glyph)
          t::usage-error)
    (let ((firmware (t::find-subject catalog "terminal-simulator-vt100")))
      (t::e2e-check-session-selection catalog firmware standard :vt100 ordered 1 :m4-glyph)
      (let ((status (t::e2e-resolve-cases
                     catalog "dec-vt320" :subject firmware :include-draft t
                     :selected '("dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final"))))
        (fail (t::e2e-check-session-selection catalog firmware "dec-vt320" :vt100 status 1 :m4-glyph)
              t::usage-error))
      (fail (t::e2e-check-session-selection catalog firmware standard :vt100 ordered 1 :m3-static)
            t::usage-error))
    (let ((reset (t::e2e-resolve-cases catalog "dec-vt100" :subject subject :include-draft t
                                       :selected '("dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin"))))
      (fail (t::e2e-check-session-selection catalog subject "dec-vt100" :xterm reset 1 :m3-static)
            t::usage-error))))

(define-test e2e-selected-plan-pins
  :parent e2e-case-isolation
  (let* ((catalog (t::load-catalog))
         (subject (t::find-subject catalog "xterm"))
         (options '(:subject "xterm" :standard "ecma-48" :include-draft t))
         (cases (t::e2e-resolve-cases catalog "ecma-48" :subject subject :include-draft t))
         (case (find-if (lambda (item) (null (getf item :assumes))) cases))
         (pins (t::e2e-catalog-pins catalog subject "ecma-48" options))
         (plan (t::e2e-case-plan case "planned" 1 1 pins nil)))
    (setf (getf options :case) (getf case :id))
    (true (getf pins :catalog))
    (true (getf pins :implementation))
    (is equal nil (t::e2e-validate-case-plan plan catalog options))
    (dolist (mutation (list (list :source-hash (make-string 64 :initial-element #\0))
                           (list :case "not-the-selected-case") (list :instance "reused")
                           (list :replay 3) (list :prerequisites '((:case "unexpected")))))
      (let ((bad (copy-tree plan)))
        (setf (getf bad (first mutation)) (second mutation))
        (fail (t::e2e-validate-case-plan bad catalog options) t::protocol-error)))
    (let ((bad (copy-tree plan)))
      (setf (getf (getf bad :pins) :config) "changed")
      (fail (t::e2e-validate-case-plan bad catalog options) t::protocol-error))))

(define-test e2e-parent-reuses-job-catalog
  :parent e2e-case-isolation
  (with-capture-directory (directory)
    (let ((root (merge-pathnames "catalog/" directory)) (work (merge-pathnames "work/" directory)))
      (dolist (file (directory (merge-pathnames "**/*.*" (fixture-root))))
        (when (pathname-name file)
          (let ((target (merge-pathnames (enough-namestring file (fixture-root)) root)))
            (ensure-directories-exist target)
            (uiop:copy-file file target))))
      (ensure-directories-exist work)
      (let* ((original #'t::load-catalog)
             (catalog (funcall original root))
             (subject (t::find-subject catalog "xterm-102"))
             (case-id "ecma-48/cursor/cup#positions")
             (options (list :subject "xterm-102" :standard "dec-vt102" :include-draft t :case (list case-id)))
             (job (list :run "job" :adapter :xterm :catalog-root (namestring root) :options options
                        :pins (t::e2e-catalog-pins catalog subject "dec-vt102" options)
                        :replays 2 :work (namestring work)))
             (loads 0) (parents nil) (checked nil))
        (with-test-function (t::load-catalog (lambda (&rest arguments) (incf loads) (apply original arguments)))
          (with-test-function (t::e2e-execute-instance
                               (lambda (job case plan parent)
                                 (push parent parents)
                                 (t::e2e-validate-case-plan plan (funcall original (getf job :catalog-root))
                                                            (list* :case (getf plan :case) (getf job :options)))
                                 (push (getf plan :instance) checked)
                                 (with-open-file (out (merge-pathnames "standards/sources.lisp" root)
                                                      :direction :output :if-exists :append)
                                   (terpri out))
                                 (values (list :case (getf case :id) :instance (getf plan :instance))
                                         (t::make-run :id (getf plan :instance)
                                                      :results (list (t::make-result :test-id (getf case :id)
                                                                                    :outcome :pass))))))
            (fail (t::e2e-run-cold-instances job) t::protocol-error)))
        (is = 1 loads)
        (is = 2 (length parents))
        (true (every (lambda (parent) (eq parent (first parents))) parents))
        (is equal '("job/1/1") checked)
        (let ((failure (t::e2e-read-object (merge-pathnames "failure.lisp" work))))
          (is equal "job/1/2" (getf failure :instance))
          (true (search "Selected-case plan does not match" (getf failure :reason))))
        (false (probe-file (merge-pathnames "aggregate.lisp" work)))))))

(define-test e2e-replay-failure-identifies-differing-check
  :parent e2e-case-isolation
  (with-capture-directory (work)
    (let* ((root (fixture-root))
           (catalog (t::load-catalog root))
           (subject (t::find-subject catalog "xterm-102"))
           (id "ecma-48/cursor/cup#positions")
           (options (list :subject "xterm-102" :standard "dec-vt102" :include-draft t :case (list id)))
           (job (list :run "job" :adapter :xterm :catalog-root (namestring root) :options options
                      :pins (t::e2e-catalog-pins catalog subject "dec-vt102" options)
                      :out (merge-pathnames "run.lisp" work) :replays 2 :work work)))
      (with-test-function (t::e2e-execute-instance
                           (lambda (job case plan parent)
                             (declare (ignore job parent))
                             (let* ((test (getf case :id)) (instance (getf plan :instance))
                                    (actual (vector (getf plan :replay)))
                                    (check (list :row-check '(:bytes 0) :actual actual :outcome :fail))
                                    (io (when (equal id test) (list (list :direction :control :data check))))
                                    (result (t::make-result :test-id test :outcome :fail :io io)))
                               (values (list :case test :instance instance)
                                       (t::make-run :id instance :results (list result))))))
        (fail (t::e2e-run-cold-instances job) t::protocol-error))
      (let ((failure (t::e2e-read-object (merge-pathnames "failure.lisp" work))))
        (is eq :error (getf failure :status))
        (is equal id (getf failure :case))
        (true (uiop:string-prefix-p "job/2/" (getf failure :instance)))
        (true (search "keyboard measurements differ" (getf failure :reason))))
      (false (probe-file (merge-pathnames "aggregate.lisp" work)))
      (false (probe-file (merge-pathnames "repeat.lisp" work))))))

(define-test e2e-selected-shard-identities
  :parent e2e-case-isolation
  (with-results-directory (root)
    (let* ((plan '(:schema 1 :run "aggregate" :instance "aggregate/1/1" :case "s/g/b#case"
                   :behaviour "s/g/b" :pins (:subject "s" :standard "s")))
           (run (t::make-run :id "aggregate/1/1" :subject "s" :standard-id "s"
                            :e2e (list :plan-hash (t::e2e-data-hash plan))
                            :results (list (t::make-result :test-id "s/g/b#case" :behaviour-id "s/g/b"
                                                          :subject "s" :run-id "aggregate/1/1" :outcome :fail))))
           (path (merge-pathnames "shard.lisp" root)))
      (t::write-run run path)
      (fail (t::e2e-validate-child-shard path plan) t::protocol-error)
      (t::e2e-write-completion path (t::run-id run) '("s/g/b#case") '("shard.lisp"))
      (is eq :fail (t::result-outcome (first (t::run-results (t::e2e-validate-child-shard path plan)))))
      (dolist (mutation '((:instance "other/1/1") (:case "s/g/b#other") (:behaviour "s/g/other")))
        (let ((bad (copy-tree plan)))
          (setf (getf bad (first mutation)) (second mutation))
          (fail (t::e2e-validate-child-shard path bad) t::protocol-error))))))

(define-test e2e-aggregate-capture-pair
  :parent e2e-evidence-finalization
  (with-results-directory (root)
    (let* ((id "s/g/b#case")
           (stem (t::file-name-safe (t::evidence-stem id nil)))
           (a (format nil "first/~A.png" stem)) (b (format nil "second/~A.png" stem))
           (first (t::make-result :test-id id :outcome :pass :conformance '(:outcome :pass :tier 1)
                                   :evidence (list (list :kind :png :path a))
                                   :visual '((:snapshot "default" :outcome :visual-unconfirmed))))
           (second (t::make-result :test-id id :outcome :pass :conformance '(:outcome :pass :tier 1)
                                    :evidence (list (list :kind :png :path b))))
           (environment (pixel-environment-fixture))
           (source (make-string 64 :initial-element #\a)))
      (write-pixel-fixture (ensure-directories-exist (merge-pathnames a root)))
      (write-pixel-fixture (ensure-directories-exist (merge-pathnames b root)))
      (t::e2e-pair-result-evidence first second
                                   (t::make-run :id "r/1/1" :environment environment)
                                   (t::make-run :id "r/2/1" :environment environment)
                                   (list :source-hash source)
                                   (t::make-run :id "r") (t::make-run :id "r-repeat")
                                   (merge-pathnames "run.lisp" root))
      (let ((left (first (t::result-evidence first))) (right (first (t::result-evidence second))))
        (true (t::evidence-item-p left))
        (true (t::evidence-item-p right))
        (is equal "default" (getf (getf left :repeat) :snapshot))
        (is equal "r-repeat" (getf (getf left :repeat) :run))
        (is equal "r/2/1" (getf (getf left :repeat) :instance))
        (is equal source (getf (getf left :repeat) :source-hash))
        (is eq :static (getf left :comparison))
        (is eq :pass (t::result-conformance-outcome first))))))

(define-test e2e-process-identity-read-race
  :parent e2e-case-isolation
  (let* ((process (uiop:launch-program '("sleep" "60") :output nil :error-output nil))
         (pid (uiop:process-info-pid process))
         (path (format nil "/proc/~D/stat" pid))
         (reader (symbol-function 'uiop:read-file-string)))
    (unwind-protect
         (progn
           (true (t::e2e-process-identity pid))
           (setf (symbol-function 'uiop:read-file-string)
                 (lambda (file &rest arguments)
                   (if (equal file path)
                       (with-open-file (stream file) (error 'stream-error :stream stream))
                       (apply reader file arguments))))
           (fail (t::e2e-process-identity pid) stream-error)
           (setf (symbol-function 'uiop:read-file-string)
                 (lambda (file &rest arguments)
                   (if (equal file path)
                       (with-open-file (stream file)
                         (sb-posix:kill pid sb-posix:sigkill)
                         (uiop:wait-process process)
                         (uiop:slurp-stream-string stream))
                       (apply reader file arguments))))
           (false (t::e2e-process-identity pid)))
      (setf (symbol-function 'uiop:read-file-string) reader)
      (when (uiop:process-alive-p process) (uiop:terminate-process process :urgent t))
      (uiop:wait-process process))))

(defun e2e-admission-fixture ()
  (let* ((environment (pixel-environment-fixture))
         (semantic (append
                    (loop for field in '(:schema :terminal :adapter-rev :font-files :font-size :palette
                                         :geometry :dpi :scale :locale :keyboard-layout :render-profile)
                          append (list field (getf environment field)))
                    '(:template-rev "fixture" :font-faces ("fixture") :font-features nil
                      :foreground "ffffff" :background "000000" :terminal-flags ("fixture")
                      :input-policy (:repeat nil) :render-policy (:blink nil)
                      :printer-policy (:enabled nil) :printer-helper nil :helper-pins ("fixture")))))
    (setf (getf environment :semantic-config-sha256) (t::semantic-config-fingerprint semantic))
    (list :schema 1 :status :admitted :instance "fixture/1/1"
          :environment environment :semantic-config semantic
          :raw-config-hashes (list (list "config" (make-string 64 :initial-element #\a)))
          :capabilities (t::e2e-capability-records '(:key (:fixture t) :screenshot (:fixture t)))
          :calibration '(:blank t :ruler t :geometry t :ascii t :independent-input t
                         :controller-preflight t :geometry-events t))))

(define-test e2e-admission-rejects-fabricated-proofs
  :parent e2e-semantic-config
  (let* ((record (e2e-admission-fixture))
         (semantic (getf record :semantic-config))
         (context (t::make-e2e-context
                   :run-id (getf record :instance) :admission record
                   :render-policy (t::%make-e2e-render-policy semantic (t::semantic-config-fingerprint semantic)))))
    (setf (getf record :capabilities)
          (t::e2e-capability-records
           (loop for key in t::*e2e-admission-capabilities* append (list key '(:hard-coded t)))))
    (fail (t::e2e-ready-capabilities context) t::protocol-error)))

(define-test e2e-admission-gate
  :parent e2e-semantic-config
  (let* ((record (e2e-admission-fixture))
         (context (t::make-e2e-context
                   :run-id "fixture/1/1" :admission record
                   :render-policy (t::%make-e2e-render-policy
                                   (copy-tree (getf record :semantic-config))
                                   (t::semantic-config-fingerprint (getf record :semantic-config))))))
    (setf (t::e2e-context-value context :admission-seal)
          (t::%make-e2e-admission-seal
           (t::e2e-data-hash record) (t::e2e-capabilities-from-records (getf record :capabilities))))
    (labels ((rejected (bad)
               (setf (t::e2e-context-value context :admission) bad)
               (fail (t::e2e-ready-capabilities context) error)))
      (is equal (t::e2e-capabilities-from-records (getf record :capabilities))
          (t::e2e-ready-capabilities context))
      (fail (t::e2e-ready-capabilities (t::make-e2e-context :run-id "fixture/1/1" :admission record)) t::protocol-error)
      (let ((bad (copy-tree record)))
        (setf (getf (getf bad :semantic-config) :terminal) :foot)
        (rejected bad)
        (setf (t::e2e-context-value context :admission) record))
      (dolist (capability t::*e2e-admission-capabilities*)
        (is eql (not (null (member capability '(:key :screenshot))))
            (getf (t::e2e-ready-capabilities context) capability)))
      (false (t::e2e-ready-capabilities
              (t::make-e2e-context :x11-admitted-capabilities '(:key t))))
      (let ((bad (copy-tree record)))
        (setf (getf bad :capabilities)
              (t::e2e-capability-records
               (loop for key in t::*e2e-admission-capabilities* append (list key '(:hard-coded t)))))
        (rejected bad))
      (let ((bad (copy-tree record)))
        (setf (getf bad :capabilities)
              (t::e2e-capability-records '(:key (:fixture t) :screenshot (:fixture t) :printer (:fixture t))))
        (rejected bad))
      (dolist (mutation '((:status :partial) (:instance "other/1/1") (:raw-config-hashes nil)
                          (:semantic-config nil) (:capabilities nil)))
        (let ((bad (copy-tree record)))
          (setf (getf bad (first mutation)) (second mutation))
          (rejected bad)))
      (dolist (field t::*environment-fields*)
        (let ((bad (copy-tree record)))
          (remf (getf bad :environment) field)
          (rejected bad)))
      (dolist (field (set-difference t::*semantic-config-fields* t::*semantic-transient-fields*))
        (let ((bad (copy-tree record)))
          (remf (getf bad :semantic-config) field)
          (setf (getf (getf bad :environment) :semantic-config-sha256)
                (t::semantic-config-fingerprint (getf bad :semantic-config)))
          (rejected bad)))
      (loop for (field nil) on (getf record :calibration) by #'cddr do
        (let ((bad (copy-tree record)))
          (remf (getf bad :calibration) field)
          (rejected bad)))
      (let ((records (getf record :capabilities)))
        (dolist (invalid (list (rest records) (cons (first records) records)
                               (cons '(:capability :unknown :status :proved :evidence (:fixture t))
                                     (rest records))))
          (fail (t::e2e-capabilities-from-records invalid) t::protocol-error)))
      (dolist (mutation '((:font-size 13) (:palette ("010101")) (:printer-policy (:enabled t))))
        (let ((bad (copy-tree record)))
          (setf (getf (getf bad :semantic-config) (first mutation)) (second mutation))
          (false (equal (getf (getf record :environment) :semantic-config-sha256)
                        (t::semantic-config-fingerprint (getf bad :semantic-config))))
          (rejected bad))))))

(defun call-with-policy-pins (function)
  (let ((fonts (symbol-function 't::e2e-observed-fonts))
        (pin (symbol-function 't::e2e-program-pin)))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-observed-fonts)
                 (lambda (adapter context)
                   (declare (ignore adapter context))
                   (mapcar (lambda (name) (list name (make-string 64 :initial-element #\a)))
                           '("DejaVuSansMono-Bold.ttf" "DejaVuSansMono-BoldOblique.ttf"
                             "DejaVuSansMono-Oblique.ttf" "DejaVuSansMono.ttf")))
                 (symbol-function 't::e2e-program-pin)
                 (lambda (program) (list :program program :file "/nix/store/fixture/bin/helper"
                                        :store "/nix/store/fixture" :package "fixture"
                                        :sha256 (make-string 64 :initial-element #\b))))
           (funcall function))
      (setf (symbol-function 't::e2e-observed-fonts) fonts (symbol-function 't::e2e-program-pin) pin))))

(define-test e2e-typed-before-render-policy
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (dolist (adapter '(:xterm :alacritty :urxvt :st :kitty :ghostty :wezterm))
         (let* ((work (merge-pathnames (format nil "~(~A~)/" adapter) root))
                (context (t::make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                             :window-class "PolicyTest" :render-profile :m3-static))
                (policy (t::e2e-build-x11-policy adapter nil context))
                (original (t::e2e-policy-data context)))
           (true (probe-file (merge-pathnames "render-policy.lisp" work)))
           (false (probe-file (merge-pathnames "config/" work)))
           (is equal (t::e2e-render-policy-fingerprint policy) (t::semantic-config-fingerprint original))
           (is equal (t::e2e-render-policy-fingerprint policy)
               (t::semantic-config-fingerprint (t::e2e-read-object (merge-pathnames "render-policy.lisp" work))))
           (true (t::e2e-validate-x11-policy adapter nil context))
           (is equal :private-cookie (getf (getf (getf original :render-policy) :display) :authentication))
           (false (getf (getf (getf original :render-policy) :display) :reset))
           (false (getf (getf (getf original :render-policy) :bus) :activation))
           (fail (t::e2e-build-x11-policy adapter nil context) t::protocol-error)
           (let ((changed (copy-tree original)))
             (setf (getf changed :font-size) 13)
             (unless (eq adapter :st) (setf (first (getf changed :palette)) "010101"))
             (setf (t::e2e-context-value context :render-policy)
                   (t::%make-e2e-render-policy changed (t::semantic-config-fingerprint changed)))
             (let* ((spec (t::e2e-launch-spec adapter nil context '("runner")))
                    (rendered (format nil "~S~{~A~}" (getf spec :argv)
                                      (mapcar #'uiop:read-file-string (getf spec :config-files)))))
               (true (search "13" rendered))
               (when (eq adapter :ghostty)
                 (true (search "keybind = ctrl+shift+i=unbind" rendered)))
               (unless (eq adapter :st) (true (search "010101" rendered)))
               (is equal '("runner") (last (getf spec :argv)))
               (false (getf spec :capabilities))))
           (setf (cadr (member :font-size (t::e2e-render-policy-data policy))) 14
                 (t::e2e-context-value context :render-policy) policy)
           (fail (t::e2e-policy-data context) t::protocol-error)))))))

(define-test e2e-case-health-boundary
  :parent e2e-case-isolation
  (dolist (outcome '(:pass :fail :deviant :unobservable :error))
    (dolist (leaked '(nil t))
      (let ((run (t::make-run :results (list (t::make-result :outcome outcome :leaked leaked
                                                            :conformance (list :outcome outcome :tier 1))))))
        (if (or leaked (eq outcome :error))
            (fail (t::e2e-check-case-health run) t::protocol-error)
            (is eq run (t::e2e-check-case-health run))))))
  (let* ((first (t::make-result :test-id "ok#case" :outcome :pass :conformance '(:outcome :pass :tier 1)))
         (retry (t::make-result :test-id "retry#demo" :outcome :error :leaked t
                                :note (format nil "missing ~C[6n~%reply" (code-char 27))
                                :conformance '(:outcome :error :tier 1)))
         (run (t::make-run :results (list first retry))))
    (true (handler-case (progn (t::e2e-check-case-health run) nil)
            (t::protocol-error (condition)
              (search "retry#demo after cleanup failed (missing \\x1B[6n\\x0Areply)"
                      (princ-to-string condition)))))))

(define-test e2e-snapshot-obligations
  :parent e2e-evidence-finalization
  (dolist (outcome '(:pass :fail :deviant :visual-unconfirmed))
    (let* ((result (t::make-result :test-id "fixture#case" :outcome outcome))
           (run (t::make-run :results (list result)))
           (case '(:snapshots ("default" "named"))))
      (fail (t::e2e-check-snapshot-obligations run case) t::protocol-error)
      (setf (t::result-evidence result)
            (loop for name in '(nil "named") collect
              (list :kind :png :path (format nil "captures/~A.png"
                                            (t::file-name-safe (t::evidence-stem "fixture#case" name))))))
      (is eq run (t::e2e-check-snapshot-obligations run case))
      (setf (t::result-evidence result) (rest (t::result-evidence result)))
      (fail (t::e2e-check-snapshot-obligations run case) t::protocol-error))))

(define-test e2e-snapshot-skipped-case
  :parent e2e-evidence-finalization
  (dolist (outcome '(:not-applicable :unsupported :unobservable :refused-by-policy))
    (let* ((case (t::make-ttest-case :id "fixture#case" :steps '((:snapshot))))
           (run (t::make-run :results (t::skipped-results (list case) outcome "Not executed"))))
      (is eq run (t::e2e-check-snapshot-obligations run '(:snapshots ("default"))))
      (setf (t::result-conformance (first (t::run-results run))) (list :outcome outcome :tier 1))
      (fail (t::e2e-check-snapshot-obligations run '(:snapshots ("default"))) t::protocol-error))))

(define-test e2e-semantic-policy-sidecar
  :parent e2e-semantic-config
  (dolist (fault '(:none :missing :changed :omitted :fingerprint :reference))
    (with-results-directory (root)
      (let* ((record (e2e-admission-fixture))
             (semantic (getf record :semantic-config))
             (work (merge-pathnames "private/" root))
             (path (merge-pathnames "public/run.lisp" root))
             (context (t::make-e2e-context
                       :work-directory work :run-id (getf record :instance) :admission record
                       :render-policy (t::%make-e2e-render-policy semantic (t::semantic-config-fingerprint semantic))
                       :admission-seal (t::%make-e2e-admission-seal
                                        (t::e2e-data-hash record)
                                        (t::e2e-capabilities-from-records (getf record :capabilities)))))
             (reference (t::e2e-finalize-policy context path))
             (sidecar (merge-pathnames (getf reference :path) (uiop:pathname-directory-pathname path)))
             (shard (results-sample-run)))
        (ensure-directories-exist work)
        (setf (t::run-id shard) (getf record :instance)
              (t::run-results shard) (list (first (t::run-results shard)))
              (t::result-evidence (first (t::run-results shard))) nil
              (t::run-environment shard) (getf record :environment)
              (t::run-e2e shard) (list :semantic-config reference))
        (let* ((ids (mapcar #'t::result-test-id (t::run-results shard)))
               (run (t::aggregate-case-shards
                     (list shard) ids :run-id "public" :environment (t::run-environment shard)
                     :e2e (list :schema 2 :admitted t :cleanup :verified :semantic-configs (list reference)))))
          (case fault
            (:fingerprint (setf (getf reference :sha256) (make-string 64 :initial-element #\0)))
            (:reference (setf (getf (t::run-e2e run) :semantic-configs) nil)))
          (t::write-run run path)
          (t::e2e-write-completion path "public" ids
                                   (if (eq fault :omitted) '("run.lisp") (t::e2e-run-files run path)))
          (uiop:delete-directory-tree work :validate t)
          (case fault
            (:missing (delete-file sidecar))
            (:changed (let ((changed (copy-tree (t::e2e-read-object sidecar))))
                        (setf (getf changed :font-size) 13)
                        (t::write-data-forms (list changed) sidecar))))
          (if (eq fault :none)
              (is equal "public" (t::run-id (t::read-run path)))
              (fail (t::read-run path) t::protocol-error)))))))

(define-test e2e-foot-policy-persistence
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let* ((context (t::make-e2e-context :work-directory root :window-class "FootPolicy"))
              (policy (t::foot-e2e-build-policy context))
              (data (t::e2e-policy-data context)))
         (false (probe-file (merge-pathnames "config/foot.ini" root)))
         (is equal (t::e2e-render-policy-fingerprint policy)
             (t::semantic-config-fingerprint (t::e2e-read-object (merge-pathnames "render-policy.lisp" root))))
         (is equal "foot" (getf (getf (getf data :render-policy) :terminal-package) :program))
         (true (assoc "src/e2e/preflight.lisp" (getf (getf data :render-policy) :sources) :test #'equal))
         (true (assoc "scripts/capture-animation.sh" (getf (getf data :render-policy) :sources) :test #'equal))
         (true (find "magick" (getf data :helper-pins) :key (lambda (pin) (getf pin :program)) :test #'equal))
         (true (find "python3" (getf data :helper-pins) :key (lambda (pin) (getf pin :program)) :test #'equal))
         (true (assoc "scripts/e2e-wayland-seat.c" (getf (getf data :render-policy) :sources) :test #'equal))
         (true (assoc "scripts/e2e-foot-text.py" (getf (getf data :render-policy) :sources) :test #'equal))
         (true (assoc "src/link-readback.lisp" (getf (getf data :render-policy) :sources) :test #'equal))
         (false (getf (getf data :terminal-flags) :text-reader))
         (true (find "ttest-e2e-wayland-seat" (getf data :helper-pins) :key (lambda (pin) (getf pin :program)) :test #'equal))
         (is eq :virtual-pointer (getf (getf data :input-policy) :pointer))
         (fail (t::foot-e2e-build-policy context) t::protocol-error))))))

(define-test e2e-foot-visible-text
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let ((context (t::make-e2e-context :work-directory root :window-class "FootPolicy" :native-text t)))
         (t::foot-e2e-build-policy context)
         (is eq :pipe-visible (getf (getf (t::e2e-policy-data context) :terminal-flags) :text-reader))
         (let* ((launch (t::e2e-launch-spec :foot nil context '("runner")))
                (file (uiop:read-file-string (first (getf launch :config-files)))))
           (true (search "pipe-visible=[/nix/store/fixture/bin/helper -IB " file))
           (true (search "e2e-foot-text.py\"] Control+Shift+F35" file))))))))

(define-test e2e-foot-link-binding :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (dolist (enabled '(nil t))
       (with-results-directory (root)
         (let ((context (t::make-e2e-context :work-directory root :window-class "FootLinks" :copy-hyperlink enabled)))
           (t::foot-e2e-build-policy context)
           (is eq (when enabled :f8-osc8-only) (getf (getf (t::e2e-policy-data context) :terminal-flags) :copy-hyperlink))
           (let* ((launch (t::e2e-launch-spec :foot nil context '("runner")))
                  (file (uiop:read-file-string (first (getf launch :config-files)))))
             (is eq enabled (not (null (search "show-urls-copy=F8" file))))
             (is eq enabled (not (null (search "style=single" file))))
             (is eq enabled (not (null (search "regex=^(ttest-no-auto-url)$" file))))
             (false (search "show-urls-launch" file)))))))))

(define-test e2e-preflight-independent-geometry
  :parent e2e
  (let ((context (t::make-e2e-context :measure-geometry
                                      (lambda (adapter context)
                                        (declare (ignore adapter context))
                                        '(:geometry (24 80) :rectangle (:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19)
                                          :client (0 0 800 456))))))
    (true (t::e2e-preflight-geometry :xterm context
                                     (t::control-json-object "geometry" #(24 80) "source" "18t" "winsize" #(24 80 800 456))
                                     '(24 80) :startup t))
    (dolist (data (list (t::control-json-object "geometry" #(24 81) "source" "18t" "winsize" #(24 81 810 456))
                        (t::control-json-object "geometry" #(24 80) "source" "18t" "winsize" #(24 81 810 456))
                        (t::control-json-object "geometry" #(24 80) "source" "cpr-and-winsize" "winsize" #(24 80 800 456))))
      (fail (t::e2e-preflight-geometry :xterm context data '(24 80) :startup t) t::protocol-error))))

(define-test e2e-native-fence-token-order
  :parent e2e
  (let* ((boundary (symbol-function 't::e2e-xgeometry-boundary))
         (measure (symbol-function 't::e2e-x11-measure-geometry))
         (rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19))
         (context (t::make-e2e-context :xgeometry-process t :geometry '(24 80) :geometry-epoch 0
                                      :text-rectangle rectangle))
         (seen nil))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-xgeometry-boundary)
                 (lambda (context token) (push (list token (getf (t::e2e-context-value context :geometry-token) :token)) seen))
                 (symbol-function 't::e2e-x11-measure-geometry)
                 (lambda (adapter context) (declare (ignore adapter context))
                   (list :geometry '(24 80) :rectangle rectangle :client '(0 0 800 456))))
           (let ((token (getf (t::e2e-geometry-begin context "test" 0 '((24 132) (24 80))) :token)))
             (true token)
             (t::e2e-geometry-end context token '(24 80) '(24 80) rectangle '(0 0 800 456))
             (is equal (list (list token nil) (list nil token)) (reverse seen))
             (false (t::e2e-context-value context :geometry-token))))
      (setf (symbol-function 't::e2e-xgeometry-boundary) boundary
            (symbol-function 't::e2e-x11-measure-geometry) measure))))

(define-test e2e-fixture-receipt-integrity
  :parent e2e
  (with-results-directory (root)
    (ensure-directories-exist root)
    (is = 0 (nth-value 2
                      (uiop:run-program
                       (list "python3" "-I"
                             (namestring (merge-pathnames "tests/e2e-fixture-receipts-test.py" (t::system-root)))
                             (namestring root))
                       :output *standard-output* :error-output *error-output* :ignore-error-status t)))))

(define-test e2e-calibration-child-follows-parent-runtime
  :parent e2e
  (let* ((context (t::make-e2e-context :work-directory #p"/work/"))
         (root (namestring (t::system-root)))
         (prefix (list "bash" (concatenate 'string root "scripts/e2e-child.sh")
                       "/work/child.exit" "/work/child.stderr" "--")))
    (let ((t::*core-helper-store* nil))
      (let ((argv (t::e2e-calibration-child-argv context)))
        (is equal prefix (subseq argv 0 5))
        (is equal "sbcl" (sixth argv))
        (is equal "(ttest::e2e-calibration-child)" (car (last argv)))))
    (let ((t::*core-helper-store* "/nix/store/0-ttest-core"))
      (is equal (append prefix (list "/nix/store/0-ttest-core/bin/ttest-core" root "--calibration-child"))
          (t::e2e-calibration-child-argv context)))))

(define-test e2e-matrix-manifest-contract
  :parent e2e
  (is = 0 (nth-value 2
                    (uiop:run-program
                     (list "python3" "-I" (namestring (merge-pathnames "tests/e2e-matrix-test.py" (t::system-root))))
                     :output *standard-output* :error-output *error-output* :ignore-error-status t))))

(define-test e2e-animation-acquisition-contract
  :parent e2e-evidence-finalization
  (let ((check (symbol-function 't::e2e-x11-check-window))
        (run (symbol-function 'uiop:run-program))
        (supervise (symbol-function 't::e2e-supervised-command)))
    (unwind-protect
         (dolist (fault '(nil :stale :changed :timestamps :analysis :missing-poster :helper))
           (with-results-directory (root)
             (let* ((context (t::make-e2e-context :work-directory root :geometry-epoch 3
                                                :text-rectangle '(:x 2 :y 2 :width 40 :height 20)))
                    (animation '(:frames 5 :interval-ms 20 :period-ms 40 :region (0 0 40 20)))
                    (request (list :name "held" :settle :immediate :animation animation
                                   :geometry-epoch (if (eq fault :stale) 2 3)))
                    (checks 0) (acquisitions 0))
               (setf (symbol-function 't::e2e-supervised-command) #'identity
                     (symbol-function 't::e2e-x11-check-window)
                     (lambda (ctx)
                       (incf checks)
                       (when (and (eq fault :changed) (= checks 2))
                         (setf (t::e2e-context-value ctx :geometry-epoch) 4))
                       "42")
                     (symbol-function 'uiop:run-program)
                     (lambda (argv &rest keys)
                       (declare (ignore keys))
                       (incf acquisitions)
                       (true (member "--admitted" argv :test #'equal))
                       (true (member "2,2,40,20" argv :test #'equal))
                       (false (member "--animation" argv :test #'equal))
                       (if (eq fault :helper) (values "" "timed out" 124)
                           (progn
                             (report-write-octets (merge-pathnames "captures/held.gif" root) (report-octets 71 73 70))
                             (unless (eq fault :missing-poster)
                               (write-pixel-fixture (merge-pathnames "captures/held-poster.png" root)))
                             (t::write-data-forms
                              (list (append (copy-list animation)
                                            (list :duration-ms (if (eq fault :analysis) 120 100)
                                                  :distinct-frames 1 :changed-pixels 0
                                                  :window-changed-pixels 0 :status :no-change)))
                              (merge-pathnames "captures/held.animation.lisp" root))
                             (t::write-data-forms
                              (list (if (eq fault :timestamps) '(1000 1025 1025 1075 1100)
                                        '(1000 1025 1050 1075 1100)))
                              (merge-pathnames "captures/held.timestamps.lisp" root))
                             (values "" "" 0)))))
               (if fault
                   (progn (fail (t::e2e-x11-capture context request))
                          (false (t::e2e-context-value context :created-media)))
                   (let ((observed (t::e2e-x11-capture context request)))
                     (is = 0 (getf (getf observed :capture) :retry-count))
                     (is = 3 (getf observed :geometry-epoch))
                     (is equal '(1000 1025 1050 1075 1100) (getf (getf observed :capture) :timestamps-ms))
                     (is = 2 (length (t::e2e-context-value context :created-media)))
                     (true (t::controller-capture-evidence observed animation :immediate))))
               (is = (if (eq fault :stale) 0 1) acquisitions))))
      (setf (symbol-function 't::e2e-x11-check-window) check
            (symbol-function 'uiop:run-program) run
            (symbol-function 't::e2e-supervised-command) supervise)))
  (fail (t::e2e-capture :foot (t::make-e2e-context) '(:animation (:frames 5))) t::protocol-error))

(define-test e2e-foot-animation-acquisition-contract
  :parent e2e-evidence-finalization
  (let ((find-node (symbol-function 't::foot-e2e-find-node))
        (run (symbol-function 'uiop:run-program))
        (supervise (symbol-function 't::e2e-supervised-command)))
    (unwind-protect
         (dolist (fault '(nil :stale :no-display :exists :changed :moved :timestamps :analysis :missing-poster :helper))
           (with-results-directory (root)
             (let* ((context (t::make-e2e-context
                              :work-directory root :window-class "FootAnim" :geometry-epoch 3
                              :text-rectangle '(:x 0 :y 0 :width 40 :height 20)
                              :wayland-environment (unless (eq fault :no-display)
                                                     '(("WAYLAND_DISPLAY" . "wayland-test")
                                                       ("SWAYSOCK" . "/tmp/sway-test.sock")))))
                    (animation '(:frames 5 :interval-ms 20 :period-ms 40 :region (0 0 40 20)))
                    (request (list :name "held" :settle :immediate :animation animation
                                   :geometry-epoch (if (eq fault :stale) 2 3)))
                    (checks 0) (acquisitions 0)
                    (existing (merge-pathnames "captures/held.gif" root)))
               (when (eq fault :exists)
                 (ensure-directories-exist existing)
                 (report-write-octets existing (report-octets 71 73 70)))
               (setf (symbol-function 't::e2e-supervised-command) #'identity
                     (symbol-function 't::foot-e2e-find-node)
                     (lambda (ctx)
                       (incf checks)
                       (when (and (eq fault :changed) (= checks 2))
                         (setf (t::e2e-context-value ctx :geometry-epoch) 4))
                       (let ((node (make-hash-table :test #'equal))
                             (rect (make-hash-table :test #'equal)))
                         (setf (gethash "x" rect) (if (and (eq fault :moved) (= checks 2)) 12 10)
                               (gethash "y" rect) 20
                               (gethash "width" rect) 40
                               (gethash "height" rect) 20
                               (gethash "pid" node) 42
                               (gethash "id" node) 7
                               (gethash "visible" node) t
                               (gethash "rect" node) rect)
                         node))
                     (symbol-function 'uiop:run-program)
                     (lambda (argv &rest keys)
                       (declare (ignore keys))
                       (incf acquisitions)
                       (true (member "--admitted" argv :test #'equal))
                       (true (member "--geometry" argv :test #'equal))
                       (true (member "10,20,40,20" argv :test #'equal))
                       (true (member "0,0,40,20" argv :test #'equal))
                       (true (member "WAYLAND_DISPLAY=wayland-test" argv :test #'equal))
                       (false (member "--animation" argv :test #'equal))
                       (if (eq fault :helper) (values "" "timed out" 124)
                           (progn
                             (report-write-octets (merge-pathnames "captures/held.gif" root) (report-octets 71 73 70))
                             (unless (eq fault :missing-poster)
                               (write-pixel-fixture (merge-pathnames "captures/held-poster.png" root)))
                             (t::write-data-forms
                              (list (append (copy-list animation)
                                            (list :duration-ms (if (eq fault :analysis) 120 100)
                                                  :distinct-frames 1 :changed-pixels 0
                                                  :window-changed-pixels 0 :status :no-change)))
                              (merge-pathnames "captures/held.animation.lisp" root))
                             (t::write-data-forms
                              (list (if (eq fault :timestamps) '(1000 1025 1025 1075 1100)
                                        '(1000 1025 1050 1075 1100)))
                              (merge-pathnames "captures/held.timestamps.lisp" root))
                             (values "" "" 0)))))
               (if fault
                   (progn (fail (t::e2e-capture :foot context request))
                          (false (t::e2e-context-value context :created-media))
                          (if (eq fault :exists)
                              (true (probe-file existing))
                              (false (probe-file existing))))
                   (let ((observed (t::e2e-capture :foot context request)))
                     (is = 0 (getf (getf observed :capture) :retry-count))
                     (is = 3 (getf observed :geometry-epoch))
                     (is equal '(0 0 40 20) (getf observed :crop))
                     (is equal '(1000 1025 1050 1075 1100) (getf (getf observed :capture) :timestamps-ms))
                     (is = 2 (length (t::e2e-context-value context :created-media)))
                     (true (t::controller-capture-evidence observed animation :immediate))))
               (is = (if (member fault '(:stale :no-display :exists)) 0 1) acquisitions))))
      (setf (symbol-function 't::foot-e2e-find-node) find-node
            (symbol-function 'uiop:run-program) run
            (symbol-function 't::e2e-supervised-command) supervise))))

(define-test e2e-stable-capture-contract
  :parent e2e-evidence-finalization
  (let ((digest (make-string 64 :initial-element #\c)))
    (dolist (fault '(nil :compact :immediate :after :window :unstable :short :garbage :collision))
      (with-results-directory (root)
        (let* ((context (t::make-e2e-context :work-directory root :geometry-epoch 3 :window '(:pid 42 :class "Owned")
                                           :text-rectangle '(:x 2 :y 2 :width 40 :height 20)))
               (sample (merge-pathnames "captures/.xinput-frame" root))
               (name (if (eq fault :compact) "sample-cursor-grid-space-1" "held"))
               (relative (format nil "captures/~A.png" name))
               (final (merge-pathnames relative root))
               (request (list :name name :settle (if (eq fault :immediate) :immediate :stable) :geometry-epoch 3))
               (checks 0) (requests nil))
          (with-test-function (t::e2e-x11-check-window
                               (lambda (ctx) (declare (ignore ctx))
                                 (incf checks)
                                 (when (and (eq fault :after) (= checks 2)) (t::control-fail "Window gone"))
                                 "42"))
            (with-test-function (t::e2e-x11-request
                                 (lambda (ctx args &optional deadline) (declare (ignore ctx))
                                   (push (list args (t::seconds-until deadline)) requests)
                                   (when (eq fault :collision)
                                     (with-open-file (out sample :direction :output :if-exists :error) (write-line "existing" out))
                                     (t::control-fail "Exclusive open failed"))
                                   (when (member fault '(nil :compact :immediate :after))
                                     (write-pixel-fixture sample))
                                   (case fault
                                     (:window "window 2") (:unstable "unstable 38") (:short (format nil "~A 2" digest))
                                     (:garbage "zzz 5") (:immediate digest) (t (format nil "~A 5" digest)))))
              (if (member fault '(nil :compact :immediate))
                  (let ((observed (t::e2e-x11-capture context request)))
                    (is equal relative (getf observed :path))
                    (is equal digest (getf observed :rgba-sha256))
                    (is = (if (eq fault :immediate) 0 4) (getf (getf observed :capture) :retry-count))
                    (is = (if (eq fault :immediate) 1 2) checks)
                    (true (probe-file final)))
                  (progn
                    (fail (t::e2e-x11-capture context request) t::protocol-error)
                    (false (probe-file final))
                    (is = (if (member fault '(:window :unstable :after)) 2 1) checks)))
              (if (eq fault :collision)
                  (is equal "existing" (uiop:read-file-line sample))
                  (false (probe-file sample)))
              (is = 1 (length requests))
              (destructuring-bind ((args remaining)) requests
                (if (eq fault :immediate)
                    (is equal '("capture" "42" 2 2 40 20) args)
                    (progn
                      (is equal (if (eq fault :compact) "capture-compact" "capture-stable") (first args))
                      (is equal '("42" 2 2 40 20) (subseq args 1 6))
                      (true (<= 1900 (seventh args) 2000))
                      (is equal '(42 "Owned") (nthcdr 7 args))
                      (true (<= 0 remaining 2))))))))))))

(define-test e2e-xgeometry-discovery-skips-xev
  :parent e2e
  (dolist (planned '(nil t))
    (let ((context (t::make-e2e-context :pid 4242 :window-class "TtestPlanned" :xgeometry-planned planned))
          (launched nil))
      (with-test-function (t::e2e-x11-command (lambda (argv &key ignore-error-status)
                                                (declare (ignore argv ignore-error-status)) (format nil "11~%")))
        (with-test-function (t::e2e-x11-window-pid (lambda (ctx id) (declare (ignore ctx id)) 4242))
          (with-test-function (t::e2e-x11-class-p (lambda (ctx id name) (declare (ignore ctx id name)) t))
            (with-test-function (t::e2e-x11-window-geometry (lambda (ctx id) (declare (ignore ctx id)) '(0 0 640 384)))
              (with-test-function (t::e2e-launch-owned-program
                                   (lambda (command &rest options) (declare (ignore options))
                                     (push command launched) :xev))
                (is equal "11" (getf (t::e2e-x11-discover context) :id))
                (if planned
                    (progn (false launched) (false (t::e2e-context-value context :x11-events)))
                    (progn (is equal '(("stdbuf" "-oL" "xev" "-id" "11" "-event" "structure")) launched)
                           (is eq :xev (t::e2e-context-value context :x11-events))))))))))))

(define-test e2e-urxvt-full-precision-colours
  :parent e2e-semantic-config
  (is equal "#cdcd00000000" (t::e2e-urxvt-color "cd0000"))
  (is equal "#ffffffffffff" (t::e2e-urxvt-color "ffffff"))
  (is equal "#000000000000" (t::e2e-urxvt-color "000000")))

(define-test e2e-policy-rejection
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let* ((context (t::make-e2e-context :work-directory root :render-profile :m3-static))
              (policy (t::e2e-build-x11-policy :xterm nil context))
              (original (t::e2e-policy-data context)))
         (dolist (field (set-difference t::*semantic-config-fields* t::*semantic-transient-fields*))
           (let ((changed (copy-tree original)))
             (remf changed field)
             (setf (t::e2e-context-value context :render-policy)
                   (t::%make-e2e-render-policy changed (t::semantic-config-fingerprint changed)))
             (fail (t::e2e-validate-x11-policy :xterm nil context) error)))
         (dolist (field '(:display :bus :renderer :terminal-package :sources :font-family))
           (let ((changed (copy-tree original)))
             (remf (getf changed :render-policy) field)
             (setf (t::e2e-context-value context :render-policy)
                   (t::%make-e2e-render-policy changed (t::semantic-config-fingerprint changed)))
             (fail (t::e2e-validate-x11-policy :xterm nil context) error)))
         (setf (t::e2e-context-value context :render-policy) policy)
         (fail (t::e2e-launch-spec :kitty nil context '("runner")) t::protocol-error)
         (let ((copy (t::e2e-policy-data context)))
           (setf (getf copy :font-size) 14)
           (is = 12 (getf (t::e2e-policy-data context) :font-size)))
         (let ((context (t::make-e2e-context :work-directory root :launch-spec '(:argv ("already")))))
           (fail (t::e2e-build-x11-policy :xterm nil context) t::protocol-error))
         (let ((context (t::make-e2e-context :work-directory root :render-profile :m3-blink)))
           (fail (t::e2e-build-x11-policy :kitty nil context) t::protocol-error)))))))

(define-test e2e-xterm-profile-resources
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let ((catalog (t::load-catalog (t::system-root))))
         (dolist (name '("xterm-102" "xterm-220" "xterm-220-8bit" "xterm-320" "xterm-420"
                         "xterm-220-udk" "xterm-220-nrcs"))
           (let ((subject (t::find-subject catalog name)) (fingerprints nil))
             (dolist (profile '(:m3-static :m3-blink))
               (let* ((work (merge-pathnames (format nil "~A/~(~A~)/" name profile) root))
                      (context (t::make-e2e-context :work-directory work :render-profile profile))
                      (policy (t::e2e-build-x11-policy :xterm subject context))
                      (resources (t::e2e-xterm-resources subject context)))
                 (true (t::e2e-validate-x11-policy :xterm subject context))
                 (push (t::e2e-render-policy-fingerprint policy) fingerprints)
                 (is equal (list (if (eq profile :m3-static) "*cursorBlink: false" "*cursorBlink: true"))
                     (remove-if-not (lambda (r) (uiop:string-prefix-p "*cursorBlink:" r)) resources))
                 (dolist (resource '("*printerFormFeed: false" "*printAttributes: 1" "*printerExtent: true"
                                     "*printRawChars: true"))
                   (true (member resource resources :test #'equal)))
                 (false (member "*printFormFeed: false" resources :test #'equal))
                 (is equal '(:enabled t :attributes 1 :form-feed nil :extent t :raw-chars t)
                     (getf (t::e2e-policy-data context) :printer-policy))
                 (dolist (resource (remove "*cursorBlink: true" (getf (t::subject-config subject) :xrm) :test #'equal))
                   (true (member resource resources :test #'equal)))
                 (setf (t::e2e-context-value context :render-profile)
                       (if (eq profile :m3-static) :m3-blink :m3-static))
                 (fail (t::e2e-validate-x11-policy :xterm subject context) t::protocol-error)))
             (false (equal (first fingerprints) (second fingerprints)))))))))
  (dolist (resources '(("*keyboardType: vt220") ("*modifyKeyboard: 0") ("*keyboardDialect: A") ("*keyboardDialect: K")))
    (is equal resources (t::e2e-xterm-subject-resources (list :xrm resources))))
  (dolist (resources '(("*keyboardType: unknown") ("*keyboardType: 220") ("*modifyKeyboard: 4")
                       ("*keyboardDialect: C") ("*keyboardDialect: AA") ("*utf8: true")
                       ("*cursorBlink: 7") ("*allowSendEvents: true") ("*printerFormFeed: true")
                       ("*printAttributes: 0") ("*printerExtent: false") ("*printRawChars: false")
                       ("*keyboardType: vt220" "*keyboardType: vt220") ("*cursorBlink: false\n*allowSendEvents: true")))
    (fail (t::e2e-xterm-subject-resources (list :xrm resources)) t::protocol-error)))

(define-test e2e-st-and-urxvt-printer-launch
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (dolist (variant '((:st (:enabled t :sink :io-file :dump :text) "-o" "Unknown printer sink")
                          (:urxvt (:enabled t :sink :print-pipe :dump :text) "-xrm" "Unknown printer command")))
         (destructuring-bind (adapter policy flag refusal) variant
           (let* ((work (merge-pathnames (format nil "~(~A~)/" adapter) root))
                  (context (t::make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                               :window-class "PrinterTest" :render-profile :m3-static)))
             (t::e2e-build-x11-policy adapter nil context)
             (is equal policy (getf (t::e2e-policy-data context) :printer-policy))
             (if (eq adapter :urxvt)
                 (is equal (t::media-sha256 (t::e2e-printer-helper-path)) (getf (t::e2e-policy-data context) :printer-helper))
                 (false (getf (t::e2e-policy-data context) :printer-helper)))
             (true (t::e2e-printer-adapter-p adapter))
             (is eq (eq adapter :st) (t::e2e-printer-io-file-p adapter))
             (let* ((argv (getf (t::e2e-launch-spec adapter nil context '("runner")) :argv))
                    (sink (namestring (t::e2e-context-value context :xterm-printer)))
                    (value (second (member flag argv :test #'equal))))
               (true (probe-file sink))
               (is = 0 (with-open-file (in sink :element-type '(unsigned-byte 8)) (file-length in)))
               (is equal (if (eq adapter :st) sink (format nil "URxvt.print-pipe: bash ~A ~A"
                                                           (uiop:escape-sh-token (namestring (t::e2e-printer-helper-path)))
                                                           (uiop:escape-sh-token sink)))
                   value)
               (is equal (if (eq adapter :st)
                             '("-o" :printer-sink)
                             (list "-xrm" :printer-helper (t::media-sha256 (t::e2e-printer-helper-path)) :printer-sink))
                   (find flag (t::e2e-semantic-launch adapter context) :key (lambda (item) (and (consp item) (first item)))
                                                                       :test #'equal))
               (setf (t::e2e-context-value context :launch-prefix)
                     (substitute (concatenate 'string value "x") value (t::e2e-context-value context :launch-prefix)
                                 :test #'equal))
               (fail (t::e2e-semantic-launch adapter context) t::protocol-error)
               (handler-case (t::e2e-semantic-launch adapter context)
                 (error (condition) (true (search refusal (princ-to-string condition))))))))))))
  (dolist (adapter '(:kitty :alacritty :foot :vt100))
    (false (t::e2e-printer-adapter-p adapter))
    (is equal '(:enabled nil) (t::e2e-x11-printer-policy adapter)))
  (is eq 't::iofile-print-session (getf (t::find-e2e-adapter :st) :session-class))
  (is eq 't::pipe-print-session (getf (t::find-e2e-adapter :urxvt) :session-class)))

(define-test e2e-alacritty-grid-scope
  :parent e2e-semantic-config
  (let ((job '(:adapter :alacritty :render-profile :m3-static :replays 2))
        (cases '((:behaviour "dec-vt100/sgr/erase-leaves-cells-unattributed"))))
    (true (getf (t::e2e-cold-job-policy job cases) :reference-grid))
    (true (t::alacritty-grid-job-p job (list (list :id t::*rendition-reset-id*))))
    (dolist (other '((:adapter :kitty) (:replays 1) (:render-profile :m4-glyph)
                     (:options (:session t)) (:options (:max-level 3))))
      (false (t::alacritty-grid-job-p (append other job) cases)))
    (false (t::alacritty-grid-job-p job '((:behaviour "dec-vt100/cursor/cup-clamps-to-screen")))))
  (call-with-policy-pins
   (lambda ()
     (dolist (enabled '(nil t))
       (with-results-directory (root)
         (let* ((context (t::make-e2e-context :work-directory root :window-class "ReferenceTest"
                                              :config-directory (merge-pathnames "config/" root)
                                              :reference-grid enabled :render-profile :m3-static)))
           (t::e2e-build-x11-policy :alacritty nil context)
           (let ((spec (t::e2e-launch-spec :alacritty nil context '("runner"))))
             (is equal (when enabled root) (getf spec :working-directory))
             (is = (if enabled 1 0) (count "--ref-test" (getf spec :argv) :test #'equal))
             (is eq (when enabled :on-exit)
                 (getf (getf (t::e2e-policy-data context) :terminal-flags) :reference-grid))))))))
  (let ((catalog (t::load-catalog)))
    (flet ((plan (id)
             (t::alacritty-grid-plan
              (t::selected-case-entry catalog (subseq id 0 (position #\/ id)) id :include-draft t))))
      (true (getf (plan "ecma-48/sgr/sgr-one-selects-bold#sets-bold") :cells))
      (is equal '((:cell 3 1 "R" :attrs nil)) (getf (plan t::*rendition-reset-id*) :cells))
      (false (plan "dec-vt220/reset/decstr-resets-character-attributes#protection"))
      (false (plan "dec-vt220/reset/decstr-resets-character-attributes#demo"))
      (false (t::alacritty-grid-form-p '(:csi "!" #\p)))
      (true (getf (plan "osc8-hyperlinks/cells/direct-switch-changes-target#scored") :links))
      (true (member '(:cell 3 2 "B" :attrs nil)
                    (getf (plan "dec-vt100/sgr/erase-leaves-cells-unattributed#ed") :cells)
                    :test #'equal))
      (false (plan "dec-vt100/cursor/cup-clamps-to-screen#col-overflow"))))
  (false (t::alacritty-grid-clauses
          '(:via (:checksum (:expect-grid (:cell 3 1 "A")))
                 (:grid-attributes (:expect-grid (:cell 3 1 "A" :attrs (:bold)))))))
  (false (t::alacritty-grid-clauses '(:via (:checksum (:expect-grid (:cell 23 1 "A"))))))
  (false (t::alacritty-grid-form-p '(:osc "52;c;?")))
  (false (t::alacritty-grid-form-p '(:bytes 34 10))))

(defun alacritty-test-export (nonce &key links (width 80))
  (let ((control (concatenate 'string nonce (if links "AB" "ABCDEFG"))))
    (t::utf8-octets
     (with-output-to-string (s)
       (write-string "{\"raw\":{\"inner\":[" s)
       (loop for row from 24 downto 1 do
         (unless (= row 24) (write-char #\, s))
         (write-string "{\"inner\":[" s)
         (loop for col from 1 to 80
               for flag = (or (and (not links) (= row 23)
                                   (case col (18 "BOLD") (20 "UNDERLINE") (21 "INVERSE")
                                         (22 "INVERSE | BOLD | UNDERLINE")))
                              (and (= row 1) (= col 1) "BOLD") "")
               for c = (cond ((and (= row 23) (<= col (length control))) (char control (1- col)))
                             ((and (= col 1) (= row 1)) #\A)
                             (t #\Space))
               do (unless (= 1 col) (write-char #\, s))
                  (format s "{\"c\":\"~C\",\"fg\":{\"Named\":\"Foreground\"},\"bg\":{\"Named\":\"Background\"},\"flags\":\"~A\",\"extra\":" c flag)
                  (if (and links (or (and (= row 23) (= col 17)) (and (= row 6) (= col 4))))
                      (format s "{\"zerowidth\":[],\"underline_color\":null,\"hyperlink\":{\"inner\":{\"id\":\"2\",\"uri\":\"https://example.invalid/~A\"}}}"
                              (if (= row 23) nonce "b"))
                      (write-string "null" s))
                  (write-char #\} s))
         (write-string "],\"occ\":80}" s))
       (format s "],\"zero\":0,\"visible_lines\":24,\"len\":24},\"columns\":~D,\"lines\":24,\"display_offset\":0,\"max_scroll_limit\":0}" width)))))

(define-test e2e-alacritty-grid-decoder
  :parent e2e
  (let ((nonce "1234567890abcdef"))
    (dolist (links '(nil t))
      (multiple-value-bind (grid urls) (t::parse-alacritty-grid (alacritty-test-export nonce :links links) '(4 3))
        (true (t::alacritty-grid-control-p grid urls nonce links))
        (false (t::alacritty-grid-control-p grid urls "0234567890abcdef" links))
        (false (t::alacritty-grid-control-p grid urls nonce (not links)))
        (if links
            (let ((plan '(:links ((6 4 :uri "https://example.invalid/b") (6 5 :uri nil)))))
              (multiple-value-bind (actual expected) (t::alacritty-grid-measure plan grid urls)
                (is equal expected actual))
              (setf (aref urls 5 3) "https://example.invalid/a")
              (multiple-value-bind (actual expected) (t::alacritty-grid-measure plan grid urls)
                (false (equal actual expected))))
            (let ((plan '(:cells ((:cell 1 1 "A" :attrs (:bold)) (:cell 24 80 " " :attrs nil) (:cursor 4 3)))))
              (multiple-value-bind (actual expected) (t::alacritty-grid-measure plan grid urls)
                (is equal expected actual))
              (setf (svref (svref (t::grid-attributes grid) 0) 0) nil)
              (multiple-value-bind (actual expected) (t::alacritty-grid-measure plan grid urls)
                (false (equal expected actual)))))))
    (fail (t::parse-alacritty-grid (alacritty-test-export nonce :width 79) nil) t::grid-readback-error)
    (is equal '(:invisible) (t::alacritty-grid-style "HIDDEN"))
    (dolist (flags '("BOLD | BOLD" "BLINK" "WRAPLINE" "BOLD INVERSE" "BOLD | " "BOLD | EXTRA"))
      (fail (t::alacritty-grid-style flags) t::grid-readback-error))))

(define-test e2e-alacritty-grid-reset-fence
  :parent e2e-case-isolation
  (let* ((id t::*rendition-reset-id*)
         (entry (t::selected-case-entry (t::load-catalog) "dec-vt220" id :include-draft t))
         (plan (t::alacritty-grid-plan entry))
         (before '((:tx (:csi "3;1" #\H)) (:tx (:csi "1;4;5;7" #\m)) (:tx (:csi "!" #\p))))
         (guard '((:tx (:csi "" #\c)) (:rx (:csi "?6" #\c))))
         (letter '((:tx (:text "R")))))
    (flet ((sent (wire)
             (let ((io (loop for (dir form) in wire
                             collect (list :direction dir :cleanup nil :octets (t::encode-form form)))))
               (t::alacritty-grid-sent-p (t::make-result :test-id id :io io) plan))))
      (true (sent (append before guard letter)))
      (true (sent (append before (list (first guard)) '((:rx (:bytes 27 91)) (:rx (:bytes 63 54 99))) letter)))
      (false (sent (append before letter)))
      (false (sent (append before (list (first guard)) letter)))
      (false (sent (append before guard '((:rx (:bytes 65))) letter)))
      (false (sent (append before (list (first guard)) '((:rx (:csi "?1;2" #\c))) letter)))
      (false (sent (append before guard)))
      (false (sent (append (butlast before) guard letter)))
      (false (sent (append before guard letter '((:tx (:csi "0" #\m)))))))))

(define-test e2e-alacritty-grid-wire
  :parent e2e
  (let ((nonce "1234567890abcdef") (forms '((:csi "4;2" #\H) (:text "X"))))
    (flet ((exchange (commands position)
             (list (list :direction :tx :octets (t::encode-forms commands))
                   (list :direction :tx :octets (t::encode-form '(:csi "6" #\n)))
                   (list :direction :tx :octets (t::encode-form t::*da1-request*))
                   (list :direction :rx :octets (t::encode-form (list :csi position #\R)))
                   (list :direction :rx :octets (t::encode-form '(:csi "?6" #\c))))))
      (let* ((plan (list :forms forms))
             (io (append (exchange forms "4;3") (exchange (t::alacritty-grid-control nonce nil) "23;24")))
             (request (list :io io :nonce nonce :cursor '(4 3) :end '(23 24)))
             (recording (t::join-octets (loop for event in io when (eq :tx (getf event :direction))
                                              collect (getf event :octets)))))
        (true (t::alacritty-grid-wire-p plan request recording "?6c"))
        (false (t::alacritty-grid-wire-p plan request recording "?1;2c"))
        (false (t::alacritty-grid-wire-p plan request (subseq recording 1) "?6c"))
        (false (t::alacritty-grid-wire-p plan request (t::join-octets (list recording #(13))) "?6c"))
        (dolist (field '((:nonce "0234567890abcdef") (:cursor (5 3)) (:end (23 23))))
          (false (t::alacritty-grid-wire-p plan (append field request) recording "?6c")))
        (setf (getf (fourth io) :octets) (t::encode-form '(:csi "4;5" #\R)))
        (false (t::alacritty-grid-wire-p plan request recording "?6c"))))))

(define-test e2e-urxvt-style-reader
  :parent e2e-semantic-config
  (false (getf (t::e2e-cold-job-policy '(:adapter :urxvt) '((:id "a"))) :batch-text-reader))
  (true (getf (t::e2e-cold-job-policy '(:adapter :urxvt) '((:id "a") (:id "b" :native-text t)))
              :batch-text-reader))
  (call-with-policy-pins
   (lambda ()
     (let ((fingerprints nil))
       (dolist (enabled '(nil t))
         (with-results-directory (root)
           (let* ((config (merge-pathnames "config/" root))
                  (context (t::make-e2e-context :work-directory root :window-class "StyleTest"
                                                :config-directory config :native-text enabled
                                                :render-profile :m3-static)))
             (t::e2e-build-x11-policy :urxvt nil context)
             (let* ((policy (t::e2e-policy-data context))
                    (flags (getf policy :terminal-flags))
                    (spec (t::e2e-launch-spec :urxvt nil context '("runner")))
                    (argv (getf spec :argv))
                    (lib (member "-perl-lib" argv :test #'equal)))
               (push (t::semantic-config-fingerprint policy) fingerprints)
               (is equal "" (second (member "-perl-ext-common" argv :test #'equal)))
               (is equal (if enabled "ttest-attributes" "") (second (member "-perl-ext" argv :test #'equal)))
               (is equal (when enabled '(:ttest-attributes)) (getf flags :perl-extensions))
               (if enabled
                   (let* ((path (first (getf spec :config-files)))
                          (source "src/e2e/adapters/urxvt-attributes.pl"))
                     (is equal (namestring config) (second lib))
                     (is equal "ttest-attributes" (file-namestring path))
                     (is equal (t::media-sha256 path)
                         (second (assoc source (getf (getf policy :render-policy) :sources) :test #'equal)))
                     (setf (t::e2e-context-value context :launch-prefix) (copy-list argv))
                     (true (member '("-perl-lib" :generated-config)
                                   (t::e2e-semantic-launch :urxvt context) :test #'equal))
                     (setf (t::e2e-context-value context :launch-prefix) '("-perl-lib" "/tmp"))
                     (fail (t::e2e-semantic-launch :urxvt context) t::protocol-error))
                   (progn (false lib) (false (getf spec :config-files))))))))
       (false (equal (first fingerprints) (second fingerprints)))))))

(define-test e2e-native-readback-launch
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let ((descriptors '()) (count 0))
         (labels ((context ()
                    (let ((work (merge-pathnames (format nil "instance-~D/" (incf count)) root)))
                      (ensure-directories-exist work)
                      (t::make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                           :window-class "ReadbackTest" :render-profile :m3-static)))
                  (alias (context)
                    (let ((fd (sb-posix:open (namestring (t::e2e-context-value context :work-directory)) sb-posix:o-rdonly)))
                      (push fd descriptors)
                      (format nil "/proc/~D/fd/~D/" (sb-posix:getpid) fd)))
                  (argv (control standard case)
                    (list "runner" "--standard" standard "--case" case "--control" (concatenate 'string "unix:" control "control.sock")))
                  (build (adapter context standard)
                    (t::e2e-build-route-policy :x11 adapter nil context (list :options (list :standard standard))))
                  (flags (context) (getf (t::e2e-policy-data context) :terminal-flags))
                  (fingerprint (context) (t::e2e-render-policy-fingerprint (t::e2e-context-value context :render-policy)))
                  (work-runtime (context)
                    (namestring (merge-pathnames "runtime/" (t::e2e-context-value context :work-directory))))
                  (runtime (spec) (cdr (assoc "XDG_RUNTIME_DIR" (getf spec :env) :test #'equal)))
                  (config (spec) (uiop:read-file-string (first (getf spec :config-files))))
                  (refusal (thunk) (handler-case (progn (funcall thunk) nil)
                                     (t::protocol-error (condition) (princ-to-string condition)))))
           (unwind-protect
                (let ((link "osc8-hyperlinks/cells/overwrite-clears-link#scored") (plain "ecma-48/reports/cpr-reply#answered")
                      (fingerprints '()))
                  (let* ((context (context)) (alias (alias context)))
                    (build :kitty context "osc8-hyperlinks")
                    (is eq :socket-only (getf (flags context) :remote-control))
                    (push (fingerprint context) fingerprints)
                    (let ((spec (t::e2e-launch-spec :kitty nil context (argv alias "osc8-hyperlinks" link))))
                      (true (search (format nil "~%allow_remote_control socket-only~%listen_on unix:${XDG_RUNTIME_DIR}/osc8-{kitty_pid}.sock~%")
                                    (config spec)))
                      (is equal (concatenate 'string alias "runtime/") (runtime spec))
                      (is equal (truename (work-runtime context)) (truename (runtime spec)))))
                  (let* ((context (context)) (alias (alias context))
                         (standard "kitty-keyboard-protocol")
                         (case "kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape"))
                    (setf (t::e2e-context-value context :isolated-shortcut) :escape)
                    (build :kitty context standard)
                    (let* ((child (append (t::e2e-shortcut-child-command context) (list "--initial")
                                          (argv alias standard case)))
                           (spec (t::e2e-launch-spec :kitty nil context child)))
                      (is equal (concatenate 'string alias "runtime/") (runtime spec))
                      (is equal (truename (runtime spec)) (truename (work-runtime context)))
                      (is equal (append (list "env" (concatenate 'string "XDG_RUNTIME_DIR=" (work-runtime context)))
                                        child)
                          (member "env" (getf spec :argv) :test #'equal))))
                  (let ((context (context)))
                    (build :kitty context "ecma-48")
                    (false (getf (flags context) :remote-control))
                    (is equal (t::e2e-x11-template-policy :kitty nil) (flags context))
                    (push (fingerprint context) fingerprints)
                    (let ((spec (t::e2e-launch-spec :kitty nil context (argv (alias context) "ecma-48" plain))))
                      (true (search (format nil "~%allow_remote_control no~%background") (config spec)))
                      (false (search "listen_on" (config spec)))
                      (is equal (work-runtime context) (runtime spec))))
                  (false (equal (first fingerprints) (second fingerprints)))
                  (let ((context (context)))
                    (build :kitty context "ecma-48")
                    (true (search "without remote control"
                                  (refusal (lambda () (t::e2e-launch-spec :kitty nil context (argv (alias context) "osc8-hyperlinks" link)))))))
                  (let ((context (context)))
                    (build :kitty context "osc8-hyperlinks")
                    (setf (t::e2e-context-value context :native-readback) nil)
                    (true (search "typed X11 policy"
                                  (refusal (lambda () (t::e2e-launch-spec :kitty nil context (argv (alias context) "osc8-hyperlinks" link)))))))
                  (let ((context (context)))
                    (build :kitty context "ecma-48")
                    (setf (t::e2e-context-value context :native-readback) t)
                    (true (search "typed X11 policy"
                                  (refusal (lambda () (t::e2e-launch-spec :kitty nil context (argv (alias context) "ecma-48" plain)))))))
                  (dolist (adapter '(:kitty :wezterm))
                    (let ((context (context)) (other (context)))
                      (build adapter context "osc8-hyperlinks")
                      (true (search "control listener in this instance directory"
                                    (refusal (lambda () (t::e2e-launch-spec adapter nil context (argv (alias other) "osc8-hyperlinks" link))))))))
                  (let ((context (context)))
                    (build :wezterm context "osc8-hyperlinks")
                    (true (search "control listener in this instance directory"
                                  (refusal (lambda () (t::e2e-launch-spec :wezterm nil context (argv "/tmp/" "osc8-hyperlinks" link)))))))
                  (let* ((context (context)) (alias (alias context)))
                    (build :wezterm context "osc8-hyperlinks")
                    (is equal (t::e2e-x11-template-policy :wezterm nil) (flags context))
                    (is equal (concatenate 'string alias "runtime/")
                        (runtime (t::e2e-launch-spec :wezterm nil context (argv alias "osc8-hyperlinks" link)))))
                  (let ((context (context)))
                    (build :wezterm context "ecma-48")
                    (is equal (work-runtime context)
                        (runtime (t::e2e-launch-spec :wezterm nil context (argv (alias context) "ecma-48" plain)))))
                  (dolist (adapter '(:alacritty :ghostty :xterm :st :urxvt))
                    (let ((context (context)))
                      (build adapter context "osc8-hyperlinks")
                      (is equal (t::e2e-x11-template-policy adapter nil) (flags context))
                      (is equal (work-runtime context)
                          (runtime (t::e2e-launch-spec adapter nil context (argv (alias context) "osc8-hyperlinks" link)))))))
             (dolist (fd descriptors) (ignore-errors (sb-posix:close fd))))))))))

(define-test e2e-x11-physical-keypad-identities
  :parent e2e-case-isolation
  (loop for key in '(:kp-0 :kp-1 :kp-2 :kp-3 :kp-4 :kp-5 :kp-6 :kp-7 :kp-8 :kp-9)
        for expected in '("KP_Insert" "KP_End" "KP_Down" "KP_Next" "KP_Left"
                          "KP_Begin" "KP_Right" "KP_Home" "KP_Up" "KP_Prior")
        do (is equal expected (first (t::e2e-x11-key-designation key))))
  (is equal "KP_Delete" (first (t::e2e-x11-key-designation :kp-decimal)))
  (is equal "KP_Enter" (first (t::e2e-x11-key-designation :kp-enter)))
  (is equal "KP_Add" (first (t::e2e-x11-key-designation :kp-add))))

(define-test e2e-x11-lock-restoration
  :parent e2e-case-isolation
  (let ((command (symbol-function 't::e2e-x11-request)))
    (unwind-protect
         (dolist (before '((:locked-mods 0 :locked-group 0) (:locked-mods 18 :locked-group 2)))
           (dolist (fault '(nil :action :restore))
             (let ((state (copy-list before)) (restores 0) (reads 0)
                   (context (t::make-e2e-context)))
               (setf (symbol-function 't::e2e-x11-request)
                     (lambda (ctx argv)
                       (assert (eq ctx context))
                       (cond ((equal argv '("locks"))
                              (incf reads) (prin1-to-string state))
                             ((equal (first argv) "restore-locks")
                              (incf restores)
                              (unless (eq fault :restore)
                                (setf state (list :locked-mods (second argv)
                                                  :locked-group (third argv)))) "ok")
                             (t (error "Unexpected lock helper command")))))
               (flet ((action ()
                        (setf state '(:locked-mods 16 :locked-group 1))
                        (when (eq fault :action) (error "Input failed"))
                        :acted))
                 (if fault
                     (fail (t::e2e-x11-call-with-preserved-locks context #'action) error)
                     (is eq :acted (t::e2e-x11-call-with-preserved-locks context #'action))))
               (is = 1 restores)
               (is = 2 reads)
               (unless (eq fault :restore)
                 (is equal before state)
                 (is equal (list :before before :after before)
                     (t::e2e-context-value context :x11-lock-restoration))))))
      (setf (symbol-function 't::e2e-x11-request) command))))

(define-test e2e-x11-held-key-lock-restoration
  :parent e2e-case-isolation
  (let ((command (symbol-function 't::e2e-x11-request))
        (device (symbol-function 't::e2e-x11-device)))
    (unwind-protect
         (dolist (before '((:locked-mods 16 :locked-group 0) (:locked-mods 18 :locked-group 1)))
           (dolist (fault '(nil t))
             (let ((state (copy-list before)) (reads 0) (restores 0)
                   (context (t::make-e2e-context :x11-held-keys '("KP_1"))))
               (setf (symbol-function 't::e2e-x11-request)
                     (lambda (ctx argv)
                       (assert (eq ctx context))
                       (cond ((equal argv '("locks"))
                              (incf reads) (prin1-to-string state))
                             ((equal (first argv) "restore-locks")
                              (incf restores)
                              (setf state (list :locked-mods (second argv)
                                                :locked-group (third argv))) "ok")
                             (t (error "Unexpected lock helper command")))))
               (setf (symbol-function 't::e2e-x11-device)
                     (lambda (actual kind key down)
                       (assert (and (eq actual context) (eq kind :key) (equal key "KP_1") (null down)))
                       (setf state '(:locked-mods 0 :locked-group 0)
                             (t::e2e-context-value context :x11-held-keys) nil)
                       (when fault (error "Injected release failure"))))
               (if fault
                   (fail (t::e2e-x11-release-all context) error)
                   (finish (t::e2e-x11-release-all context)))
               (is equal before state)
               (is = 2 reads)
               (is = 1 restores)
               (is equal (list :before before :after before)
                   (t::e2e-context-value context :x11-lock-restoration)))))
      (setf (symbol-function 't::e2e-x11-request) command
            (symbol-function 't::e2e-x11-device) device))))

(define-test e2e-animation-helper-timeout-covers-encoding
  :parent e2e
  (let* ((animation '(:frames 41 :interval-ms 100))
         (capture 4.1)
         (idle-encoding 3.6))
    (true (> (t::e2e-animation-helper-timeout animation)
             (+ capture 4 (* 4 t::*e2e-animation-encode-limit-seconds*) -0.001)))
    (true (> t::*e2e-animation-encode-limit-seconds* (* 4 idle-encoding)))))

(define-test e2e-animation-control-deadlines-cover-encoding
  :parent e2e
  (let* ((animation '(:frames 41 :interval-ms 100))
         (request (list :animation animation))
         (message (t::control-plist-json request))
         (controller (t::%make-controller)))
    (is = 1291/10 (t::control-request-limit controller :screenshot request nil))
    (is = 1291/10 (t::e2e-control-request-limit message))
    (is = 1 (- (t::e2e-control-request-limit message) (t::e2e-animation-helper-timeout animation)))
    (is = 5 (t::control-request-limit controller :screenshot nil nil))
    (is = 5 (t::e2e-control-request-limit (t::control-plist-json nil)))
    (is = 2 (t::control-request-limit controller :screenshot request 2))))

(defmethod t::admission-host ((policy (eql :fixture)) controller adapter context plan)
  (list controller adapter context plan))

(defmethod t::admission-child ((policy (eql :fixture)) controller adapter transport)
  (list controller adapter transport))

(defmethod t::validate-admission-record ((policy (eql :fixture)) context record)
  (eq (getf record :fixture-proof) (t::e2e-context-value context :challenge)))

(define-test adapter-selects-admission-policy
  :parent e2e-semantic-config
  (let ((t::*e2e-adapters* (make-hash-table :test #'eq)))
    (t::register-e2e-adapter :fixture :admission-policy :fixture)
    (is equal '(:control :fixture :context :plan) (t::e2e-preflight-host :control :fixture :context :plan))
    (is equal '(:control :fixture :transport) (t::e2e-preflight-child :control :fixture :transport))
    (let* ((semantic '(:terminal :fixture))
           (record (list :instance "fixture" :capabilities (t::e2e-capability-records nil) :fixture-proof :nonce))
           (context (t::make-e2e-context :run-id "fixture" :challenge :nonce :admission record
                     :render-policy (t::%make-e2e-render-policy semantic (t::semantic-config-fingerprint semantic)))))
      (fail (t::e2e-ready-capabilities context) t::protocol-error)
      (setf (t::e2e-context-value context :admission-seal)
            (t::%make-e2e-admission-seal (t::e2e-data-hash record)
                                         (t::e2e-capabilities-from-records (getf record :capabilities))))
      (true (t::e2e-ready-capabilities context))
      (setf (t::e2e-context-value context :run-id) "other")
      (fail (t::e2e-ready-capabilities context) t::protocol-error)
      (setf (t::e2e-context-value context :run-id) "fixture"
            (t::e2e-context-value context :challenge) :other)
      (fail (t::e2e-ready-capabilities context) t::protocol-error))
    (fail (t::register-e2e-adapter :fixture-unknown-backend :backend :no-such-backend) t::protocol-error)
    (fail (t::find-e2e-adapter :fixture-unknown-backend) t::protocol-error)))

(define-test previously-recorded-policy-refused-at-launch
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let* ((context (t::make-e2e-context :work-directory root :render-profile :m3-static))
              (policy (t::e2e-build-x11-policy :xterm nil context))
              (pin (symbol-function 't::e2e-program-pin)))
         (unwind-protect
              (dolist (changed '("ttest-e2e-xinput" "ttest-e2e-xrecord" "xkbcomp"))
                (setf (symbol-function 't::e2e-program-pin)
                      (lambda (name)
                        (let ((data (funcall pin name)))
                          (when (equal name changed)
                            (setf (getf data :sha256) (make-string 64 :initial-element #\c)))
                          data)))
                (fail (t::e2e-launch-spec :xterm nil context '("runner")) t::protocol-error)
                (false (t::e2e-context-value context :launch-spec))
                (is equal (t::e2e-render-policy-fingerprint policy)
                    (t::semantic-config-fingerprint (t::e2e-read-object (merge-pathnames "render-policy.lisp" root)))))
           (setf (symbol-function 't::e2e-program-pin) pin))
         (true (t::e2e-validate-x11-policy :xterm nil context))
         (let* ((changed (t::e2e-policy-data context))
                (render (getf changed :render-policy))
                (sources (copy-tree (getf render :sources))))
           (setf (second (first sources)) (make-string 64 :initial-element #\d)
                 (getf render :sources) sources
                 (getf changed :render-policy) render
                 (getf changed :adapter-rev) (t::canonical-fingerprint sources)
                 (getf changed :template-rev) (getf changed :adapter-rev)
                 (t::e2e-context-value context :render-policy)
                 (t::%make-e2e-render-policy changed (t::semantic-config-fingerprint changed)))
           (fail (t::e2e-validate-x11-policy :xterm nil context) t::protocol-error)))))))

(define-test vt100-policy-refuses-changed-helper
  :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (with-results-directory (root)
       (let ((binary (symbol-function 't::e2e-vt100-binary))
             (chart (symbol-function 't::e2e-vt100-chart-fingerprint))
             (sources (symbol-function 't::e2e-vt100-sources))
             (pin (symbol-function 't::e2e-program-pin)))
         (unwind-protect
              (let ((context (t::make-e2e-context :work-directory root :render-profile :m4-glyph)))
                (setf (symbol-function 't::e2e-vt100-binary)
                      (lambda ()
                        (values (list :program "vt100" :file "/nix/store/fixture-terminal-simulator-flat/bin/vt100"
                                      :store "/nix/store/fixture-terminal-simulator-flat"
                                      :package "terminal-simulator-flat-fixture"
                                      :sha256 (make-string 64 :initial-element #\d))
                                (make-string 64 :initial-element #\e)))
                      (symbol-function 't::e2e-vt100-chart-fingerprint) (lambda () "fixture-chart")
                      (symbol-function 't::e2e-vt100-sources)
                      (lambda () (list (list "src/e2e/adapters/vt100.lisp" (make-string 64 :initial-element #\f)))))
                (t::e2e-build-vt100-policy context)
                (true (t::e2e-validate-vt100-policy context))
                (setf (t::e2e-context-value context :window-class) "vt100-test")
                (with-test-function (t::e2e-vt100-root-visual (lambda () "fixture"))
                  (let ((spec (t::e2e-launch-spec :vt100 nil context '("ttest"))))
                    (is equal "1" (cdr (assoc "VT100_XONXOFF" (getf spec :env) :test #'equal)))))
                (setf (symbol-function 't::e2e-program-pin)
                      (lambda (name)
                        (let ((data (funcall pin name)))
                          (when (equal name "ttest-e2e-xinput")
                            (setf (getf data :sha256) (make-string 64 :initial-element #\c)))
                          data)))
                (fail (t::e2e-validate-vt100-policy context) t::protocol-error))
           (setf (symbol-function 't::e2e-vt100-binary) binary
                 (symbol-function 't::e2e-vt100-chart-fingerprint) chart
                 (symbol-function 't::e2e-vt100-sources) sources
                 (symbol-function 't::e2e-program-pin) pin)))))))

(defparameter *wezterm-default-config-sha256*
  '((:m3-static . "2ef66df3e35baf7aa496be977d16775301e73bee4e1acd549d794d12a545bb53")
    (:m4-glyph . "95c7764e5f04dd35e90a1c28bd3f0c524a5e7f6c0d696dcafa811fc9b3dd090e")))

(defun wezterm-generated-config (root label subject profile &key policy)
  (let* ((work (merge-pathnames (format nil "~A/" label) root))
         (context (t::make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                      :window-class "GoldenTest" :render-profile profile)))
    (ensure-directories-exist work)
    (when policy (t::e2e-build-x11-policy :wezterm subject context))
    (let* ((spec (t::e2e-launch-spec :wezterm subject context '("runner")))
           (file (first (getf spec :config-files))))
      (values (uiop:read-file-string file) (t::media-sha256 file) context spec))))

(define-test wezterm-kitty-keyboard-variant
  :parent e2e-semantic-config
  (let* ((catalog (t::load-catalog))
         (default (t::find-subject catalog "wezterm"))
         (variant (t::find-subject catalog "wezterm-kitty-keyboard"))
         (line (format nil "enable_kitty_keyboard=true,~%")))
    (is equal "wezterm" (t::subject-program variant))
    (is eq :wezterm (getf (t::subject-config variant) :e2e-adapter))
    (true (t::e2e-check-subject :wezterm variant))
    (false (t::wezterm-config-options default))
    (is equal '(:enable-kitty-keyboard t) (t::wezterm-config-options variant))
    (call-with-policy-pins
     (lambda ()
       (with-results-directory (root)
         (loop for (profile . golden) in *wezterm-default-config-sha256*
               for n from 0
               do (multiple-value-bind (text hash) (wezterm-generated-config root (format nil "nil-~D" n) nil profile)
                    (declare (ignore text))
                    (is equal golden hash))
                  (multiple-value-bind (default-text hash)
                      (wezterm-generated-config root (format nil "default-~D" n) default profile)
                    (is equal golden hash)
                    (false (search "kitty" default-text))
                    (let* ((variant-text (wezterm-generated-config root (format nil "variant-~D" n) variant profile))
                           (at (search line variant-text)))
                      (true at)
                      (false (search "enable_kitty_keyboard" variant-text :start2 (1+ at)))
                      (is equal default-text
                          (concatenate 'string (subseq variant-text 0 at)
                                       (subseq variant-text (+ at (length line))))))))
         (multiple-value-bind (default-text default-hash default-context)
             (wezterm-generated-config root "default-policy" default :m3-static :policy t)
           (declare (ignore default-text))
           (multiple-value-bind (variant-text variant-hash variant-context)
               (wezterm-generated-config root "variant-policy" variant :m3-static :policy t)
             (true (search line variant-text))
             (is equal (cdr (assoc :m3-static *wezterm-default-config-sha256*)) default-hash)
             (isnt equal default-hash variant-hash)
             (let ((default-policy (t::e2e-policy-data default-context))
                   (variant-policy (t::e2e-policy-data variant-context)))
               (is equal '(:tab-bar nil :decorations :none :wayland nil :front-end :opengl :updates nil
                           :always-new-process t :padding (0 0 0 0) :cursor :steady)
                   (getf default-policy :terminal-flags))
               (is equal (append (getf default-policy :terminal-flags) '(:enable-kitty-keyboard t))
                   (getf variant-policy :terminal-flags))
               (let ((stripped (copy-list variant-policy)))
                 (setf (getf stripped :terminal-flags) (getf default-policy :terminal-flags))
                 (is equal (t::semantic-config-fingerprint default-policy) (t::semantic-config-fingerprint stripped)))
               (isnt equal (t::e2e-render-policy-fingerprint (t::e2e-context-value default-context :render-policy))
                     (t::e2e-render-policy-fingerprint (t::e2e-context-value variant-context :render-policy)))
               (true (t::e2e-validate-x11-policy :wezterm default default-context))
               (true (t::e2e-validate-x11-policy :wezterm variant variant-context))
               (fail (t::e2e-validate-x11-policy :wezterm variant default-context) t::protocol-error)
               (fail (t::e2e-validate-x11-policy :wezterm default variant-context) t::protocol-error)
               (fail (t::e2e-validate-x11-policy :wezterm nil variant-context) t::protocol-error))))
         (let ((context (t::make-e2e-context :work-directory (merge-pathnames "cross/" root)
                                            :config-directory (merge-pathnames "cross/config/" root)
                                            :window-class "GoldenTest" :render-profile :m3-static)))
           (ensure-directories-exist (merge-pathnames "cross/" root))
           (t::e2e-build-x11-policy :wezterm default context)
           (fail (t::e2e-launch-spec :wezterm variant context '("runner")) t::protocol-error)
           (false (probe-file (merge-pathnames "cross/config/wezterm.lua" root)))))))))

(defun call-with-fixture-terminfo (function)
  (let ((terminfo (symbol-function 't::e2e-package-terminfo)))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-package-terminfo)
                 (lambda (variable) (format nil "/nix/store/fixture-~(~A~)/share/terminfo" variable)))
           (funcall function))
      (setf (symbol-function 't::e2e-package-terminfo) terminfo))))

(define-test alacritty-keyboard-terminfo :parent e2e-semantic-config
  (call-with-policy-pins
   (lambda ()
     (call-with-fixture-terminfo
      (lambda ()
        (dolist (stimuli '(nil ((:down nil nil :tap))))
          (with-results-directory (root)
            (let ((context (t::make-e2e-context :work-directory root :window-class "TerminfoTest"
                                                :config-directory (merge-pathnames "config/" root)
                                                :x11-case-stimuli stimuli :render-profile :m3-static)))
              (t::e2e-build-x11-policy :alacritty nil context)
              (let* ((spec (t::e2e-launch-spec :alacritty nil context '("runner")))
                     (env (getf spec :env))
                     (expected (and stimuli "/nix/store/fixture-ttest_terminfo_alacritty/share/terminfo")))
                (false (assoc "TERM" env :test #'equal))
                (dolist (key '("TERMINFO" "TERMINFO_DIRS"))
                  (is = (if stimuli 1 0) (count key env :key #'car :test #'equal))
                  (is equal expected (cdr (assoc key env :test #'equal)))))))))))))

(defun kr-generated-launch (root label adapter subject)
  (let* ((work (merge-pathnames (format nil "~A/" label) root))
         (context (t::make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                      :window-class "GoldenTest" :render-profile :m3-static)))
    (ensure-directories-exist work)
    (t::e2e-build-x11-policy adapter subject context)
    (let ((spec (t::e2e-launch-spec adapter subject context '("runner"))))
      (values spec (uiop:read-file-string (first (getf spec :config-files))) context work))))

(define-test copy-hyperlink-job-policy :parent e2e
  (let* ((opts '(:standard "osc8-hyperlinks"))
         (job (list :adapter :contour :options opts :render-profile :m3-static :replays 2))
         (links (list (list :behaviour (first t::*link-cases*))))
         (parser '(:behaviour "osc8-hyperlinks/parser/st-keeps-control-text-invisible"))
         (plain (t::make-e2e-context))
         (readback (t::make-e2e-context :copy-hyperlink t)))
    (true (getf (t::e2e-cold-job-policy job links) :copy-hyperlink))
    (true (getf (t::e2e-cold-job-policy job (cons parser links)) :copy-hyperlink))
    (false (getf (t::e2e-cold-job-policy job (list parser)) :copy-hyperlink))
    (false (t::copy-hyperlink-job-p job (cons '(:behaviour "keyboard") links)))
    (false (t::copy-hyperlink-job-p job (cons (list* :key-stimuli '(:f8) parser) links)))
    (dolist (change (list '(:replays 1) '(:adapter :ghostty) '(:render-profile :m4-glyph)
                          (list :options (list* :session t opts)) (list :options (list* :max-level 5 opts))))
      (false (t::copy-hyperlink-job-p (append change job) links)))
    (false (search "input_mapping" (t::contour-e2e-config plain)))
    (true (search "key: F8, action: CopyHyperlink" (t::contour-e2e-config readback)))
    (true (search "mouse: Middle, action: PasteSelection" (t::contour-e2e-config readback)))
    (false (getf (t::e2e-x11-terminal-flags :contour nil plain) :copy-hyperlink))
    (is eq :f8 (getf (t::e2e-x11-terminal-flags :contour nil readback) :copy-hyperlink))
    (true (t::copy-hyperlink-job-p (list* :adapter :rio job) links))
    (false (search "hints" (t::rio-e2e-config plain)))
    (let ((config (t::rio-e2e-config readback)))
      (true (search "action = \"Copy\"" config))
      (true (search "hyperlinks = true" config))
      (false (search "regex" config))
      (false (search "Open" config)))
    (false (getf (t::e2e-x11-terminal-flags :rio nil plain) :copy-hyperlink))
    (is eq :f8-hints (getf (t::e2e-x11-terminal-flags :rio nil readback) :copy-hyperlink))))

(define-test kr-rio-contour-adapters
  :parent e2e-semantic-config
  (let* ((catalog (t::load-catalog))
         (rio (t::find-subject catalog "rio"))
         (contour (t::find-subject catalog "contour")))
    (is equal "rio" (t::subject-program rio))
    (is equal "contour" (t::subject-program contour))
    (true (t::e2e-check-subject :rio rio))
    (true (t::e2e-check-subject :contour contour))
    (is equal '("rio") (t::subject-declared-claims rio))
    (is equal '("contour") (t::subject-declared-claims contour))
    (call-with-policy-pins
     (lambda ()
       (call-with-fixture-terminfo
        (lambda ()
          (with-results-directory (root)
            (multiple-value-bind (spec text context work) (kr-generated-launch root "rio" :rio rio)
              (let ((env (getf spec :env)))
                (is equal work (getf spec :working-directory))
                (is equal (list "rio" "--app-id" "GoldenTest" "-e" "runner") (getf spec :argv))
                (dolist (line '("[window]" "columns = 80" "rows = 24" "decorations = \"Disabled\"" "mode = \"Plain\""
                                "backend = \"Vulkan\"" "margin = [0]" "padding = [0]" "border-width = 0"
                                "confirm-before-quit = false" "shell-integration = false" "audio = false"
                                "family = \"DejaVu Sans Mono\"" "blinking = false" "light-white = '#ffffff'"))
                  (true (search line text)))
                (false (search "strategy" text))
                (is equal (namestring (merge-pathnames "config/rio/" work)) (cdr (assoc "RIO_CONFIG_HOME" env :test #'equal)))
                (is equal "/nix/store/fixture-ttest_terminfo_rio/share/terminfo" (cdr (assoc "TERMINFO" env :test #'equal)))
                (is equal (cdr (assoc "TERMINFO" env :test #'equal)) (cdr (assoc "TERMINFO_DIRS" env :test #'equal)))
                (is equal "/run/opengl-driver/share/vulkan/icd.d/lvp_icd.x86_64.json"
                    (cdr (assoc "VK_ICD_FILENAMES" env :test #'equal)))
                (dolist (name t::*e2e-confined-homes*)
                  (let ((value (cdr (assoc name env :test #'equal))))
                    (true value)
                    (true (uiop:string-prefix-p (namestring work) value))))
                (is equal '(0 2 0 0) (t::e2e-context-value context :insets))
                (let ((policy (t::e2e-policy-data context)))
                  (is equal (t::e2e-x11-template-policy :rio rio) (getf policy :terminal-flags))
                  (is equal '(:api :vulkan :software t :driver :lavapipe) (getf (getf policy :render-policy) :renderer))
                  (is eq :shift-insert (getf (getf policy :input-policy) :paste))
                  (true (member "src/e2e/adapters/rio.lisp" (getf (getf policy :render-policy) :sources)
                                :key #'first :test #'equal))
                  (true (t::e2e-validate-x11-policy :rio rio context))
                  (fail (t::e2e-validate-x11-policy :contour contour context) t::protocol-error))))
            (multiple-value-bind (spec text context work) (kr-generated-launch root "contour" :contour contour)
              (let ((env (getf spec :env)) (file (namestring (first (getf spec :config-files)))))
                (is equal work (getf spec :working-directory))
                (is equal (list "contour" "terminal" "config" file "class" "GoldenTest" "runner") (getf spec :argv))
                (dolist (line '("platform_plugin: xcb" "backend: OpenGL" "early_exit_threshold: 0" "live_config: false"
                                "gui_config_locked: true" "tab_bar_visibility: Never" "show_markers: false"
                                "exit_status: false" "user_marks: false" "show_title_bar: true" "columns: 80" "lines: 24"
                                "horizontal: 1" "vertical: 1" "position: Hidden" "display: none" "screen_transition: classic"
                                "cursor_motion_animation_duration: 0" "blink_style: classic" "colors: ttest"
                                "family: \"DejaVu Sans Mono\"" "white: '#ffffff'"))
                  (true (search line text)))
                (false (search "input_mapping" text))
                (is equal "xcb" (cdr (assoc "QT_QPA_PLATFORM" env :test #'equal)))
                (is equal "/nix/store/fixture-ttest_terminfo_contour/share/terminfo" (cdr (assoc "TERMINFO_DIRS" env :test #'equal)))
                (dolist (name t::*e2e-confined-homes*)
                  (true (uiop:string-prefix-p (namestring work) (cdr (assoc name env :test #'equal)))))
                (is equal '(1 1 1 1) (t::e2e-context-value context :insets))
                (let ((policy (t::e2e-policy-data context)))
                  (is equal '(:api :opengl :software t :driver :llvmpipe) (getf (getf policy :render-policy) :renderer))
                  (is eq :middle (getf (getf policy :input-policy) :paste))
                  (true (t::e2e-validate-x11-policy :contour contour context))
                  (fail (t::e2e-validate-x11-policy :rio rio context) t::protocol-error))
                (is equal '("contour" "terminal" ("config" :generated-config "contour.yml") ("class" :window-class))
                    (t::e2e-semantic-launch :contour context)))))))))
    (dolist (adapter '(:rio :contour))
      (true (t::e2e-x11-render-profile-p adapter :m3-static))
      (false (t::e2e-x11-render-profile-p adapter :m4-glyph))
      (false (t::e2e-x11-render-profile-p adapter :m3-blink)))
    (dolist (adapter '(:xterm :urxvt :st :kitty :ghostty :alacritty :wezterm))
      (true (t::e2e-x11-render-profile-p adapter :m4-glyph))
      (is equal (if (member adapter '(:kitty :ghostty :wezterm :alacritty))
                    '(:api :opengl :software t :driver :llvmpipe) '(:api :xft))
          (t::e2e-x11-renderer-policy adapter))
      (is eq (if (member adapter '(:xterm :urxvt :st)) :middle :shift-insert) (t::e2e-x11-paste-policy adapter)))
    (is equal '("xterm-rio" "rio") (cdr (assoc :rio t::*e2e-keyboard-terminfo*)))
    (is equal '("contour") (cdr (assoc :contour t::*e2e-keyboard-terminfo*)))))

(defun kr-environ (pairs)
  (let ((octets (sb-ext:string-to-octets
                 (format nil "~{~A~C~}" (loop for (name . value) in pairs
                                              append (list (format nil "~A=~A" name value) (code-char 0))))
                 :external-format :latin-1)))
    (coerce octets '(simple-array (unsigned-byte 8) (*)))))

(define-test kr-confined-terminal-environment
  :parent e2e-semantic-config
  (with-results-directory (root)
    (let* ((work (merge-pathnames "work/" root))
           (outside (merge-pathnames "outside/" root))
           (confined (loop for (name directory) in '(("HOME" "home/") ("TMPDIR" "runtime/") ("XDG_CONFIG_HOME" "config/")
                                                      ("XDG_DATA_HOME" "data/") ("XDG_STATE_HOME" "state/")
                                                      ("XDG_RUNTIME_DIR" "runtime/"))
                           collect (cons name (namestring (ensure-directories-exist (merge-pathnames directory work)))))))
      (ensure-directories-exist outside)
      (is equal confined (t::e2e-environ-pairs (kr-environ confined)))
      (is equal '(("A" . "b=c")) (t::e2e-environ-pairs (kr-environ '(("A" . "b=c")))))
      (false (t::e2e-unconfined-homes (append confined '(("XDG_CACHE_HOME" . "/elsewhere"))) work))
      (flet ((with-value (name value)
               (cons (cons name value) (remove name confined :key #'car :test #'equal))))
        (is equal '("XDG_STATE_HOME") (t::e2e-unconfined-homes (with-value "XDG_STATE_HOME" (namestring outside)) work))
        (is equal '("XDG_DATA_HOME") (t::e2e-unconfined-homes (remove "XDG_DATA_HOME" confined :key #'car :test #'equal) work))
        (is equal '("XDG_DATA_HOME") (t::e2e-unconfined-homes (with-value "XDG_DATA_HOME" "") work))
        (is equal '("HOME") (t::e2e-unconfined-homes (with-value "HOME" (concatenate 'string (namestring work) "../outside/")) work))
        (is equal '("TMPDIR") (t::e2e-unconfined-homes (with-value "TMPDIR" "runtime/") work))
        (is equal '("XDG_CONFIG_HOME") (t::e2e-unconfined-homes (with-value "XDG_CONFIG_HOME" (namestring (merge-pathnames "missing/" work))) work))
        (let ((link (merge-pathnames "data-link" work)))
          (sb-posix:symlink (string-right-trim "/" (namestring outside)) (namestring link))
          (is equal '("XDG_DATA_HOME") (t::e2e-unconfined-homes (with-value "XDG_DATA_HOME" (namestring link)) work))))
      (is equal t::*e2e-confined-homes* (t::e2e-unconfined-homes nil work))
      (let* ((pin (symbol-function 't::e2e-program-pin))
             (binary (merge-pathnames "fixture/bin/rio" root))
             (store (string-right-trim "/" (namestring (merge-pathnames "fixture/" root))))
             (env (loop for (name . value) in confined collect (format nil "~A=~A" name value))))
        (ensure-directories-exist binary)
        (uiop:copy-file (getf (funcall pin "bash") :file) binary)
        (sb-posix:chmod (namestring binary) #o700)
        (unwind-protect
             (progn
               (setf (symbol-function 't::e2e-program-pin)
                     (lambda (program) (list :program program :store store)))
               (dolist (directory (list outside work))
                 (let* ((process (sb-ext:run-program (namestring binary) '("-c" "echo ready; read -r")
                                                     :input :stream :output :stream :directory directory
                                                     :environment env :wait nil))
                        (context (t::make-e2e-context :pid (sb-ext:process-pid process) :work-directory work
                                                      :launch-prefix '("rio"))))
                   (unwind-protect
                        (progn
                          (sb-ext:with-timeout 5
                            (is equal "ready" (read-line (sb-ext:process-output process) nil nil)))
                          (if (equal directory work)
                              (is equal (namestring (truename binary)) (t::e2e-check-confined-terminal context))
                              (progn
                                (fail (t::e2e-check-confined-terminal context) t::protocol-error)
                                (false (t::e2e-context-value context :confined-environment)))))
                     (sb-ext:process-kill process sb-posix:sigterm)
                     (sb-ext:process-wait process)
                     (sb-ext:process-close process)))))
          (setf (symbol-function 't::e2e-program-pin) pin)))
      (let ((pin '(:program "contour" :store "/nix/store/example")))
        (true (t::e2e-confined-executable-p pin "/nix/store/example/bin/.contour-wrapped"))
        (false (t::e2e-confined-executable-p pin "/nix/store/example/bin/other")))
      (let ((old (uiop:getenv "TTEST_KR_TERMINFO_FIXTURE")))
        (unwind-protect
             (progn
               (sb-posix:setenv "TTEST_KR_TERMINFO_FIXTURE" (namestring root) 1)
               (fail (t::e2e-package-terminfo "TTEST_KR_TERMINFO_FIXTURE") t::protocol-error)
               (sb-posix:setenv "TTEST_KR_TERMINFO_FIXTURE" (concatenate 'string "/nix/store/../.." (namestring root)) 1)
               (fail (t::e2e-package-terminfo "TTEST_KR_TERMINFO_FIXTURE") t::protocol-error)
               (sb-posix:unsetenv "TTEST_KR_TERMINFO_FIXTURE")
               (fail (t::e2e-package-terminfo "TTEST_KR_TERMINFO_FIXTURE") t::protocol-error))
          (if old (sb-posix:setenv "TTEST_KR_TERMINFO_FIXTURE" old 1) (sb-posix:unsetenv "TTEST_KR_TERMINFO_FIXTURE")))))))

(define-test kr-x11-top-offset
  :parent e2e-semantic-config
  (let ((plain (t::make-e2e-context :x11-inset 0 :x11-spare 0))
        (rio (t::make-e2e-context :x11-inset 0 :x11-spare 0 :x11-top 2))
        (contour (t::make-e2e-context :x11-inset 1 :x11-spare 0)))
    (is equal '(:x 0 :y 2 :width 560 :height 336 :cell-width 7 :cell-height 14) (t::e2e-x11-rectangle rio 560 338))
    (is equal '(:x 0 :y 0 :width 560 :height 336 :cell-width 7 :cell-height 14) (t::e2e-x11-rectangle plain 560 336))
    (fail (t::e2e-x11-rectangle plain 560 338) t::protocol-error)
    (is equal '(:x 1 :y 1 :width 800 :height 456 :cell-width 10 :cell-height 19) (t::e2e-x11-rectangle contour 802 458))
    (fail (t::e2e-x11-rectangle contour 800 456) t::protocol-error)
    (with-results-directory (root)
      (let ((context (t::make-e2e-context :work-directory (merge-pathnames "rio/" root) :window-class "GoldenTest")))
        (t::e2e-x11-spec :rio context '("rio") :top 2)
        (is equal '(0 2 0 0) (t::e2e-context-value context :insets))
        (is eql 2 (getf (t::e2e-context-value context :x11-render-settings) :top)))
      (let ((context (t::make-e2e-context :work-directory (merge-pathnames "kitty/" root) :window-class "GoldenTest")))
        (t::e2e-x11-spec :kitty context '("kitty") :spare 1)
        (is equal '(0 0 1 1) (t::e2e-context-value context :insets))
        (false (member :top (t::e2e-context-value context :x11-render-settings)))))))

(define-test e2e-tmux-adapter-contract
  :parent e2e-semantic-config
  (let* ((catalog (t::load-catalog))
         (tmux-subject (t::find-subject catalog "tmux-in-xterm"))
         (xterm-102 (t::find-subject catalog "xterm-102"))
         (registration (t::find-e2e-adapter :tmux)))
    (is eq :x11 (getf registration :display))
    (is eq :pty-child (getf registration :route))
    (is eq :18t (getf registration :geometry-policy))
    (is eq :vt (getf registration :admission-policy))
    (is eq :tty (getf registration :backend))
    (is eq :tmux (t::matrix-route tmux-subject))
    (is eq :m3-static (t::standard-session-profile :tmux))
    (true (t::e2e-check-subject :tmux tmux-subject))
    (fail (t::e2e-check-subject :tmux xterm-102) t::protocol-error)
    (fail (t::e2e-check-subject :xterm tmux-subject) t::protocol-error)
    (dolist (altered (list (t::make-subject :id "tmux-alt" :program "tmux"
                                            :config (t::subject-config tmux-subject))
                           (t::make-subject :id "tmux-in-xterm" :program "tmux"
                                            :config '(:tmux-conf "subjects/other.conf" :host :xterm-102
                                                      :grid-observer :tmux-capture-pane))
                           (t::make-subject :id "tmux-in-xterm" :program "tmux"
                                            :config '(:tmux-conf "subjects/tmux-in-xterm.conf" :host :xterm
                                                      :grid-observer :tmux-capture-pane))))
      (fail (t::e2e-check-subject :tmux altered) t::protocol-error))
    (true (t::e2e-x11-render-profile-p :tmux :m3-static))
    (false (t::e2e-x11-render-profile-p :tmux :m4-glyph))
    (false (t::e2e-x11-render-profile-p :tmux :m3-blink))
    (is equal '(:enabled nil) (t::e2e-x11-printer-policy :tmux))
    (false (t::e2e-printer-adapter-p :tmux))
    (false (t::e2e-x11-printer-helper :tmux))
    (is eq :unavailable (getf (t::e2e-action :tmux (t::make-e2e-context) '(:kind :printer-mark)) :status))
    (is eq :unavailable (getf (t::e2e-action :tmux (t::make-e2e-context) '(:kind :printer-read :offset 0)) :status))
    (is equal '((:ncurses "tmux-256color") (:ncurses "tmux")) (cdr (assoc :tmux t::*e2e-keyboard-terminfo*)))
    (true (t::e2e-extended-key-mapped-p :tmux :a nil))
    (true (t::e2e-tmux-host-executable-p '(:file "/nix/store/x/bin/xterm" :store "/nix/store/x")
                                         "/nix/store/x/bin/.xterm-wrapped"))
    (true (t::e2e-tmux-host-executable-p '(:file "/nix/store/x/bin/xterm" :store "/nix/store/x")
                                         "/nix/store/x/bin/xterm"))
    (false (t::e2e-tmux-host-executable-p '(:file "/nix/store/x/bin/xterm" :store "/nix/store/x")
                                          "/nix/store/other/bin/xterm"))
    (let* ((cases (t::check-case-table catalog "kitty-keyboard-protocol" tmux-subject))
           (ctrl-b (gethash "kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b" cases))
           (behaviour (t::find-behaviour catalog "kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map")))
      (is eq :tmux-prefix (t::e2e-session-isolation ctrl-b behaviour nil :tmux))
      (false (t::e2e-session-isolation ctrl-b behaviour nil :xterm)))
    (call-with-policy-pins
     (lambda ()
       (let ((orig-pin (symbol-function 't::e2e-program-pin)))
         (unwind-protect
              (progn
                (setf (symbol-function 't::e2e-program-pin)
                      (lambda (program)
                        (cond ((equal program "tmux")
                               (list :program "tmux" :file "/nix/store/fixture-tmux/bin/tmux"
                                     :store "/nix/store/fixture-tmux" :package "tmux-3.8"
                                     :sha256 (make-string 64 :initial-element #\1)))
                              ((equal program "xterm")
                               (list :program "xterm" :file "/nix/store/fixture-xterm/bin/xterm"
                                     :store "/nix/store/fixture-xterm" :package "xterm-412"
                                     :sha256 (make-string 64 :initial-element #\2)))
                              (t (funcall orig-pin program)))))
                (with-results-directory (root)
                  (dolist (bad-profile '(:m4-glyph :m3-blink))
                    (let ((ctx (t::make-e2e-context :work-directory (merge-pathnames (format nil "bad-~(~A~)/" bad-profile) root)
                                                    :render-profile bad-profile)))
                      (fail (t::e2e-build-x11-policy :tmux tmux-subject ctx) t::protocol-error)))
                  (let* ((work (merge-pathnames "ok/" root))
                         (context (t::make-e2e-context :work-directory work
                                                       :config-directory (merge-pathnames "config/" work)
                                                       :window-class "TmuxTest" :render-profile :m3-static))
                         (policy (t::e2e-build-x11-policy :tmux tmux-subject context))
                         (data (t::e2e-policy-data context))
                         (render (getf data :render-policy))
                         (flags (getf data :terminal-flags)))
                    (true (t::e2e-validate-x11-policy :tmux tmux-subject context))
                    (fail (t::e2e-validate-x11-policy :tmux xterm-102 context) t::protocol-error)
                    (fail (t::e2e-build-x11-policy :tmux tmux-subject context) t::protocol-error)
                    (is eq :tmux (getf render :route))
                    (is equal "tmux" (getf (getf render :terminal-package) :program))
                    (is equal "xterm" (getf (getf render :host-package) :program))
                    (is equal "subjects/tmux-in-xterm.conf" (getf (getf render :tmux-conf) :path))
                    (is eq :xterm-102 (getf flags :host))
                    (is eq :dec-vt102 (getf flags :host-identity))
                    (false (getf flags :send-keys))
                    (is eq :shift-insert (getf (getf data :input-policy) :paste))
                    (is equal '(:enabled nil) (getf data :printer-policy))
                    (false (getf data :printer-helper))
                    (dolist (src '("src/e2e/adapters/tmux.lisp" "src/tmux-pane.lisp" "src/link-readback.lisp"
                                   "subjects/tmux-in-xterm.conf" "subjects/tmux-in-xterm.lisp"
                                   "subjects/xterm-102.lisp"))
                      (true (assoc src (getf render :sources) :test #'equal)))
                    (dolist (field '(:host-package :terminal-package :tmux-conf :route))
                      (let ((mutated (copy-tree data)))
                        (setf (getf (getf mutated :render-policy) field) :tampered)
                        (setf (t::e2e-context-value context :render-policy)
                              (t::%make-e2e-render-policy mutated (t::semantic-config-fingerprint mutated)))
                        (fail (t::e2e-validate-x11-policy :tmux tmux-subject context) t::protocol-error)))
                    (setf (t::e2e-context-value context :render-policy) policy)
                    (let* ((old-ns (uiop:getenv "NAMESPACE"))
                           (spec (unwind-protect
                                      (progn (sb-posix:unsetenv "NAMESPACE")
                                             (t::e2e-launch-spec :tmux tmux-subject context '("runner" "--arg")))
                                   (when old-ns (sb-posix:setenv "NAMESPACE" old-ns 1))))
                           (argv (getf spec :argv))
                           (socket (t::e2e-context-value context :tmux-socket)))
                      (is equal "/nix/store/fixture-xterm/bin/xterm" (first argv))
                      (is equal '("runner" "--arg") (last argv 2))
                      (true (member "*decTerminalID: 102" argv :test #'equal))
                      (true (member "*cursorBlink: false" argv :test #'equal))
                      (true (member "*allowWindowOps: true" argv :test #'equal))
                      (true (member "*allowSendEvents: false" argv :test #'equal))
                      (false (some (lambda (arg) (and (stringp arg)
                                                      (or (search "printerCommand" arg)
                                                          (search "forceBoxChars" arg)
                                                          (search "fontDoublesize" arg)))) argv))
                      (false (member "send-keys" argv :test #'equal))
                      (true (member "/nix/store/fixture-tmux/bin/tmux" argv :test #'equal))
                      (true (member socket argv :test #'equal))
                      (true (member "new-session" argv :test #'equal))
                      (is eq :shift-insert (t::e2e-context-value context :x11-paste))
                      (is equal '("tmux-in-xterm.conf") (mapcar #'file-namestring (getf spec :config-files)))
                      (is equal (namestring (merge-pathnames "runtime/" work))
                          (cdr (assoc "TMPDIR" (getf spec :env) :test #'equal)))))))
           (setf (symbol-function 't::e2e-program-pin) orig-pin)))))))

(define-test e2e-tmux-swatches-and-lifecycle
  :parent e2e-semantic-config
  (let* ((cw 4) (ch 6) (width (* 80 cw)) (height (* 24 ch))
         (rgba (make-array (* width height 4) :element-type '(unsigned-byte 8) :initial-element 0))
         (rect (list :x 0 :y 0 :width width :height height :cell-width cw :cell-height ch)))
    (loop for offset from 3 below (length rgba) by 4 do (setf (aref rgba offset) 255))
    (loop for hex in t::*e2e-x11-palette* for index from 0
          for r = (parse-integer hex :start 0 :end 2 :radix 16)
          for g = (parse-integer hex :start 2 :end 4 :radix 16)
          for b = (parse-integer hex :start 4 :end 6 :radix 16) do
            (loop for y below ch do
              (loop for x from (* index cw) below (* (1+ index) cw)
                    for pos = (* 4 (+ (* y width) x)) do
                      (setf (aref rgba pos) r (aref rgba (+ pos 1)) g
                            (aref rgba (+ pos 2)) b (aref rgba (+ pos 3)) 255))))
    (let ((image (t::make-pixel-image :width width :height height :rgba rgba)))
      (is equal t::*e2e-x11-palette* (t::e2e-tmux-read-swatch-palette rect image))
      (setf (aref rgba 0) 1)
      (fail (t::e2e-tmux-read-swatch-palette rect image) t::protocol-error)))
  (with-results-directory (root)
    (let* ((sock-path (namestring (merge-pathnames "tmux-test.sock" root)))
           (context (t::make-e2e-context :tmux-socket sock-path))
           (listener (make-instance 'sb-bsd-sockets:local-socket :type :stream)))
      (true (t::e2e-tmux-cleanup-socket context))
      (false (t::e2e-context-value context :tmux-socket))
      (unwind-protect
           (progn
             (ensure-directories-exist sock-path)
             (sb-bsd-sockets:socket-bind listener sock-path)
             (sb-bsd-sockets:socket-listen listener 1)
             (setf (t::e2e-context-value context :tmux-socket) sock-path)
             (fail (t::e2e-tmux-cleanup-socket context) t::protocol-error)
             (sb-bsd-sockets:socket-close listener)
             (setf listener nil)
             (setf (t::e2e-context-value context :tmux-socket) sock-path)
             (true (t::e2e-cleanup-adapter :tmux context))
             (false (probe-file sock-path)))
        (when listener (ignore-errors (sb-bsd-sockets:socket-close listener)))
        (ignore-errors (sb-posix:unlink sock-path)))))
  (let ((orig (symbol-function 't::e2e-process-session)))
    (unwind-protect
         (progn
           (setf (symbol-function 't::e2e-process-session)
                 (lambda (pid) (case pid (100 100) (101 100) (102 102) (103 100) (104 104))))
           (is equal '(:pid 101) (t::e2e-supervised-primary-child 100 '((:pid 101))))
           (is equal '(:pid 101) (t::e2e-supervised-primary-child 100 '((:pid 101) (:pid 102))))
           (false (t::e2e-supervised-primary-child 100 '((:pid 101) (:pid 103))))
           (false (t::e2e-supervised-primary-child 100 '((:pid 102) (:pid 104)))))
      (setf (symbol-function 't::e2e-process-session) orig))))


(define-test e2e-foot-pointer-action-and-cleanup
  :parent e2e
  (let ((find-node (symbol-function 't::foot-e2e-find-node))
        (req (symbol-function 't::e2e-wayland-seat-request))
        (sway (symbol-function 't::e2e-wayland-sway))
        (tree (symbol-function 't::e2e-wayland-tree))
        (focused t) (width 800) (last-x -1) (last-y -1) (held-mask 0) (commands nil))
    (flet ((make-node ()
             (let ((node (make-hash-table :test #'equal))
                   (rect (make-hash-table :test #'equal)))
               (setf (gethash "x" rect) 100 (gethash "y" rect) 200
                     (gethash "width" rect) width (gethash "height" rect) 456
                     (gethash "pid" node) 42 (gethash "id" node) 7
                     (gethash "visible" node) t (gethash "focused" node) focused
                     (gethash "rect" node) rect)
               node)))
      (unwind-protect
           (let ((context (t::make-e2e-context
                           :window-class "FootPtr" :geometry '(24 80) :startup-geometry '(24 80)
                           :text-rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19)
                           :wayland-seat-process :fake)))
             (setf (symbol-function 't::foot-e2e-find-node)
                   (lambda (ctx) (declare (ignore ctx)) (make-node))
                   (symbol-function 't::e2e-wayland-sway)
                   (lambda (ctx cmd) (declare (ignore ctx cmd)) #())
                   (symbol-function 't::e2e-wayland-tree)
                   (lambda (ctx) (declare (ignore ctx)) (list (make-node)))
                   (symbol-function 't::e2e-wayland-seat-request)
                   (lambda (ctx args &optional deadline)
                     (declare (ignore ctx deadline))
                     (push args commands)
                     (cond ((equal "keys" (first args)) "ok")
                           ((equal "move" (first args))
                            (setf last-x (second args) last-y (third args))
                            "ok")
                           ((equal "button" (first args))
                            (let ((bit (cond ((equal "left" (third args)) 1)
                                             ((equal "middle" (third args)) 2)
                                             ((equal "right" (third args)) 4)
                                             (t 0))))
                              (setf held-mask (if (equal "down" (second args))
                                                  (logior held-mask bit)
                                                  (logandc2 held-mask bit))))
                            "ok")
                           ((equal "release-all" (first args))
                            (let ((count (logcount held-mask)))
                              (setf held-mask 0)
                              (format nil "ok ~D" count)))
                           ((equal "state" (first args))
                            (format nil "state ~D ~D ~D" last-x last-y held-mask))
                           (t "err unknown"))))
             (is eq :ok (getf (t::e2e-action :foot context '(:kind :keyboard-fixture :name :second-group)) :status))
             (is equal '(:status :ok :observed (:focus t))
                 (t::e2e-action :foot context '(:kind :press :event :tap :key :y :mods (:control))))
             (is equal '("keys" 1 "+Control_L" "+y" "-y" "-Control_L") (first commands))
             (t::e2e-action :foot context '(:kind :finish-case))
             (false (t::e2e-context-value context :foot-fixture))
             (is eq :unavailable (getf (t::e2e-action :foot context
                                                       '(:kind :press :event :tap :key :n :mods (:control :shift)))
                                       :status))
             (t::e2e-action :foot context '(:kind :press :event :tap :key :minus :mods (:control)))
             (setf width 720)
             (is equal '(24 80) (getf (t::foot-e2e-measure-geometry :foot context) :geometry))
             (setf width 719)
             (fail (t::foot-e2e-measure-geometry :foot context) t::protocol-error)
             (setf width 800)
             (t::e2e-action :foot context '(:kind :finish-case))
             (false (t::e2e-context-value context :foot-zoom-origin))
             (true (member '("keys" 0 "+Control_L" "+0" "-0" "-Control_L") commands :test #'equal))
             (t::e2e-action :foot context '(:kind :press :event :tap :key :kp-0 :locks (:num-lock)))
             (is equal '("keys" 0 "+Num_Lock" "-Num_Lock" "+KP_Insert" "-KP_Insert" "+Num_Lock" "-Num_Lock")
                 (first commands))
             ;; Cell click at row 2 col 4 => local (35, 28), global (135, 228)
             (let ((down (t::e2e-action :foot context '(:kind :mouse :event :down :button :left :at (:cell 2 4) :mods ()))))
               (is eq :ok (getf down :status))
               (is equal '(:focus t) (getf down :observed))
               (is equal '(135 228) (list last-x last-y))
               (is = 1 held-mask)
               (is equal '(:left) (t::e2e-context-value context :wayland-held-buttons)))
             ;; Release-all clears held button and verifies held-mask = 0
             (let ((rel (t::e2e-action :foot context '(:kind :release-all))))
               (is eq :ok (getf rel :status))
               (is = 0 held-mask)
               (false (t::e2e-context-value context :wayland-held-buttons)))
             ;; Pixel click at (20, 12) => global (120, 212)
             (let ((px (t::e2e-action :foot context '(:kind :mouse :event :click :button :left :at (:pixel 20 12) :mods ()))))
               (is eq :ok (getf px :status))
               (is equal '(120 212) (list last-x last-y))
               (is = 0 held-mask))
             ;; Modifier-chorded mouse gesture is honestly unavailable without issuing pointer commands
             (let ((before (length commands))
                   (mod (t::e2e-action :foot context '(:kind :mouse :event :down :button :left :at (:cell 2 4) :mods (:shift)))))
               (is eq :unavailable (getf mod :status))
               (is = before (length commands)))
             ;; Out-of-bounds target fails cleanly and runs release-all cleanup
             (t::e2e-action :foot context '(:kind :mouse :event :down :button :left :at (:cell 2 4) :mods ()))
             (is = 1 held-mask)
             (let ((oob (t::e2e-action :foot context '(:kind :mouse :event :move :at (:pixel 999 12) :mods ()))))
               (is eq :error (getf oob :status))
               (is = 0 held-mask))
             ;; Unfocused Foot rejects pointer action without issuing pointer commands
             (setf focused nil)
             (let ((before (length commands))
                   (unfoc (t::e2e-action :foot context '(:kind :mouse :event :down :button :left :at (:cell 2 4) :mods ()))))
               (is eq :error (getf unfoc :status))
               (is = before (length commands))))
        (setf (symbol-function 't::foot-e2e-find-node) find-node
              (symbol-function 't::e2e-wayland-seat-request) req
              (symbol-function 't::e2e-wayland-sway) sway
              (symbol-function 't::e2e-wayland-tree) tree)))))
