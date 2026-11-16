(verification :behaviour synchronized-output-2026/modes/sync-mode-is-stored
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Feature detection and Using the feature: mode 2026 uses DECRQM/DECRPM and explicit set/reset. Dollar intermediate retained. Source SHA256 7cb1e9bc9fad9b56d81ebd7d0e8dad423c1b865ce1089d99f2f175239b9dde89 checked independently.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no mode-2026 coverage" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2026 coverage" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no mode-2026 coverage" :agrees :not-covered))
  :reference ((:subject :kitty :run "kitty-2026-conditional-final" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-2026-conditional-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-2026-conditional-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-2026-conditional-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-final-synchronized-output-2026" :outcome :pass :tier 1))
  :status :draft
  :notes "Set/reset assertions pass on kitty, Ghostty and libghostty-vt. Inspected GUI pairs visibly report reset (2), after set was checked first. CONDITIONAL GUI cross-checks: these completed admitted CLI generations use a scratch source snapshot with only the proposed capture.timestamps_ms schema validation patch. The unpatched shared CLI still aborts on that field on both terminals; its full ASDF suite has the same single failure. No shared control source was edited by V4b. Two cold starts per GUI, no originating Contour/iTerm2 reference, no baseline approval, and no status promotion. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. See private-docs/m3-jobs/m3b-hf-V4b.org.")

(verification :behaviour synchronized-output-2026/reports/sync-keeps-parser-running
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Semantics: parsing text and control sequences continues while rendering is held. CUP plus ABC and CPR before explicit release tests this interaction, not standalone CPR semantics.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no synchronized-output parser interaction" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no synchronized-output parser interaction" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no synchronized-output parser interaction" :agrees :not-covered))
  :reference ((:subject :kitty :run "kitty-2026-conditional-final" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-2026-conditional-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-2026-conditional-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-2026-conditional-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-final-synchronized-output-2026" :outcome :pass :tier 1))
  :status :draft
  :notes "Parser assertions pass on kitty, Ghostty and libghostty-vt. Inspected GUI pairs show ABC at row 5 column 10 and pre-release CPR 5,13. CPR establishes parser progress, not held pixels. CONDITIONAL GUI cross-checks: these completed admitted CLI generations use a scratch source snapshot with only the proposed capture.timestamps_ms schema validation patch. The unpatched shared CLI still aborts on that field on both terminals; its full ASDF suite has the same single failure. No shared control source was edited by V4b. Two cold starts per GUI, no originating Contour/iTerm2 reference, no baseline approval, and no status promotion. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. See private-docs/m3-jobs/m3b-hf-V4b.org.")

(verification :behaviour synchronized-output-2026/rendering/sync-holds-until-explicit-release
  :source-audit (:date "2026-11-16" :agent "V4b independent re-verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Semantics and Using the feature: retain the previously rendered state while set; explicit release permits the updated buffer. Timeout section establishes no universal deadline. The authored 80-ms nominal sampling interval is diagnostic, not a conformance timeout.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no held-frame pixel test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2026 held-frame test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no renderer timing evidence" :agrees :not-covered))
  :reference ((:subject :kitty :run "kitty-2026-conditional-final" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-2026-conditional-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-2026-conditional-final" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-2026-conditional-final.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-final-synchronized-output-2026" :outcome :pass :tier 1))
  :status :draft
  :notes "Tier-1 reference outcomes are mode-state assertions ONLY, not automated pixel conformance. Conditional decoded evidence covers scored and demo cases on both terminals with two cold starts: eight before images show red WAIT, all forty held frames show red WAIT, and all forty post-explicit-release frames show green DONE. Each GIF retains five actual frames; immediate captures have zero retries and epoch 2. Actual first-to-last held sample spans are 129-200 ms, not the nominal 80 ms; held encoding adds 403-483 ms before the next DSL step. Published media hashes equal the decoded sources. No automatic release is observed within sampled held frames; no claim covers unsampled gaps or a universal timeout. Library captures are explicitly synthetic and animation-unobservable; their mode pass is not temporal evidence. The current unpatched harness remains blocked, despite successful conditional acquisition. CONDITIONAL GUI cross-checks: these completed admitted CLI generations use a scratch source snapshot with only the proposed capture.timestamps_ms schema validation patch. The unpatched shared CLI still aborts on that field on both terminals; its full ASDF suite has the same single failure. No shared control source was edited by V4b. Two cold starts per GUI, no originating Contour/iTerm2 reference, no baseline approval, and no status promotion. Run basenames resolve under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-hf/V4b/, not results/; public stale-run lookup cannot resolve this scratch-only retention. See private-docs/m3-jobs/m3b-hf-V4b.org.")
