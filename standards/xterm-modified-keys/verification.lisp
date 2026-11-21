;; Verification records for xterm-modified-keys, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI > Pp m (XTMODKEYS): Pp = 4 modifyOtherKeys, 'If the second parameter is omitted, the resource is reset to its initial value'; CSI ? Pp m (XTQMODKEYS): the response 'is formatted as an XTMODKEYS control, i.e., CSI > Pp m'. xterm.man modifyOtherKeys default 0.")
  :cross-suite ((:suite :vttest :where "xterm.c rpt_XTQMODKEYS reads modifyOtherKeys through DECRQSS > 4 m, not CSI ? 4 m" :agrees :not-covered)
                (:suite :esctest2 :where "no XTMODKEYS test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTMODKEYS; t/26state_query.test has no key-modifier query" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECRQSS selector list: '> Pm m -> XTQMODKEYS (xterm)', reply 'DCS 1 $ r Pt ST ... replacing the Pt with the corresponding CSI string', which for XTQMODKEYS is the XTMODKEYS form > 4 ; Pv m.")
  :cross-suite ((:suite :vttest :where "xterm.c rpt_XTQMODKEYS: any_decrqss with > 0 m, > 1 m, > 2 m, > 4 m (interactive display of the reply)" :agrees t)
                (:suite :esctest2 :where "tests/decrqss.py has no > Pm m selector" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTMODKEYS; t/26state_query.test has no key-modifier query" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unobservable :tier 1))
  :status :verified)

(verification :behaviour xterm-modified-keys/encoding/modify-other-keys-level-one
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "xterm.man modifyOtherKeys level 1 preserves X11 Control-Space -> NUL but encodes ordinary Control-1; ctlseqs XTMODKEYS/XTFMTKEYS and the modifier table give CSI 27;5;49~ in format 0. Independently read input.c allowedCharModifiers, ModifyOtherKeys and modifyOtherKey. The ctlseqs Tab examples conflict with the man-page special-key scope; this rule uses ordinary keys and records the disagreement.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test corroborates ordinary Control-Space -> NUL, but does not select xterm modifyOtherKeys levels or formatOtherKeys"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "references/2026-11-16T173417Z-ceea/xterm-xterm-modified-keys-serial" :outcome
               :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run")
              (:subject :kitty :run "references/2026-11-16T174143Z-4f9f/kitty-keys-serial" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T222203Z-d04c/run")
              (:subject :kitty :run "pairs/2026-11-20T222203Z-d04c/run" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "references/2026-11-16T171916Z-aeda/xterm-modified-keys-encoding-modify-other-keys-level-one-demo"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211223Z-b268/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171916Z-f221/xterm-modified-keys-encoding-modify-other-keys-level-one-scored"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211223Z-b268/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211223Z-b268/run" :outcome :fail :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run")
              (:subject :xterm :run "pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T235942Z-40cc/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T235942Z-40cc/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164309Z-f817/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164309Z-f817/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164335Z-dd16/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164335Z-dd16/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "The native library emits ASCII 1 instead of the level-1 modified report; its terminal-derived options expose level 2 only. The xterm protocol is not kitty CSI-u. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-modified-keys/encoding/modify-other-keys-level-two
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "xterm.man modifyOtherKeys level 2 includes the level-1 Control-Space exception. Space is character 32 and Control is modifier parameter 5, giving CSI 27;5;32~ in format 0. This distinguishes level 2 from the independently tested level-1 NUL behavior.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test covers the legacy Control-Space alias, not xterm level-2 selection"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "references/2026-11-16T173417Z-ceea/xterm-xterm-modified-keys-serial" :outcome
               :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run")
              (:subject :kitty :run "references/2026-11-16T174143Z-4f9f/kitty-keys-serial" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T222203Z-d04c/run")
              (:subject :kitty :run "pairs/2026-11-20T222203Z-d04c/run" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "references/2026-11-16T171917Z-ed7c/xterm-modified-keys-encoding-modify-other-keys-level-two-demo"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211223Z-b268/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171916Z-4d06/xterm-modified-keys-encoding-modify-other-keys-level-two-scored"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211223Z-b268/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211223Z-b268/run" :outcome :fail :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run")
              (:subject :xterm :run "pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T235942Z-40cc/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T235942Z-40cc/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164402Z-ca46/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164402Z-ca46/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164427Z-ae0d/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164427Z-ae0d/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "The native library translates the control alias before its level-2 encoding block and emits NUL. The binding calls setopt_from_terminal; this failure is not corrected by fabricating report bytes. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-modified-keys/encoding/format-other-keys-selects-csi-u
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs XTFMTKEYS and xterm.man formatOtherKeys value 1 select the alternate CSI character;modifier u format. Level-1 Control-1 is therefore CSI 49;5u, not function-key-27 syntax and not kitty keyboard protocol enablement.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test contains CSI-u encodings but no xterm XTFMTKEYS selection; identical spelling alone is not coverage"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "references/2026-11-16T173417Z-ceea/xterm-xterm-modified-keys-serial" :outcome
               :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run")
              (:subject :kitty :run "references/2026-11-16T174143Z-4f9f/kitty-keys-serial" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-20T222203Z-d04c/run")
              (:subject :kitty :run "pairs/2026-11-20T222203Z-d04c/run" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "references/2026-11-16T171917Z-2fd8/xterm-modified-keys-encoding-format-other-keys-selects-csi-u-demo"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211223Z-b268/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171917Z-6d3a/xterm-modified-keys-encoding-format-other-keys-selects-csi-u-scored"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211223Z-b268/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211223Z-b268/run" :outcome :fail :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run")
              (:subject :xterm :run "pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T235942Z-40cc/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T235942Z-40cc/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T235942Z-40cc/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164453Z-599d/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164453Z-599d/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164517Z-58c1/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164517Z-58c1/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "The native library emits ASCII 1 for this fixture and exposes no corresponding formatOtherKeys option in its terminal-derived keyboard options. No level-3 rule is inferred from documentation alone. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")
