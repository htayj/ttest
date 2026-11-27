(in-package #:ttest/tests)

(define-test capture)

(define-test pinned-evidence-schema
  :parent capture
  (let* ((hash (make-string 64 :initial-element #\a))
         (item (list :kind :png :path "run.evidence/demo.png" :sha256 hash :pixels-sha256 hash
                     :environment-id hash :comparison :static :nondeterministic nil
                     :capture '(:crop (0 0 800 456) :geometry-epoch 0 :elapsed-ms 250 :retry-count 0)
                     :repeat (list :run "second" :test "test" :hash hash :snapshot "demo"
                                   :source-hash hash :cold-start t))))
    (true (t::evidence-item-p item))
    (dolist (pair '((:sha256 "bad") (:comparison :deterministic) (:nondeterministic "yes")
                    (:capture (:geometry-epoch -1)) (:capture (:crop (0 0 0 1)))
                    (:repeat (:run "r" :test "t" :hash "bad")) (:path "/private/capture.png")
                    (:unexpected t)))
      (let ((changed (copy-tree item)))
        (setf (getf changed (first pair)) (second pair))
        (false (t::evidence-item-p changed))))
    (true (t::evidence-item-p '(:kind :png :path "legacy.png")))
    (false (t::evidence-item-p '(:kind :png :path "a.png" :kind :png)))))

(define-test animation-region-uses-captured-cell-pitch
  :parent capture
  (let ((dimensions '(:rows 24 :cols 80 :pixel-width 800 :pixel-height 240))
        (flat '(:terminal :vt100 :reference-encoding :dec-vt100 :geometry (24 80)
                :cell-size (10 20) :crop (5 5 800 480)))
        (region '(:cells 10 34 10 41)))
    (is equal '(330 180 80 20) (t::cell-region-pixels region (t::animation-cell-size dimensions flat)))
    (is equal '(330 171 80 19)
        (t::cell-region-pixels region (t::animation-cell-size '(:rows 24 :cols 80 :pixel-width 800 :pixel-height 456) nil)))
    (dolist (mutation '((:crop (5 5 800 240)) (:geometry (25 80)) (:cell-size (10 10)) (:terminal :xterm)))
      (let ((changed (copy-list flat)))
        (setf (getf changed (first mutation)) (second mutation))
        (fail (t::animation-cell-size dimensions changed))))
    (fail (t::animation-cell-size '(:rows 24 :cols 80 :pixel-width 799 :pixel-height 240) flat))))

(define-test controller-animation-wire-roundtrip
  :parent capture
  (let* ((options '(:frames 5 :interval-ms 20 :period-ms 40 :region (0 0 40 20)))
         (observed (list :path "captures/held.gif" :poster "captures/held-poster.png" :geometry-epoch 0
                         :animation (append (copy-list options)
                                            '(:duration-ms 100 :distinct-frames 1 :changed-pixels 0
                                              :window-changed-pixels 0 :status :no-change))
                         :capture '(:crop (0 0 800 480) :elapsed-ms 350 :retry-count 0
                                    :timestamps-ms (1000 1025 1050 1075 1100))))
         (wire (t::control-plist-json observed)))
    (true (t::validate-control-observed wire))
    (let ((item (t::controller-capture-evidence (t::control-json-plist wire) options :immediate)))
      (true (t::evidence-item-p item))
      (false (t::verified-animation-p item))
      (is equal '(1000 1025 1050 1075 1100) (getf (getf item :capture) :timestamps-ms))
      (is eq :immediate (getf (getf item :capture) :settle)))
    (dolist (mutation '((:poster nil) (:animation nil)
                        (:capture (:timestamps-ms (1000 1025 1050 1075 1099) :retry-count 0))
                        (:capture (:timestamps-ms (1000 1025 1050 1075 1100) :retry-count 1))
                        (:capture (:timestamps-ms (1000 1025 1025 1075 1100) :retry-count 0))
                        (:capture (:timestamps-ms (1000 1100) :retry-count 0))))
      (let ((bad (copy-tree observed)))
        (setf (getf bad (first mutation)) (second mutation))
        (fail (t::controller-capture-evidence bad options :immediate))))
    (dolist (times '(#() #(1) #(1 1) #(2 1) #(1 -1) #(1 "2")))
      (setf (gethash "timestamps_ms" (gethash "capture" wire)) times)
      (fail (t::validate-control-observed wire) t::protocol-error))))

(define-test controller-evidence-wire-roundtrip
  :parent capture
  (dolist (nested '(nil t))
    (let* ((hash (make-string 64 :initial-element #\a))
           (observed (list :path "captures/demo.png" :crop '(0 0 800 456) :geometry-epoch 2
                           :sha256 hash :rgba-sha256 hash))
           (message nil))
      (when nested (setf (getf observed :capture) '(:crop (0 0 800 456) :elapsed-ms 250 :retry-count 2)))
      (setf message (t::control-json-object "v" 1 "run" "r" "id" 1 "type" "ack" "status" "ok"
                                            "observed" (t::control-plist-json observed) "elapsed_ms" 250))
      (let* ((decoded (t::control-json-plist (t::control-parse-json (subseq (t::control-encode-frame message) 4))))
             (item (t::controller-capture-evidence (getf decoded :observed) nil :stable)))
        (true (t::evidence-item-p item))
        (is equal '(0 0 800 456) (getf (getf item :capture) :crop))
        (is = 2 (getf (getf item :capture) :geometry-epoch))
        (is eq :stable (getf (getf item :capture) :settle))
        (is equal hash (getf item :pixels-sha256))
        (when nested (is = 2 (getf (getf item :capture) :retry-count)))))))

(define-test evidence-file-validation
  :parent capture
  (with-results-directory (root)
    (let ((path (merge-pathnames "media.png" root)))
      (report-write-octets path (report-octets 1 2 3))
      (is equal (truename path) (t::checked-media-path root "media.png" (t::media-sha256 path)))
      (fail (t::checked-media-path root "media.png" (make-string 64 :initial-element #\0)))
      (fail (t::checked-media-path root "missing.png"))
      (fail (t::checked-media-path root "../media.png")))))

(define-test reviewed-baseline-import
  :parent capture
  (with-results-directory (root)
    (let* ((catalog (report-catalog))
           (run (report-run catalog "xterm-102" "2026-11-15T100000Z-first"))
           (repeat (report-run catalog "xterm-102" "2026-11-15T110000Z-second"))
           (test-id (t::result-test-id (first (t::run-results run))))
           (source (merge-pathnames "results/xterm-102/first.png" root))
           (other (merge-pathnames "results/xterm-102/second.png" root))
           (review-path (merge-pathnames "review.lisp" root))
           (directory (merge-pathnames "goldens/" root))
           (hash (make-string 64 :initial-element #\a)))
      (write-pixel-fixture source)
      (write-pixel-fixture other)
      (setf (t::run-environment run) (pixel-environment-fixture)
            (t::run-environment repeat) (pixel-environment-fixture))
      (loop for one in (list run repeat) for two in (list repeat run)
            for path in (list "first.png" "second.png")
            do (setf (t::result-evidence (first (t::run-results one)))
                     (list (list :kind :png :path path :sha256 (t::media-sha256 source)
                                 :pixels-sha256 (t::pixels-fingerprint (pixel-fixture 4 4))
                                 :comparison :static
                                 :repeat (list :run (t::run-id two) :test test-id :snapshot "demo"
                                               :hash (t::pixels-fingerprint (pixel-fixture 4 4))
                                               :source-hash hash :cold-start t)))))
      (let ((run-path (report-save-run root run "first"))
            (repeat-path (report-save-run root repeat "second")))
        (t::write-data-forms '((t::review :source-citation "fixture" :reviewer "fixture"
                               :observation "Stable black fixture; no semantic conformance asserted."
                               :date "2026-11-16" :defects "Known fixture, not an exemplar.")) review-path)
        (fail (t::import-regression-baseline run-path repeat-path review-path directory
                                             :test-id test-id :snapshot "demo" :region '(:cells 1 1 4 4)))
        (let* ((baseline (t::import-regression-baseline
                          run-path repeat-path review-path directory
                          :test-id test-id :snapshot "demo" :region '(:cells 1 1 4 4)
                          :storage-admission '(:new-unique-bytes 100 :site-bytes 1000)))
               (record (t::read-golden baseline)))
          (true (probe-file baseline))
          (is eq :regression (getf record :purpose))
          (is equal (list (t::run-id run) (t::run-id repeat)) (getf record :source-runs))
          (false (probe-file (merge-pathnames "library/" root)))
          (delete-file (merge-pathnames "baseline.png" (uiop:pathname-directory-pathname baseline)))
          (fail (t::read-golden baseline)))))))

(define-test capture-replay-pairing
  :parent capture
  (with-results-directory (root)
    (write-pixel-fixture (merge-pathnames "first.png" root))
    (write-pixel-fixture (merge-pathnames "second.png" root))
    (let ((first '(:kind :png :path "first.png"))
          (second '(:kind :png :path "second.png"))
          (environment (pixel-environment-fixture)))
      (multiple-value-bind (left right)
          (t::pair-capture-evidence (copy-list first) (copy-list second) root root
                                   :first-run "first" :second-run "second" :test "test" :snapshot "demo"
                                   :source-hash (make-string 64 :initial-element #\a)
                                   :environment environment :repeat-environment environment
                                   :first-instance "first/1" :second-instance "second/1")
        (true (t::evidence-item-p left))
        (true (t::evidence-item-p right))
        (false (getf left :nondeterministic))
        (is eq :static (getf left :comparison))
        (is equal "second" (getf (getf left :repeat) :run))
        (is equal (getf left :pixels-sha256) (getf (getf right :repeat) :hash)))
      (fail (t::pair-capture-evidence (copy-list first) (copy-list second) root root
                                      :first-run "first" :second-run "second" :test "test" :snapshot "demo"
                                      :source-hash (make-string 64 :initial-element #\a)
                                      :environment environment :repeat-environment environment
                                      :first-instance "same" :second-instance "same")))))

(defclass golden-fixture-session (t::session)
  ((evidence :initarg :evidence :accessor golden-fixture-evidence)))

(defmethod t::acquire-golden-evidence ((session golden-fixture-session) case arguments)
  (declare (ignore case arguments))
  (values (golden-fixture-evidence session) nil))

(define-test golden-regression-observer
  :parent capture
  (with-results-directory (root)
    (let* ((environment (pixel-environment-fixture))
           (hash (make-string 64 :initial-element #\a))
           (baseline (merge-pathnames "baseline.lisp" root))
           (source (merge-pathnames "baseline.png" root))
           (actual (merge-pathnames "actual.png" root))
           (case (t::make-ttest-case :id "fixture"))
           (arguments '(:name "demo" :method :rgba-exact :region (:cells 1 1 4 4)))
           (session (make-instance 'golden-fixture-session :transport (make-instance 't::scripted-transport)
                                  :evidence '((:kind :png :path "actual.png")))))
      (write-pixel-fixture source)
      (write-pixel-fixture actual)
      (t::write-data-forms
       (list (list 't::golden :schema 1 :subject "fixture" :environment-id (t::environment-fingerprint environment)
                   :behaviour "fixture" :test "fixture" :snapshot "demo" :method :rgba-exact
                   :region '(:cells 1 1 4 4) :file "baseline.png" :sha256 (t::media-sha256 source)
                   :pixels-sha256 (t::pixels-fingerprint (pixel-fixture 4 4)) :source-hash hash
                   :source-runs '("first" "second")
                   :review '(:source-citation "fixture" :reviewer "fixture" :observation "stable" :date "2026-11-16")
                   :purpose :regression)) baseline)
      (let ((t::*golden-observation-context*
              (list :environment environment :subject "fixture" :baseline baseline :source-hash hash
                    :run-directory root)))
        (is eq :visual-match (getf (t::observe-golden session case arguments) :outcome))
        (report-write-octets actual
                             (apply #'report-octets
                                    '(137 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 4 0 0 0 4 8 6 0 0 0
                                      169 241 158 126 0 0 0 18 73 68 65 84 120 156 99 248 207 192 240 31 25 51 144
                                      46 0 0 60 64 31 225 224 129 119 180 0 0 0 0 73 69 78 68 174 66 96 130)))
        (is eq :visual-mismatch (getf (t::observe-golden session case arguments) :outcome))
        (setf (getf t::*golden-observation-context* :source-hash) (make-string 64 :initial-element #\b))
        (let ((observation (t::observe-golden session case arguments)))
          (is eq :visual-unconfirmed (getf observation :outcome))
          (false (search (namestring root) (getf observation :reason))))))))

(define-test evidence-rejects-escaping-symlink
  :parent capture
  (with-results-directory (root)
    (let ((owned (merge-pathnames "owned/" root))
          (foreign (merge-pathnames "foreign.png" root)))
      (ensure-directories-exist owned)
      (write-pixel-fixture foreign)
      (sb-posix:symlink (namestring foreign) (namestring (merge-pathnames "escape.png" owned)))
      (fail (t::checked-media-path owned "escape.png")))))
