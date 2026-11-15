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
