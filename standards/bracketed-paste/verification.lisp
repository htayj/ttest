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

(verification :behaviour bracketed-paste/events/paste-wraps-when-enabled
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs Bracketed Paste Mode specifies CSI 200~ before and CSI 201~ after the pasted text. The fixture uses actual PRIMARY ownership and paste delivery; its ASCII interior contains exactly two leading and trailing spaces and one interior space. No key-typing substitute or whitespace normalization.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test, Bracketed paste mode on" :agrees t))
  :reference ((:subject :xterm :run "xterm-bracketed-paste-serial" :outcome
               :pass :tier 1)
              (:subject :foot :run "foot-paste-serial" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run
               "bracketed-paste-events-paste-wraps-when-enabled-demo" :outcome
               :pass :tier 1)
              (:subject :ghostty-vt :run
               "bracketed-paste-events-paste-wraps-when-enabled-scored"
               :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "The independent library route checks encoder plus terminal mode integration only, not OS clipboard ownership. GUI input evidence supplies the clipboard transaction. Fresh independent runs and media review are recorded in private-docs/m3-jobs/m3b-V6.org. The declared xterm-420 profile failed capture stabilization; the requested xterm subject passes but is not in the shared reference plan. Status is bounded by current policy, not inferred from missing reference bytes. Complete generations remain in V6 scratch pending M3c import; repository reference freshness is not yet satisfied.")

(verification :behaviour bracketed-paste/events/paste-unwrapped-when-disabled
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs DEC reset 2004 and Bracketed Paste Mode delimit wrapping to enabled mode. The paired disabled fixture delivers the identical actual PRIMARY payload, including all spaces, without either marker.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test, Bracketed paste mode off" :agrees t))
  :reference ((:subject :xterm :run "xterm-bracketed-paste-serial" :outcome
               :pass :tier 1)
              (:subject :foot :run "foot-paste-serial" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run
               "bracketed-paste-events-paste-unwrapped-when-disabled-demo"
               :outcome :pass :tier 1)
              (:subject :ghostty-vt :run
               "bracketed-paste-events-paste-unwrapped-when-disabled-scored"
               :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "The independent library route checks encoder plus terminal mode integration only, not OS clipboard ownership. GUI input evidence supplies the clipboard transaction. Fresh independent runs and media review are recorded in private-docs/m3-jobs/m3b-V6.org. The declared xterm-420 profile failed capture stabilization; the requested xterm subject passes but is not in the shared reference plan. Status is bounded by current policy, not inferred from missing reference bytes. Complete generations remain in V6 scratch pending M3c import; repository reference freshness is not yet satisfied.")
