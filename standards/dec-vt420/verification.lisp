(verification :behaviour dec-vt420/checksum/decrqcra-echoes-request-id
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 243-244 and STD 070 pp. 5-179, 5-181 define the numeric label echo and four uppercase hex digits. The checksum step checks both.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt420.c parse_DECCKSR and check_DECCKSR (Pid echo and four hexadecimal digits)" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/checksum/decrqcra-same-text-same-sum
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 243-244 specifies a checksum of rectangle contents. Equal-content comparison is the M2 derived self-consistency check, not a specified checksum formula.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/checksum/decrqcra-one-cell-changes-sum
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "Narrowed the universal collision-free claim to the two tested ASCII changes. VT420 RM pp. 243-244 and STD 070 p. 5-179 supply the checksum and change-detection purpose, not a formula or general injectivity guarantee.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/edit/decic-inserts-columns
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM p. 150 and STD 070 p. 5-150 specify blank insertion across the scrolling region, no effect outside it, and no cursor change. M2b PNG showed the expected shifted letters; its default-checksum failure was a readback defect, fixed by XTCHECKSUM 16 in M2c.")
  :cross-suite ((:suite :esctest2 :where "decic.py test_DECIC_ExplicitParam, test_DECIC_CursorWithinTopBottom" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECIC" :agrees t)
                (:suite :libvterm :where "13state_edit.test DECIC with DECSTBM+DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/edit/decdc-deletes-columns
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 149-150 and STD 070 p. 5-151 specify column deletion and blank columns at the right margin. PNG agrees with expected N following J; M2b stale-checksum evidence is superseded by the M2c byte-checksum run.")
  :cross-suite ((:suite :esctest2 :where "decdc.py test_DECDC_ExplicitParam, test_DECDC_CursorWithinTopBottom" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECDC" :agrees t)
                (:suite :libvterm :where "13state_edit.test DECDC with DECSTBM+DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/geometry/decscpp-selects-132-columns
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 130-131 and STD 070 p. 5-73 specify 80/default/zero and 132 columns. CUP-to-999 proves width; PNG ends the 34-character caption at column 132.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt320.c tst_DECSCPP" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/geometry/decslpp-sets-lines-per-page
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 132 lists supported page arrangements; STD 070 p. 5-75 rounds unsupported sizes. Replaced the unsupported assertion that every parameter >=24 yields that exact page length; test requests supported size 36.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt320.c tst_DECSLPP" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/geometry/decsnls-sets-lines-per-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 218 specifies 24/39/49 data-line capacities, not 24/36/48. Corrected description and plain explanation; request 36 rounds to a capacity of 39 but the 36-line page caps displayed text at 36 (STD 070 pp. 5-89 to 5-90).")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt420.c tst_DECSNLS (requests 24/36/48; setting readback, not physical capacity)" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420" :historical-only "dec-vt420/geometry/decsnls-sets-lines-per-screen#twenty-four-then-thirty-six: unobservable (assumes dec-vt420/reports/decrqde-reports-displayed-extent, which came out unsupported); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/level/decscl-sixty-four-selects-level-four
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 87 selects level 4 with seven-bit replies. VT510 DECRQSS lists the conformance selector. Added its cross-job prerequisite; the test ignores the disputed reset side effect and validity flag. Level 4 is a parameter extension of the level-2 registry function.")
  :cross-suite ((:suite :esctest2 :where "decscl.py test_DECSCL_Level4_SupportsDECSLRMDoesntSupportDECNCSM; decrqss.py test_DECRQSS_DECSCL" :agrees t)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420" :historical-only "dec-vt420/level/decscl-sixty-four-selects-level-four#level-four: unobservable (assumes dec-vt320/reports/decrqss-reports-conformance-level, which came out unobservable); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/declrmm-gates-left-right-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 133, 135-136 calls mode 69 DECVSSM; STD 070 pp. 5-29 to 5-30 calls it DECLRMM. Both gate DECSLRM and restore page-border margins on reset. Both long demo lines remain unwrapped.")
  :cross-suite ((:suite :esctest2 :where "decset.py test_DECSET_DECLRMM" :agrees t)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "12state_scroll.test Setting invalid DECSLRM with !DECVSSM is still rejected; SD/SU after mode reset" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/decslrm-sets-left-and-right-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM p. 133 and STD 070 p. 5-27 set the side margins; STD 070 CUP pp. 5-49 to 5-50 supplies the clamp. VT510 DECRQSS lists selector s. L and R cover the bracketed end dots.")
  :cross-suite ((:suite :esctest2 :where "decrqss.py test_DECRQSS_DECSLRM; cup.py test_CUP_RespectsOriginMode" :agrees t)
                (:suite :vttest :where "vt420.c rpt_DECSLRM" :agrees t)
                (:suite :libvterm :where "12state_scroll.test DECRQSS on DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/decslrm-homes-cursor
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 133 and STD 070 p. 5-27 agree on home when DECOM is reset, as tested. The differing DECOM-set wording is excluded. PNG puts the star in the top-left corner. Reworded the technical title to distinguish side-margin homing from the separate DECSTBM rule in near-duplicate checks.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "12state_scroll.test SD/SU in DECSTBM+DECSLRM checks cursor home" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/decslrm-ignores-invalid-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 133 gives left < right and minimum two columns; STD 070 pp. 5-27 to 5-28 explicitly ignores reversed and equal margins. Three wrapped rows remain inside the bars. Corrected the visual description to call the bars columns, not rows.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/cup-honours-left-right-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM p. 135 describes DECOM; STD 070 CUP pp. 5-49 to 5-50, DECOM p. 5-31 and CPR p. 5-53 explicitly include the left margin. A and Z occupy opposite inside corners; readback resets DECOM.")
  :cross-suite ((:suite :esctest2 :where "cup.py test_CUP_RespectsOriginMode" :agrees t)
                (:suite :vttest :where "vt420.c tst_cursor_margins" :agrees t)
                (:suite :libvterm :where "15state_mode.test Origin mode with DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/decawm-wraps-at-right-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "STD 070 pp. 5-139 to 5-141 makes the last-column flag wrap from right to left margin. VT420 DECSLRM supplies the region. Four demo rows stay within bars; final row is the short tail. Tightened the visual description to say up to 21 characters including spaces per row, rather than 21 letters on every row.")
  :cross-suite ((:suite :esctest2 :where "decset.py test_DECSET_DECAWM_OnRespectsLeftRightMargin" :agrees t)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/cr-returns-to-left-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM p. 32 says CR returns to the left margin; STD 070 p. 5-58 supplies the column-1 exception when left of it or outside vertical margins. Three stars cover column 10 and one covers column 1.")
  :cross-suite ((:suite :esctest2 :where "cr.py test_CR_MovesToLeftMarginWhenRightOfLeftMargin, test_CR_MovesToLeftOfScreenWhenLeftOfLeftMargin" :agrees t)
                (:suite :vttest :where "vt420.c tst_other_margins" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/ind-scrolls-only-margin-box
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 133 plus STD 070 pp. 5-23 to 5-24, 5-34 and 5-210 define margin-bounded scroll. Added the underlying VT100 scroll prerequisite. PNG shows b/c/d/e/blank inside, unchanged a-e outside; M2c checks this through corrected byte-checksum readback.")
  :cross-suite ((:suite :esctest2 :where "ind.py (margin scrolling cases)" :agrees t)
                (:suite :vttest :where "vt420.c tst_IND_RI" :agrees t)
                (:suite :libvterm :where "12state_scroll.test Linefeed in DECSTBM+DECSLRM; IND/RI in DECSTBM+DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/ich-dch-stay-inside-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "STD 070 ICH p. 5-142 and DCH pp. 5-144 to 5-145 limit shifting to side margins and ignore operations outside them. Added ECMA ICH/DCH prerequisites. Demo visually matches the two expected edited lines; M2c checks them through corrected byte-checksum readback.")
  :cross-suite ((:suite :esctest2 :where "ich.py test_ICH_ScrollOffRightMarginInScrollRegion; dch.py test_DCH_RespectsMargins, test_DCH_DoesNothingOutsideLeftRightMargin" :agrees t)
                (:suite :vttest :where "vt420.c tst_ICH_DCH" :agrees t)
                (:suite :libvterm :where "13state_edit.test ICH/DCH with DECSLRM and outside DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/margins/il-dl-stay-inside-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "STD 070 IL/DL pp. 5-146 to 5-149 and scrolling pp. 5-210 to 5-211 affect only the four-margin region. Added VT102 line-edit prerequisites. Cursor-to-left-margin rule remains explicitly outside this behaviour.")
  :cross-suite ((:suite :esctest2 :where "il.py and dl.py margin-region cases" :agrees t)
                (:suite :vttest :where "vt420.c tst_IL_DL" :agrees t)
                (:suite :libvterm :where "13state_edit.test IL/DL with DECSTBM+DECSLRM" :agrees t))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/pages/np-moves-to-home-of-next-page
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM pp. 136-137 and STD 070 p. 5-77 home the cursor on the next page, unlike ECMA-48 8.3.87 which leaves its position undefined. DECXCPR supplies page evidence; added that prerequisite. No available reference has page memory, so no demo capture exists.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :not-applicable :tier 1 :historical-only "not-applicable before any byte: DECRQM says ?64 is permanently reset (4); original-hardware page coverage is a separate C8 gap, not an xterm successor.")
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420" :historical-only "dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page: unobservable (assumes dec-vt420/reports/decxcpr-reports-page, which came out unsupported); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :draft)

(verification :behaviour dec-vt420/pages/pp-moves-to-home-of-preceding-page
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 137 and STD 070 p. 5-79 home the cursor on the preceding page, unlike ECMA-48 8.3.95 which leaves its position undefined. Added DECXCPR prerequisite. No available reference has page memory, so demo text cannot be visually verified.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :not-applicable :tier 1 :historical-only "not-applicable before any byte: DECRQM says ?64 is permanently reset (4); original-hardware page coverage is a separate C8 gap, not an xterm successor.")
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420" :historical-only "dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page: unobservable (assumes dec-vt420/reports/decxcpr-reports-page, which came out unsupported); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1))
  :status :draft)

(verification :behaviour dec-vt420/rectangles/deccra-copies-rectangle
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM pp. 161-162 and STD 070 p. 5-169 support source retention and unmoved cursor. Documented the inverted top/bottom inequality in the manuals Notes bullet; parameter definitions and architecture resolve it. PNG has two identical ABCDE boxes, no dots.")
  :cross-suite ((:suite :esctest2 :where "deccra.py test_DECCRA_nonOverlappingSourceAndDest, test_DECCRA_cursorDoesNotMove" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECCRA" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "pairs/2026-12-03T001715Z-4c26/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-12-03T001715Z-4c26/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/rectangles/decfra-fills-rectangle
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM pp. 162-163 and STD 070 p. 5-170 limit Pch to 32-126 or 160-255 in GL/GR and apply current SGR. Added these qualifications; demo frame is filled with # and remains intact.")
  :cross-suite ((:suite :esctest2 :where "decfra.py test_DECFRA_basic, test_DECFRA_cursorDoesNotMove" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECFRA" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "pairs/2026-12-03T001715Z-4c26/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-12-03T001715Z-4c26/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/rectangles/decera-erases-rectangle
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM p. 164 and STD 070 p. 5-171 replace the rectangle with spaces, clear visual attributes, and preserve cursor and outside cells. PNG has a ten-column side border and blank middle.")
  :cross-suite ((:suite :esctest2 :where "decera.py test_DECERA_basic, test_DECERA_cursorDoesNotMove" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECERA" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "pairs/2026-12-03T001715Z-4c26/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-12-03T001715Z-4c26/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/rectangles/decsera-skips-protected-cells
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM pp. 165-166 and STD 070 p. 5-172 erase unprotected characters without changing protection or visual attributes. Added DECSCA protection prerequisite. PNG shows only the protected words; M2c byte-checksum readback no longer sees the erased x characters.")
  :cross-suite ((:suite :esctest2 :where "decsera.py test_DECSERA_basic, test_DECSERA_cursorDoesNotMove" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECSERA" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :unobservable :tier 1 :historical-only "every case assumption-skipped (dec-vt220/erase/decsed-skips-protected-cells refused-by-policy (DECRQCRA)); no observation, no I/O, 0 ms, so case-execution-evidence-p is false")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/rectangles/deccara-changes-attributes
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 167-169 and STD 070 pp. 5-173 to 5-174 define cumulative SGR-style changes without altering characters or current rendition. Single-row tests avoid extent ambiguity. PNG reverses only THESE ARE REVERSED.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt420.c tst_DECCARA" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "pairs/2026-12-03T001715Z-4c26/run" :max-level 5 :outcome :unobservable :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-12-03T001715Z-4c26/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/rectangles/decrara-reverses-attributes
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 169-170 and STD 070 pp. 5-175 to 5-176 define toggling selected attributes. Tests supply explicit attribute 1 or 7, avoiding the manuals default-parameter discrepancy. Row 10 is visually the inverse of row 8.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt420.c tst_DECRARA" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "pairs/2026-12-03T001715Z-4c26/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-12-03T001715Z-4c26/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/rectangles/decsace-selects-rectangle-or-stream
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM pp. 166-167 selects rectangle vs stream. STD 070 pp. 5-177 to 5-178 explicitly skips unoccupied positions in stream mode, not just xterm. Tightened description and attribution. Demo shows the left rectangle and right wrapped passage.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "vt420.c tst_DECCARA and tst_DECRARA (rectangle and stream modes)" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "pairs/2026-12-02T235127Z-e3eb/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T060347Z-aa68/run" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "pairs/2026-12-03T000816Z-a817/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "pairs/2026-12-03T001715Z-4c26/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "pairs/2026-12-01T061159Z-6058/run" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-02T235127Z-e3eb/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-12-03T000816Z-a817/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :refused-by-policy :tier 1 :superseded-by "pairs/2026-12-03T001715Z-4c26/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/reports/decrqde-reports-displayed-extent
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 271-272 and STD 070 p. 5-88 define height, width, left column, top line and page in that order, excluding the status line. Demo answer is 24;80;1;1;1.")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unsupported :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/reports/decxcpr-reports-page
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "STD 070 pp. 5-55 to 5-56 specifies question-mark prefix and three parameters, agreeing with esctest2 and observed xterm. VT420 p. 237 and VT510 omit the prefix; local ctlseqs instead omits page. Corrected citation heading and inaccurate claim of ctlseqs agreement. Registry origin/level retained with extension caveat.")
  :cross-suite ((:suite :esctest2 :where "decdsr.py test_DECDSR_DECXCPR" :agrees t)
                (:suite :vttest :where "vt320.c tst_DSR_cursor and show_ExtendedCursorPosition (three-parameter report)" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unsupported :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/reports/da3-reports-unit-id
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :confirmed
                 :notes "VT420 RM pp. 233-234 and VT510 DA3 specify factory unit id as site pair plus three terminal-id pairs. Registry home is VT420. M2c tests enforce DCS framing and exactly eight hexadecimal payload digits with (:hex 8).")
  :cross-suite ((:suite :esctest2 :where "No direct matching assertion found in the inspected suite" :agrees :not-covered)
                (:suite :vttest :where "reports.c tst_DA_3 (requires eight hex digits, now also enforced by our automated assertion)" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1))
  :status :verified-provisional)

(verification :behaviour dec-vt420/scroll/decfi-scrolls-left-at-right-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM pp. 177-178 has conflicting margin wording; STD 070 pp. 5-37 to 5-38 and esctest2 resolve forward movement vs side-margin scrolling. Added explicit note. PNG starts at 3 with three trailing blanks; M2c checks the shifted text through corrected byte-checksum readback.")
  :cross-suite ((:suite :esctest2 :where "decfi.py test_DECFI_Basic, test_DECFI_Scrolls" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECFI" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt420/scroll/decbi-scrolls-right-at-left-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol / V6" :result :tightened
                 :notes "VT420 RM p. 177 has conflicting margin wording; STD 070 p. 5-39 and esctest2 resolve backward movement vs side-margin scrolling. Added explicit note. PNG has three leading blanks and text 0-H; M2c checks the shifted text through corrected byte-checksum readback.")
  :cross-suite ((:suite :esctest2 :where "decbi.py test_DECBI_Basic, test_DECBI_Scrolls" :agrees t)
                (:suite :vttest :where "vt420.c tst_DECBI" :agrees t)
                (:suite :libvterm :where "No direct matching assertion found in the inspected suite" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T220017Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T220109Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt100/reports/da1-vt100-parameters
  :source-audit (:date "2026-11-16" :agent "M2c final-run review" :result :confirmed
                 :notes "VT420 RM Chapter 12 p. 230 gives native architectural class 64; the preceding table also permits alias classes 62/63. STD 070 Chapter 4 pp. 17-18 identifies the service class by its highest level. The new override tests native identity, not a VT320's inherited 63.")
  :cross-suite ()
  :reference ((:subject :xterm-420 :run "run-2026-11-16T010511Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T042740Z-865a/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T042740Z-865a/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Fresh full native run. No new cross-suite assertion or firmware evidence is claimed.")

(verification :behaviour dec-vt320/level/da1-keeps-level-three-after-decscl
  :source-audit (:date "2026-11-16" :agent "M2c final-run review" :result :tightened
                 :notes "Override expects native VT420 identity 64. STD 070 Chapter 4 p. 18 explicitly separates reported maximum level from current DECSCL operation. VT420 RM p. 229 instead describes Psc using current operation; both readings are retained in the override notes. The fixed expectation follows STD 070, not the probed answer.")
  :cross-suite ()
  :reference ((:subject :xterm-420 :run "run-2026-11-16T010511Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T042740Z-865a/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T042740Z-865a/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Fresh native run passes all three cases. Wording disagreement remains unresolved by real VT420 hardware; stand-in evidence only.")

(verification :behaviour dec-vt420/keyboard/decbkm-selects-backarrow-byte
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT420 RM pp.188-189 specifies mode 67 set=BS and reset=DEL. The reset mnemonic typo does not change the wire parameter. Checklist mode table names VT340/VT420, while keyboard table names VT420; no broad VT3xx heading establishes VT320 support. Keep Level-4 home pending VT340-specific audit.")
  :cross-suite ((:suite :xterm-doc :where "ctlseqs DECBKM mode 67, VT340/VT420; set backspace/reset delete" :agrees t))
  :reference ((:subject :xterm-420 :run "references/2026-11-16T173550Z-7154/dec-vt420_keyboard_decbkm-selects-backarrow-byte_scored" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "references/2026-11-16T173615Z-4e53/dec-vt420_keyboard_decbkm-selects-backarrow-byte_demo" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T173314Z-0951/v7-ghostty-vt420" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1))
  :status :draft
  :notes "Both xterm and library pass exact bytes 8 and 127; inspected xterm Expected/Observed rows agree. At most verified-provisional, not Q1 verified. Retain draft pending M3c import of complete paired generations and sidecar freshness.")
