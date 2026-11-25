(verification :behaviour dec-vt520/cursor/decscusr-zero-selects-blinking-block
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT510 RM DECSCUSR and VT520 RM p. 5-127 both list \"0, 1 or none\" as Blink Block (Default); the DECRQSS table on p. 5-113 lists DECSCUSR under SP q; DECRPSS p. 5-102 defines the reply as the control function without CSI. Neither RM prints a DECRPSS example for style 0, so the expected 1 rests on vttest and libvterm (recorded in :notes).")
  :cross-suite ((:suite :vttest :where "vt520.c rpt_DECSCUSR: a request of 0 expects a report of 1" :agrees t)
                (:suite :libvterm :where "src/state.c DECSCUSR (0 and 1 set blink + block) and the DECRQSS SP q query (block + blink reports 1)" :agrees t)
                (:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSCUSR covers only style 4" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/cursor/decscusr-selects-block-styles
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT510 RM DECSCUSR and VT520 RM p. 5-127: 2 = Steady Block, 1 = Blink Block; DECRQSS SP q on p. 5-113.")
  :cross-suite ((:suite :vttest :where "vt520.c rpt_DECSCUSR: styles 1 and 2 report 1 and 2" :agrees t)
                (:suite :libvterm :where "src/state.c DECSCUSR 1/2 and the DECRQSS SP q query" :agrees t)
                (:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSCUSR covers only style 4" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/cursor/decscusr-selects-underline-styles
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT510 RM DECSCUSR and VT520 RM p. 5-127: 3 = Blink Underline, 4 = Steady Underline; DECRQSS SP q on p. 5-113.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSCUSR: after DECSCUSR 4 the report is 4 SP q" :agrees t)
                (:suite :vttest :where "vt520.c rpt_DECSCUSR: styles 3 and 4 report 3 and 4" :agrees t)
                (:suite :libvterm :where "t/26state_query.test: after CSI 3 SP q the DECRQSS reply is 3 SP q" :agrees t))
  :reference ((:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/tabs/decst8c-sets-stops-every-eight-columns
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT510 RM DECST8C and VT520 RM p. 5-149: a stop every eight columns starting with column 9, and any earlier stops are cleared automatically. ctlseqs CSI ? 5 W says the same and marks it VT510.")
  :cross-suite ((:suite :vttest :where "no test sends CSI ? 5 W" :agrees :not-covered)
                (:suite :esctest2 :where "no test sends CSI ? 5 W" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt lists no DECST8C" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-15T221843Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt520/level/decscl-sixty-five-selects-level-five
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT520 RM p. 5-122: CSI 6n ; 1 \" p selects VT Level 5 mode with 7-bit controls for n = 2, 3, 4 or 5, and changing the operating level performs a hard reset (RIS); DECRQSS table p. 5-112 lists DECSCL under \" p; DECRPSS p. 5-102 gives the reply shape. ctlseqs notes the VT320/420/520 manuals say RIS where the VT220 manual and STD 070 say DECSTR.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSCL: after DECSCL 65;1 the DECRQSS \" p report is 65;1 \" p at level 5" :agrees t)
                (:suite :esctest2 :where "tests/decscl.py test_DECSCL_Level5_SupportsDECNCSM: DECSCL 65;1 is accepted and enables the Level 5 mode DECNCSM" :agrees t)
                (:suite :vttest :where "vt320.c rpt_DECSCL accepts any DECRQSS \" p report; the value is not checked" :agrees :not-covered)
                (:suite :libvterm :where "no DECSCL support" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-15T221843Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520" :historical-only "dec-vt520/level/decscl-sixty-five-selects-level-five#report: unobservable (assumes dec-vt320/reports/decrqss-reports-conformance-level, which came out unobservable); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/reports/dectid-selects-primary-da-answer
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT520 RM p. 5-158 (and VT510 RM DECTID): Ps 2 = VT102 answering ESC [ ? 6 c, Ps 5 = VT220 answering CSI ? 62 ; … c, Ps 10 = VT520 answering as DA1 describes; no effect in VT52 mode. Chapter 4 table p. 4-35 and 2.10.2 p. 2-34 say the same. The VT510 RM's Ps 10 is the VT510.")
  :cross-suite ((:suite :vttest :where "no test sends CSI Ps , q" :agrees :not-covered)
                (:suite :esctest2 :where "no DECTID test" :agrees :not-covered)
                (:suite :libvterm :where "no DECTID support" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-15T221843Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/reports/da2-identifies-vt520
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT520 RM p. 5-11: CSI > 64 ; Pv ; 0 c with a VT keyboard and ; 1 c with a PC keyboard, 64 is the VT520's identification code (65 for the colour terminal), Pv the firmware version (10, 20). Chapter 4 table p. 4-35 lists the four VT520/VT525 × keyboard answers. ctlseqs: Pp 64 VT520, 65 VT525.")
  :cross-suite ((:suite :vttest :where "reports.c tst_DA_2: Pp 64 = VT520, 65 = VT525; for 64 and 65 Pc is read as the keyboard type" :agrees t)
                (:suite :esctest2 :where "tests/da2.py handleDA2Response: xterm at level 5 answers Pp 64 with three parameters" :agrees t)
                (:suite :libvterm :where "no DA2 test" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-15T221843Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/modes/decncsm-keeps-screen-on-column-change
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :tightened
                 :notes "VT510 RM DECNCSM and VT520 RM p. 5-74: when set, a column mode change by Set-Up or DECCOLM does not clear the screen; when reset it clears the screen as a side effect; DECSCPP is not affected. VT520 RM DECCOLM notes p. 5-34: page memory is erased unless DECNCSM is set. Tightened: the DECCOLM citation gained its page id.")
  :cross-suite ((:suite :esctest2 :where "tests/decset.py test_DECSET_DECNCSM: with DECNCSM set the cell written before DECCOLM set or reset survives; with it reset the cell is empty afterwards" :agrees t)
                (:suite :esctest2 :where "tests/decscl.py test_DECSCL_Level5_SupportsDECNCSM: at level 5 DECNCSM keeps the text across DECCOLM" :agrees t)
                (:suite :vttest :where "vt520.c tst_DECNCSM: DECALN pattern survives DECCOLM both ways with DECNCSM set, cleared with it reset" :agrees t)
                (:suite :libvterm :where "no DECNCSM support" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-16T011023Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T222500Z-479a/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T222500Z-479a/run" :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520" :historical-only "dec-vt520/modes/decncsm-keeps-screen-on-column-change#keeps-text: unsupported (detection: DECRQM says ?95 is not recognised (0)); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unsupported :tier 1))
  :status :verified-provisional
  :notes "Final-run review: removed private mode 40 mutations, relying on the reference subject's c132 permission instead. The fresh complete VT520 run passes this behaviour and the subsequent DECCOLM width/erase tests; the old cleanup disabled column switching and caused their failures. Source rule unchanged.")

(verification :behaviour dec-vt520/colour/decac-assigns-normal-text-colours
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :tightened
                 :notes "VT520 RM p. 5-16: Ps1 1 = normal text, Ps2/Ps3 colour indices 0–15, the normal text colours are the defaults in ANSI SGR colour mode, and DECAC can be reported with DECRQSS using Ps1 to select the item. The RM does not print the DECRPSS data for DECAC; the expected 1;Pf;Pb,| follows the DECRPSS rule on p. 5-102 and vttest. Table 2-5 p. 2-32: factory pair foreground 7 on background 0. Tightened: the notes now say the reply shape is inferred, and cite the SGR colour table page (4-20).")
  :cross-suite ((:suite :vttest :where "vt520.c rpt_DECAC: DECRQSS 1,| must report three numbers Ps1;Pf;Pb with Ps1 echoed and both indices 0–15" :agrees t)
                (:suite :esctest2 :where "no DECAC test" :agrees :not-covered)
                (:suite :libvterm :where "no DECAC support" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :unsupported :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :not-applicable :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :draft
  :notes "M2c-1: xterm-525 changes the colours but reports 3,4,| rather than the RM-derived 1;3;4,|. Kept draft: no reference returns the required shape. xterm-520 now scores unsupported on its empty reply.")

(verification :behaviour dec-vt520/colour/decatc-assigns-attribute-colours
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "VT520 RM p. 5-22: Ps1 0–15 names the attribute combination (0 normal, 1 bold, 2 reverse, … 15 bold reverse underline blink), Ps2/Ps3 indices 0–15, and DECATC can be reported with DECRQSS using Ps1 to select the combination; 2.9.2 p. 2-30 says the alternate colours apply in Alternate text colors mode. ctlseqs ties them to DECSTGLT 1 or 2.")
  :cross-suite ((:suite :vttest :where "vt520.c rpt_DECATC: DECRQSS Ps1,} must report Ps1;Pf;Pb with Ps1 echoed and both indices 0–15" :agrees t)
                (:suite :esctest2 :where "no DECATC test" :agrees :not-covered)
                (:suite :libvterm :where "no DECATC support" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-16T011023Z" :outcome :not-applicable :tier 1 :superseded-by "pairs/2026-11-22T222500Z-479a/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T222500Z-479a/run" :outcome :not-applicable :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "The existing xterm-525 reference passes the documented 2;1;6,} report at tier 1; stand-in evidence only. Final-run review: the fresh xterm-520 run receives the invalid setting report and now respects this behaviour's :required nil, so the optional colour setting is not applicable rather than a required implementation gap.")

(verification :behaviour dec-vt100/reports/da1-vt100-parameters
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :confirmed
                 :notes "Override in dec-vt520. VT520 RM p. 5-9: the VT520 is a level 5 terminal, so its service class code is 65, followed by the extension list; p. 5-10 example ?65;1;2;7;9;12;18;19;21;23;24;42;44;45;46c with 6, 8 and 15 not reported explicitly at Level 5; chapter 4 table p. 4-35 lists 8 for the VT520 and 22 for the VT525. ctlseqs: CSI ? 6 5 ; Ps c for VT510 to VT525.")
  :cross-suite ((:suite :esctest2 :where "tests/da.py: at max VT level 5 the first DA parameter is 65" :agrees t)
                (:suite :vttest :where "reports.c tst_DA: shows the reply and names the level; the value is not asserted" :agrees :not-covered)
                (:suite :libvterm :where "answers as a VT220; no VT520 case" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-15T221843Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/level/da1-keeps-level-three-after-decscl
  :source-audit (:date "2026-11-15" :agent "V7 (claude-fable-5-2)" :result :tightened
                 :notes "Override in dec-vt520. VT520 RM 2.10.1 p. 2-33: changing the conformance level (DECSCL) does not change the operating level reported to identify the terminal to the host, it only changes the way extensions are reported. DA1 p. 5-9 says the response depends on the current operating VT level and p. 5-10 says the example applies with the conformance level at Level 5, so the extension list may differ in VT100 mode; the override compares only the 65. Tightened: the notes now record this reading.")
  :cross-suite ((:suite :esctest2 :where "tests/decscl.py: no test reads DA1 after DECSCL" :agrees :not-covered)
                (:suite :vttest :where "no test reads DA1 after DECSCL" :agrees :not-covered)
                (:suite :libvterm :where "no DECSCL support" :agrees :not-covered))
  :reference ((:subject :xterm-520 :run "run-2026-11-15T221843Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-15T221942Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222037Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520" :historical-only "dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode: unobservable (assumes dec-vt220/level/decscl-performs-soft-reset, which came out fail); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt520/rendering/decscusr-selects-visible-shape
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT510 DECSCUSR parameter table specifies 2=steady block and 4=steady underline; checklist gives VT510 first use. Keep existing VT510 origin/Level-4 metadata in the VT520 home. No unsupported vertical-bar or temporal assertion.")
  :cross-suite ((:suite :xterm-doc :where "ctlseqs CSI Ps SP q, steady block and steady underline" :agrees t))
  :reference ((:subject :xterm-520 :run "references/2026-11-16T173642Z-0983/dec-vt520_rendering_decscusr-selects-visible-shape_scored" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-520 :run "references/2026-11-16T173710Z-b24f/dec-vt520_rendering_decscusr-selects-visible-shape_demo" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty-vt :run "references/2026-11-16T173321Z-6927/v7-ghostty-vt520" :outcome :visual-unconfirmed :tier 4 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Inspected both named xterm images: filled block and thin underline at column 17, unchanged brackets. No approved baseline or library raster observer; existing cursor-state rules and GIFs are unchanged. Pixel-only draft.")
