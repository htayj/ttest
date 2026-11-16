(verification :behaviour in-band-resize-2048/modes/resize-mode-is-stored
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :confirmed
                 :notes "Pinned gist Detection and Enabling gives DECRQM/DECRPM with the dollar intermediate and explicit enable/disable. Its final Example omits the dollar: retain the normative detection syntax, not the malformed example. SHA256 independently checked: 30f0f454fb20bfc21b0d3ebeee989c02bffffcc9cf4cc19432ccefd2dfc7f1e8. Optional initial input keeps enable-notification failure separate from mode storage.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no mode-2048 coverage" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2048 coverage" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no mode-2048 coverage" :agrees :not-covered))
  :reference ((:subject :foot :run "foot-resize-mode" :outcome :pass :tier 1)
              (:subject :foot :run "foot-resize-mode.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-mode-retry" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-mode-retry.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-frozen-in-band-resize-2048" :outcome :pass :tier 1))
  :status :draft
  :notes "Both GUI cross-checks pass two cold starts, with reset (2) visible in the demo. Origin remains unverified: gist history and support comments establish no first implementation. All run basenames here resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-w1/V4/, intentionally not results/. Initial Ghostty control deadline is a harness failure, not a protocol failure; sequential frozen-catalog retry passed.")

(verification :behaviour in-band-resize-2048/reports/resize-enable-notifies
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :tightened
                 :notes "Pinned gist Implementation Notes requires a current-size report on initial enable. Reports specifies character height/width then pixel height/width, excluding padding, with ignorable colon subparameters. Changed description from one notification to a notification: the source establishes no universal notification frequency.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no initial-enable resize notification test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no initial-enable resize notification test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no initial-enable resize notification test" :agrees :not-covered))
  :reference ((:subject :foot :run "foot-resize-enable-retry" :outcome :pass :tier 1)
              (:subject :foot :run "foot-resize-enable-retry.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-enable" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-enable.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-frozen-in-band-resize-2048" :outcome :fail :tier 1
               :notes "Both cases capture no bytes on initial enable. Genuine pinned-library diagnostic gap; GUI passes do not erase it."))
  :status :draft
  :notes "GUI raw observations are CSI 48;24;80;456;800 t, independently measured text pixels, before ordinary query/resynchronization. Actual screenshots show (no answer) because the shared formatter omits :input; their caveat does not satisfy escaped-byte media acceptance. Initial foot launch timed out; sequential retry passed both cold starts. Cross-check-only evidence, no origin promotion. Run files are in the V4 scratch directory documented above and in private-docs/m3-jobs/m3b-V4.org.")

(verification :behaviour in-band-resize-2048/reports/resize-reenable-notifies
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :tightened
                 :notes "Pinned gist Implementation Notes separately requires a current-size report when enable is repeated while already set. Corrected plain explanation: first input may be absent in this independent test, so it does not necessarily collect two messages. Second request requires the report; first-enable semantics have their own rule.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no repeated-enable resize test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no repeated-enable resize test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no repeated-enable resize test" :agrees :not-covered))
  :reference ((:subject :foot :run "foot-resize-reenable" :outcome :pass :tier 1)
              (:subject :foot :run "foot-resize-reenable.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-reenable" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-reenable.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-frozen-in-band-resize-2048" :outcome :fail :tier 1
               :notes "Both cases capture no bytes on repeated enable; retained as a library diagnostic failure, not a change to normative expectations."))
  :status :draft
  :notes "Both cold GUI pairs return CSI 48;24;80;456;800 t for the second request. Screenshots were inspected and incorrectly show (no answer), not the actual report. Shared formatter fix and recapture required. No originating reference; run files remain scratch-only in the V4 evidence directory.")

(verification :behaviour in-band-resize-2048/reports/resize-completion-notifies
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :confirmed
                 :notes "Pinned gist Reports and Implementation Notes require completed internal resize before notification, character and usable-text pixel geometry, and ignoring colon tails. Actual external resize to 30x100 is followed by raw collection, then CUP clamping/CPR; no ordinary query precedes the captured notification. This demonstrates completed geometry at subsequent observation, not a universal latency bound.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no external mode-2048 resize notification test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no external mode-2048 resize notification test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no external mode-2048 resize notification test" :agrees :not-covered))
  :reference ((:subject :ghostty :run "ghostty-resize-completion-scored" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-completion-scored.lisp.repeat" :outcome :pass :tier 1))
  :status :draft
  :notes "Ghostty scored case passes twice; foot scored case also passes in the incomplete full-job shard foot-2048-work/instances/1/7/shard.lisp, not a completed aggregate. Actual resize RX is CSI 48;30;100;570;1000 t, then CPR confirms 30x100; foot raw RX at 335 ms precedes post-collection query at 645 ms. Both GUI demos abort with Capture requested at stale geometry epoch. No resized demo image or successful two-cold capture is claimed. Preserve the epoch gate; shared external-resize session-epoch propagation needs fixing. Evidence root: /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-w1/V4/. No original implementation established.")

(verification :behaviour in-band-resize-2048/reports/resize-reset-suppresses
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :confirmed
                 :notes "Pinned gist Detection and Enabling defines disable via DECRST 2048. The test checks no asynchronous input after actual external resize during a bounded 500-ms observation, with independent CPR at 12,7 afterwards. This is bounded silence plus channel health, not a claim of indefinite silence or unsupported detection from no reply.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no disabled mode-2048 notification test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no disabled mode-2048 notification test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no disabled mode-2048 notification test" :agrees :not-covered))
  :reference ((:subject :foot :run "foot-resize-reset-scored" :outcome :pass :tier 1)
              (:subject :foot :run "foot-resize-reset-scored.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-reset-scored-retry" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-resize-reset-scored-retry.lisp.repeat" :outcome :pass :tier 1))
  :status :draft
  :notes "Both GUI scored cases pass twice with empty bounded captures and separate answering CPR. Both demos remain blocked by stale capture geometry epoch, and the raw formatter would also require fixing. Initial Ghostty attempts rejected a concurrently changed catalog; immutable-catalog retry passed scoring and reproduced the capture blocker. No reference promotion; evidence is scratch-only in the V4 directory.")
