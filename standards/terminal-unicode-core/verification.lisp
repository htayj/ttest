(verification :behaviour :terminal-unicode-core/width/clusters :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Core Semantics / Grapheme Cluster, paragraphs 1-3: U+0061 followed by U+0301 U+0308 stays one cell. libvterm's combining-char example independently corroborates base-plus-accent storage, but does not cover mode 2027.")
 :cross-suite
 ((:suite :libvterm :where
   "t/61screen_unicode.test: single-width, wide and combining-char examples; no mode-2027 contract"
   :agrees t))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191011Z-358f/run")
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome :pass :tier
   1 :superseded-by "pairs/2026-11-20T191011Z-358f/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run.lisp.repeat" :outcome :pass :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :unsupported :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty.")
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :unsupported
   :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty."))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")

(verification :behaviour :terminal-unicode-core/width/enable :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :tightened :notes
  "Core Feature and Mode State Detection and Mode Switching: enable 2027 then require a set report. Corrected the previous wcwidth origin/citation to Contour and the Core source; wcwidth does not specify this mode.")
 :cross-suite
 ((:suite :libvterm :where
   "t/61screen_unicode.test: single-width, wide and combining-char examples; no mode-2027 contract"
   :agrees :not-covered))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome :pass :tier
   1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :fail :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")

(verification :behaviour :terminal-unicode-core/width/disable :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :tightened :notes
  "Core Feature and Mode State Detection and Mode Switching: first positively enable, then reset 2027 and require reset. This is mode storage only, with no assertion about off-mode text semantics. Corrected the previous wcwidth origin/citation.")
 :cross-suite
 ((:suite :libvterm :where
   "t/61screen_unicode.test: single-width, wide and combining-char examples; no mode-2027 contract"
   :agrees :not-covered))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome :pass :tier
   1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :fail :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")

(verification :behaviour :terminal-unicode-core/width/overwrite :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :tightened :notes
  "Core Semantics / Grapheme Cluster, overwrite paragraph: moving back and printing B replaces the entire accented-a cluster. Tightened to require full grid readback explicitly; an ASCII checksum cannot exclude a remaining accent. CPR and the picture alone cannot establish cell contents.")
 :cross-suite
 ((:suite :libvterm :where
   "t/61screen_unicode.test: single-width, wide and combining-char examples; no mode-2027 contract"
   :agrees :not-covered))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :pass :tier 2)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :unobservable :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome
   :unobservable :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :unsupported :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :unsupported
   :tier 1))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")

(verification :behaviour :terminal-unicode-core/width/vs15 :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Core Semantics / Variation Selector 15 explicitly preserves width. U+231A U+FE0E therefore occupies two cells in Core on-mode, unlike the one-cell wcwidth convention. The library's one-cell observation is retained as a failure, never used to rewrite the rule.")
 :cross-suite
 ((:suite :wcwidth-spec :where
   "Specification / Width of 1, VS15 and contested-width note" :agrees
   :resolved :notes
   "Different explicit conventions: wcwidth narrows this pair; Core does not. Kept as alternatives, not majority vote."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191011Z-358f/run")
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome :fail :tier
   1 :superseded-by "pairs/2026-11-20T191011Z-358f/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run.lisp.repeat" :outcome :fail :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :unsupported :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty.")
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :unsupported
   :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty."))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")

(verification :behaviour :terminal-unicode-core/width/vs16 :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Core Semantics / Variation Selector 16: the eligible heart plus U+FE0F expands to two cells. Only numeric advance is asserted; artwork and right-margin reflow are outside this bounded case.")
 :cross-suite
 ((:suite :libvterm :where
   "t/61screen_unicode.test: single-width, wide and combining-char examples; no mode-2027 contract"
   :agrees :not-covered))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191011Z-358f/run")
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome :pass :tier
   1 :superseded-by "pairs/2026-11-20T191011Z-358f/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run.lisp.repeat" :outcome :pass :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :unsupported :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty.")
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :unsupported
   :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty."))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")

(verification :behaviour :terminal-unicode-core/width/zwj :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Core Semantics / Emoji requires the woman-ZWJ-laptop emoji to advance two cells. The rule checks cursor advance only, not whether a font supplies the single-image artwork; unavailable glyph artwork is explicitly not an advance failure.")
 :cross-suite
 ((:suite :libvterm :where
   "t/61screen_unicode.test: single-width, wide and combining-char examples; no mode-2027 contract"
   :agrees :not-covered))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T172357Z-71f7/ghostty-vt-core-final" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T204953Z-ca65/run")
  (:subject :ghostty-vt :run "references/2026-11-20T204953Z-ca65/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191011Z-358f/run")
  (:subject :ghostty :run "references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.repeat" :outcome :pass :tier
   1 :superseded-by "pairs/2026-11-20T191011Z-358f/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191011Z-358f/run.lisp.repeat" :outcome :pass :tier 1)
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final" :outcome :unsupported :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty.")
  (:subject :kitty :run "references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.repeat" :outcome :unsupported
   :tier 1 :historical-only "mode 2027 unrecognised by kitty; source changed; deliberate mode gate prevents measuring the authored cases on the pinned kitty."))
 :status :draft :notes
 "Contour origin is unavailable. All recorded terminal/library runs are cross-checks only, not original exemplars or grounds for promotion. Full cell readback is mandatory for overwrite. VS15 failure is preserved. Fresh references were emitted with bin/ttest verify --from-runs; evidence and capture blockers are recorded in private-docs/m3-jobs/m3b-V5.org. Runs remain scratch-only pending M3c import.")
