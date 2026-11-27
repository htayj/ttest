(verification :behaviour dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Mode Settings (VT300 Mode Only): DECRQM CSI Pa $ p, DECRPM CSI Pa ; Ps $ y with Ps 1 set, 2 reset; Table 2 lists IRM (4) and LNM (20). VT3xx TP pp. 218-222 and STD 070 pp. 5-193/5-195 confirmed ('one mode at a time', 'All ANSI standard modes ... reported as either Set or Reset').")
  :cross-suite ((:suite :esctest2 :where "tests/decrqm.py test_DECRQM_ANSI_IRM, test_DECRQM_ANSI_LNM (modifiable ANSI modes report 1 after SM and 2 after RM)" :agrees t)
                (:suite :vttest :where "vt320.c tst_ISO_DECRPM (interactive table, no fixed expectation)" :agrees :not-covered)
                (:suite :libvterm :where "t/15state_mode.test has DECRQM only for DEC modes" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Mode Settings (VT300 Mode Only): CSI ? Pd $ p answered CSI ? Pd ; Ps $ y; Table 3 lists DECOM (6) and DECAWM (7). VT3xx TP p. 222 ('Ps values are the same as for the ANSI version'), STD 070 pp. 5-193/5-195 confirmed.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqm.py doModifiableDecTest (DECSET/DECRESET then 1/2), applied to DECOM and DECAWM among others" :agrees t)
                (:suite :vttest :where "vt320.c tst_DEC_DECRPM (interactive)" :agrees :not-covered)
                (:suite :libvterm :where "t/15state_mode.test: DECRQM on DECOM answers ?6;1 after set and ?6;2 after reset" :agrees t))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrqm-unknown-mode-answers-zero
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, DECRPM Ps table: 0 = unknown mode. VT3xx TP p. 222: 0 = mode not recognized. STD 070 p. 5-193: '(0) Unknown (mode is not recognized by terminal)'; p. 5-195 same. That a reply is sent at all for an unknown mode is what the 0 code is for; none of the manuals shows an unknown-mode example.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqm.py has no unknown-mode test" :agrees :not-covered)
                (:suite :vttest :where "vt320.c any_RQM shows replies, no unknown-mode expectation" :agrees :not-covered)
                (:suite :libvterm :where "t/15state_mode.test" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrqm-hem-answers-permanently-reset
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Table 2, footnote to HEM: 'The HEM control function is permanently reset.' VT3xx TP Table 12-2 p. 220 carries the same footnote. STD 070 p. 5-194 implementation guideline marks HEM '* always Reset in the VT420 and can not be changed', which with p. 5-195 Ps2 = 4 gives the permanently-reset code.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqm.py test_DECRQM_ANSI_HEM expects Ps 4 (permanently reset)" :agrees t)
                (:suite :vttest :where "vt320.c tst_ISO_DECRPM (interactive)" :agrees :not-covered)
                (:suite :libvterm :where "no ANSI-mode DECRQM tests" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrqss-reports-top-and-bottom-margins
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Control Function Settings (VT300 Mode Only), Table 4: DECSTBM r. VT3xx TP p. 228 example: DCS 0 $ r 1 ; 24 r ST for the full screen; p. 228 'all the characters in the control function except CSI'. STD 070 p. 5-197: 'no omitted parameters, even if the inquired value is the default value'.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSTBM expects the payload 5;6r after DECSTBM 5;6 (validity digit aside)" :agrees t)
                (:suite :vttest :where "vt320.c tst_vt320_DECRQSS, DECSTBM r (shows the reply; valid/invalid only)" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test has no DECRQSS r case" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrqss-reports-graphic-rendition
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Table 4: SGR m. VT3xx TP p. 228 example: blinking, reverse, invisible answered DCS 0 $ r 0 ; 5 ; 7 ; 8 m ST. STD 070 p. 5-197: blinking and reversed give '0;5;7m'. Both examples start from 0, as the description says.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_SGR expects 0;1m after SGR 1" :agrees t)
                (:suite :vttest :where "vt320.c tst_vt320_DECRQSS, SGR m (shows the reply)" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test: DECRQSS on SGR after 1;5;7 answers 1;5;7m (no leading 0; the order-insensitive comparison drops it)" :agrees t))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrqss-reports-conformance-level
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Table 4: DECSCL \" p; Appendix E, 4 Emulating VT Series Terminals: CSI 63 ; 1 \" p = VT300 mode, 7-bit controls, the default. VT3xx TP p. 197: 'To determine the current operating level, use the DECRQSS control function'. STD 070 p. 5-196 lists DECSCL \" p; p. 5-197 'no omitted parameters' gives the two-parameter 63;1 form.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSCL expects 6<max level>;1\"p after DECSCL 6N;1" :agrees t)
                (:suite :vttest :where "vt320.c tst_vt320_DECRQSS, DECSCL \" p (shows the reply)" :agrees :not-covered)
                (:suite :libvterm :where "no DECSCL support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320" :historical-only "dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit: unobservable (assumes dec-vt220/level/decscl-performs-soft-reset, which came out fail); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "ghostty-vt came out unobservable because the assumed dec-vt220/level/decscl-performs-soft-reset fails there; in run-2026-11-15T192459Z it answered DECRQSS \" p with an empty payload (selector not reported).")

(verification :behaviour dec-vt320/reports/decrqss-reports-character-protection
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, Table 4: DECSCA \" q. VT3xx TP p. 226 lists it among DECRQSS requests. STD 070 p. 5-196 (DECSCA \" q) and p. 5-197: the data is the control function that would recreate the setting with no omitted parameters, so 1 \" q while protected and 0 \" q or 2 \" q (both 'off' in DECSCA) when not; the manuals print no DECSCA example, so the :one-of is a construction from the rule, not a quoted value.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py test_DECRQSS_DECSCA expects 1\"q after DECSCA 1" :agrees t)
                (:suite :vttest :where "vt320.c tst_vt320_DECRQSS, DECSCA \" q (shows the reply)" :agrees :not-covered)
                (:suite :libvterm :where "no DECSCA support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unsupported :tier 1))
  :status :verified-provisional
  :notes "ghostty-vt answers DECRQSS \" q with an empty payload (unknown selector); M2c-1 scores this unsupported, not a wrong-value failure.")

(verification :behaviour dec-vt320/reports/decrqss-unknown-request-has-no-data
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT3xx TP pp. 228-229: a function the terminal does not recognise is answered DCS 1 $ r ST and 'The terminal does not send a data string (D...D) to the host when the terminal receives an invalid request'. STD 070 p. 5-197: the UNKNOWN reply 'is always coded as DCS 0 $ r ST'. VT510 RM DECRPSS repeats the VT3xx text. Both camps agree the data string is empty; only the digit differs (separate behaviour).")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py has no unknown-selector test" :agrees :not-covered)
                (:suite :vttest :where "vt320.c any_decrqss2 classifies a reply without data as \"invalid request\"" :agrees t)
                (:suite :libvterm :where "t/26state_query.test has no unknown-selector case" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrpss-valid-flag-is-zero
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, DECRPSS: 'Ps = 0, valid request. Ps = 1, invalid request.' VT3xx TP p. 228: '0 = host's request is valid. 1 = host's request is invalid', examples DCS 0 $ r 0;5;7;8m and DCS 1 $ r ST. VT510 RM DECRPSS prints the same. STD 070 p. 5-197 says the opposite (0 unknown, 1 successful). The behaviour states the VT320 manuals' rule accurately and records the contradiction in its own sources.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqss.py: every valid request is expected to answer 1$r... (test_DECRQSS_SGR, _DECSTBM, _DECSCA, _DECSCL)" :agrees nil :notes "esctest2 follows xterm and the VT420 hardware: 1 = valid.")
                (:suite :vttest :where "vt320.c any_decrqss2 comment: the VT420 manual says a valid response begins DCS 0 $ r but a real VT420 consistently sends DCS 1 $ r (1996); vttest reports 1 as \"ok (valid request)\" and 0 as \"invalid request\"" :agrees nil :notes "vttest follows the hardware observation, not the manuals.")
                (:suite :libvterm :where "t/26state_query.test: every DECRQSS answer is \\eP1$r..." :agrees nil :notes "libvterm follows xterm."))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :fail :tier 1))
  :status :disputed
  :notes "Disputed as designed (m2-design §1.1, §2.4). No VT320 or VT420 is available to observe; xterm-320 and ghostty-vt both fail it because they use the STD 070 / hardware coding. Resolution needs a DEC-firmware observation (MAME tv990 VT320 personality, or a VT420 ROM). M2c-1 runs it under --include-draft while keeping it disputed and unscored. The demo captures the contrary digit; the regular exemplar importer refuses failing demos, so a working exemplar remains blocked.")

(verification :behaviour dec-vt320/reports/deccir-reports-cursor-position
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT3xx TP pp. 211-212: CSI 1 $ w answered DCS 1 $ u Pr;Pc;Pp;...; 'Pr is the number of the line the cursor is on. Pc is number of the column ... Pp is the number of the current page.' STD 070 p. 5-200: 'in a single page configuration, the Pp parameter would be 1'. VT320 UG Appendix E, Presentation State Reports (VT300 Mode Only) gives the request and reply shapes.")
  :cross-suite ((:suite :esctest2 :where "no DECRQPSR tests" :agrees :not-covered)
                (:suite :vttest :where "vt320.c any_decrqpsr/show_DECCIR prints Cursor (row,col), page (interactive; checks only the DCS 1 $ u shape)" :agrees :not-covered)
                (:suite :libvterm :where "no DECRQPSR support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/deccir-reports-origin-and-wrap-flags
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT3xx TP Sflag table is on pp. 213-214, not 212-213 as cited; :where corrected. Table: bit 1 origin mode (1 = set), bit 4 auto wrap (1 = pending), bits 2-3 SS2/SS3, bit 7 always 1; example M = origin set + wrap pending + SS3. STD 070 p. 5-201 same layout. Added :assumes dec-vt100/wrap/decawm-pending-wrap, since a terminal without a pending-wrap state cannot report the flag.")
  :cross-suite ((:suite :esctest2 :where "no DECRQPSR tests" :agrees :not-covered)
                (:suite :vttest :where "vt320.c show_DECCIR decodes aw_pending and origin_mode from Sflag with the same bit layout (no fixed expectation)" :agrees t)
                (:suite :libvterm :where "no DECRQPSR support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/deccir-reports-graphic-rendition
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT3xx TP p. 212 Srend table: bit 1 bold, 2 underline, 3 blinking, 4 negative image, 5 invisible, 7 always 1; example bold+underline = C. STD 070 p. 5-200: same bits 1-4, 'bit 5: always reset (0)'. The note said STD 070 'reserves' bit 5; corrected to 'always 0'.")
  :cross-suite ((:suite :esctest2 :where "no DECRQPSR tests" :agrees :not-covered)
                (:suite :vttest :where "vt320.c show_DECCIR decodes reverse/blinking/underline/bold from Srend with the same layout (no fixed expectation)" :agrees t)
                (:suite :libvterm :where "no DECRQPSR support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/deccir-reports-character-sets
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT3xx TP p. 214: Pgl 0-3 = G0-G3 mapped into GL; p. 215: Sdesig is the SCS final characters of G0-G3 in order, example B0%5%5 for ASCII, DEC Special Graphic, DEC Supplemental x2. STD 070 pp. 5-201 to 5-202 same, with the note that Sdesig is last because ';' can occur in a designator. :you-should-see said the demo writes 'lqqk'; the demo writes l, ten q and k, so the sentence now names the letters.")
  :cross-suite ((:suite :esctest2 :where "no DECRQPSR tests" :agrees :not-covered)
                (:suite :vttest :where "vt320.c parse_DECCIR reads Pgl/Pgr and the Sdesig tail (charsets.c comment on the tail)" :agrees :not-covered)
                (:suite :libvterm :where "no DECRQPSR support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/dectabsr-lists-tab-stops
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT3xx TP pp. 216-217: DCS 2 $ u D...D ST, 'the column number location of each tab stop', example 9/ 17/ ... 73. STD 070 p. 5-204: 'separated by slash (\"/\") characters', same example. Neither shows the no-stops case; the description now says the empty string follows from the format rather than being stated.")
  :cross-suite ((:suite :esctest2 :where "no DECRQPSR tests" :agrees :not-covered)
                (:suite :vttest :where "vt320.c show_DECTABSR prints the reported stops (interactive)" :agrees :not-covered)
                (:suite :libvterm :where "no DECRQPSR support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt320/reports/decrsps-restores-tab-stops
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT3xx TP pp. 217-218: DCS Ps $ t D...D ST, Ps 2 = tab stop report format, data 'identical to the data string used in the report you are restoring'; the printed example is a double misprint (DCS 2 $ u with semicolons). STD 070 p. 5-205 confirms $ t and the DECPSR format. Note extended to record the $ u misprint.")
  :cross-suite ((:suite :esctest2 :where "no DECRSPS tests" :agrees :not-covered)
                (:suite :vttest :where "vt320.c tst_DECRSPS_cursor restores the cursor report only; no tab-stop restore test" :agrees :not-covered)
                (:suite :libvterm :where "no DECRSPS support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :fail :tier 1))
  :status :verified-provisional
  :notes "ghostty-vt fails (cursor goes to column 80: DECRSPS not implemented); the tab-walk route makes that a genuine fail rather than unobservable.")

(verification :behaviour dec-vt320/reports/decrqupss-reports-supplemental-set
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "VT320 UG Appendix E, User-Preferred Supplemental Set (VT300 Mode): CSI & u answered DCS 0 ! u % 5 ST (DEC Supplemental Graphic) or DCS 1 ! u A ST (ISO Latin-1); Appendix E DECAUPSS 'Default: DEC Supplemental Graphic'; Chapter 4 Set-Up table prints UPSS DEC Supplemental in bold, the default marker. VT3xx TP pp. 231-232 and STD 070 p. 5-125 (algorithm sends exactly those two strings) confirmed.")
  :cross-suite ((:suite :esctest2 :where "no DECRQUPSS test" :agrees :not-covered)
                (:suite :vttest :where "charsets.c tst_DECRQUPSS parses 0/1 ! u and the set name, accepting any known set (no fixed expectation)" :agrees :not-covered)
                (:suite :libvterm :where "no DECRQUPSS support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unsupported :tier 1))
  :status :draft
  :notes "Stays :draft: xterm-320 in UTF-8 answers DCS 0 ! u B ST (ASCII, neither documented reply) and ghostty-vt does not answer, so no reference pass exists. A real VT320 or xterm started with a Latin-1 locale would be needed.")

(verification :behaviour dec-vt320/level/da1-keeps-level-three-after-decscl
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT3xx TP p. 197: 'Psc indicates the terminal's maximum operating level, regardless of the current operating level' and 'To determine the current operating level, use the DECRQSS control function'. STD 070 Chapter 4 p. 18: 'a Level 3 conforming device operating at Level 2 ... would still respond with a device code of 63'. Against this, the VT320 UG DA table lists Psc 61 = 'level 1 (VT100 mode)' and the VT3xx TP p. 197 says the response 'depends on the terminal's current operating level (VT100 or VT300)' two lines earlier (most plausibly the 7-bit reply form). The note now records both.")
  :cross-suite ((:suite :esctest2 :where "tests/da.py checks the DA reply at the configured maximum level only; no DECSCL-then-DA test" :agrees :not-covered)
                (:suite :vttest :where "no DECSCL-then-DA test" :agrees :not-covered)
                (:suite :libvterm :where "no DECSCL support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-16T012843Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T235138Z-7aed/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T235138Z-7aed/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T010753Z" :outcome :not-applicable :tier 1 :historical-only "only entry (da1-keeps-level-three-after-decscl) is identity not-applicable on xterm-420; moot")
              (:subject :xterm-520 :run "run-2026-11-16T011131Z" :outcome :not-applicable :tier 1 :historical-only "only entry (da1-keeps-level-three-after-decscl) is identity not-applicable on xterm-520; moot"))
  :status :verified-provisional
  :notes "Final-run review: the native VT320 assertion still passes with the fixed 63 expectation. Explicitly configured higher-model subjects do not have to identify as VT320 in ancestor-compatibility runs. Their native profiles now have model-specific overrides (VT420 and VT520), independently checked in fresh runs. The existing source wording disagreement remains recorded above.")

(verification :behaviour dec-vt320/level/decscl-sixty-one-drops-vt300-reports
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :tightened
                 :notes "VT320 UG Appendix E heads Presentation State Reports and Mode Settings '(VT300 Mode Only)'; VT3xx TP pp. 210 and 218 same. STD 070 p. 5-191: 'All TSI controls operate at Levels 2, 3 and 4'; Chapter 4 DECSCL Note 1 p. 22: 'Level 2 functions only work in Level 2 operation'. None says in words that the terminal sends nothing; the description now states the inference (an unknown sequence is ignored in VT100 mode).")
  :cross-suite ((:suite :esctest2 :where "tests/decscl.py test_DECSCL_Level2DoesntSupportDECRQM expects no $y reply to an ANSI DECRQM after DECSCL 62 (xterm level 2, not the VT320, where 62 is VT300 mode); no DEC-mode or DECRQPSR case" :agrees :not-covered :notes "Different level and different device model; not the same rule.")
                (:suite :vttest :where "no level-gated report test" :agrees :not-covered)
                (:suite :libvterm :where "no DECSCL support" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320" :historical-only "dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqpsr: unobservable (assumes dec-vt220/level/decscl-performs-soft-reset, which came out fail); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :draft
  :notes "Stays :draft: xterm-320 answers DEC-mode DECRQM at every decTerminalID (misc.c do_dec_rqm has no level gate) while gating DECRQPSR and ANSI DECRQM, so the stand-in fails the decrqm-dec test. Splitting the DEC-mode case out would let the other two reach provisional; not done, since the rule is one rule in the manuals and the split would only reward xterm's partial gate.")

(verification :behaviour dec-vt100/reports/da1-vt100-parameters
  :source-audit (:date "2026-11-15" :agent "V5 (dec-vt320 verification, Claude)" :result :confirmed
                 :notes "Override in dec-vt320. VT320 UG Appendix E, Primary DA response CSI ? Psc ; Ps1 ... c with 62,63 = VT300 mode and extensions 1 2 6 7 8 9. VT3xx TP pp. 197-198: Psc 63 = 'Level 3 (VT200 or VT300 family)', example CSI ? 63;1;2;...c. STD 070 Chapter 4 pp. 17-18: first parameter 61-69 is the character-cell class with the level in the low digit.")
  :cross-suite ((:suite :esctest2 :where "tests/da.py expects 63 as the first parameter when the maximum level is 3" :agrees t)
                (:suite :vttest :where "main.c tst_DA decodes 63 as VT320/VT340 class (interactive)" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test answers ?1;2c (a VT100 class device; not a VT320 claim)" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :fail :tier 1))
  :status :verified-provisional
  :notes "Without this override the dec-vt102 ?6c override applied to the VT320 through the include chain; the demo and test check only the service class 63.")

(verification :behaviour dec-vt320/reports/deccir-reports-character-protection
  :source-audit (:date "2026-11-15" :agent "M2c-1" :result :confirmed
                 :notes "VT3xx Text Programming p. 213 defines Satt bit 1 (value 1) as whether the DECSCA attribute is currently on for writing, over the base byte 0x40. Testing both enabled and cleared states distinguishes the current attribute from xterm's persistent protection mode.")
  :cross-suite ((:suite :vttest :where "DECCIR report display does not assert the current protection attribute" :agrees :not-covered))
  :reference ((:subject :xterm-320 :run "run-2026-11-15T221757Z" :max-level 3 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T225858Z-1110/run")
              (:subject :xterm-320 :run "pairs/2026-11-21T225858Z-1110/run" :max-level 3 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221839Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :unobservable :tier 1))
  :status :draft
  :notes "xterm retains Satt protection after DECSCA is cleared; no available reference passes both states.")

(verification :behaviour dec-vt320/keyboard/decnkm-selects-keypad-encoding
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "STD070 Chapter 6 p.6-68 specifies mode 66 set/reset as DECKPAM/DECKPNM equivalents and labels availability Levels 2x,3. VT510 DECNKM instead states Level 4 only. Checklist names VT320 first use. Preserve the existing Level-3 home and both availability readings.")
  :cross-suite ((:suite :xterm-doc :where "ctlseqs DECNKM mode 66 set/reset, VT320; ESC keypad modes" :agrees t))
  :reference ((:subject :xterm-320 :run "references/2026-11-16T173454Z-bb24/dec-vt320_keyboard_decnkm-selects-keypad-encoding_scored" :outcome :pass :tier 1)
              (:subject :xterm-320 :run "references/2026-11-16T173521Z-991d/dec-vt320_keyboard_decnkm-selects-keypad-encoding_demo" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T173309Z-2432/v7-ghostty-vt320" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004320Z-ea33/dec-vt320")
  (:subject :ghostty-vt :run "references/2026-11-19T004320Z-ea33/dec-vt320" :outcome :fail :tier 1))
  :status :draft
  :notes "Xterm's four naturally authored trials pass and complete cleanup; no dummy keypad actions were added. Library returns numeric 49 in application mode with default mode 1035. This is at most provisional stand-in eligibility, not firmware agreement; retain draft pending admitted keypad-state review and evidence import.")
