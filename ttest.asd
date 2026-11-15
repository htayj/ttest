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
                             (:file "encoding")
                             (:file "transport")
                             (:file "session")
                             (:file "runner")
                             (:file "results")
                             (:file "scorecard")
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
                             (:file "session")
                             (:file "runner")
                             (:file "results")
                             (:file "scorecard"))))
  :perform (test-op (op c)
             (declare (ignore op c))
             (let ((report (uiop:symbol-call :parachute :test :ttest/tests)))
               (unless (eq :passed (uiop:symbol-call :parachute :status report))
                 (error "ttest/tests failed")))))
