(verification :behaviour dec-vt102/edit/dch-clamps-at-line-end
  :source-audit (:date "2026-11-15" :agent "V3" :result :confirmed
                 :notes "STD 070 p. 5-145 algorithm: if column + n > margin then n = margin - column + 1, and n EMPTY_CHARACTERs are written at the margin end. VT102 UG 5.5.2.21 and VT220 RM 4.11 describe DCH without the oversized case; their citations now say they cover the base effect only. ECMA-48 8.3.26 leaves it open. Origin dec-vt102 and level 1 agree with the registry (DCH L1, first present on vt102).")
  :cross-suite ((:suite :esctest2 :where "tests/dch.py test_DCH_DeleteAllWithMargins (DCH 99 inside DECSLRM blanks only to the right margin)" :agrees t)
                (:suite :vttest :where "main.c tst_insdel (DCH of sw-2 characters, staggered deletes; no oversized count)" :agrees :not-covered)
                (:suite :libvterm :where "t/13state_edit.test !DCH (counts of 1 and 3 only)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: capped xterm-102 remains unobservable and ghostty-vt passes. The uncapped xterm-420 observer also passes via calibrated csBYTE checksum readback; stand-in evidence remains provisional.")

(verification :behaviour dec-vt102/edit/dch-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "V3" :result :tightened
                 :notes "STD 070 p. 5-144 Note 4 states it outright. VT102 UG 5.5.2.21 only implies it. The ctlseqs citation (CSI Ps P) was removed: the entry names DCH and says nothing about the cursor.")
  :cross-suite ((:suite :libvterm :where "t/13state_edit.test !DCH (?cursor = 0,1 after CSI P and CSI 3 P)" :agrees t)
                (:suite :esctest2 :where "tests/dch.py (content assertions only)" :agrees :not-covered)
                (:suite :vttest :where "main.c tst_insdel (visual only)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt102/edit/dch-il-dl-zero-means-one
  :source-audit (:date "2026-11-15" :agent "V3" :result :tightened
                 :notes "STD 070 states 'a parameter value of zero or one causes a single …' for DCH (p. 5-144), IL (p. 5-146) and DL (p. 5-148), and every algorithm has 'if (parv[0] == 0) n = 1'. VT220 RM 4.11 note confirmed. VT102 UG 5.5.2.6 note confirmed (generic Pn note; its editing section is silent). Origin changed from dec-vt102 to ecma-48 (1st-edition zero-as-default rule, ECMA-48 5th ed. F.4.2 ZDM note 1), the same origin dec-vt100/cursor/cup-zero-parameter-means-one uses; the ECMA-48 citation was added. Level 1 agrees with the registry.")
  :cross-suite ((:suite :esctest2 :where "tests/dch.py, il.py, dl.py (default and explicit non-zero counts only)" :agrees :not-covered)
                (:suite :vttest :where "main.c tst_insdel (no zero parameter)" :agrees :not-covered)
                (:suite :libvterm :where "t/13state_edit.test (no zero parameter)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :draft
  :notes "M2c-1: capped xterm-102 is unobservable, ghostty-vt fails explicit zero, and the uncapped xterm-420 checksum observer passes all cases. The latter is not a planned reference for dec-vt102, so a lone observer pass does not qualify for promotion; retained draft.")

(verification :behaviour dec-vt102/edit/il-dl-move-cursor-to-column-one
  :source-audit (:date "2026-11-15" :agent "V3" :result :contradicted
                 :notes "For the rule: STD 070 IL and DL Note 2 ('The Active Position is set to the Left Margin in the active line') and both algorithms (active_position.column = left_margin), VT220 RM 4.11 table ('The cursor is reset to the first column'), ECMA-48 8.3.67/8.3.32 ('moved to the line home position'). Against: VT102 UG 5.5.2.21 introduction, 'The cursor position does not change when inserting or deleting lines' — the home standard's own document, repeated in the VT220 RM 4.11 introduction. The :where strings now quote the deciding sentences. Origin (:disputed :dec-vt102 :dec-vt220) kept.")
  :cross-suite ((:suite :libvterm :where "t/13state_edit.test !IL (?cursor = 1,1 after CSI L from column 2, with a comment that ECMA-48 says line home but xterm and xfce4-terminal do not move the cursor)" :agrees nil
                 :notes "libvterm asserts the opposite rule. Its comment about xterm is out of date: xterm 412 util.c InsertLine/DeleteLine call set_cur_col(ScrnLeftMargin) and the xterm-102 stand-in passes.")
                (:suite :esctest2 :where "tests/il.py, dl.py (content assertions only, no cursor check)" :agrees :not-covered)
                (:suite :vttest :where "main.c tst_insdel accordion (cursor not reported)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :draft
  :notes "M2c-1: kept :draft because the source audit is :contradicted; record-supported-status returns :draft before considering cross-suite disagreements. This is no longer a runnable-status workaround: :disputed now runs under --include-draft. The VT102 home manual and the competing STD 070 / VT220 table readings are retained explicitly in the behaviour notes. Both emulators follow STD 070, but no VT102 firmware evidence settles the contradiction. A disputed status would differ from the current supported-status result; no source audit was relabelled merely to obtain it.")

(verification :behaviour dec-vt102/edit/il-stays-inside-scrolling-region
  :source-audit (:date "2026-11-15" :agent "V3" :result :confirmed
                 :notes "VT102 UG 5.5.2.21 IL: lines moved past the bottom margin are lost. STD 070 p. 5-147 algorithm: n clamped to bottom_margin - line + 1, scroll_down over the scroll area. VT220 RM 4.11 IL: lesser number inserted, lines within the scrolling region move down. Notes extended with the VT220 wording.")
  :cross-suite ((:suite :esctest2 :where "tests/il.py test_IL_RespectsScrollRegion, test_IL_RespectsScrollRegion_Over" :agrees t)
                (:suite :vttest :where "main.c tst_insdel screen accordion (IL/DL inside DECSTBM 2..max-1 leave the top and bottom rows)" :agrees t)
                (:suite :libvterm :where "t/13state_edit.test !IL with DECSTBM (scrollrect 4..15 only)" :agrees t))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: the capped stand-in remains unobservable, ghostty-vt and the uncapped xterm-420 checksum observer pass; xterm-102 picture checked (rows 12-13 blank, rows 14-15 carry the moved lines, row 16 unmoved).")

(verification :behaviour dec-vt102/edit/dl-stays-inside-scrolling-region
  :source-audit (:date "2026-11-15" :agent "V3" :result :tightened
                 :notes "VT102 UG 5.5.2.21 DL says the blank lines are added 'to bottom of screen' (not 'bottom margin'); the VT220 RM says bottom of the scrolling region and STD 070's algorithm scrolls up only the scroll area with the count clamped. Notes now record the UG's wording precisely.")
  :cross-suite ((:suite :esctest2 :where "tests/dl.py test_DL_InScrollRegion, test_DL_DeleteMoreThanVisible" :agrees t)
                (:suite :vttest :where "main.c tst_insdel screen accordion" :agrees t)
                (:suite :libvterm :where "t/13state_edit.test !DL with DECSTBM (scrollrect 4..15 only)" :agrees t))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: the capped stand-in remains unobservable, ghostty-vt and the uncapped xterm-420 checksum observer pass; xterm-102 picture checked (rows 12-13 carry the moved lines, rows 14-15 blank, row 16 unmoved).")

(verification :behaviour dec-vt102/edit/il-dl-ignored-outside-scrolling-region
  :source-audit (:date "2026-11-15" :agent "V3" :result :confirmed
                 :notes "VT102 UG 5.5.2.21 IL and DL: 'This sequence is ignored when cursor is outside scrolling region.' STD 070 IL/DL descriptions and algorithms (the whole body is inside the scroll-area test, so the column is untouched too). VT220 RM 4.11 IL and DL: same sentence.")
  :cross-suite ((:suite :esctest2 :where "tests/il.py test_IL_AboveScrollRegion; tests/dl.py test_DL_OutsideScrollRegion" :agrees t)
                (:suite :libvterm :where "t/13state_edit.test !IL outside DECSTBM, !DL outside DECSTBM (nothing happens)" :agrees t)
                (:suite :vttest :where "main.c tst_insdel (cursor is always inside the region)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "On the stand-in only the cursor half is observed (the grid clauses are skipped at Level 1); the content half is ghostty-vt's pass and the xterm-102 picture.")

(verification :behaviour dec-vt102/edit/irm-drops-characters-past-right-edge
  :source-audit (:date "2026-11-15" :agent "V3" :result :confirmed
                 :notes "VT102 UG 5.5.2.22 IRM set: 'Characters moved past the right margin are lost.' STD 070 p. 5-139 Note 1 (continued p. 5-140): data shifted past the right margin or the last column is lost. VT220 RM 4.6.4: same sentence as the UG. ECMA-48 7.2.10 says only that the character is inserted.")
  :cross-suite ((:suite :esctest2 :where "tests/sm.py test_SM_IRM_DoesNotWrapUnlessCursorAtMargin (the pushed-out character does not appear on the next line)" :agrees t)
                (:suite :libvterm :where "t/15state_mode.test !Insert/Replace Mode (moverect 0..79 -> 1..80; column 80 is dropped)" :agrees t)
                (:suite :vttest :where "main.c tst_insdel insert-mode line (fills exactly to the last column; no overflow)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: the capped stand-in remains unobservable, ghostty-vt and the uncapped xterm-420 checksum observer pass; xterm-102 picture checked (row 7 ends 1234ABCD, row 8 intact, no EFGH anywhere).")

(verification :behaviour dec-vt102/edit/irm-cursor-advances-as-in-replace
  :source-audit (:date "2026-11-15" :agent "V3" :result :tightened
                 :notes "STD 070 INSERT OR REPLACE GRAPHIC CHARACTER p. 5-139 (advance) and algorithm p. 5-141 (one advance/Last Column Flag path after the optional shift). The Appendix D citation was corrected to 'D.6 Auto Wrap Mode, D.6.1 Description, p. D-13'. VT102 UG 5.5.2.22 describes insert mode but does not state the cursor rule; the notes now say so.")
  :cross-suite ((:suite :esctest2 :where "tests/sm.py test_SM_IRM_DoesNotWrapUnlessCursorAtMargin (YZ written at the last column in insert mode wraps Z to the next line)" :agrees t)
                (:suite :vttest :where "main.c tst_insdel insert-mode line (stars written one after another in insert mode form A***…***B)" :agrees t)
                (:suite :libvterm :where "t/15state_mode.test !Insert/Replace Mode (putglyph positions advance after each inserted character)" :agrees t))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional)

(verification :behaviour dec-vt102/reset/ris-resets-insert-mode
  :source-audit (:date "2026-11-15" :agent "V3" :result :tightened
                 :notes "VT102 UG 5.5.2.27: RIS uses the SET-UP selections in user memory; Table 5-4 (5.5.2.1): insertion-replacement mode is changeable from the computer (IRM) and not from the keyboard in SET-UP. STD 070 D.2 p. D-8 algorithm: INSERT_REPLACEMENT_MODE := REPLACE; p. D-5 Note 2 lists it among state some implementations let the user store (not the VT102). The VT220 RM 4.18.2 citation was removed: it does not mention insert mode. :you-should-see corrected ('then this explanation was drawn'; it is drawn once, after the reset).")
  :cross-suite ((:suite :esctest2 :where "tests/ris.py (screen, cursor, tabs, DECCOLM, DECOM, margins; not IRM)" :agrees :not-covered)
                (:suite :vttest :where "reset.c (no IRM check)" :agrees :not-covered)
                (:suite :libvterm :where "t/27state_reset.test (no IRM check)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Grid or DECRQM only; at Level 1 the stand-in has neither, ghostty-vt passes on the grid, xterm-102 picture checked (row 8 reads HELLO <- …, no X left).")

(verification :behaviour dec-vt100/reports/da1-vt100-parameters
  :source-audit (:date "2026-11-15" :agent "V3" :result :confirmed
                 :notes "VT102 UG 5.5.2.26 Device Attributes (DA): the VT102 answers ESC [ ? 6 c. ctlseqs CSI Ps c: '-> CSI ? 6 c (VT102)' for decTerminalID 102.")
  :cross-suite ((:suite :vttest :where "reports.c tst_DA attributes table ('?6c' = VT102; it also lists '?2c' as VT102 and '?1;2c' as 'could be a VT102')" :agrees t)
                (:suite :esctest2 :where "tests/da.py (accepts whatever the terminal under test claims)" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test !DA (libvterm's own answer)" :agrees :not-covered))
  :reference ((:subject :xterm-102 :run "run-2026-11-15T221101Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221131Z" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221107Z" :outcome :fail :tier 1))
  :status :verified-provisional
  :notes "Record for the dec-vt102 override of the M0 behaviour (§5.5): stand-in pass only, so :verified-provisional. ghostty-vt answers a VT220-class DA1 and so fails the VT102 identity it claims; that is the subject's choice, not a doubt about the rule.")
