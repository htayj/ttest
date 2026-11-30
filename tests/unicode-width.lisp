(in-package #:ttest/tests)

(define-test unicode-width)

(define-test unicode-width-tables-load-once-through-the-loader
  :parent unicode-width
  (let* ((calls 0)
         (tables (t::make-unicode-width-tables))
         (t::*unicode-width-tables* nil)
         (t::*unicode-width-tables-loader* (lambda () (incf calls) tables)))
    (is eq tables (t::default-unicode-width-tables))
    (is eq tables (t::default-unicode-width-tables))
    (is = 1 calls)))

(define-test unicode-data-hashes
  :parent unicode-width
  (let* ((tables (t::default-unicode-width-tables))
         (root (t::unicode-width-tables-root tables))
         (manifest (with-open-file (in (merge-pathnames "manifest.lisp" root))
                     (let ((*read-eval* nil)) (read in)))))
    (dolist (entry (getf manifest :files))
      (is equal (getf entry :sha256)
          (subseq (uiop:run-program (list "sha256sum" (namestring (merge-pathnames (getf entry :path) root)))
                                   :output :string) 0 64)))))

(define-test unicode-sample-generation
  :parent unicode-width
  (load (merge-pathnames "scripts/generate-width-samples.lisp" (t::system-root)))
  (uiop:with-temporary-file (:pathname first)
    (uiop:with-temporary-file (:pathname second)
      (t::write-unicode-width-samples first)
      (t::write-unicode-width-samples second)
      (is equal (uiop:read-file-string first) (uiop:read-file-string second))
      (multiple-value-bind (samples header) (t::load-unicode-width-samples first)
        (true (<= (length samples) 512))
        (true (<= (getf header :scalar-count) 384))
        (true (<= (getf header :sequence-count) 128))
        (is = 1 (getf (t::unicode-width-sample :latin-combining-acute samples) :expected))
        (fail (t::unicode-width-sample :nonexistent samples))
        (dolist (sample samples)
          (is eq (getf sample :emission) (t::unicode-emission-policy (getf sample :codepoints))))))))

(define-test unicode-scalar-boundaries
  :parent unicode-width
  (let ((tables (t::default-unicode-width-tables)))
    (dolist (entry '((0 0) (1 -1) (31 -1) (32 1) (126 1) (127 -1) (159 -1) (160 1)
                     (#xad 1) (#x115f 2) (#x1160 0) (#x11ff 0) (#xd7b0 0) (#xd7ff 0)
                     (#x301 0) (#x903 0) (#x200e 0) (#x2028 0) (#x2029 0)
                     (#x600 1) (#x4e00 2) (#xff01 2) (#xa1 1) (#x1f1e6 2) (#x1f3fb 2)))
      (is = (second entry) (t::unicode-scalar-width (first entry) tables)))
    (fail (t::unicode-scalar-width #xd800 tables))
    (fail (t::unicode-scalar-width #x110000 tables))))

(define-test unicode-string-boundaries
  :parent unicode-width
  (dolist (entry '((() 0) ((65 66) 2) ((#x301) 0) ((65 #x301 #x308) 1)
                   ((#x2764 #xfe0f) 2) ((#x231a #xfe0e) 1) ((65 #xfe0f) 1)
                   ((#x1f1e6) 2) ((#x1f1e6 #x1f1e7) 2)
                   ((#x1f1e6 #x1f1e7 #x1f1e8) 4) ((#x1f1e6 #x1f1e7 #x1f1e8 #x1f1e9) 4)
                   ((#x1f44d #x1f3fb) 2) ((65 #x1f3fb) 3)
                   ((#x1f469 #x200d #x1f4bb) 2) ((65 #x200d 66) 1)
                   ((65 #x200d 3) 1) ((65 3) -1)
                   ((#x915 #x93e) 2) ((#x915 #x93c #x93e) 2)
                   ((#x915 #x94d #x937) 2) ((#x915 #x94d #x200d #x937) 2)
                   ((#xb95 #xbcd #xb95) 2) ((#xc95 #xccd #xc95) 2) ((#xd9a #xdca #xd9a) 2)))
    (is = (second entry) (t::unicode-string-width (first entry)))))

(define-test unicode-grapheme-break-tests
  :parent unicode-width
  (let* ((tables (t::default-unicode-width-tables))
         (path (merge-pathnames "auxiliary/GraphemeBreakTest.txt" (t::unicode-width-tables-root tables)))
         (count 0) (mismatches '()))
    (with-open-file (in path :external-format :utf-8)
      (loop for line = (read-line in nil) while line
            for text = (first (t::unicode-data-fields line))
            unless (zerop (length text))
              do (let ((codes '()) (boundaries '()) (index 0))
                   (dolist (token (remove "" (uiop:split-string text :separator '(#\Space #\Tab)) :test #'equal))
                     (cond ((equal token "÷") (push index boundaries))
                           ((equal token "×"))
                           (t (push (parse-integer token :radix 16) codes) (incf index))))
                   (incf count)
                   (unless (equal (reverse boundaries) (t::unicode-grapheme-boundaries (reverse codes) tables))
                     (push (list (reverse codes) (reverse boundaries)) mismatches)))))
    (is = 0 (length mismatches))
    (true (> count 500))))

(define-test unicode-independent-oracle
  :parent unicode-width
  (let* ((tables (t::default-unicode-width-tables)) (count 0) (mismatches '()) (excluded 0)
         (discrepancies
           (with-open-file (in (merge-pathnames "third_party/unicode/wcwidth-oracle/discrepancies.lisp" (t::system-root)))
             (let ((*read-eval* nil)) (getf (read in) :vectors)))))
    (with-open-file (in (merge-pathnames "third_party/unicode/wcwidth-oracle/vectors.lisp" (t::system-root)))
      (let ((*read-eval* nil))
        (read in)
        (loop for entry = (read in nil) while entry
              for actual = (if (getf entry :scalar)
                               (t::unicode-scalar-width (getf entry :scalar) tables)
                               (t::unicode-string-width (getf entry :string) tables))
              do (incf count)
                 (let ((exception (assoc (getf entry :string) discrepancies :test #'equal)))
                   (cond (exception
                          (incf excluded)
                          (is = (getf (rest exception) :spec-width) actual)
                          (is = (getf (rest exception) :library-width) (getf entry :width))
                          (is eq :oracle-only (t::unicode-emission-policy (getf entry :string) tables)))
                         ((/= actual (getf entry :width))
                          (push (list entry :actual actual) mismatches)))))))
    (when mismatches (format t "~&Oracle discrepancies: ~S~%" mismatches))
    (is = 0 (length mismatches))
    (is = 6 excluded)
    (true (> count 14000))))

(define-test unicode-emission-policy
  :parent unicode-width
  (let ((tables (t::default-unicode-width-tables)) (violations 0) (checked 0))
    (loop for code from 0 to #x10ffff
          when (t::unicode-any-property-p code
                   '("GC:Cc" "GC:Cf" "GC:Zl" "GC:Zp" "GC:Cs" "GC:Cn"
                     "Default_Ignorable_Code_Point" "Bidi_Control" "Noncharacter_Code_Point") tables)
            do (incf checked)
               (unless (member code '(#xad #x115f #x1160))
                 (when (eq :cell-advance (t::unicode-emission-policy (list code) tables))
                   (incf violations)))
               (unless (member code '(#xad #x115f #x1160 #xfe0e #xfe0f #x200c #x200d))
                 (dotimes (position 4)
                   (let* ((base '(#x1f469 #x200d #x1f4bb))
                          (codes (append (subseq base 0 position) (list code) (subseq base position))))
                     (when (eq :cell-advance (t::unicode-emission-policy codes tables))
                       (incf violations))))))
    (is = 0 violations)
    (true (> checked 800000))
    (dolist (code '(#xad #x115f #x1160))
      (is eq :cell-advance (t::unicode-emission-policy (list code) tables)))
    (dolist (codes '((#x1f469 #x200d #x1f4bb) (#x915 #x94d #x200c #x937)
                     (#x915 #x94d #x200d #x937) (#x2764 #xfe0f) (65 #xfe0e)))
      (is eq :cell-advance (t::unicode-emission-policy codes tables)))
    (dolist (codes '((#x200c) (#x200d) (#xfe0e) (#xfe0f) (65 #x200d 66)
                     (65 #x200b) (65 #xfeff) (#x1f469 #x200d 3) (#xd800) (#x110000)
                     (#x94d #x915)))
      (is eq :oracle-only (t::unicode-emission-policy codes tables)))))

(defun width-measurement-fixture (replies &key (codes '(65)) (expected 1) (emission :cell-advance) (mode 3))
  (let ((sent '()))
    (values (multiple-value-list
             (t::measure-sample-width nil
               (list :id :fixture :codepoints codes :categories '("fixture") :expected expected :emission emission)
               '(24 80)
               :read-cursor (lambda (session) (declare (ignore session)) (values-list (pop replies)))
               :send (lambda (session &rest forms) (declare (ignore session)) (setf sent (append sent forms)))
               :read-mode (lambda (session request) (declare (ignore session request)) mode)))
            sent)))

(define-test unicode-width-production-observer
  :parent unicode-width
  (multiple-value-bind (result sent) (width-measurement-fixture '((10 10) (10 12) (10 10) (10 11)))
    (is eq :pass (first result))
    (is = 1 (getf (rest (second result)) :advance))
    (is = 3 (getf (rest (second result)) :mode-2027))
    (is = 1 (fifth result))
    (true (member '(:csi "2" #\K) sent :test #'equal))
    (is equal '(:csi "11;1" #\H) (car (last sent))))
  (is eq :fail (first (width-measurement-fixture '((10 10) (10 12) (10 10) (10 12)))))
  (is eq :fail (first (width-measurement-fixture '((10 10) (10 12) (10 10) (11 1)))))
  (is eq :unobservable (first (width-measurement-fixture '((10 10) (10 12) (10 10) (nil)))))
  (multiple-value-bind (result sent) (width-measurement-fixture '((10 10) (10 13)))
    (is eq :unobservable (first result))
    (is eq :invalid (getf (rest (second result)) :control))
    (false (member '(:text "A") sent :test #'equal)))
  (dolist (replies '(((nil)) ((9 10)) ((10 10) (nil)) ((10 10) (11 12))
                     ((10 10) (10 12) (10 9))))
    (is eq :unobservable (first (width-measurement-fixture replies))))
  (multiple-value-bind (result sent)
      (width-measurement-fixture '((10 10) (10 12) (10 10) (10 10)) :codes '(769) :expected 0 :mode nil)
    (is eq :pass (first result))
    (is eq :erased-blank-predecessor (getf (rest (second result)) :anchor))
    (is eq :unknown (getf (rest (second result)) :mode-2027))
    (true (member (list :text (string (code-char 769))) sent :test #'equal)))
  (multiple-value-bind (result sent)
      (width-measurement-fixture nil :codes '(10) :emission :oracle-only)
    (is eq :unobservable (first result))
    (false sent))
  (let ((result (multiple-value-list (t::perform-step (make-fake-session)
                       '(:expect-width :sample :u000041) (t::make-step-env :geometry '(24 80))))))
    (is eq :pass (first result))
    (is = 1 (getf (rest (second result)) :advance))))

(define-test unicode-core-vs15-profile
  :parent unicode-width
  (let* ((samples (t::load-unicode-width-samples
                   (merge-pathnames "standards/wcwidth-spec/samples.lisp" (t::system-root))))
         (original (t::unicode-width-sample :u00231a-00fe0e samples))
         (sample (t::width-profile-sample original :terminal-unicode-core-vs15)))
    (is = 1 (getf original :expected))
    (is = 2 (getf sample :expected))
    (is = 1 (getf (t::width-profile-sample original :wcwidth-spec) :expected))
    (is equal "64f53851ceab9a3cf08db4939bcaef75a0899573" (getf sample :spec))
    (fail (t::width-profile-sample (t::unicode-width-sample :u000041 samples) :terminal-unicode-core-vs15)
          t::protocol-error)
    (false (t::step-problem '(:expect-width :sample :u00231a-00fe0e :profile :terminal-unicode-core-vs15)))
    (dolist (step '((:expect-width :sample :u000041 :profile :terminal-unicode-core-vs15)
                    (:expect-width :sample :u00231a-00fe0e :profile :invented)
                    (:expect-width :sample :u00231a-00fe0e :profile)
                    (:expect-width :sample :u00231a-00fe0e :expected 2)))
      (true (t::step-problem step)))
    (dolist (mode '(0 1 2 3 4 nil))
      (let ((sent nil) (replies '((10 10) (10 12) (10 10) (10 12))))
        (multiple-value-bind (outcome actual expected)
            (t::measure-sample-width nil sample '(24 80)
                                    :read-cursor (lambda (session) (declare (ignore session)) (values-list (pop replies)))
                                    :send (lambda (session &rest forms) (declare (ignore session)) (push forms sent))
                                    :read-mode (lambda (session request) (declare (ignore session request)) mode))
          (is eq (if (member mode '(1 3)) :pass :unobservable) outcome)
          (is = 2 (getf (rest expected) :advance))
          (is eq :terminal-unicode-core-vs15 (getf (rest actual) :profile))
          (unless (member mode '(1 3)) (false sent)))))
    (let* ((result (t::make-result :test-id "terminal-unicode-core/width/vs15#demo" :outcome :unsupported))
           (summary (t::unicode-width-summary (list result)))
           (measurement (first (getf summary :measurements))))
      (is = 1 (getf summary :selected))
      (is = 2 (getf measurement :expected))
      (is eq :terminal-unicode-core-vs15 (getf measurement :profile))
      (false (getf measurement :observation)))))

(define-test unicode-width-unobservable-demo-label
  :parent unicode-width
  (dolist (replies '(((10 10) (10 13))
                     ((10 10) (10 12) (10 10) (nil))
                     ((10 10) (10 12) (10 10) (11 1))))
    (multiple-value-bind (result sent) (width-measurement-fixture replies)
      (false (getf (rest (second result)) :advance))
      (true (some (lambda (form) (and (eq :text (first form))
                                     (search "Observed advance: unobservable" (second form)))) sent)))))

(define-test unicode-core-overwrite-needs-full-cells
  :parent unicode-width
  (let ((steps '((:expect-cursor 1 1)
                 (:via (:grid (:expect-grid (:cell 1 1 "B")))))))
    (is eq :unobservable (t::result-outcome (run-steps (make-fake-session) steps)))
    (let* ((queries 0)
           (session (make-reporting-session :checksum
                      (lambda (params) (incf queries) (values (first params) 66))))
           (probe '(:geometry (24 80) :decrqcra (:calibrated :negated nil :erased 0 :space 32))))
      (true (member :checksum (t::session-routes session probe)))
      (is eq :unobservable (t::result-outcome (run-steps session steps probe)))
      (is = 0 queries)))
  (let ((grid (grid-from-lines '("B") '(1 1))))
    (setf (svref (svref (t::grid-rows grid) 0) 0) (format nil "B~A" (code-char 769)))
    (is eq :fail (t::result-outcome
                  (run-steps (make-gridded-session grid)
                             '((:via (:grid (:expect-grid (:cell 1 1 "B"))))))))))

(define-test unicode-width-production-manifest-coverage
  :parent unicode-width
  (let* ((catalog (t::load-catalog))
         (samples (t::load-unicode-width-samples
                    (merge-pathnames "standards/wcwidth-spec/samples.lisp" (t::system-root))))
         (seen (make-hash-table)))
    (dolist (behaviour (loop for behaviour being the hash-values of (t::catalog-behaviours catalog)
                            when (equal "wcwidth-spec" (t::behaviour-home behaviour)) collect behaviour))
      (dolist (case (t::behaviour-tests behaviour))
        (dolist (step (t::ttest-case-steps case))
          (when (eq :expect-width (first step))
            (setf (gethash (third step) seen) t)))))
    (is = 286 (hash-table-count seen))
    (dolist (sample samples)
      (is eq (eq :cell-advance (getf sample :emission)) (gethash (getf sample :id) seen)))))
