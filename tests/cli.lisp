(in-package #:ttest/tests)

(define-test cli)

(define-test e2e-help-without-launch
  :parent cli
  (let ((text (with-output-to-string (*standard-output*)
                (is = 0 (t:main '("e2e" "--help"))))))
    (true (search "ttest e2e --terminal" text))
    (true (search "--repeat-captures" text))
    (true (search "--watchdog" text))))

(define-test e2e-watchdog-leaves-case-timeout-alone
  :parent cli
  (is equal '(1800 1800) (t::e2e-time-limits nil))
  (is equal '(90 90) (t::e2e-time-limits '(:timeout "90")))
  (is equal '(1800 4500) (t::e2e-time-limits '(:watchdog "4500")))
  (is equal '(90 4500) (t::e2e-time-limits '(:timeout "90" :watchdog "4500")))
  (dolist (bad '("0" "-5" "soon"))
    (fail (t::e2e-time-limits (list :watchdog bad)) t::usage-error))
  (true (search "--watchdog" (handler-case (progn (t::e2e-time-limits '(:watchdog "0")) "")
                               (t::usage-error (condition) (princ-to-string condition))))))

(define-test e2e-assigned-display-range
  :parent cli
  (is equal '(181 199) (t::e2e-display-range nil nil nil))
  (is equal '(240 249) (t::e2e-display-range nil "240" "249"))
  (is equal '(245 249) (t::e2e-display-range '(:display-base "245") "240" "249"))
  (is equal '(249 249) (t::e2e-display-range '(:display-base "249") "240" "249"))
  (dolist (base '("239" "250" "-1" "x" ""))
    (fail (t::e2e-display-range (list :display-base base) "240" "249") t::usage-error))
  (dolist (bounds '(("139" "249") ("250" "249") ("240" "65536")
                    ("bad" "249") ("240" "") ("240" nil)))
    (fail (apply #'t::e2e-display-range nil bounds) t::usage-error)))

(define-test golden-region-options
  :parent cli
  (is equal '(:cells 1 2 3 4) (t::parse-golden-region "1,2,3,4"))
  (dolist (text '("" "1,2,3" "0,1,2,3" "3,2,1,4" "1,4,3,2"
                  "1,2,3,4,5" "1,2,x,4" "#.(error),2,3,4" "1,2,3,70000"))
    (fail (t::parse-golden-region text) t::usage-error)))

(define-test baseline-cli-requires-measured-inputs
  :parent cli
  (let ((*standard-output* (make-broadcast-stream)) (*error-output* (make-broadcast-stream)))
    (is = 2 (t:main '("e2e-baseline")))
    (is = 2 (t:main '("e2e-baseline" "--unknown" "x")))
    (is = 2 (t:main '("e2e-baseline" "--from" "a" "--repeat" "b" "--review" "r"
                     "--test" "t" "--snapshot" "s" "--region" "1,1,2,2"))))
  (true (search "e2e-baseline" t::*usage*)))

(define-test typed-run-environment
  :parent cli
  (with-results-directory (directory)
    (let* ((path (merge-pathnames "environment.lisp" directory))
           (environment (pixel-environment-fixture))
           (run (t::make-run :id "r" :subject "s" :standard-id "s" :environment environment)))
      (t::write-run run path)
      (is equal environment (t:run-environment (t::read-run path)))
      (setf (t:run-environment run) '(:schema 1 :terminal :xterm))
      (fail (t::write-run run path) t::data-error)
      (let ((form (t::run-form (t::make-run :id "r" :subject "s" :standard-id "s"))))
        (setf (getf (rest form) :environment) '(:schema 1 :terminal :xterm))
        (fail (t::parse-run-header form path) t::data-error)))))

(define-test controller-video-is-explicitly-unavailable
  :parent cli
  (let ((session (make-instance 't::session :transport (make-instance 't::scripted-transport)
                                           :controller t)))
    (multiple-value-bind (evidence reason)
        (t::capture-screen session (t::make-capture) "video" 100)
      (false evidence)
      (true (search "controller video capture is unavailable" reason)))))

(define-test selected-case-subject-bindings
  :parent cli
  (let* ((catalog (catalog-of (standard-form :console :parameters '((:kernel :type :version)))
                              (behaviour-form "console/modes/alt-screen" :when '(>= :kernel "6.18"))
                              '(subject :id :s :config (:claim-bindings ((:console :kernel "6.18"))))))
         (subject (t::find-subject catalog "s"))
         (cases (t:e2e-resolve-cases catalog "console" :include-draft t :subject subject))
         (id (getf (first cases) :id)))
    (is = 1 (length cases))
    (false (t:e2e-resolve-cases catalog "console" :include-draft t))
    (true (t::selected-case-entry catalog "console" id :include-draft t
                                  :bindings (t::subject-claim-bindings subject "console")))
    (fail (t::selected-case-entry catalog "console" id :include-draft t) t::protocol-error)))

(define-test baseline-completion-consumer
  :parent cli
  (with-results-directory (directory)
    (let* ((path (merge-pathnames "complete.lisp" directory))
           (run (t::make-run :id "r" :subject "s" :standard-id "s" :e2e '(:schema 1)
                             :results (list (t::make-result :test-id "s/g/b--one" :behaviour-id "s/g/b"
                                                          :subject "s" :run-id "r" :outcome :fail)))))
      (t::write-run run path)
      (fail (t::check-baseline-run-completion path run) t::protocol-error)
      (fail (t:e2e-write-completion path "r" nil '("complete.lisp")) t::protocol-error)
      (false (probe-file (t::e2e-completion-path path)))
      (t:e2e-write-completion path "r" '("s/g/b--one") '("complete.lisp"))
      (is eq nil (t::check-baseline-run-completion path run))
      (setf (t::run-id run) "other")
      (fail (t::check-baseline-run-completion path run)))))

(define-test completed-runs-required-by-public-consumers
  :parent cli
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "completion-fixture"))
           (path (report-run-path root "xterm-102" "complete"))
           (library (merge-pathnames "library/" root))
           (media (merge-pathnames "proof.txt" (uiop:pathname-directory-pathname path)))
           (result (first (t::run-results run)))
           (*standard-output* (make-broadcast-stream))
           (*error-output* (make-broadcast-stream)))
      (setf (t::run-e2e run) '(:schema 1)
            (t::result-evidence result) '((:kind :txt :path "proof.txt")))
      (t::write-run run path)
      (t::write-text-file media "evidence")
      (flet ((reject ()
               (fail (t::read-run path) t::protocol-error)
               (fail (t::command-score (list (namestring path))) t::protocol-error)
               (fail (t::latest-runs catalog root) t::protocol-error)
               (fail (t::site-contents catalog root "fixture") t::protocol-error)
               (fail (t::import-exemplars catalog path library) t::protocol-error))
             (complete (id ids files)
               (when (probe-file (t::e2e-completion-path path))
                 (delete-file (t::e2e-completion-path path)))
               (t::e2e-write-completion path id ids files)))
        (reject)
        (let ((ids (mapcar #'t::result-test-id (t::run-results run))))
          (complete "wrong-run" ids '("complete.lisp" "proof.txt"))
          (reject)
          (complete (t::run-id run) '("wrong-case") '("complete.lisp" "proof.txt"))
          (reject)
          (complete (t::run-id run) ids '("complete.lisp"))
          (reject)
          (complete (t::run-id run) ids '("complete.lisp" "proof.txt"))
          (is equal (t::run-id run) (t::run-id (t::read-run path)))
          (true (t::latest-runs catalog root))
          (true (t::site-contents catalog root "fixture"))
          (t::write-text-file media "tampered")
          (reject)
          (delete-file media)
          (reject))))))

(define-test prospective-import-storage
  :parent cli
  (with-results-directory (root)
    (let* ((path (merge-pathnames "candidate.png" root))
           (inventory (com.inuoe.jzon:parse "{\"schema\":1,\"new_unique_bytes\":0,\"site_bytes\":0,\"files\":[],\"oversized_files\":[]}")))
      (write-pixel-fixture path)
      (let* ((size (with-open-file (stream path :element-type '(unsigned-byte 8)) (file-length stream)))
             (admission (t::prospective-storage-admission inventory (list path path))))
        (is = size (getf admission :new-unique-bytes))
        (is = size (getf admission :site-bytes))
        (setf (gethash "new_unique_bytes" inventory) (* 100 1024 1024))
        (fail (t::prospective-storage-admission inventory (list path)))
        (setf (gethash "new_unique_bytes" inventory) 0
              (gethash "site_bytes" inventory) t::*site-byte-limit*)
        (fail (t::prospective-storage-admission inventory (list path)))
        (setf (gethash "site_bytes" inventory) 0
              (gethash "oversized_files" inventory) #("existing.png"))
        (fail (t::prospective-storage-admission inventory (list path)))))))

(define-test pinned-exemplar-after-work-teardown
  :parent cli
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T120000Z-bbbb"))
           (path (merge-pathnames "scratch/xterm-102/published.lisp" root))
           (loose (report-run-path root "xterm-102" "published"))
           (work (merge-pathnames "work/" root))
           (site (merge-pathnames "site/" root))
           (library (merge-pathnames "library/" root))
           (context (t::make-e2e-context :work-directory work))
           (result (report-find-result run "ecma-48/cursor/cup#positions")))
      (prune-layout-fixture root)
      (bundle-prune-fixture root)
      (ensure-directories-exist site)
      (ensure-directories-exist (merge-pathnames "captures/" work))
      (write-pixel-fixture (merge-pathnames "captures/fixture.png" work))
      (t::e2e-register-capture-file context "captures/fixture.png")
      (setf (t::run-e2e run) '(:schema 1)
            (t::run-environment run) (pixel-environment-fixture)
            (t::result-evidence result)
            (t::e2e-finalize-evidence context '((:kind :png :path "captures/fixture.png")) path "instance"))
      (t::write-run run path)
      (t::e2e-write-completion path (t::run-id run) (mapcar #'t::result-test-id (t::run-results run))
                               (list "published.lisp" (getf (first (t::result-evidence result)) :path)))
      (uiop:delete-directory-tree work :validate t)
      (let* ((imports (t::import-exemplars-with-storage catalog path library root site))
             (item (find "ecma-48/cursor/cup" imports :key (lambda (item) (getf item :behaviour)) :test #'equal)))
        (true (getf item :files))
        (false (getf item :problem))
        (is equal (t::run-environment run)
            (getf (t::read-exemplar-provenance library "ecma-48/cursor/cup") :environment)))
      (true (probe-file (merge-pathnames "ecma-48/cursor/cup/exemplar.png" library)))
      (t::write-run run loose)
      (fail (t::read-run loose) t::results-not-materialized))))

(define-test registered-m3-api
  :parent cli
  (do-external-symbols (symbol :ttest)
    (true (fboundp symbol))))

(define-test selected-case-cli-is-internal
  :parent cli
  (let ((*standard-output* (make-broadcast-stream)) (*error-output* (make-broadcast-stream)))
    (dolist (arguments '(("run" "--case" "s/g/b#case")
                         ("run" "--control" "unix:/missing")
                         ("run" "--e2e-plan" "/missing")
                         ("e2e" "--unknown" "x")
                         ("e2e" "--terminal" "ghostty-vt" "--standard" "ecma-48" "--out" "/nix/store/no.lisp")))
      (is = 2 (t:main arguments))))
  (true (search "ttest e2e --terminal" t::*usage*)))

(define-test e2e-public-case-selection
  :parent cli
  (let* ((catalog (t::load-catalog))
         (cases (t::e2e-resolve-cases catalog "dec-vt100"))
         (selected "dec-vt100/cursor/cup-clamps-to-screen#col-overflow")
         (ordered (t::e2e-selected-cases cases (list selected selected))))
    (is equal selected (getf (car (last ordered)) :id))
    (true (< (length ordered) (length cases)))
    (is = 1 (count selected ordered :key (lambda (case) (getf case :id)) :test #'equal))
    (is equal (t::e2e-order-cases cases (mapcar (lambda (case) (getf case :id)) cases))
        (t::e2e-selected-cases cases nil))
    (fail (t::e2e-selected-cases cases (list selected "absent")) t::protocol-error)
    (fail (t::e2e-resolve-cases catalog "dec-vt100" :selected (list selected "absent")) t::protocol-error))
  (multiple-value-bind (positionals options)
      (t::parse-arguments '("--case" "first" "--standard" "test" "--case" "second" "--case" "first")
                          :options '("standard") :repeated-options '("case"))
    (false positionals)
    (is equal "test" (getf options :standard))
    (is equal '("first" "second" "first") (getf options :case))))

(define-test e2e-cli-publication-boundary
  :parent cli
  (let ((catalog (t::load-catalog)) (run (results-sample-run)))
    (dolist (result (t::run-results run)) (setf (t::result-evidence result) nil))
    (setf (t::run-environment run) (pixel-environment-fixture)
          (t::run-e2e run) '(:schema 1 :admitted t :cleanup :verified))
    (with-results-directory (root)
      (let ((path (merge-pathnames "run.lisp" root)))
        (is = 0 (t::publish-e2e-generation run nil path catalog nil))
        (is equal (t::run-id run) (t::run-id (t::read-run path)))
        (fail (t::publish-e2e-generation run nil path catalog nil) error)))
    (with-results-directory (root)
      (let ((path (merge-pathnames "incomplete.lisp" root)))
        (fail (t::publish-e2e-generation run nil path catalog nil :before-completion (lambda () (error "fault"))) error)
        (true (probe-file path))
        (false (probe-file (t::e2e-completion-path path)))
        (fail (t::read-run path) t::protocol-error)))
    (with-results-directory (root)
      (let ((path (merge-pathnames "unadmitted.lisp" root)))
        (setf (getf (t::run-e2e run) :admitted) nil)
        (fail (t::publish-e2e-generation run nil path catalog nil) t::protocol-error)
        (false (probe-file path))))))

(define-test registered-transport
  :parent cli
  (let ((t::*backend-transports* t::*backend-transports*)
        (catalog (catalog-of '(subject :id :fixture :config (:backend :fixture)))))
    (t::register-backend-transport :fixture
      (lambda (subject options)
        (assert (equal (t::subject-id subject) (getf options :subject)))
        (make-instance 't::scripted-transport)))
    (multiple-value-bind (transport backend) (t::backend-transport catalog '(:subject "fixture"))
      (true (typep transport 't::scripted-transport))
      (is eq :fixture backend))
    (fail (t::backend-transport catalog '(:subject "fixture" :backend "tty")) t::usage-error)
    (fail (t::backend-transport catalog '(:subject "fixture" :tty "/dev/tty")) t::usage-error)
    (fail (t::register-backend-transport "fixture" (lambda (subject options) (list subject options))))
    (fail (t::backend-transport (catalog-of '(subject :id :other :config (:backend :unregistered))) '(:subject "other"))
          t::usage-error)))

(define-test command-table
  :parent cli
  (let ((t::*commands* t::*commands*) (t::*command-usage* t::*command-usage*)
        (*standard-output* (make-broadcast-stream)) (*error-output* (make-broadcast-stream))
        (base (t::usage-text)))
    (is equal '("run" "dev" "validate" "index" "score" "known" "library" "glyph-counts" "glyph-atlas"
                "vt100-chart" "e2e-baseline" "report" "prune-runs" "site" "functions" "verify" "serve" "check" "e2e")
        (mapcar #'car t::*commands*))
    (is = 0 (t:main '("help")))
    (true (search "ttest serve --protocol telnet|supdup" base))
    (true (search t::*check-usage* base))
    (is = 2 (t:main '("serve")))
    (t::register-command "fixture" (lambda (arguments) (length arguments)))
    (is = 3 (t:main '("fixture" "a" "b" "c")))
    (is string= base (t::usage-text))
    (t::register-command "fixture" 'identity :usage "       ttest fixture NAME")
    (is string= (format nil "~A~%       ttest fixture NAME" base) (t::usage-text))
    (true (search "ttest fixture NAME" (with-output-to-string (*standard-output*) (t:main '("help")))))
    (t::register-command "fixture" 'identity)
    (is string= base (t::usage-text))
    (fail (t::register-command "fixture" 'identity :usage ""))
    (fail (t::register-command "help" 'identity))
    (fail (t::register-command "" 'identity)))
  (is = 2 (let ((*error-output* (make-broadcast-stream))) (t:main '("fixture")))))
