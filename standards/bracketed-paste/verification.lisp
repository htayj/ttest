;; Verification records for bracketed-paste, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour bracketed-paste/modes/bracketed-paste-mode-is-stored
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 2004 'Set bracketed paste mode', DECRST Ps = 2004 'Reset bracketed paste mode'; Bracketed Paste Mode section gives the CSI 200 ~ / CSI 201 ~ wrapping the description mentions.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test: CSI ? 2004 h makes a paste arrive between CSI 200 ~ and CSI 201 ~; DECRQM not asserted" :agrees :not-covered)
                (:suite :vttest :where "xterm.c tst_xterm_DECRPM lists 2004 (RL_BRACKET) among the modes DECRQM reports (interactive)" :agrees t)
                (:suite :esctest2 :where "no bracketed-paste test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193257Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193258Z" :outcome :pass :tier 1))
  :status :verified)
