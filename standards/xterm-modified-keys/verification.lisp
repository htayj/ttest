;; Verification records for xterm-modified-keys, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI > Pp m (XTMODKEYS): Pp = 4 modifyOtherKeys, 'If the second parameter is omitted, the resource is reset to its initial value'; CSI ? Pp m (XTQMODKEYS): the response 'is formatted as an XTMODKEYS control, i.e., CSI > Pp m'. xterm.man modifyOtherKeys default 0.")
  :cross-suite ((:suite :vttest :where "xterm.c rpt_XTQMODKEYS reads modifyOtherKeys through DECRQSS > 4 m, not CSI ? 4 m" :agrees :not-covered)
                (:suite :esctest2 :where "no XTMODKEYS test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTMODKEYS; t/26state_query.test has no key-modifier query" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECRQSS selector list: '> Pm m -> XTQMODKEYS (xterm)', reply 'DCS 1 $ r Pt ST ... replacing the Pt with the corresponding CSI string', which for XTQMODKEYS is the XTMODKEYS form > 4 ; Pv m.")
  :cross-suite ((:suite :vttest :where "xterm.c rpt_XTQMODKEYS: any_decrqss with > 0 m, > 1 m, > 2 m, > 4 m (interactive display of the reply)" :agrees t)
                (:suite :esctest2 :where "tests/decrqss.py has no > Pm m selector" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTMODKEYS; t/26state_query.test has no key-modifier query" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unobservable :tier 1))
  :status :verified)

(verification :behaviour xterm-modified-keys/encoding/modify-other-keys-level-one
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "xterm.man modifyOtherKeys level 1 preserves X11 Control-Space -> NUL but encodes ordinary Control-1; ctlseqs XTMODKEYS/XTFMTKEYS and the modifier table give CSI 27;5;49~ in format 0. Independently read input.c allowedCharModifiers, ModifyOtherKeys and modifyOtherKey. The ctlseqs Tab examples conflict with the man-page special-key scope; this rule uses ordinary keys and records the disagreement.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test corroborates ordinary Control-Space -> NUL, but does not select xterm modifyOtherKeys levels or formatOtherKeys"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "xterm-xterm-modified-keys-serial" :outcome
               :pass :tier 1)
              (:subject :kitty :run "kitty-keys-serial" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "xterm-modified-keys-encoding-modify-other-keys-level-one-demo"
               :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "xterm-modified-keys-encoding-modify-other-keys-level-one-scored"
               :outcome :fail :tier 1))
  :status :draft
  :notes "The native library emits ASCII 1 instead of the level-1 modified report; its terminal-derived options expose level 2 only. The xterm protocol is not kitty CSI-u. Fresh independent runs and media review are recorded in private-docs/m3-jobs/m3b-V6.org. The declared xterm-420 profile failed capture stabilization; the requested xterm subject passes but is not in the shared reference plan. Status is bounded by current policy, not inferred from missing reference bytes. Complete generations remain in V6 scratch pending M3c import; repository reference freshness is not yet satisfied.")

(verification :behaviour xterm-modified-keys/encoding/modify-other-keys-level-two
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "xterm.man modifyOtherKeys level 2 includes the level-1 Control-Space exception. Space is character 32 and Control is modifier parameter 5, giving CSI 27;5;32~ in format 0. This distinguishes level 2 from the independently tested level-1 NUL behavior.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test covers the legacy Control-Space alias, not xterm level-2 selection"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "xterm-xterm-modified-keys-serial" :outcome
               :pass :tier 1)
              (:subject :kitty :run "kitty-keys-serial" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "xterm-modified-keys-encoding-modify-other-keys-level-two-demo"
               :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "xterm-modified-keys-encoding-modify-other-keys-level-two-scored"
               :outcome :fail :tier 1))
  :status :draft
  :notes "The native library translates the control alias before its level-2 encoding block and emits NUL. The binding calls setopt_from_terminal; this failure is not corrected by fabricating report bytes. Fresh independent runs and media review are recorded in private-docs/m3-jobs/m3b-V6.org. The declared xterm-420 profile failed capture stabilization; the requested xterm subject passes but is not in the shared reference plan. Status is bounded by current policy, not inferred from missing reference bytes. Complete generations remain in V6 scratch pending M3c import; repository reference freshness is not yet satisfied.")

(verification :behaviour xterm-modified-keys/encoding/format-other-keys-selects-csi-u
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs XTFMTKEYS and xterm.man formatOtherKeys value 1 select the alternate CSI character;modifier u format. Level-1 Control-1 is therefore CSI 49;5u, not function-key-27 syntax and not kitty keyboard protocol enablement.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test contains CSI-u encodings but no xterm XTFMTKEYS selection; identical spelling alone is not coverage"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "xterm-xterm-modified-keys-serial" :outcome
               :pass :tier 1)
              (:subject :kitty :run "kitty-keys-serial" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "xterm-modified-keys-encoding-format-other-keys-selects-csi-u-demo"
               :outcome :fail :tier 1)
              (:subject :ghostty-vt :run
               "xterm-modified-keys-encoding-format-other-keys-selects-csi-u-scored"
               :outcome :fail :tier 1))
  :status :draft
  :notes "The native library emits ASCII 1 for this fixture and exposes no corresponding formatOtherKeys option in its terminal-derived keyboard options. No level-3 rule is inferred from documentation alone. Fresh independent runs and media review are recorded in private-docs/m3-jobs/m3b-V6.org. The declared xterm-420 profile failed capture stabilization; the requested xterm subject passes but is not in the shared reference plan. Status is bounded by current policy, not inferred from missing reference bytes. Complete generations remain in V6 scratch pending M3c import; repository reference freshness is not yet satisfied.")
