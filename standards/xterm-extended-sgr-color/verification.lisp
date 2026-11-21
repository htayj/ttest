;; Verification records for xterm-extended-sgr-color, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, SGR: 'The 88- and 256-color support uses subparameters described in ISO-8613-6 for indexed color', 'xterm allows either colons (standard) or semicolons (legacy) to separate the subparameters'; Ps = 38 : 5 : Ps / 48 : 5 : Ps. DECRQSS m -> SGR confirmed.")
  :cross-suite ((:suite :libvterm :where "t/26state_query.test 'DECRQSS on SGR 256-palette colours': 38:5:56;48:5:78 is reported back in colon form, without the leading 0 that this behaviour's exact match requires" :agrees :resolved
                 :notes "libvterm agrees that the colour is kept and reported in colon form; the leading 0 is xterm's spelling and the test's exact match is a known strictness limit (filed), not a disagreement about the rule.")
                (:suite :esctest2 :where "tests/sgr.py has no 38;5 readback" :agrees :not-covered)
                (:suite :vttest :where "color.c shows 256-colour output by eye" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222116Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T134645Z-51a2/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T134645Z-51a2/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222118Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004402Z-a361/xterm-extended-sgr-color")
  (:subject :ghostty-vt :run "references/2026-11-19T004402Z-a361/xterm-extended-sgr-color" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, SGR: 'This variation on ISO-8613-6 is supported for compatibility with KDE konsole: Ps = 38 ; 2 ; Pr ; Pg ; Pb ... Ps = 48 ; 2 ; Pr ; Pg ; Pb'. Origin konsole per that sentence; the Konsole documentation is not fetched.")
  :cross-suite ((:suite :libvterm :where "t/26state_query.test 'DECRQSS on SGR RGB8 colours': direct colour is reported as 38:2:24:68:112 (no colour-space field, no leading 0)" :agrees :resolved
                 :notes "libvterm keeps and reports the colour; it spells the reply without the empty colour-space field and without the leading 0, both of which the exact match requires (filed as a test-strictness limit). Not a disagreement about the rule.")
                (:suite :esctest2 :where "no direct-colour readback" :agrees :not-covered)
                (:suite :vttest :where "no direct-colour readback" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222116Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T134645Z-51a2/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T134645Z-51a2/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222118Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004402Z-a361/xterm-extended-sgr-color")
  (:subject :ghostty-vt :run "references/2026-11-19T004402Z-a361/xterm-extended-sgr-color" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, SGR: 'These ISO-8613-6 controls ... are supported by xterm: Ps = 38 : 2 : Pi : Pr : Pg : Pb ... The color space identifier Pi is ignored. Ps = 38 : 5 : Ps ... 48 : 2 ..., 48 : 5 ...'. The origin document (ITU-T T.416 / ISO 8613-6) is not among the fetched references, so its clause is not cited; the origin stays :itu-t416-sgr-color on ctlseqs' word.")
  :cross-suite ((:suite :libvterm :where "t/26state_query.test: 38:5:56 and 38:2:24:68:112 are accepted and reported in colon form; t/30state_pen.test pushes 38:2:10:20:30 and 38:5:1" :agrees t)
                (:suite :esctest2 :where "no colon-form test" :agrees :not-covered)
                (:suite :vttest :where "no colon-form readback" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222116Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T134645Z-51a2/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T134645Z-51a2/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222118Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004402Z-a361/xterm-extended-sgr-color")
  (:subject :ghostty-vt :run "references/2026-11-19T004402Z-a361/xterm-extended-sgr-color" :outcome :pass :tier 1))
  :status :verified)
