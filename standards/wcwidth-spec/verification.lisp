(verification :behaviour :wcwidth-spec/width/exceptions :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 0 excludes soft hyphen from zero-width formatting characters; Width of 1 gives U+00AD one cell. Other denied formatting/control candidates remain oracle-only.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173040Z-5978/ghostty-demo-exceptions" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173040Z-5978/ghostty-demo-exceptions.lisp.repeat" :outcome :pass
   :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :pass :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/hangul :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 0 specifies zero for joining Jungseong/Extended-B components while explicitly excepting U+115F as two cells; the L-V-T sequence remains two. The library's zero advance for U+115F contradicts this numerical convention.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173105Z-af2c/ghostty-demo-hangul" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173105Z-af2c/ghostty-demo-hangul.lisp.repeat" :outcome :pass
   :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :pass :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/indic :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Virama Conjunct Formation adds consonant widths with a two-cell cluster cap and preserves context through Mn/ZWJ; Width of 2 widens base-plus-Mc through Mn. Scope distinguishes Tamil/Kannada/Sinhala segmentation from measurement. Leading-virama source/library disagreements remain excluded, not silently reconciled.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173132Z-4be0/ghostty-demo-indic" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173132Z-4be0/ghostty-demo-indic.lisp.repeat" :outcome :pass :tier
   1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :pass :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/marks :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 0 gives Mn/Me zero advance; base-plus-mark fixtures preserve the base advance. Isolated marks have an erased blank predecessor. Newer codepoint mismatches are measured against Unicode 18, not evidence that the terminal claims that version.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173156Z-ced0/ghostty-demo-marks" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173156Z-ced0/ghostty-demo-marks.lisp.repeat" :outcome :pass :tier
   1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :pass :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/modifiers :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 0 and Width of 2 distinguish a modifier attached to an emoji modifier base from a standalone modifier or modifier after an ineligible ASCII base. No decomposed four-cell terminal output is accepted as the specified two-cell attached sequence.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173220Z-0f24/ghostty-demo-modifiers" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173220Z-0f24/ghostty-demo-modifiers.lisp.repeat" :outcome :fail
   :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/narrow :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 1 is the default after zero/wide exceptions. The fixed profile leaves ambiguous-width characters narrow. These 156 samples do not imply all Unicode characters are narrow or covered.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :pass :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173247Z-ce42/ghostty-demo-narrow" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173247Z-ce42/ghostty-demo-narrow.lisp.repeat" :outcome :pass
   :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :pass :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/regional :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 2 gives standalone regional indicators two cells; Width of 0 suppresses the second in each consecutive pair. Runs of one/two/three/four indicators therefore advance 2/2/4/4 cells.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173310Z-454a/ghostty-demo-regional" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173310Z-454a/ghostty-demo-regional.lisp.repeat" :outcome :fail
   :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/spacing-marks :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 0 makes standalone Mc zero for the scalar convention; contextual widening belongs to the separate Indic/base-plus-Mc sequence cases. All thirteen singleton samples retain zero expectations despite terminals advancing one.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173333Z-91f5/ghostty-demo-spacing-marks" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173333Z-91f5/ghostty-demo-spacing-marks.lisp.repeat" :outcome
   :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/vs15 :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 1 permits eligible VS15 pairs to subtract one cell from a wide base and leaves narrow/ineligible bases unchanged. The contested-width note and opposite Core non-narrowing rule are both retained; majority terminal behavior is not an oracle.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173356Z-12f7/ghostty-demo-vs15" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173356Z-12f7/ghostty-demo-vs15.lisp.repeat" :outcome :fail :tier
   1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/vs16 :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 2 adds one cell only for eligible narrow bases followed by VS16, leaving already-wide and ineligible bases unchanged. All five fixed selector pairs were checked against the manifest.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173419Z-4daf/ghostty-demo-vs16" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173419Z-4daf/ghostty-demo-vs16.lisp.repeat" :outcome :fail :tier
   1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/wide :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 2 specifies East Asian W/F and fullwidth modifier symbols after mark exceptions. Unicode-18 emoji candidates use the pinned UCD properties. Old/new repertoire disagreement and missing glyph artwork are not conflated.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173444Z-b02d/ghostty-demo-wide" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173444Z-b02d/ghostty-demo-wide.lisp.repeat" :outcome :pass :tier
   1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :pass :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :pass :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")

(verification :behaviour :wcwidth-spec/width/zwj :source-audit
 (:date "2026-11-16" :agent "V5 independent adversarial verifier" :result
  :confirmed :notes
  "Width of 0 consumes the following codepoint in the reviewed emoji ZWJ sequence, with the cluster cap at two. The nonemoji ZWJ vector remains oracle-only under the conservative emission policy; no excluded format-control vector is sent.")
 :cross-suite
 ((:suite :wcwidth-library :where
   "Pinned cd984fb579b2dc07a1c0a72d1aabd74291263c90 differential vectors in third_party/unicode/wcwidth-oracle; unicode-independent-oracle ASDF test"
   :agrees t :notes
   "Bounded algorithm fixtures agree except the six documented leading-virama vectors, which remain excluded from terminal sampling. This is not a terminal-reference claim."))
 :reference
 ((:subject :ghostty-vt :run "references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004349Z-0c11/wcwidth-spec")
  (:subject :ghostty-vt :run "references/2026-11-19T004349Z-0c11/wcwidth-spec" :outcome :fail :tier 1)
  (:subject :ghostty :run "references/2026-11-16T173508Z-9b65/ghostty-demo-zwj" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T191542Z-0119/run")
  (:subject :ghostty :run "references/2026-11-16T173508Z-9b65/ghostty-demo-zwj.lisp.repeat" :outcome :fail :tier
   1 :superseded-by "pairs/2026-11-20T191542Z-0119/run.lisp.repeat")
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run" :outcome :fail :tier 1)
  (:subject :ghostty :run "pairs/2026-11-20T191542Z-0119/run.lisp.repeat" :outcome :fail :tier 1))
 :status :draft :notes
 "The reference is the pinned numerical algorithm, not a terminal. All terminal/library rows are cross-checks and remain draft. The 330-candidate manifest has 286 eligible samples and 44 oracle-only exclusions; every eligible sample maps exactly once to a canonical case. No full-Unicode or terminal-version claim. Missing CPR is never zero. Production width-observer/advance-label integration remains open. References were emitted with bin/ttest verify --from-runs; acquisition details and blockers are in private-docs/m3-jobs/m3b-V5.org. Scratch-only until M3c import.")
