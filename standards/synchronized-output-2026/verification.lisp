(verification :behaviour synchronized-output-2026/modes/sync-mode-is-stored
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Feature detection and Using the feature: mode 2026 uses DECRQM/DECRPM and explicit set/reset. Dollar intermediate retained. Source SHA256 7cb1e9bc9fad9b56d81ebd7d0e8dad423c1b865ce1089d99f2f175239b9dde89 checked independently.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no mode-2026 coverage" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2026 coverage" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no mode-2026 coverage" :agrees :not-covered))
  :reference ((:subject :ghostty :run "ghostty-sync-mode" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-sync-mode.lisp.repeat" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-sync-mode-retry" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-sync-mode-retry.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-frozen-synchronized-output-2026" :outcome :pass :tier 1))
  :status :draft
  :notes "Cross-checks only; Contour/iTerm2 originating-reference capture unavailable. Actual paired demo captures show reset (2), matching the prose; set was checked first. Entries generated from completed runs under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-w1/V4/. Scratch-only retention intentionally prevents results/ publication; verify --stale cannot resolve these there. Initial kitty isolated run hit a control deadline; independent frozen-catalog retry completed both cold starts.")

(verification :behaviour synchronized-output-2026/reports/sync-keeps-parser-running
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Semantics: parsing text and control sequences continues while rendering is held. CUP plus ABC and CPR before explicit release tests this interaction, not standalone CPR semantics.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no synchronized-output parser interaction" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no synchronized-output parser interaction" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no synchronized-output parser interaction" :agrees :not-covered))
  :reference ((:subject :ghostty :run "ghostty-sync-parser" :outcome :pass :tier 1)
              (:subject :ghostty :run "ghostty-sync-parser.lisp.repeat" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-sync-parser" :outcome :pass :tier 1)
              (:subject :kitty :run "kitty-sync-parser.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "library-frozen-synchronized-output-2026" :outcome :pass :tier 1))
  :status :draft
  :notes "Actual kitty and Ghostty captures show ABC at row 5 column 10 and the pre-release CPR at row 5 column 13. Both cold starts pass. No originating reference and no pixel-hold inference from CPR. Run files are under /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-w1/V4/, not results/.")

(verification :behaviour synchronized-output-2026/rendering/sync-holds-until-explicit-release
  :source-audit (:date "2026-11-16" :agent "V4 independent verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Semantics and Using the feature: retain the previously rendered state while set; explicit release permits the updated buffer. Timeout section establishes no universal deadline. The authored 80-ms nominal sampling interval is diagnostic, not a conformance timeout.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no held-frame pixel test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2026 held-frame test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no renderer timing evidence" :agrees :not-covered))
  :reference ()
  :status :draft
  :notes "Pixel-only claim remains draft. Actual bin/ttest e2e attempts on kitty and Ghostty abort at the held animation with X11 animation controller integration is unavailable. Before PNG is not hold/release evidence. No animation exists to decode, no timing verdict or second cold temporal replay is claimed, and no reset was substituted. Blocker logs: /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-w1/V4/kitty-2026.log and /tmp/claude-1000/-home-taylor-projects-ttest/e51d6cd7-04e2-47b8-847c-eef89bd7d5c5/scratchpad/m3b-w1/V4/ghostty-2026.log. Shared-owner proposal recorded; no terminal conformance failure inferred.")
