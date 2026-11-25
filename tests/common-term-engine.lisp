(in-package #:ttest/tests)

(define-test common-term-engine)

(defparameter *fake-engine-rev* "1111111111111111111111111111111111111111")
(defparameter *fake-engine-nar* "sha256-fake")
(defparameter *fake-engine-source* "/nix/store/fake-common-term/share/common-term")
(defparameter *fake-driver-text* "(fake driver)")
(defparameter *fake-driver-sha256*
  (ironclad:byte-array-to-hex-string
   (ironclad:digest-sequence :sha256 (sb-ext:string-to-octets *fake-driver-text* :external-format :utf-8))))

(defun engine-hex (text)
  (t::octets-hex (sb-ext:string-to-octets text :external-format :utf-8)))

(defun write-executable (path text)
  (ensure-directories-exist path)
  (with-open-file (stream path :direction :output :if-exists :supersede)
    (write-string text stream))
  (sb-posix:chmod (uiop:native-namestring path) #o755)
  path)

(defun fake-engine-lock (directory &key (rev *fake-engine-rev*))
  (t::write-text-file
   (merge-pathnames "flake.lock" directory)
   (format nil "{\"nodes\": {\"common-term\": {\"locked\": {\"rev\": ~S, \"narHash\": ~S, \"lastModified\": 7, \"type\": \"github\"}}, \"root\": {\"inputs\": {\"common-term\": \"common-term\"}}}, \"root\": \"root\", \"version\": 7}"
           rev *fake-engine-nar*)))

(defun fake-engine-package (directory script &key (rev *fake-engine-rev*) (version "fake-engine-1")
                                                (name "package/") (source-root *fake-engine-source*))
  (let ((package (merge-pathnames name directory)))
    (t::write-text-file
     (merge-pathnames "share/common-term-engine/provenance.json" package)
     (format nil "{\"source\": {\"rev\": ~S, \"narHash\": ~S, \"lastModified\": 7}, \"runtime\": {\"deps\": ~S}, \"engine\": {\"version\": ~S, \"flakeVersion\": \"0-unstable-fake\", \"protocol\": 1, \"driverSha256\": ~S, \"sourceRoot\": ~S}}"
             rev *fake-engine-nar* (string-right-trim "/" (uiop:native-namestring (merge-pathnames "deps/" package)))
             version *fake-driver-sha256* source-root))
    (write-executable (merge-pathnames "bin/common-term-engine" package)
                      (format nil "#!/bin/sh~%~A~%" script))
    (write-executable (merge-pathnames "deps/bin/sbcl" package)
                      (format nil "#!/bin/sh~%~A~%" script))
    package))

(defun fake-hello (&key (version "fake-engine-1") (root *fake-engine-source*))
  (format nil "echo 'HELLO 1 ~A ~A'" (engine-hex version) (engine-hex root)))

(defun fake-engine-script-with (hello &rest cases)
  (format nil "~A~%while IFS= read -r line; do~%  case \"$line\" in~%~{    ~A~%~}    QUIT) echo BYE; exit 0 ;;~%    *) echo \"ERROR ~A\" ;;~%  esac~%done~%"
          hello cases (engine-hex "unexpected request")))

(defun fake-engine-script (&rest cases)
  (apply #'fake-engine-script-with (fake-hello) cases))

(defun fake-engine-transport (directory script &rest initargs &key (lock-rev *fake-engine-rev*) (source-root *fake-engine-source*)
                                                                  &allow-other-keys)
  (fake-engine-lock directory :rev lock-rev)
  (apply #'make-instance 't::common-term-engine-transport
         :locked-package (namestring (fake-engine-package directory script :source-root source-root))
         :lock-root directory :rows 2 :cols 3
         (loop for (key value) on initargs by #'cddr
               unless (member key '(:lock-rev :source-root)) append (list key value))))

(defmacro with-engine-directory ((directory) &body body)
  `(with-capture-directory (,directory) ,@body))

(defun transport-error-text (function)
  (handler-case (progn (funcall function) nil)
    (t::ttest-error (condition) (t::ttest-error-message condition))))

(define-test engine-transport-speaks-the-protocol
  :parent common-term-engine
  (with-engine-directory (directory)
    (let ((transport (fake-engine-transport
                      directory
                      (fake-engine-script
                       "'OPEN 2 3') echo OK ;;"
                       (format nil "'FEED ~A') echo 'OK ~A' ;;" (engine-hex (format nil "hi~C[6n" #\Esc))
                               (engine-hex (format nil "~C[1;3R" #\Esc)))
                       (format nil "'FEED ~A') echo 'OK ' ;;" (engine-hex "x"))
                       (format nil "GRID) echo 'GRID 2 3 1 3'; echo 'ROW ~A ~A -'; echo 'ROW 20 20 20' ;;"
                               (engine-hex "h") (engine-hex "漢"))))))
      (t::with-transport (engine transport)
        (is = 0 (length (t::transport-read engine 0)))
        (t::transport-write engine (t::encode-forms (list '(:text "hi") '(:csi "6" #\n))))
        (t::transport-write engine (t::encode-forms (list '(:text "x"))))
        (is string= (format nil "~C[1;3R" #\Esc) (map 'string #'code-char (t::transport-read engine 0)))
        (is = 0 (length (t::transport-read engine 0)))
        (let ((grid (t::transport-grid engine)))
          (is equalp #(#("h" "漢" "") #(" " " " " ")) (t::grid-rows grid))
          (is equal '(1 3) (t::grid-cursor grid)))
        (let ((provenance (t::transport-provenance engine)))
          (is eq :pinned (getf provenance :source))
          (is equal *fake-engine-rev* (getf provenance :rev))
          (is equal *fake-engine-nar* (getf provenance :nar-hash))
          (is equal "0-unstable-fake" (getf provenance :flake-version))
          (is equal (string-right-trim "/" (namestring (merge-pathnames "package/" directory))) (getf provenance :package))
          (is equal *fake-driver-sha256* (getf provenance :driver-sha256))
          (is equal "fake-engine-1" (getf provenance :engine-version))
          (is eq nil (getf provenance :dev))
          (true (search "not results for the common-term terminal application" (getf provenance :disclosure))))
        (true (search "not a screenshot of the common-term terminal" (t::transport-grid-label engine))))
      (is eq nil (t::engine-process transport))
      (fail (t::transport-write transport (t::encode-forms (list '(:text "x")))) 't::transport-error))))

(define-test engine-refuses-a-package-built-from-another-pin
  :parent common-term-engine
  (with-engine-directory (directory)
    (let ((marker (merge-pathnames "started" directory)))
      (flet ((transport (lock-rev)
               (fake-engine-transport directory
                                      (format nil ": > '~A'~%~A" (uiop:native-namestring marker)
                                              (fake-engine-script "'OPEN 2 3') echo OK ;;"))
                                      :lock-rev lock-rev)))
        (t::with-transport (engine (transport *fake-engine-rev*))
          (true (probe-file marker)))
        (delete-file marker)
        (let* ((stale (transport "2222222222222222222222222222222222222222"))
               (text (transport-error-text (lambda () (t::transport-open stale)))))
          (true (search "not built from the pinned source" text) text)
          (true (search "2222222222222222222222222222222222222222" text))
          (false (probe-file marker))
          (is eq nil (t::engine-process stale)))))))

(define-test engine-refuses-a-mismatched-hello
  :parent common-term-engine
  (with-engine-directory (directory)
    (dolist (case (list (list (fake-hello :version "other-engine") "reports version other-engine")
                        (list (fake-hello :root "/home/someone/checkout") "not from /nix/store/fake-common-term/share/common-term")
                        (list "echo 'HELLO 9 00 00'" "speaks protocol 9")
                        (list (format nil "echo 'FATAL ~A'; exit 3" (engine-hex "load failed")) "load failed")
                        (list "exit 4" "closed its output")))
      (destructuring-bind (hello fragment) case
        (let* ((transport (fake-engine-transport directory (format nil "~A~%while IFS= read -r line; do echo OK; done" hello)))
               (text (transport-error-text (lambda () (t::transport-open transport)))))
          (true (and text (search fragment text)) "~S in ~S" fragment text)
          (is eq nil (t::engine-process transport)))))))

(define-test engine-failures-are-transport-errors
  :parent common-term-engine
  (with-engine-directory (directory)
    (flet ((opened (script &rest initargs)
             (let ((transport (apply #'fake-engine-transport directory script initargs)))
               (t::transport-open transport)
               transport)))
      (let ((transport (opened (fake-engine-script "'OPEN 2 3') echo OK ;;"
                                                   (format nil "FEED*) echo 'ERROR ~A' ;;" (engine-hex "invalid number of arguments: 1"))))))
        (unwind-protect
             (true (search "engine failed: invalid number of arguments: 1"
                           (transport-error-text (lambda () (t::transport-write transport (t::encode-form '(:text "x")))))))
          (t::transport-close transport)))
      (let ((transport (opened (fake-engine-script "'OPEN 2 3') echo OK ;;" "FEED*) exit 5 ;;"))))
        (unwind-protect
             (true (search "closed its output"
                           (transport-error-text (lambda () (t::transport-write transport (t::encode-form '(:text "x")))))))
          (t::transport-close transport)))
      (let ((transport (opened (fake-engine-script "'OPEN 2 3') echo OK ;;" "GRID) while IFS= read -r skipped; do :; done ;;")
                               :request-timeout 0.3)))
        (unwind-protect
             (true (search "did not answer" (transport-error-text (lambda () (t::transport-grid transport)))))
          (t::transport-close transport)))
      (let ((transport (opened (fake-engine-script "'OPEN 2 3') echo OK ;;" "GRID) echo 'GRID 2 3 1 1'; echo 'ROW 20 20' ;;"))))
        (unwind-protect
             (fail (t::transport-grid transport) 't::protocol-error)
          (t::transport-close transport)))
      (let ((transport (opened (fake-engine-script "'OPEN 2 3') echo OK ;;" "FEED*) echo 'OK zz' ;;"))))
        (unwind-protect
             (fail (t::transport-write transport (t::encode-form '(:text "x"))) 't::protocol-error)
          (t::transport-close transport))))))

(defun engine-subject-form (&rest overrides)
  `(subject :id :common-term-engine :program "common-term-engine"
            :config (:backend :common-term-engine :geometry (24 80))
            ,@overrides))

(defun with-engine-subject (catalog)
  (setf (gethash "common-term-engine" (t::catalog-subjects catalog))
        (t::parse-subject (rest (engine-subject-form :plain-title "common-term's terminal engine (no window)"))
                          nil nil))
  catalog)

(defun engine-provenance (&key dev (source :pinned) (rev *fake-engine-rev*) (driver *fake-driver-sha256*))
  (append (list :source source)
          (if (eq source :pinned)
              (list :rev rev :nar-hash *fake-engine-nar* :last-modified 7
                    :flake-version "0-unstable-fake" :package "/nix/store/fake-common-term-engine")
              (list :path "/scratch/checkout/" :git-rev nil :git-dirty nil
                    :runtime-package "/nix/store/fake-common-term-engine" :runtime-rev rev
                    :runtime-nar-hash *fake-engine-nar*))
          (list :driver-sha256 driver)
          (and dev (list :dev t))
          (list :engine-version "fake-engine-1" :protocol 1 :disclosure t::*common-term-engine-disclosure*)))

(defun engine-run (catalog &key (subject "common-term-engine") (backend :common-term-engine)
                             (engine (engine-provenance)) (run-id "2026-11-22T100000Z-eeee"))
  (let ((run (report-run catalog subject run-id)))
    (setf (t::run-backend run) backend
          (t::run-engine run) engine)
    (dolist (result (t::run-results run))
      (setf (t::result-subject result) subject))
    run))

(define-test engine-backend-must-match-the-subject
  :parent common-term-engine
  (let ((engine (t::parse-subject (rest (engine-subject-form)) nil nil))
        (xterm (t::parse-subject '(:id :xterm-102 :program "xterm") nil nil)))
    (is equal "common-term-engine" (t::backend-entry-name (t::run-backend-entry engine '())))
    (loop for (subject options fragment) in
          (list (list engine '(:backend "tty") "subject common-term-engine runs on the common-term-engine backend")
                (list engine '(:backend "ghostty-vt") "would file another terminal's results under it")
                (list xterm '(:backend "common-term-engine") "subject xterm-102 runs on the tty backend")
                (list engine '(:tty "/dev/null") "--tty goes with the tty backend"))
          do (true (search fragment (transport-error-text (lambda () (t::run-backend-entry subject options))))
                   "~S" fragment)))
  (let ((catalog (with-engine-subject (report-catalog))))
    (true (search "never filed under another subject"
                  (transport-error-text (lambda () (t::score-run (engine-run catalog :subject "xterm-102") catalog)))))
    (true (search "never filed under another subject"
                  (transport-error-text (lambda () (t::score-run (engine-run catalog :backend :tty :engine nil) catalog)))))
    (true (t::score-run (engine-run catalog) catalog))))

(define-test engine-runs-carry-provenance
  :parent common-term-engine
  (let ((catalog (with-engine-subject (report-catalog))))
    (with-results-directory (directory)
      (let ((path (merge-pathnames "run.lisp" directory))
            (run (engine-run catalog)))
        (t::write-run run path)
        (let ((read (t::read-run path)))
          (is eq :common-term-engine (t::run-backend read))
          (is equal (engine-provenance) (t::run-engine read)))
        (dolist (bad (list (list :common-term-engine nil)
                           (list :common-term-engine (remove-disclosure (engine-provenance)))
                           (list :common-term-engine (list* :rev nil (rest (rest (engine-provenance)))))
                           (list :common-term-engine (engine-provenance :rev "not-a-revision"))
                           (list :common-term-engine (engine-provenance :driver "abc"))
                           (list :common-term-engine (without-key (engine-provenance) :driver-sha256))
                           (list :common-term-engine (without-key (engine-provenance) :package))
                           (list :common-term-engine (without-key (engine-provenance) :last-modified))
                           (list :common-term-engine (with-key (engine-provenance) :protocol 2))
                           (list :common-term-engine (with-key (engine-provenance) :package "/home/someone/engine"))
                           (list :common-term-engine (append (engine-provenance) (list :path "/scratch/checkout/")))
                           (list :common-term-engine (engine-provenance :source :checkout))
                           (list :common-term-engine (without-key (engine-provenance :source :checkout :dev t) :runtime-package))
                           (list :tty (engine-provenance))))
          (destructuring-bind (backend engine) bad
            (setf (t::run-backend run) backend (t::run-engine run) engine)
            (fail (t::write-run run path) 't::data-error)))))))

(defun without-key (plist key)
  (loop for (name value) on plist by #'cddr unless (eq name key) append (list name value)))

(defun with-key (plist key value)
  (list* key value (without-key plist key)))

(defun remove-disclosure (plist)
  (without-key plist :disclosure))

(define-test engine-cards-disclose-and-label
  :parent common-term-engine
  (let* ((catalog (with-engine-subject (report-catalog)))
         (run (engine-run catalog))
         (cup (report-find-result run "ecma-48/cursor/cup#positions")))
    (setf (t::result-evidence cup) (list (list :kind :svg :path "run-e.lisp.evidence/ecma-48/cursor/cup--positions.svg")))
    (let* ((score (t::score-run run catalog))
           (text (scorecard-text-of score))
           (markdown (scorecard-markdown-of score)))
      (true (search "engine pinned fake-engine-1 (common-term 1111111111111111111111111111111111111111, package 0-unstable-fake)" text))
      (true (search "ENGINE ONLY: These results come from common-term's terminal engine" text))
      (true (search "The same person owns and maintains ttest and common-term." text))
      (true (search "**Engine only, not the common-term terminal.** These results come from" markdown))
      (true (search "The same person owns and maintains ttest and common-term." markdown))
      (true (search "| engine package | `/nix/store/fake-common-term-engine` |" markdown))
      (true (< (search "Engine only" markdown) (search "This run recorded outcomes" markdown)))
      (true (search "| engine version | `fake-engine-1` |" markdown))
      (true (search "| common-term pin | `1111111111111111111111111111111111111111` |" markdown))
      (true (search "| pin narHash | `sha256-fake` |" markdown))
      (true (search "over a byte and grid protocol" markdown))
      (true (search "not a screenshot of the common-term terminal" markdown))
      (false (search t::*drawn-evidence-caption* markdown))
      (let* ((document (t::scorecard-document score :directory "results/common-term-engine/"))
             (html (with-results-directory (root)
                     (report-write-octets (merge-pathnames "results/common-term-engine/run-e.lisp.evidence/ecma-48/cursor/cup--positions.svg" root)
                                          (sb-ext:string-to-octets "<svg xmlns=\"http://www.w3.org/2000/svg\"/>"))
                     (site-render-html document '("cards" "common-term-engine") root))))
        (true (search "<strong>Engine only, not the common-term terminal.</strong>" html))
        (true (search "The same person owns and maintains ttest and common-term." html))
        (true (search "not a screenshot of the common-term terminal" html))
        (true (search (html-escaped (t::outcome-count-sentence (getf score :behaviours))) html))))
    (let ((dev (t::score-run (engine-run catalog :engine (engine-provenance :source :checkout :dev t)) catalog)))
      (true (search "engine checkout fake-engine-1 (/scratch/checkout/)" (scorecard-text-of dev)))
      (true (search "| uncommitted changes | `no` |" (scorecard-markdown-of dev)))
      (true (search "| runtime package | `/nix/store/fake-common-term-engine` |" (scorecard-markdown-of dev))))))

(defun html-escaped (text)
  (t::html-escape text))

(define-test engine-grid-svg-is-labelled
  :parent common-term-engine
  (let ((grid (t::make-grid :rows (vector (vector "a" "b")) :cursor '(1 1))))
    (false (search "<title>" (with-output-to-string (stream) (t::write-grid-svg grid stream))))
    (let ((t::*grid-svg-label* "Drawn <by> ttest"))
      (true (search "<title>Drawn &lt;by&gt; ttest</title>"
                    (with-output-to-string (stream) (t::write-grid-svg grid stream)))))))

(define-test engine-results-never-vote
  :parent common-term-engine
  (let ((catalog (with-engine-subject (report-catalog))))
    (true (search "the known file is for common-term but the run is for common-term-engine"
                  (transport-error-text (lambda () (t::compare-known (engine-run catalog) (t::make-known :subject "common-term"))))))
    (with-results-directory (directory)
      (let ((path (merge-pathnames "results/common-term-engine/run-e.lisp" directory)))
        (t::write-run (engine-run catalog) path)
        (true (search "never reference evidence"
                      (transport-error-text (lambda () (t::print-reference-entries (list path) (make-broadcast-stream)))))))))
  (let ((catalog (catalog-of (standard-form :a :reference-impl '(:subjects (:common-term-engine)))
                             (standard-form :b :reference-impl '(:subjects (:x) :cross-check (:common-term-engine)))
                             (engine-subject-form)
                             '(subject :id :x :program "xterm"))))
    (is = 2 (count-if (lambda (message) (search ":reference-impl names an engine-only subject" message))
                      (error-messages catalog))))
  (let ((catalog (verification-catalog :draft (list (record :draft :reference '((:subject :common-term-engine :run "r" :outcome :pass :tier 1)))))))
    (setf (gethash "common-term-engine" (t::catalog-subjects catalog))
          (t::parse-subject (rest (engine-subject-form)) nil nil))
    (true (has-error-p catalog ":reference subject common-term-engine is an engine-only subject"))))

(defun publication-tree (root &key (rev *fake-engine-rev*) (driver *fake-driver-text*))
  (fake-engine-lock root :rev rev)
  (t::write-text-file (merge-pathnames "nix/common-term-engine-child.lisp" root) driver)
  root)

(define-test engine-dev-runs-never-reach-publication
  :parent common-term-engine
  (let ((catalog (with-engine-subject (report-catalog))))
    (with-results-directory (root)
      (site-fixture root catalog)
      (publication-tree root)
      (let ((path (report-run-path root "common-term-engine" "run-e")))
        (t::write-run (engine-run catalog) path)
        (true (find "common-term-engine" (t::latest-runs catalog root)
                    :key (lambda (entry) (t::run-subject (getf entry :run))) :test #'string=))
        (multiple-value-bind (pages) (t::site-contents catalog root "abc1234")
          (let ((card (site-page-text pages "cards/common-term-engine/dec-vt102.html"))
                (index (site-page-text pages "index.html")))
            (true (search "<strong>Engine only, not the common-term terminal.</strong>" card))
            (true (search "The same person owns and maintains ttest and common-term." card))
            (true (search "<a href=\"cards/common-term-engine/dec-vt102.html\">" index))
            (true (search "<a href=\"cards/xterm-102/dec-vt102.html\">" index))))
        (dolist (engine (list (engine-provenance :dev t) (engine-provenance :source :checkout :dev t)))
          (t::write-run (engine-run catalog :engine engine :run-id "2026-11-22T110000Z-ffff") path)
          (true (search "dev runs stay in scratch" (transport-error-text (lambda () (t::latest-runs catalog root)))))
          (true (search "dev runs stay in scratch" (transport-error-text (lambda () (t::site-contents catalog root "abc1234"))))))
        (multiple-value-bind (code output error-text) (scorecard-main "known" (namestring path))
          (is = 2 code)
          (is string= "" output)
          (true (search "dev runs stay in scratch" error-text))
          (false (probe-file (merge-pathnames "results/common-term-engine/known.lisp" (t::system-root)))))))))

(define-test engine-publication-revalidates-the-pin
  :parent common-term-engine
  (let ((catalog (with-engine-subject (report-catalog))))
    (with-results-directory (root)
      (site-fixture root catalog)
      (let ((path (report-run-path root "common-term-engine" "run-e")))
        (t::write-run (engine-run catalog) path)
        (publication-tree root :rev "2222222222222222222222222222222222222222")
        (let ((text (transport-error-text (lambda () (t::latest-runs catalog root)))))
          (true (search "does not match this tree's pin" text) text)
          (true (search "common-term rev 1111111111111111111111111111111111111111, but flake.lock pins 2222222222222222222222222222222222222222" text)))
        (true (search "does not match this tree's pin" (transport-error-text (lambda () (t::site-contents catalog root "abc1234")))))
        (publication-tree root :driver "(another driver)")
        (true (search "engine driver" (transport-error-text (lambda () (t::latest-runs catalog root)))))
        (publication-tree root)
        (true (t::latest-runs catalog root))
        (t::write-run (engine-run catalog :run-id "2026-11-22T090000Z-dddd"
                                          :engine (engine-provenance :rev "3333333333333333333333333333333333333333"))
                      (report-run-path root "common-term-engine" "run-old"))
        (true (t::latest-runs catalog root))))))

(defun drop-behaviour-results (run behaviour-id)
  (setf (t::run-results run)
        (remove behaviour-id (t::run-results run) :key #'t::result-behaviour-id :test #'string=))
  run)

(define-test engine-current-scorecards-guard-every-source
  :parent common-term-engine
  (let ((catalog (with-engine-subject (report-catalog))))
    (with-results-directory (root)
      (site-fixture root catalog)
      (publication-tree root)
      (t::write-run (drop-behaviour-results (engine-run catalog) "ecma-48/cursor/cup")
                    (report-run-path root "common-term-engine" "run-e"))
      (let* ((card (find "common-term-engine" (t::current-scorecards catalog root)
                         :key (lambda (card) (t::run-subject (getf card :run))) :test #'string=))
             (markdown (t::scorecard-markdown (getf card :score))))
        (true card)
        (true (search "**Engine only, not the common-term terminal.**" markdown))
        (true (search "**Engine only, not the common-term terminal:** engine `fake-engine-1`" markdown) markdown))
      (let ((old (report-run-path root "common-term-engine" "run-old")))
        (t::write-run (engine-run catalog :run-id "2026-11-22T090000Z-dddd"
                                          :engine (engine-provenance :rev "3333333333333333333333333333333333333333"))
                      old)
        (true (search "does not match this tree's pin"
                      (transport-error-text (lambda () (t::current-scorecards catalog root)))))
        (delete-file old))
      (let ((filed (report-run-path root "xterm-102" "run-engine")))
        (t::write-run (engine-run catalog :subject "xterm-102" :run-id "2026-11-23T090000Z-cccc") filed)
        (true (search "never filed under another subject"
                      (transport-error-text (lambda () (t::current-scorecards catalog root)))))
        (delete-file filed))
      (let ((dev (report-run-path root "common-term-engine" "run-dev")))
        (t::write-run (engine-run catalog :run-id "2026-11-22T080000Z-bbbb" :engine (engine-provenance :dev t)) dev)
        (true (search "dev runs stay in scratch"
                      (transport-error-text (lambda () (t::current-scorecards catalog root)))))
        (delete-file dev))
      (true (t::current-scorecards catalog root)))))

(define-test engine-captures-are-never-exemplars
  :parent common-term-engine
  (let ((catalog (with-engine-subject (report-catalog))))
    (with-results-directory (root)
      (let ((library (merge-pathnames "library/" root)))
        (setf (t::behaviour-exemplar (t::find-behaviour catalog "ecma-48/cursor/cup"))
              '(:system :common-term-engine))
        (dolist (engine (list (engine-provenance) (engine-provenance :dev t)))
          (let ((path (report-run-path root "common-term-engine" "run-e")))
            (t::write-run (engine-run catalog :engine engine) path)
            (true (search (if (getf engine :dev) "dev runs stay in scratch" "engine captures are never exemplars")
                          (transport-error-text (lambda () (t::import-exemplars catalog path library)))))))
        (false (probe-file (merge-pathnames "ecma-48/cursor/cup/exemplar.lisp" library))))))
  (let ((catalog (catalog-of (standard-form :a)
                             (engine-subject-form)
                             (presented-behaviour-form "a/x/b" :exemplar '(:system :common-term-engine)))))
    (true (find-if (lambda (message) (search ":exemplar :system common-term-engine is an engine-only subject" message))
                   (error-messages catalog)))))

(define-test engine-subjects-are-not-listed-as-terminals
  :parent common-term-engine
  (let* ((catalog (with-engine-subject (report-catalog)))
         (runs (list (list :run (engine-run catalog)) (list :run (report-run catalog "xterm-102" "r"))))
         (markdown (t::render-markdown (t::make-document :blocks (t::overview-subject-blocks catalog runs)) "")))
    (true (search "## The terminals" markdown))
    (true (search "## Engine-only development subjects" markdown))
    (true (search "The same person owns and maintains ttest and common-term." markdown))
    (true (< (search "## The terminals" markdown) (search "xterm" markdown)
             (search "## Engine-only development subjects" markdown)
             (search "common-term's terminal engine (no window)" markdown)))))

(define-test engine-runs-the-locked-package-only
  :parent common-term-engine
  (with-engine-directory (directory)
    (let* ((decoy-marker (merge-pathnames "decoy-started" directory))
           (decoy (fake-engine-package directory (format nil ": > '~A'~%exit 9" (uiop:native-namestring decoy-marker))
                                       :name "decoy/"))
           (previous (uiop:getenv "TTEST_COMMON_TERM_ENGINE"))
           (root (merge-pathnames "root/" directory)))
      (ensure-directories-exist root)
      (fake-engine-lock root)
      (let ((package (fake-engine-package root (fake-engine-script "'OPEN 2 3') echo OK ;;"))))
        (setf (gethash (namestring root) t::*locked-engine-packages*) (namestring (probe-file package)))
        (unwind-protect
             (progn
               (sb-posix:setenv "TTEST_COMMON_TERM_ENGINE" (namestring decoy) 1)
               (t::with-transport (engine (make-instance 't::common-term-engine-transport :lock-root root :rows 2 :cols 3))
                 (is equal (string-right-trim "/" (namestring (probe-file package)))
                     (getf (t::transport-provenance engine) :package)))
               (false (probe-file decoy-marker)))
          (if previous
              (sb-posix:setenv "TTEST_COMMON_TERM_ENGINE" previous 1)
              (sb-posix:unsetenv "TTEST_COMMON_TERM_ENGINE"))
          (remhash (namestring root) t::*locked-engine-packages*)))
      (let ((unbuilt (merge-pathnames "unbuilt/" directory)))
        (setf (gethash (namestring unbuilt) t::*locked-engine-packages*) "/nix/store/00000000000000000000000000000000-common-term-engine")
        (unwind-protect
             (true (search "is not built" (transport-error-text (lambda () (t::locked-engine-package unbuilt)))))
          (remhash (namestring unbuilt) t::*locked-engine-packages*)))
      (let ((linked (merge-pathnames "linked" directory))
            (root (merge-pathnames "linked-root/" directory)))
        (sb-posix:symlink (string-right-trim "/" (uiop:native-namestring decoy)) (uiop:native-namestring linked))
        (setf (gethash (namestring root) t::*locked-engine-packages*) (uiop:native-namestring linked))
        (unwind-protect
             (true (search "resolves to" (transport-error-text (lambda () (t::locked-engine-package root)))))
          (remhash (namestring root) t::*locked-engine-packages*))))))

(defun fake-checkout (directory)
  (let ((checkout (merge-pathnames "checkout/" directory)))
    (t::write-text-file (merge-pathnames "scripts/bootstrap.lisp" checkout) "")
    (namestring (probe-file checkout))))

(define-test engine-checkout-verifies-its-runtime-package
  :parent common-term-engine
  (with-engine-directory (directory)
    (let* ((checkout (fake-checkout directory))
           (marker (merge-pathnames "started" directory))
           (cache (merge-pathnames "cache/" directory)))
      (flet ((checkout-transport (hello &rest initargs)
               (apply #'fake-engine-transport directory
                      (format nil ": > '~A'~%~A" (uiop:native-namestring marker)
                              (fake-engine-script-with hello "'OPEN 2 3') echo OK ;;"))
                      :source checkout :cache (namestring cache) :dev t initargs)))
        (let ((stale (checkout-transport (fake-hello :root checkout) :lock-rev "2222222222222222222222222222222222222222")))
          (true (search "not built from the pinned source" (transport-error-text (lambda () (t::transport-open stale)))))
          (false (probe-file marker)))
        (let ((elsewhere (checkout-transport (fake-hello))))
          (true (search (format nil "not from ~A" checkout) (transport-error-text (lambda () (t::transport-open elsewhere)))))
          (is eq nil (t::engine-process elsewhere)))
        (t::with-transport (engine (checkout-transport (fake-hello :root checkout :version "checkout-engine")))
          (let ((recorded (t::transport-provenance engine)))
            (is eq :checkout (getf recorded :source))
            (is equal checkout (getf recorded :path))
            (is equal "checkout-engine" (getf recorded :engine-version))
            (is equal (string-right-trim "/" (namestring (merge-pathnames "package/" directory))) (getf recorded :runtime-package))
            (is equal *fake-engine-rev* (getf recorded :runtime-rev))
            (is equal *fake-engine-nar* (getf recorded :runtime-nar-hash))
            (is equal *fake-driver-sha256* (getf recorded :driver-sha256))
            (is eq nil (getf recorded :rev))
            (is eq nil (getf recorded :git-rev))
            (is eq t (getf recorded :dev))))
        (true (probe-file marker))))))

(define-test engine-dev-writes-only-to-scratch
  :parent common-term-engine
  (dolist (inside (list (merge-pathnames "results/common-term-engine/" (t::system-root))
                        (merge-pathnames "library/" (t::system-root))
                        (t::system-root)))
    (true (search "outside git work trees" (transport-error-text (lambda () (t::dev-scratch-directory (namestring inside) nil "results"))))
          "~A" inside))
  (with-results-directory (directory)
    (let ((repository (merge-pathnames "repo/" directory)))
      (ensure-directories-exist repository)
      (t::write-text-file (merge-pathnames ".git/HEAD" repository) "ref: refs/heads/master")
      (true (search "outside git work trees"
                    (transport-error-text (lambda () (t::dev-scratch-directory (namestring (merge-pathnames "deep/out/" repository)) nil "results"))))))
    (let ((worktree (merge-pathnames "linked/" directory)))
      (t::write-text-file (merge-pathnames ".git" worktree) "gitdir: /elsewhere/.git/worktrees/linked")
      (true (search "outside git work trees"
                    (transport-error-text (lambda () (t::dev-scratch-directory (namestring (merge-pathnames "out/" worktree)) nil "results"))))))
    (let ((scratch (merge-pathnames "scratch/out/" directory)))
      (ensure-directories-exist (merge-pathnames "scratch/.git/" directory))
      (true (uiop:pathname-equal scratch (t::dev-scratch-directory (namestring scratch) nil "results" :fresh t)))
      (true (uiop:directory-exists-p scratch))
      (true (search "already exists" (transport-error-text (lambda () (t::dev-scratch-directory (namestring scratch) nil "results" :fresh t))))))
    (let* ((cache (merge-pathnames "cache/" directory))
           (nested (merge-pathnames "cache/common-lisp/" directory))
           (target (merge-pathnames "results/common-term-engine/" (t::system-root))))
      (t::write-text-file (merge-pathnames "old.fasl" nested) "fasl")
      (true (uiop:pathname-equal cache (t::dev-scratch-directory (namestring cache) nil "compile cache")))
      (sb-posix:symlink (string-right-trim "/" (uiop:native-namestring target))
                        (uiop:native-namestring (merge-pathnames "escape" nested)))
      (true (search "is a link or special file"
                    (transport-error-text (lambda () (t::dev-scratch-directory (namestring cache) nil "compile cache")))))
      (true (search "is a link or special file"
                    (transport-error-text (lambda () (t::check-owned-scratch-tree cache)))))))
  (multiple-value-bind (code output error-text) (scorecard-main "dev" "xterm-102")
    (is = 2 code)
    (is string= "" output)
    (true (search "ttest dev runs only engine-only subjects, not xterm-102" error-text)))
  (multiple-value-bind (code output error-text) (scorecard-main "dev" "xterm-102" "--behaviour" "no/such/behaviour")
    (is = 2 code)
    (is string= "" output)
    (true (search "unknown behaviour no/such/behaviour" error-text))))

(define-test engine-behaviour-selection-keeps-prerequisites
  :parent common-term-engine
  (let* ((entries (list (runner-resolved (runner-behaviour "s/a/base"))
                        (runner-resolved (runner-behaviour "s/a/middle" :assumes '("s/a/base")))
                        (runner-resolved (runner-behaviour "s/a/top" :assumes '("s/a/middle")))
                        (runner-resolved (runner-behaviour "s/a/other")))))
    (is equal '("s/a/base" "s/a/middle" "s/a/top")
        (mapcar (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
                (t::with-assumed-behaviours entries '("s/a/top"))))
    (is equal '("s/a/other")
        (mapcar (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
                (t::with-assumed-behaviours entries '("s/a/other"))))))
