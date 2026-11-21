;; Verification records for xterm-alt-screen, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1049 'Save cursor as in DECSC. After saving the cursor, switch to the Alternate Screen Buffer'; DECRST Ps = 1049 'Use Normal Screen Buffer and restore cursor as in DECRC'.")
  :cross-suite ((:suite :esctest2 :where "tests/decset.py test_DECSET_OPT_ALTBUF_CURSOR (doAltBuftest with cursorSaved): the cursor position before DECSET 1049 is back after DECRST 1049" :agrees t)
                (:suite :vttest :where "xterm.c test_altscrn_1049: cursor placed, SM ?1049, screen filled, RM ?1049, check_rc at the saved line" :agrees t)
                (:suite :libvterm :where "doc/seqs.txt: DECSM 1049 = 1047 + 1048, and 'The state storage used by ESC 7 and DECSM 1048/1049 is shared'" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193245Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T133650Z-0604/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T133650Z-0604/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193247Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T210211Z-06b1/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210211Z-06b1/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1049 '... switch to the Alternate Screen Buffer, clearing it first'; DECSET Ps = 47 'Use Alternate Screen Buffer' with no clearing, which the test uses to plant stale text.")
  :cross-suite ((:suite :esctest2 :where "tests/decset.py test_DECSET_OPT_ALTBUF_CURSOR: text written on the alternate screen is gone when it is entered again (the test cannot tell clearing on entry from clearing on exit)" :agrees t)
                (:suite :vttest :where "xterm.c test_altscrn_1049 fills the alternate screen and judges by eye" :agrees :not-covered)
                (:suite :libvterm :where "t/60screen_ascii.test Altscreen: after CSI ? 1049 h the first row is empty" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193245Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T133650Z-0604/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T133650Z-0604/run" :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T193247Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T210211Z-06b1/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210211Z-06b1/run" :outcome :pass :tier 2))
  :status :verified)

(verification :behaviour xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECRST Ps = 1049 'Use Normal Screen Buffer and restore cursor as in DECRC'; 'The Alternate Screen Buffer' section: two buffers, the normal one keeps its contents while the alternate is active. DECRQM reporting the mode is the generic DECRQM route.")
  :cross-suite ((:suite :esctest2 :where "tests/decset.py doAltBuftest: after DECRST the main screen's abc lines are back and the alternate text is gone" :agrees t)
                (:suite :vttest :where "xterm.c test_altscrn_1049: interactive" :agrees :not-covered)
                (:suite :libvterm :where "t/60screen_ascii.test Altscreen: P written on the normal screen is back after CSI ? 1049 l; t/63screen_resize.test likewise" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193245Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T133650Z-0604/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T133650Z-0604/run" :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T193247Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T210211Z-06b1/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210211Z-06b1/run" :outcome :pass :tier 2))
  :status :verified)

(verification :behaviour xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECRST Ps = 1047 'Use Normal Screen Buffer, xterm. Clear the screen first if in the Alternate Screen Buffer'; DECSET Ps = 47 switches without clearing.")
  :cross-suite ((:suite :esctest2 :where "tests/decset.py test_DECSET_OPT_ALTBUF (doAltBuftest with altGetsClearedBeforeToMain): the alternate screen is empty when entered again after DECRST 1047, while for 47 (test_DECSET_ALTBUF) the text is still there" :agrees t)
                (:suite :vttest :where "xterm.c test_altscrn_1047: interactive" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt lists 1047 = Altscreen; the clear on exit is not asserted" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193245Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T133650Z-0604/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T133650Z-0604/run" :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T193247Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T210211Z-06b1/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210211Z-06b1/run" :outcome :pass :tier 2))
  :status :verified)

(verification :behaviour xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1048 'Save cursor as in DECSC'; DECRST Ps = 1048 'Restore cursor as in DECRC'.")
  :cross-suite ((:suite :esctest2 :where "tests/decset.py test_DECSET_SaveRestoreCursor: CUP, DECSET 1048, CUP elsewhere, DECRST 1048, the first position is back" :agrees t)
                (:suite :vttest :where "xterm.c test_altscrn_1047: SM ?1048 at (9,7), RM ?1048 later, check_rc(9,7)" :agrees t)
                (:suite :libvterm :where "t/22state_save.test: CSI ? 1048 h saves and CSI ? 1048 l restores the cursor (and pen)" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193245Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T133650Z-0604/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T133650Z-0604/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193247Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T210211Z-06b1/run")
              (:subject :ghostty-vt :run "references/2026-11-20T210211Z-06b1/run" :outcome :pass :tier 1))
  :status :verified)
