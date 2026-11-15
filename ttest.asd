(defsystem "ttest"
  :description "Terminal conformance scorecard"
  :license "Proprietary (private until mature)"
  :depends-on ("sb-posix")
  :serial t
  :components ((:module "src"
                :serial t
                :components ((:file "package")
                             (:file "conditions")
                             (:file "sequences")
                             (:file "parser")
                             (:file "match")
                             (:file "model")
                             (:file "reader")
                             (:file "catalog")
                             (:file "graph")
                             (:file "registry")
                             (:file "encoding")
                             (:file "transport")
                             (:file "session")
                             (:file "readback")
                             (:file "capture")
                             (:file "runner")
                             (:file "results")
                             (:file "verification")
                             (:file "document")
                             (:file "scorecard")
                             (:file "report")
                             (:file "site")
                             (:file "cli"))))
  :in-order-to ((test-op (test-op "ttest/tests"))))

(defsystem "ttest/tests"
  :depends-on ("ttest" "parachute")
  :serial t
  :components ((:module "tests"
                :serial t
                :components ((:file "package")
                             (:file "fake-terminal")
                             (:file "sequences")
                             (:file "parser")
                             (:file "match")
                             (:file "catalog")
                             (:file "graph")
                             (:file "verification")
                             (:file "session")
                             (:file "readback")
                             (:file "runner")
                             (:file "results")
                             (:file "scorecard")
                             (:file "report")
                             (:file "site"))))
  :perform (test-op (op c)
             (declare (ignore op c))
             (let ((report (uiop:symbol-call :parachute :test :ttest/tests)))
               (unless (eq :passed (uiop:symbol-call :parachute :status report))
                 (error "ttest/tests failed")))))

(defsystem "ttest/ghostty-vt"
  :description "In-process libghostty-vt backend for ttest"
  :depends-on ("ttest" "cffi")
  :components ((:module "src"
                :components ((:file "ghostty-vt"))))
  :in-order-to ((test-op (test-op "ttest/ghostty-vt/tests"))))

(defsystem "ttest/ghostty-vt/tests"
  :depends-on ("ttest/ghostty-vt" "ttest/tests")
  :components ((:module "tests"
                :components ((:file "ghostty-vt"))))
  :perform (test-op (op c)
             (declare (ignore op c))
             (let ((report (uiop:symbol-call :parachute :test
                                             (uiop:find-symbol* '#:ghostty-vt '#:ttest/tests))))
               (unless (eq :passed (uiop:symbol-call :parachute :status report))
                 (error "ttest/ghostty-vt/tests failed")))))
