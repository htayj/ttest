(verification :behaviour synchronized-output-2026/modes/sync-mode-is-stored
  :source-audit (:date "2026-11-16" :agent "I1 production re-verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Feature detection and Using the feature: mode 2026 uses DECRQM/DECRPM and explicit set/reset. Dollar intermediate retained. Source SHA256 7cb1e9bc9fad9b56d81ebd7d0e8dad423c1b865ce1089d99f2f175239b9dde89.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no mode-2026 coverage" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2026 coverage" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no mode-2026 coverage" :agrees :not-covered))
  :reference ((:subject :kitty :run "pairs/2026-11-16T193532Z-37a6/kitty-2026-production" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T220155Z-9b0a/run")
              (:subject :kitty :run "pairs/2026-11-16T193532Z-37a6/kitty-2026-production.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T220155Z-9b0a/run.lisp.repeat")
              (:subject :ghostty :run "pairs/2026-11-16T193743Z-61b3/ghostty-2026-production" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T190447Z-a198/run")
              (:subject :ghostty :run "pairs/2026-11-16T193743Z-61b3/ghostty-2026-production.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T190447Z-a198/run.lisp.repeat")
              (:subject :ghostty :run "pairs/2026-11-20T190447Z-a198/run" :outcome :pass :tier 1)
              (:subject :ghostty :run "pairs/2026-11-20T190447Z-a198/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T220155Z-9b0a/run" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T220155Z-9b0a/run.lisp.repeat" :outcome :pass :tier 1))
  :status :draft
  :notes "Production CLI cold pairs on kitty and Ghostty pass set/reset assertions. Both visually reviewed demos report reset (2), after set was checked first. All instances admitted and cleanup verified; all paired PNG pixels agree. No conditional source snapshot is used. Cross-checks only: no originating Contour/iTerm2 reference, baseline approval or status promotion. Complete paired generations await storage-gated import under scratchpad/m3c/I1/kitty-2026/ and ghostty-2026/; public results lookup remains unresolved until import. Exact absolute roots and review evidence are in private-docs/m3-jobs/m3c-I1.org.")

(verification :behaviour synchronized-output-2026/reports/sync-keeps-parser-running
  :source-audit (:date "2026-11-16" :agent "I1 production re-verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Semantics: parsing text and control sequences continues while rendering is held. CUP plus ABC and CPR before explicit release tests this interaction, not standalone CPR semantics.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no synchronized-output parser interaction" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no synchronized-output parser interaction" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no synchronized-output parser interaction" :agrees :not-covered))
  :reference ((:subject :kitty :run "pairs/2026-11-16T193532Z-37a6/kitty-2026-production" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T220155Z-9b0a/run")
              (:subject :kitty :run "pairs/2026-11-16T193532Z-37a6/kitty-2026-production.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T220155Z-9b0a/run.lisp.repeat")
              (:subject :ghostty :run "pairs/2026-11-16T193743Z-61b3/ghostty-2026-production" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T190447Z-a198/run")
              (:subject :ghostty :run "pairs/2026-11-16T193743Z-61b3/ghostty-2026-production.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T190447Z-a198/run.lisp.repeat")
              (:subject :ghostty :run "pairs/2026-11-20T190447Z-a198/run" :outcome :pass :tier 1)
              (:subject :ghostty :run "pairs/2026-11-20T190447Z-a198/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T220155Z-9b0a/run" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T220155Z-9b0a/run.lisp.repeat" :outcome :pass :tier 1))
  :status :draft
  :notes "Production CLI cold pairs pass parser assertions on both terminals. Visually reviewed demos show ABC at row 5 column 10 and pre-release CPR 5,13. CPR establishes parser progress, not held pixels. All instances admitted and cleanup verified; paired PNG pixels agree. No conditional source snapshot is used. Cross-checks only: no originating Contour/iTerm2 reference, baseline approval or status promotion. Complete paired generations await storage-gated import under scratchpad/m3c/I1/kitty-2026/ and ghostty-2026/; public results lookup remains unresolved until import. See private-docs/m3-jobs/m3c-I1.org.")

(verification :behaviour synchronized-output-2026/rendering/sync-holds-until-explicit-release
  :source-audit (:date "2026-11-16" :agent "I1 production re-verifier" :result :confirmed
                 :notes "Pinned synchronized-output.md, Semantics and Using the feature: retain the previously rendered state while set; explicit release permits the updated buffer. Timeout establishes no universal deadline. The authored 80-ms nominal sampling interval is diagnostic, not a conformance timeout.")
  :cross-suite ((:suite :esctest2 :where "Private fetched tree: no held-frame pixel test" :agrees :not-covered)
                (:suite :vttest :where "Private fetched tree: no mode-2026 held-frame test" :agrees :not-covered)
                (:suite :libvterm :where "Private fetched doc/tests: no renderer timing evidence" :agrees :not-covered))
  :reference ((:subject :kitty :run "pairs/2026-11-16T193532Z-37a6/kitty-2026-production" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T220155Z-9b0a/run")
              (:subject :kitty :run "pairs/2026-11-16T193532Z-37a6/kitty-2026-production.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T220155Z-9b0a/run.lisp.repeat")
              (:subject :ghostty :run "pairs/2026-11-16T193743Z-61b3/ghostty-2026-production" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T190447Z-a198/run")
              (:subject :ghostty :run "pairs/2026-11-16T193743Z-61b3/ghostty-2026-production.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T190447Z-a198/run.lisp.repeat")
              (:subject :ghostty :run "pairs/2026-11-20T190447Z-a198/run" :outcome :pass :tier 1)
              (:subject :ghostty :run "pairs/2026-11-20T190447Z-a198/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T220155Z-9b0a/run" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T220155Z-9b0a/run.lisp.repeat" :outcome :pass :tier 1))
  :status :draft
  :notes "Tier-1 outcomes are mode-state assertions ONLY, not automated pixel conformance. Fresh production CLI evidence covers scored/demo cases on both terminals twice cold: eight before images and forty decoded held frames show red WAIT; forty post-explicit-release frames show green DONE. Every GIF retains five actual samples; held spans are 124-140 ms, not the nominal 80 ms. Before PNGs exactly match unquantized held posters; GIF palette encoding is not asserted byte-identical to PNG pixels. Each decoded phase is internally pixel-stable, with monotonic acquisition timing. Published GIF hashes match work originals. All 24 instances admitted, pass their protocol assertions and verify cleanup. No sampled automatic release, no claim about unsampled gaps or universal timeouts. Real GIF evidence is retained; visual-unconfirmed and draft remain. No conditional source snapshot, original-reference claim or baseline approval. Complete paired generations await storage-gated import under scratchpad/m3c/I1/kitty-2026/ and ghostty-2026/; public freshness remains unresolved until import. See private-docs/m3-jobs/m3c-I1.org.")
