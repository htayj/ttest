(defpackage #:ttest
  (:use #:cl)
  (:shadow #:standard)
  (:export #:main
           #:open-control #:control-request #:control-capability-p #:control-finished #:close-control
           #:session-input-begin #:session-input-action #:session-input-expect #:session-input-end
           #:input-transaction-io #:match-input
           #:register-e2e-adapter #:find-e2e-adapter #:make-e2e-context #:e2e-context-value
           #:e2e-launch-spec #:e2e-discover-window #:e2e-text-rectangle #:e2e-action #:e2e-capture
           #:make-e2e-listener #:e2e-listener-address #:e2e-listener-nonce
           #:e2e-accept-control #:e2e-serve-control #:close-e2e-listener
           #:e2e-admit-geometry #:e2e-check-display-fit #:e2e-geometry-begin
           #:e2e-observe-geometry #:e2e-geometry-end
           #:e2e-resolve-cases #:e2e-case-source-hash #:e2e-schedule-cases #:e2e-validate-shards
           #:e2e-check-subject #:e2e-check-output #:e2e-finalize-evidence #:e2e-register-capture-file
           #:e2e-write-completion #:e2e-read-completion #:call-with-e2e-display #:e2e-stop-process
           #:result-conformance #:result-visual #:result-io
           #:result-conformance-outcome #:result-conformance-tier #:project-result
           #:run-environment #:run-e2e #:run-selected-case #:aggregate-case-shards
           #:canonical-semantic-config #:semantic-config-fingerprint #:environment-fingerprint
           #:pair-capture-evidence #:import-regression-baseline
           #:load-unicode-width-tables #:unicode-scalar-width #:unicode-string-width
           #:unicode-grapheme-boundaries #:unicode-emission-policy
           #:load-unicode-width-samples #:unicode-width-sample))

(defpackage #:ttest.data
  (:use))
