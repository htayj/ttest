;; Verification records for bracketed-paste, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour bracketed-paste/modes/bracketed-paste-mode-is-stored
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 2004 'Set bracketed paste mode', DECRST Ps = 2004 'Reset bracketed paste mode'; Bracketed Paste Mode section gives the CSI 200 ~ / CSI 201 ~ wrapping the description mentions.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test: CSI ? 2004 h makes a paste arrive between CSI 200 ~ and CSI 201 ~; DECRQM not asserted" :agrees :not-covered)
                (:suite :vttest :where "xterm.c tst_xterm_DECRPM lists 2004 (RL_BRACKET) among the modes DECRQM reports (interactive)" :agrees t)
                (:suite :esctest2 :where "no bracketed-paste test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193257Z" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T014246Z-0049/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T014246Z-0049/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193258Z" :outcome :pass :tier 1
               :superseded-by "references/2026-11-20T192352Z-5fc5/run")
              (:subject :ghostty-vt :run "references/2026-11-20T192352Z-5fc5/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour bracketed-paste/events/paste-wraps-when-enabled
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs Bracketed Paste Mode specifies CSI 200~ before and CSI 201~ after the pasted text. The fixture uses actual PRIMARY ownership and paste delivery; its ASCII interior contains exactly two leading and trailing spaces and one interior space. No key-typing substitute or whitespace normalization.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test, Bracketed paste mode on" :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T173224Z-6ff3/xterm-bracketed-paste-serial" :outcome
               :pass :tier 1
               :superseded-by "pairs/2026-11-20T224205Z-5093/run")
              (:subject :foot :run "references/2026-11-16T174040Z-fb7f/foot-paste-serial" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T185753Z-5c52/run")
              (:subject :foot :run "pairs/2026-11-20T185753Z-5c52/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run
               "references/2026-11-16T171915Z-4153/bracketed-paste-events-paste-wraps-when-enabled-demo" :outcome
               :pass :tier 1
               :superseded-by "references/2026-11-20T192352Z-5fc5/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171915Z-1200/bracketed-paste-events-paste-wraps-when-enabled-scored"
               :outcome :pass :tier 1
               :superseded-by "references/2026-11-20T192352Z-5fc5/run")
              (:subject :ghostty-vt :run "references/2026-11-20T192352Z-5fc5/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232426Z-08f7/xterm-lowmem-bracketed-paste" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T224205Z-5093/run")
              (:subject :xterm :run "pairs/2026-11-16T232426Z-08f7/xterm-lowmem-bracketed-paste.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T224205Z-5093/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T224205Z-5093/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T224205Z-5093/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164542Z-8f25/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164542Z-8f25/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164606Z-c47d/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164606Z-c47d/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes "The independent library route checks encoder plus terminal mode integration only, not OS clipboard ownership. GUI input evidence supplies the clipboard transaction. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour bracketed-paste/events/paste-unwrapped-when-disabled
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs DEC reset 2004 and Bracketed Paste Mode delimit wrapping to enabled mode. The paired disabled fixture delivers the identical actual PRIMARY payload, including all spaces, without either marker.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test, Bracketed paste mode off" :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T173224Z-6ff3/xterm-bracketed-paste-serial" :outcome
               :pass :tier 1
               :superseded-by "pairs/2026-11-20T224205Z-5093/run")
              (:subject :foot :run "references/2026-11-16T174040Z-fb7f/foot-paste-serial" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T185753Z-5c52/run")
              (:subject :foot :run "pairs/2026-11-20T185753Z-5c52/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run
               "references/2026-11-16T171916Z-d5d0/bracketed-paste-events-paste-unwrapped-when-disabled-demo"
               :outcome :pass :tier 1
               :superseded-by "references/2026-11-20T192352Z-5fc5/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171915Z-13ca/bracketed-paste-events-paste-unwrapped-when-disabled-scored"
               :outcome :pass :tier 1
               :superseded-by "references/2026-11-20T192352Z-5fc5/run")
              (:subject :ghostty-vt :run "references/2026-11-20T192352Z-5fc5/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232426Z-08f7/xterm-lowmem-bracketed-paste" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T224205Z-5093/run")
              (:subject :xterm :run "pairs/2026-11-16T232426Z-08f7/xterm-lowmem-bracketed-paste.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T224205Z-5093/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T224205Z-5093/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T224205Z-5093/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164632Z-b299/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164632Z-b299/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164657Z-968f/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164657Z-968f/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes "The independent library route checks encoder plus terminal mode integration only, not OS clipboard ownership. GUI input evidence supplies the clipboard transaction. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")
