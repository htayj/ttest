(verification :behaviour in-band-resize-2048/modes/resize-mode-is-stored
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :confirmed
                 :notes "Pinned gist Detection and Enabling gives DECRQM/DECRPM with the dollar intermediate and explicit enable/disable. Its final Example omits the dollar: retain the normative detection syntax, not the malformed example. SHA256 independently checked: 30f0f454fb20bfc21b0d3ebeee989c02bffffcc9cf4cc19432ccefd2dfc7f1e8. Optional initial input keeps enable-notification failure separate from mode storage.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no mode-2048 coverage" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2048 coverage" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no mode-2048 coverage" :agrees :not-covered))
  :reference ((:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final" :outcome :pass :tier 1)
              (:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T155528Z-9134/library-final-in-band-resize-2048" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T202458Z-b8ae/run")
              (:subject :ghostty-vt :run "references/2026-11-20T202458Z-b8ae/run" :outcome :pass :tier 1))
  :status :draft
  :notes "The scored and demo cases pass on foot, Ghostty and libghostty-vt. GUI pictures visibly report reset (2), after checking set first. V4b re-verification uses admitted shared-workspace CLI runs, two cold starts on each GUI, and the pinned library cross-check. All remain draft: origin is unverified, not inferred from GUI success. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. PNG pairs are byte-identical and inspected; visual-unconfirmed remains because no baseline is approved.")

(verification :behaviour in-band-resize-2048/reports/resize-enable-notifies
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :tightened
                 :notes "Pinned gist Implementation Notes requires a current-size report on initial enable. Reports specifies character height/width then pixel height/width, excluding padding, with ignorable colon subparameters. Changed description from one notification to a notification: the source establishes no universal notification frequency.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no initial-enable resize notification test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no initial-enable resize notification test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no initial-enable resize notification test" :agrees :not-covered))
  :reference ((:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final" :outcome :pass :tier 1)
              (:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T155528Z-9134/library-final-in-band-resize-2048" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T202458Z-b8ae/run")
              (:subject :ghostty-vt :run "references/2026-11-20T202458Z-b8ae/run" :outcome :fail :tier 1))
  :status :draft
  :notes "Both GUI pairs visibly show actual escaped CSI 48;24;80;456;800 t, not the former no-answer placeholder. Text pixels are independently measured; raw bytes arrive before post-collection queries. Both library cases still fail with empty actual input; these are two genuine notification failures, not unsupported or a formatter defect. V4b re-verification uses admitted shared-workspace CLI runs, two cold starts on each GUI, and the pinned library cross-check. All remain draft: origin is unverified, not inferred from GUI success. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. PNG pairs are byte-identical and inspected; visual-unconfirmed remains because no baseline is approved.")

(verification :behaviour in-band-resize-2048/reports/resize-reenable-notifies
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :tightened
                 :notes "Pinned gist Implementation Notes separately requires a current-size report when enable is repeated while already set. Corrected plain explanation: first input may be absent in this independent test, so it does not necessarily collect two messages. Second request requires the report; first-enable semantics have their own rule.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no repeated-enable resize test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no repeated-enable resize test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no repeated-enable resize test" :agrees :not-covered))
  :reference ((:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final" :outcome :pass :tier 1)
              (:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T155528Z-9134/library-final-in-band-resize-2048" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T202458Z-b8ae/run")
              (:subject :ghostty-vt :run "references/2026-11-20T202458Z-b8ae/run" :outcome :fail :tier 1))
  :status :draft
  :notes "Both GUI pairs visibly show the second request returning actual escaped CSI 48;24;80;456;800 t. Both library cases still fail with empty actual input. Together with initial enable this preserves all four library notification failures; no expected byte or known failure was weakened. V4b re-verification uses admitted shared-workspace CLI runs, two cold starts on each GUI, and the pinned library cross-check. All remain draft: origin is unverified, not inferred from GUI success. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. PNG pairs are byte-identical and inspected; visual-unconfirmed remains because no baseline is approved.")

(verification :behaviour in-band-resize-2048/reports/resize-completion-notifies
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :confirmed
                 :notes "Pinned gist Reports and Implementation Notes require completed internal resize before notification, character and usable-text pixel geometry, and ignoring colon tails. Actual external resize to 30x100 is followed by raw collection, then CUP clamping/CPR; no ordinary query precedes the captured notification. This demonstrates completed geometry at subsequent observation, not a universal latency bound.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no external mode-2048 resize notification test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no external mode-2048 resize notification test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no external mode-2048 resize notification test" :agrees :not-covered))
  :reference ((:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final" :outcome :pass :tier 1)
              (:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T155528Z-9134/library-final-in-band-resize-2048" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T202458Z-b8ae/run")
              (:subject :ghostty-vt :run "references/2026-11-20T202458Z-b8ae/run" :outcome :pass :tier 1))
  :status :draft
  :notes "Scored and demo cases pass on both GUIs and the library. Actual resize RX is CSI 48;30;100;570;1000 t, followed by CPR 30,100. Foot demo RX at 347 ms precedes post-collection query at 661 ms. Inspected resized pictures are 1000x570 at authenticated epoch 3; restored pictures are 800x456 at epoch 4. Both retain readable notification bytes and the completed-grid answer. The epoch gate remains intact; ACK alone is not pixel proof. V4b re-verification uses admitted shared-workspace CLI runs, two cold starts on each GUI, and the pinned library cross-check. All remain draft: origin is unverified, not inferred from GUI success. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. PNG pairs are byte-identical and inspected; visual-unconfirmed remains because no baseline is approved.")

(verification :behaviour in-band-resize-2048/reports/resize-reset-suppresses
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :confirmed
                 :notes "Pinned gist Detection and Enabling defines disable via DECRST 2048. The test checks no asynchronous input after actual external resize during a bounded 500-ms observation, with independent CPR at 12,7 afterwards. This is bounded silence plus channel health, not a claim of indefinite silence or unsupported detection from no reply.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no disabled mode-2048 notification test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no disabled mode-2048 notification test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no disabled mode-2048 notification test" :agrees :not-covered))
  :reference ((:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final" :outcome :pass :tier 1)
              (:subject :foot :run "references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T155528Z-9134/library-final-in-band-resize-2048" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T202458Z-b8ae/run")
              (:subject :ghostty-vt :run "references/2026-11-20T202458Z-b8ae/run" :outcome :pass :tier 1))
  :status :draft
  :notes "Scored and demo cases pass on both GUIs and the library. Inspected resized and restored pictures show an explicit empty capture for the bounded 500-ms observation and the separate channel-health answer row 12, column 7. Larger and restored captures carry epochs 3 and 4. This is bounded silence, not indefinite silence or an unsupported-protocol inference. V4b re-verification uses admitted shared-workspace CLI runs, two cold starts on each GUI, and the pinned library cross-check. All remain draft: origin is unverified, not inferred from GUI success. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. PNG pairs are byte-identical and inspected; visual-unconfirmed remains because no baseline is approved.")
