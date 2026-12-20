(in-package #:ttest/tests)

(define-test common-term-adapter :parent e2e)

(defun common-term-occurrences (needle haystack)
  (loop for start = 0 then (1+ found)
        for found = (search needle haystack :start2 start)
        while found count t))

(defparameter *common-term-card-head*
  "# How common-term in an isolated X11 window did against DEC VT102 (DEC Level 1)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

")

(defun common-term-subject ()
  (let ((forms (t::read-data-file (merge-pathnames "subjects/common-term.lisp" (t::system-root)))))
    (is = 1 (length forms))
    (t::parse-subject (rest (first forms)) nil nil)))

(defun common-term-policy-template ()
  (let ((hash (make-string 64 :initial-element #\a)))
    (t::bitmap-cpu-policy-template '(:program "common-term" :file "/nix/store/fixture/bin/common-term")
                                   hash (list (list "src/fixture" hash))
                                   '((:program "helper")
                                     (:program "ttest-e2e-xres" :file "/nix/store/fixture-xres/bin/ttest-e2e-xres")))))

(defmacro with-common-term-context ((context work &key (display ":293")) &body body)
  (let ((original (gensym)) (saved (gensym)))
    `(with-results-directory (,work)
       (let ((,original (symbol-function 't::bitmap-cpu-expected-policy))
             (,saved (uiop:getenv "DISPLAY"))
             (,context (t::make-e2e-context :work-directory ,work :config-directory (merge-pathnames "config/" ,work)
                                            :window-class "PolicyTest" :render-profile :m3-static)))
         (unwind-protect
              (progn
                (setf (symbol-function 't::bitmap-cpu-expected-policy)
                      (lambda () (values (common-term-policy-template) "/nix/store/fixture/ter-u16n.otb")))
                (if ,display (sb-posix:setenv "DISPLAY" ,display 1) (sb-posix:unsetenv "DISPLAY"))
                (t::e2e-owned-environment ,context)
                ,@body)
           (if ,saved (sb-posix:setenv "DISPLAY" ,saved 1) (sb-posix:unsetenv "DISPLAY"))
           (setf (symbol-function 't::bitmap-cpu-expected-policy) ,original))))))

(define-test common-term-launch-is-golden
  :parent common-term-adapter
  (with-common-term-context (context work)
    (fail (t::e2e-launch-spec :common-term nil context '("runner")) t::protocol-error)
    (t::e2e-build-x11-policy :common-term nil context)
    (let* ((names '("ASDF" "ASDF_OUTPUT_TRANSLATIONS" "CL_SOURCE_REGISTRY" "PATH"))
           (saved (mapcar #'uiop:getenv names))
           (spec (unwind-protect
                      (progn
                        (sb-posix:setenv "ASDF" "/fixture/asdf.fasl" 1)
                        (sb-posix:unsetenv "ASDF_OUTPUT_TRANSLATIONS")
                        (sb-posix:setenv "CL_SOURCE_REGISTRY" "/fixture/registry//:" 1)
                        (sb-posix:setenv "PATH" "/fixture/bin" 1)
                        (t::e2e-launch-spec :common-term nil context '("runner" "arg")))
                   (loop for name in names for value in saved
                         do (if value (sb-posix:setenv name value 1) (sb-posix:unsetenv name)))))
           (evidence (namestring (merge-pathnames "font-evidence/" work))))
      (is equal '("/nix/store/fixture/bin/common-term" "--backend" "x11" "--renderer" "cpu" "--display" ":293" "--rows" "24" "--columns" "80"
                  "--title" "PolicyTest" "--class" "PolicyTest" "--"
                  "env" "-u" "ASDF_OUTPUT_TRANSLATIONS" "ASDF=/fixture/asdf.fasl"
                  "CL_SOURCE_REGISTRY=/fixture/registry//:" "PATH=/fixture/bin" "runner" "arg")
          (getf spec :argv))
      (is equal (append (t::e2e-owned-environment context) (list (cons "LISPTERM_FONT_EVIDENCE" evidence)
                                                                 (cons "TTEST_COMMON_TERM_LINK_DUMP" "0")))
          (getf spec :env))
      (is = 1 (count "LISPTERM_FONT_EVIDENCE" (getf spec :env) :key #'car :test #'equal))
      (is equal '(:pid :owned-process :class "PolicyTest") (getf spec :discovery))
      (false (getf spec :config-files))
      (false (getf spec :capabilities))
      (is equal (butlast (getf spec :argv) 2) (t::e2e-context-value context :launch-prefix))
      (is eq :shift-insert (t::e2e-context-value context :x11-paste))
      (is equal '(0 0 0 0) (t::e2e-context-value context :insets))
      (is eq :18t (getf (t::find-e2e-adapter :common-term) :geometry-policy))
      (is eq :x11 (getf (t::find-e2e-adapter :common-term) :display))
      (flet ((observer (standard case)
               (cdr (assoc "TTEST_COMMON_TERM_LINK_DUMP"
                           (getf (t::e2e-launch-spec :common-term nil context (list "runner" "--standard" standard "--case" case)) :env)
                           :test #'equal))))
        (is equal "1" (observer "osc8-hyperlinks" "osc8-hyperlinks/cells/overwrite-clears-link#demo"))
        (is equal "1" (observer "osc8-hyperlinks" "osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored"))
        (is equal "0" (observer "ecma-48" "osc8-hyperlinks/cells/overwrite-clears-link#demo"))
        (is equal "0" (observer "osc8-hyperlinks" "ecma-48/reports/cpr-reply#answered"))))))

(define-test common-term-text-policy
  :parent common-term-adapter
  (let* ((job '(:adapter :common-term))
         (mixed '((:id "prerequisite") (:id "test" :native-text t))))
    (true (getf (t::e2e-cold-job-policy job mixed) :batch-text-reader))
    (is eq job (t::e2e-cold-job-policy job (list (first mixed))))
    (false (getf job :batch-text-reader))
    (false (getf (t::e2e-cold-job-policy '(:adapter :kitty) mixed) :batch-text-reader)))
  (with-common-term-context (context work)
    (setf (t::e2e-context-value context :native-text) t)
    (t::e2e-build-x11-policy :common-term nil context)
    (let* ((data (t::e2e-validate-x11-policy :common-term nil context))
           (spec (t::e2e-launch-spec :common-term nil context '("runner"))))
      (is eq :feed-done (getf (getf data :terminal-flags) :text-reader))
      (is equal "┘┐┌└┼─├┤┴┬│£" (getf (getf data :terminal-flags) :text-graphics))
      (is equal "text" (cdr (assoc "TTEST_COMMON_TERM_LINK_DUMP" (getf spec :env) :test #'equal)))
      (setf (t::e2e-context-value context :native-text) nil)
      (fail (t::e2e-validate-x11-policy :common-term nil context) t::protocol-error))))

(define-test common-term-launch-refusals
  :parent common-term-adapter
  (dolist (display '(nil "" ":" "host:3" ":3.0" "/tmp/x"))
    (with-common-term-context (context work :display display)
      (t::e2e-build-x11-policy :common-term nil context)
      (fail (t::e2e-launch-spec :common-term nil context '("runner")) t::protocol-error)))
  (with-common-term-context (context work)
    (t::e2e-build-x11-policy :common-term nil context)
    (let ((evidence (merge-pathnames "font-evidence/" work)))
      (rename-file evidence (merge-pathnames "font-evidence-old/" work))
      (fail (t::e2e-launch-spec :common-term nil context '("runner")) t::protocol-error)
      (sb-posix:mkdir (string-right-trim "/" (namestring evidence)) #o700)
      (fail (t::e2e-launch-spec :common-term nil context '("runner")) t::protocol-error)))
  (with-common-term-context (context work)
    (setf (t::e2e-context-value context :window-class) "Bad class")
    (t::e2e-build-x11-policy :common-term nil context)
    (fail (t::e2e-launch-spec :common-term nil context '("runner")) t::protocol-error))
  (with-common-term-context (context work)
    (t::e2e-build-x11-policy :common-term nil context)
    (let ((changed (common-term-policy-template)))
      (setf (getf changed :font-size) 14)
      (setf (t::e2e-context-value context :render-policy)
            (t::%make-e2e-render-policy changed (t::semantic-config-fingerprint changed)))
      (fail (t::e2e-launch-spec :common-term nil context '("runner")) t::protocol-error))))

(defmacro with-fake-x11-windows ((windows) &body body)
  (let ((saved (gensym)))
    `(let ((,saved (mapcar (lambda (name) (cons name (symbol-function name)))
                           '(t::e2e-x11-command t::e2e-x11-window-pid t::e2e-x11-class-p t::e2e-x11-window-geometry
                             t::e2e-x11-request t::e2e-launch-owned-program t::common-term-xres-pid))))
       (unwind-protect
            (progn
              (setf (symbol-function 't::e2e-x11-command)
                    (lambda (argv &key ignore-error-status)
                      (declare (ignore ignore-error-status))
                      (let ((pid (parse-integer (car (last argv)))))
                        (format nil "~{~A~%~}" (loop for (id owner) in ,windows when (= owner pid) collect id))))
                    (symbol-function 't::e2e-x11-window-pid)
                    (lambda (context id) (declare (ignore context)) (second (assoc id ,windows :test #'equal)))
                    (symbol-function 't::e2e-x11-class-p)
                    (lambda (context id name) (declare (ignore context))
                      (equalp name (third (assoc id ,windows :test #'equal))))
                    (symbol-function 't::e2e-x11-window-geometry)
                    (lambda (context id) (declare (ignore context id)) '(0 0 640 384))
                    (symbol-function 't::e2e-x11-request)
                    (lambda (context args &optional deadline) (declare (ignore deadline))
                      (if (equal (first args) "check-window")
                          (destructuring-bind (id pid name) (rest args)
                            (if (and (eql pid (t::e2e-x11-window-pid context id)) (t::e2e-x11-class-p context id name))
                                "yes" "no"))
                          (error "Unexpected helper request ~S" args)))
                    (symbol-function 't::common-term-xres-pid)
                    (lambda (context id) (declare (ignore context))
                      (let ((window (assoc id ,windows :test #'equal)))
                        (or (fourth window) (second window))))
                    (symbol-function 't::e2e-launch-owned-program)
                    (lambda (command &rest options) (declare (ignore options))
                      (unless (member "xev" command :test #'equal) (error "Unexpected launch ~S" command))
                      nil))
              ,@body)
         (loop for (name . function) in ,saved do (setf (symbol-function name) function))))))

(define-test common-term-discovery-is-pid-and-class
  :parent common-term-adapter
  (let ((context (t::make-e2e-context :pid 4242 :window-class "CtLive"))
        (windows (list (list "11" 4242 "CtLive") (list "12" 4243 "CtLive") (list "13" 4242 "Other"))))
    (with-fake-x11-windows (windows)
      (let ((window (t::e2e-discover-window :common-term context)))
        (is equal "11" (getf window :id))
        (is = 4242 (getf window :pid))
        (is equal '(:identity :pid-class-and-xres) (getf window :evidence))
        (is equal '(0 0 640 384) (getf window :client))
        (is equal "11" (t::e2e-x11-check-window context))
        (setf (third (first windows)) "Renamed")
        (fail (t::e2e-x11-check-window context) t::protocol-error)
        (setf (third (first windows)) "CtLive" (second (first windows)) 4243)
        (fail (t::e2e-x11-check-window context) t::protocol-error)
        (setf (second (first windows)) 4242)
        (setf windows (append windows (list (list "15" 4244 "CtForged" 4245))))
        (let ((rejected (t::make-e2e-context :pid 4244 :window-class "CtForged")))
          (fail (t::e2e-discover-window :common-term rejected) t::protocol-error)
          (false (t::e2e-context-value rejected :window))
          (false (t::e2e-context-value rejected :x11-event-buffer)))
        (setf windows (append windows (list (list "14" 4242 "CtLive"))))
        (fail (t::e2e-discover-window :common-term (t::make-e2e-context :pid 4242 :window-class "CtLive"))
              t::protocol-error)))))

(define-test common-term-xres-pid-refusals
  :parent common-term-adapter
  (fail (t::common-term-xres-pid (t::make-e2e-context) "11") t::protocol-error)
  (with-common-term-context (context work)
    (t::e2e-build-x11-policy :common-term nil context)
    (let ((original (symbol-function 't::e2e-x11-command)) (calls nil) (reply nil))
      (unwind-protect
           (progn
             (setf (symbol-function 't::e2e-x11-command)
                   (lambda (argv &key ignore-error-status)
                     (push (list argv ignore-error-status) calls)
                     (values (first reply) "" (second reply))))
             (setf reply '(#.(format nil "4242~%") 0))
             (is = 4242 (t::common-term-xres-pid context "11"))
             (is equal '((("/nix/store/fixture-xres/bin/ttest-e2e-xres" "11") t)) calls)
             (dolist (bad '(("" 70) ("" 69) ("" 64) ("4242" 1) ("0" 0) ("-3" 0) ("x" 0) ("" 0)))
               (setf reply bad)
               (fail (t::common-term-xres-pid context "11") t::protocol-error))
             (fail (t::common-term-xres-pid context "0x11") error))
        (setf (symbol-function 't::e2e-x11-command) original)))))

(define-test common-term-subject-card
  :parent common-term-adapter
  (let* ((subject (common-term-subject))
         (explain (t::subject-explain subject))
         (disclosure t::*common-term-maintainer-disclosure*))
    (is equal "common-term" (t::subject-id subject))
    (is equal "common-term" (t::subject-program subject))
    (is equal "common-term" (t::subject-flake-attr subject))
    (false (t::subject-nixpkgs-attr subject))
    (false (t::subject-declared-claims subject))
    (is equal '(:backend :tty :e2e-adapter :common-term :input-encoding :utf-8 :render-profile :m3-static)
        (t::subject-config subject))
    (false (getf (t::subject-config subject) :identity-standard))
    (false (getf (t::subject-config subject) :claim-bindings))
    (true (t::e2e-check-subject :common-term subject))
    (is equal "common-term in an isolated X11 window" (t::subject-plain-title subject))
    (dolist (phrase '("CSI ? 1 ; 2 c" "VT100 with the Advanced Video Option" "CSI > 1 ; 10 ; 0 c"
                      "VT220-class" "neither is treated as a claim" "draws dark red as aa0000 but reports 800000"
                      "aaaaaa but reports ffffff" "recorded separately as a finding" "declares no standard"))
      (true (search phrase explain)))
    (is = 1 (common-term-occurrences disclosure explain))
    (is = 1 (common-term-occurrences "maintain" explain))
    (true (uiop:string-suffix-p explain disclosure))
    (dolist (word '("lispterm" "comterm" "nerimux"))
      (false (search word (string-downcase explain)))
      (false (search word (string-downcase (t::subject-plain-title subject)))))
    (let ((catalog (report-catalog)))
      (setf (gethash "common-term" (t::catalog-subjects catalog)) subject)
      (let* ((run (report-run catalog "common-term" "2026-11-23T100000Z-cccc"))
             (score (t::score-run run catalog))
             (markdown (scorecard-markdown-of score)))
        (is equal *common-term-card-head* (subseq markdown 0 (search "This run recorded" markdown)))
        (true (search "| device attributes (DA1) |" markdown))
        (false (search "Engine only" markdown))
        (is = 1 (common-term-occurrences disclosure markdown))))))

(defparameter *gate-rev* "8bfc651380192d6b0e45b0881325ec6cca26e881")
(defparameter *gate-version* "0-unstable-2026-11-24-8bfc651")
(defparameter *gate-store* "/nix/store/mnq1c172za6gfs3rh7f88f118b2yznn5-common-term-0-unstable-2026-11-24-8bfc651")
(defparameter *gate-old-store* "/nix/store/bzwdl09rnzkviwgcad9zlfrxdsy1aqm4-common-term-0-unstable-2026-11-22-8ae021d")
(defparameter *gate-run-id* "2026-11-23T175953Z-3565")

(defun gate-lock (root &key (rev *gate-rev*) (last-modified 1795557192))
  (t::write-text-file
   (merge-pathnames "flake.lock" root)
   (format nil "{\"nodes\": {\"common-term\": {\"locked\": {\"rev\": ~S, \"narHash\": \"sha256-fixture\", \"lastModified\": ~D, \"type\": \"github\"}}, \"root\": {\"inputs\": {\"common-term\": \"common-term\"}}}, \"root\": \"root\", \"version\": 7}"
           rev last-modified)))

(defun gate-environment (store)
  (let ((package (subseq store 44)))
    (list :schema 1 :terminal :common-term :version package :package-store store
          :nixpkgs "d5cc6833999746cffdfe0598f7bc801a57b887a9" :adapter-rev (make-string 64 :initial-element #\a)
          :semantic-config-sha256 (make-string 64 :initial-element #\c)
          :display :xvfb :display-version "xvfb-21.1.24" :renderer "X11 CPU PutImage" :driver-store store
          :font-files (list (list "ter-u16n.otb" t::*bitmap-cpu-font-sha256*)) :font-size 16 :dpi 96 :scale 1
          :palette (copy-list t::*bitmap-cpu-palette*)
          :wire-palette (list :palette (make-list 16 :initial-element "000000") :foreground "ffffff" :background "000000")
          :locale "C.UTF-8" :keyboard-layout "us" :render-profile :m3-static :cell-size '(8 16)
          :geometry '(24 80) :crop '(0 0 640 384))))

(defun gate-run (catalog id &key (version *gate-version*) (store *gate-store*) e2e)
  (let ((run (report-run catalog "common-term" id)))
    (dolist (result (t::run-results run)) (setf (t::result-evidence result) nil))
    (setf (t::run-version run) version
          (t::run-environment run) (gate-environment store)
          (t::run-e2e run) e2e)
    run))

(defun gate-role-policies (catalog run role directory store)
  (let* ((scopes (t::bound-resolution catalog (t::find-subject catalog (t::run-subject run))
                                     (t::run-standard-id run)))
         (policy (t::canonical-semantic-config
                  (list :render-policy
                        (list :class :bitmap-cpu :terminal-package
                              (list :file (format nil "~A/bin/common-term" store) :package (subseq store 44)
                                    :program "common-term" :sha256 (make-string 64 :initial-element #\d) :store store)))))
         (environment (t::run-environment run))
         (instances (loop for result in (t::run-results run) for ordinal from 1
                          for entry = (first (gethash (t::result-behaviour-id result) scopes))
                          for pin = (find (t::result-test-id result) (t::resolved-case-pins entry)
                                          :test #'equal :key (lambda (case) (getf case :id)))
                          for id = (format nil "~A/~D/~D" *gate-run-id* role ordinal)
                          for path = (format nil "run.lisp.evidence/~A/semantic-config.lisp" id)
                          for file = (merge-pathnames path directory)
                          for record = (progn (t::write-data-forms (list policy) file)
                                              (list :instance id :path path :sha256
                                                    (t::semantic-config-fingerprint (first (t::read-data-file file)))))
                          collect (list :id id :case (t::result-test-id result) :environment environment
                                        :e2e (list :semantic-config record :aggregate *gate-run-id* :replay role
                                                   :source-hash (getf pin :source-hash)))))
         (records (mapcar (lambda (i) (getf (getf i :e2e) :semantic-config)) instances)))
    (setf (getf environment :semantic-config-sha256) (getf (first records) :sha256)
          (getf (t::run-e2e run) :instances) instances
          (getf (t::run-e2e run) :semantic-configs) records)
    (mapcar (lambda (r) (getf r :path)) records)))

(defun gate-pair (root catalog &key (version *gate-version*) (store *gate-store*) (policy-store store)
                                    (repeat-store store) (admitted t) (cleanup :verified) (schema 2) (review t))
  (let* ((id *gate-run-id*)
         (directory (merge-pathnames (format nil "results/common-term/pairs/~A/" id) root))
         (path (merge-pathnames "run.lisp" directory))
         (repeat-path (merge-pathnames "run.lisp.repeat.lisp" directory))
         (run (gate-run catalog id :version version :store store
                                   :e2e (list :schema schema :admitted admitted :cleanup cleanup)))
         (repeat (gate-run catalog (format nil "~A-repeat" id) :version version :store repeat-store
                                   :e2e (list :schema schema :cleanup :verified :paired-run id)))
         (ids (mapcar #'t::result-test-id (t::run-results run)))
         (files (gate-role-policies catalog run 1 directory policy-store))
         (repeat-files (cons "run.lisp.repeat.lisp" (gate-role-policies catalog repeat 2 directory repeat-store))))
    (gate-lock root)
    (t::write-run repeat repeat-path)
    (t::e2e-write-completion repeat-path (t::run-id repeat) ids repeat-files)
    (t::write-run run path)
    (t::e2e-write-completion path id ids (append (list "run.lisp" "run.lisp.repeat.lisp.complete.lisp") files repeat-files))
    (t::write-data-forms (list (list (format nil "common-term/pairs/~A/run.lisp" id) :pair :cross-check))
                         (merge-pathnames "results/acquisitions.lisp" root))
    (when review
      (t::write-data-forms
       (list (list (t::root-relative path root)
                   :lock-sha256 (t::media-sha256 (merge-pathnames "flake.lock" root))
                   :completion-sha256 (t::media-sha256 (t::e2e-completion-path path))))
       (merge-pathnames "subjects/common-term/reviewed-pairs.lisp" root)))
    path))

(defun gate-catalog ()
  (let ((catalog (report-catalog)))
    (setf (gethash "common-term" (t::catalog-subjects catalog)) (common-term-subject))
    catalog))

(defun gate-refusal (function)
  (handler-case (progn (funcall function) nil)
    (t::ttest-error (condition) (t::ttest-error-message condition))))

(defun gate-refused-everywhere (root catalog &rest phrases)
  (dolist (attempt (list (lambda () (t::map-acquisitions root #'list))
                         (lambda () (t::current-scorecards catalog root))
                         (lambda () (t::acquisition-documents catalog root))))
    (let ((text (gate-refusal attempt)))
      (true (and text (search "cannot be published from this tree" text)) text)
      (dolist (phrase phrases)
        (true (and text (search phrase text)) (format nil "~S not in ~S" phrase text))))))

(define-test common-term-publication-gate-admits-the-pinned-pair
  :parent common-term-adapter
  (let ((catalog (gate-catalog)))
    (with-results-directory (root)
      (gate-pair root catalog)
      (let ((indexed 0))
        (t::map-acquisitions root (lambda (&rest arguments) (declare (ignore arguments)) (incf indexed)))
        (is = 1 indexed))
      (let* ((card (find "common-term" (t::current-scorecards catalog root)
                         :key (lambda (card) (t::run-subject (getf card :run))) :test #'string=))
             (markdown (t::scorecard-markdown (getf card :score))))
        (true card)
        (true (search "Scope: cross-check only; this terminal does not declare this claim." markdown))
        (is = 1 (common-term-occurrences t::*common-term-maintainer-disclosure* markdown))
        (true (search "(own) | — | — |" markdown) markdown)
        (false (search "DEC level claimed on the wire" markdown))
        (true (search "8 × 16 pixel bitmap cells" markdown))
        (let ((rows (getf (getf card :score) :provisional)))
          (true (getf (first rows) :coverage))
          (false (getf (first rows) :hide-ratios))
          (true (some (lambda (row) (and (getf row :coverage) (getf row :hide-ratios))) (rest rows)))
          (dolist (row (rest rows))
            (is equal "—" (t::format-det-score row))
            (is equal "—" (t::format-coverage row)))))
      (true (t::acquisition-documents catalog root)))))

(define-test common-term-read-memo-shares-policy-content
  :parent common-term-adapter
  (let ((catalog (gate-catalog)))
    (with-results-directory (root)
      (let* ((path (gate-pair root catalog))
             (policies (directory (merge-pathnames "run.lisp.evidence/**/semantic-config.lisp"
                                                   (uiop:pathname-directory-pathname path)))))
        (flet ((markdown ()
                 (t::scorecard-markdown
                  (getf (find "common-term" (t::current-scorecards catalog root)
                              :key (lambda (card) (t::run-subject (getf card :run))) :test #'string=)
                        :score))))
          (let ((plain (markdown)))
            (true (< 2 (length policies)))
            (sleep 2.2)
            (t::with-read-memo
              (is equal plain (markdown))
              (is equal plain (markdown))
              (is = 1 (hash-table-count (t::read-memo-contents t::*read-memo*)))
              (rewrite-same-size (first policies))
              (let ((memoised (read-run-failure path)))
                (true memoised)
                (is equal (let ((t::*read-memo* nil)) (read-run-failure path)) memoised))
              (rewrite-same-size (first policies))
              (is equal plain (markdown)))))))))

(define-test common-term-publication-gate-refuses-a-stale-pin
  :parent common-term-adapter
  (let ((catalog (gate-catalog)))
    (with-results-directory (root)
      (gate-pair root catalog)
      (gate-lock root :rev "02d325834fcfdcabe3ebc83bae9a09f5a45de36a" :last-modified 1795400000)
      (gate-refused-everywhere root catalog
                               (format nil "it records common-term ~A, but flake.lock pins 0-unstable-2026-11-23-02d3258"
                                       *gate-version*))
      (gate-lock root)
      (finish (t::map-acquisitions root #'list)))
    (with-results-directory (root)
      (gate-pair root catalog :version "0-unstable-2026-11-22-8ae021d" :store *gate-old-store*)
      (gate-refused-everywhere root catalog "flake.lock pins 0-unstable-2026-11-24-8bfc651"))
    (with-results-directory (root)
      (gate-lock root :rev "02d325834fcfdcabe3ebc83bae9a09f5a45de36a" :last-modified 1795400000)
      (let ((loose (report-run-path root "common-term" "loose")))
        (t::write-run (gate-run catalog "2026-11-23T190000Z-eeee"
                                :e2e '(:schema 1 :admitted t :cleanup :verified)) loose)
        (t::e2e-write-completion loose "2026-11-23T190000Z-eeee"
                                 (mapcar #'t::result-test-id (t::run-results (t::read-unpublished-run loose)))
                                 (list "loose.lisp"))
        (let ((text (gate-refusal (lambda () (t::latest-runs catalog root)))))
          (true (and text (search "loose.lisp is a common-term run that cannot be published" text)) text)
          (true (search "flake.lock pins 0-unstable-2026-11-23-02d3258" text)))
        (true (gate-refusal (lambda () (t::current-scorecards catalog root))))))))

(define-test common-term-publication-gate-refuses-forged-provenance
  :parent common-term-adapter
  (let ((catalog (gate-catalog)))
    (with-results-directory (root)
      (gate-pair root catalog :store *gate-old-store*)
      (gate-refused-everywhere root catalog "its environment names package common-term-0-unstable-2026-11-22-8ae021d"
                               "is not a common-term-0-unstable-2026-11-24-8bfc651 store path"))
    (with-results-directory (root)
      (gate-pair root catalog :policy-store *gate-old-store*)
      (gate-refused-everywhere root catalog
                               (format nil "the admission policy of ~A/1/1 does not name the recorded package" *gate-run-id*)))
    (with-results-directory (root)
      (gate-pair root catalog :repeat-store *gate-old-store*)
      (gate-refused-everywhere root catalog "its cold repeat is not a verified replay of the same package"))
    (with-results-directory (root)
      (gate-pair root catalog :store "/nix/store/short-common-term-0-unstable-2026-11-24-8bfc651")
      (gate-refused-everywhere root catalog "is not a common-term-0-unstable-2026-11-24-8bfc651 store path"))))

(define-test common-term-publication-gate-refuses-failed-admission
  :parent common-term-adapter
  (let ((catalog (gate-catalog)))
    (with-results-directory (root)
      (gate-pair root catalog :admitted nil)
      (gate-refused-everywhere root catalog "it was not admitted with verified cleanup"))
    (with-results-directory (root)
      (gate-pair root catalog :cleanup :failed)
      (gate-refused-everywhere root catalog "it was not admitted with verified cleanup"))
    (let ((run (gate-run catalog "2026-11-23T191000Z-ffff" :e2e '(:schema 1 :admitted nil :cleanup :verified))))
      (with-results-directory (root)
        (let ((path (merge-pathnames "run.lisp" root)))
          (fail (t::publish-e2e-generation run nil path catalog nil) t::protocol-error)
          (false (probe-file path))
          (false (probe-file (t::e2e-completion-path path))))))))

(define-test common-term-publication-requires-the-reviewed-generation
  :parent common-term-adapter
  (let ((catalog (gate-catalog)))
    (with-results-directory (root)
      (gate-pair root catalog)
      (gate-lock root :rev (concatenate 'string (subseq *gate-rev* 0 7) (make-string 33 :initial-element #\0)))
      (gate-refused-everywhere root catalog "not the reviewed sealed pair"))
    (with-results-directory (root)
      (gate-pair root catalog)
      (with-results-directory (other)
        (gate-pair other catalog :review nil :store (substitute #\0 #\8 *gate-store* :count 1))
        (gate-refused-everywhere other catalog "not the reviewed sealed pair")
        (let ((relative "subjects/common-term/reviewed-pairs.lisp"))
          (uiop:copy-file (merge-pathnames relative root) (ensure-directories-exist (merge-pathnames relative other))))
        (gate-refused-everywhere other catalog "not the reviewed sealed pair")))
    (with-results-directory (root)
      (gate-pair root catalog :schema 1)
      (gate-refused-everywhere root catalog "not admitted with verified cleanup"))
    (with-results-directory (root)
      (publication-tree root)
      (let ((path (report-run-path root "common-term" "misfiled")))
        (t::write-run (engine-run catalog) path)
        (dolist (attempt (list (lambda () (t::latest-runs catalog root))
                               (lambda () (t::current-scorecards catalog root))))
          (let ((text (gate-refusal attempt)))
            (true (and text (search "not a complete common-term window capture" text)) text)))))))
