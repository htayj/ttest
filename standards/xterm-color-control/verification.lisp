;; Verification records for xterm-color-control, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-color-control/colour/osc-four-reports-palette-colour
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps = 4 ; c ; spec: 'If a ? is given rather than a name or RGB specification, xterm replies with a control sequence of the same form which can be used to set the corresponding color.'")
  :cross-suite ((:suite :esctest2 :where "tests/change_color.py doChangeColorTest / test_ChangeColor_Multiple: OSC 4 ; c ; ? is answered OSC 4 ; c ; rgb:RRRR/GGGG/BBBB" :agrees t)
                (:suite :vttest :where "color.c does not query the palette" :agrees :not-covered)
                (:suite :libvterm :where "no OSC 4 query" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222110Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T134134Z-bfbf/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T134134Z-bfbf/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222112Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T210713Z-2aa0/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210713Z-2aa0/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-color-control/colour/osc-four-sets-palette-colour
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :tightened
                 :notes "ctlseqs, OSC Ps = 4 ; c ; spec 'Change Color Number c to the color specified by spec', spec 'a name or RGB specification as per XParseColor'; Ps = 104 ; c 'Reset Color Number c'. :you-should-see said the sentence is on row 5; the demo writes it on row 6, corrected.")
  :cross-suite ((:suite :esctest2 :where "tests/change_color.py: rgb:8080/8080/8080 reads back as 8080/8080/8080 and #f0f0f0 as f0f0/f0f0/f0f0 (two-digit channels repeated), matching the #123456 -> 1212/3434/5656 expectation" :agrees t)
                (:suite :vttest :where "no palette readback" :agrees :not-covered)
                (:suite :libvterm :where "no OSC 4" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222110Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T134134Z-bfbf/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T134134Z-bfbf/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222112Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T210713Z-2aa0/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210713Z-2aa0/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-color-control/colour/osc-ten-eleven-set-default-colours
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps = 10 'Change VT100 text foreground color to Pt', Ps = 11 'Change VT100 text background color to Pt', the ? reply 'of the same form'; Ps = 110 / 111 reset them. xterm.man allowColorOps cited for the gate.")
  :cross-suite ((:suite :esctest2 :where "tests/change_dynamic_color.py: OSC 10 ; spec then OSC 10 ; ? answers OSC 10 ; rgb:...; test_ChangeDynamicColor_Multiple sets 10 and 11 in one control and reads both" :agrees t)
                (:suite :vttest :where "no dynamic-colour readback" :agrees :not-covered)
                (:suite :libvterm :where "no OSC 10/11" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222110Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T134134Z-bfbf/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T134134Z-bfbf/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222112Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T210713Z-2aa0/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210713Z-2aa0/run" :outcome :pass :tier 1))
  :status :verified)
