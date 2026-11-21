;; Verification records for osc-52-clipboard, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps = 52: Pc names the selections (c, p, q, s, 0-7), Pd is base64, 'If the second parameter is a ? , xterm replies to the host with the selection data encoded using the same protocol'; 'These controls may be disabled using the allowWindowOps resource'. xterm.man disallowedWindowOps lists GetSelection and SetSelection.")
  :cross-suite ((:suite :esctest2 :where "tests/manipulate_selection_data.py test_ManipulateSelectionData_default: set with base64, query with ?, reply carries the same base64 (default selection s0)" :agrees t)
                (:suite :libvterm :where "t/40state_selection.test: OSC 52 ; c ; base64 sets the selection and OSC 52 ; c ; ? is answered OSC 52 ; c ; base64 ST" :agrees t)
                (:suite :vttest :where "no OSC 52 test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222122Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T125815Z-860b/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T125815Z-860b/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222123Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-20T203737Z-5e86/run")
              (:subject :ghostty-vt :run "references/2026-11-20T203737Z-5e86/run" :outcome :unsupported :tier 1))
  :status :verified)
