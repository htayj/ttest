(verification :behaviour dec-vt100/charset/special-graphics-draws-lines
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked SCS selection and the documented character-set mapping; checksum bytes alone are not treated as glyph evidence. Citation: Chapter 3, 3.1, Table 3-9 Special Graphics Characters")
  :cross-suite ((:suite :vttest :where "charsets.c tst_vt100_charsets (ASCII, UK, DEC graphics selected as G0/G1)" :agrees t)
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/charset/scs-uk-set-shows-pound
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked SCS selection and the documented character-set mapping; checksum bytes alone are not treated as glyph evidence. Citation: Chapter 3, 3.3.3, SCS (ESC ( A: United Kingdom Set)")
  :cross-suite ((:suite :vttest :where "charsets.c tst_vt100_charsets (ASCII, UK, DEC graphics selected as G0/G1)" :agrees t)
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-2026-11-16T011123Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-16T010750Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T011128Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "Final-run review: the demo now requires glyph-grid readback, just like the pound test. The former checksum failure compared a stored character code rather than glyph appearance. Fresh reference runs agree with the observation limit; the simulator screenshot visibly shows Price: £5, but visual review is not an automated grid pass.")

(verification :behaviour dec-vt100/cursor/cup-clamps-to-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Appendix D, ANSI Code Extension Techniques, Error Recovery, p. D-7 (a request to move the cursor beyond the right margin leaves it at the right margin)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: CUP cursor coordinates and bounds" :agrees t)
                (:suite :esctest2 :where "esctest/tests/cup.py test_CUP_OutOfBoundsParams" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cup-zero-parameter-means-one
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUP (a value of 0 or 1 moves to the first line or column)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: zero-valued cursor addressing" :agrees t)
                (:suite :esctest2 :where "esctest/tests/cup.py test_CUP_ZeroIsTreatedAsOne" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cup-honours-origin-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUP and DECOM")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cup.py test_CUP_RespectsOriginMode" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cuu-stops-at-top-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUU (the cursor stops at the top margin)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: cursor up" :agrees t)
                (:suite :esctest2 :where "esctest/tests/cuu.py test_CUU_StopsAtTopLineWhenBegunAboveScrollRegion and test_CUU_StopsAtTopMarginInScrollRegion" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cud-stops-at-bottom-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUD (the cursor stops at the bottom margin)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: cursor down" :agrees t)
                (:suite :esctest2 :where "esctest/tests/cud.py test_CUD_StopsAtBottomLineWhenBegunBelowScrollRegion and test_CUD_StopsAtBottomMarginInScrollRegion" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cuf-stops-at-right-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUF (the cursor stops at the right margin)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: cursor forward" :agrees t)
                (:suite :esctest2 :where "esctest/tests/cuf.py test_CUF_StopsAtRightSide" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cub-stops-at-left-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUB (the cursor stops at the left margin)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: cursor backward" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cursor-moves-treat-zero-as-one
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, CUU, CUD, CUF and CUB (a parameter of zero or one moves one position)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: zero-valued A/B/C/D move once" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/cursor-moves-never-scroll
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 5, CURSOR DOWN (CUD), note 3 (no scrolling)")
  :cross-suite ((:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/bs-stops-at-left-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.1, Table 3-10 Control Characters, BS (no action at the left margin)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: Backspace bounded by lefthand edge" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/vt-and-ff-act-as-line-feed
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.1, Table 3-10 Control Characters, VT and FF (interpreted as LF)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/vt.py test_VT_Basic (VT side)" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/decsc-saves-cursor-position
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, DECSC and DECRC (cursor position saved and restored)")
  :cross-suite ((:suite :libvterm :where "t/22state_save.test: Save/restore using DECSC/DECRC" :agrees t)
                (:suite :esctest2 :where "esctest/tests/save_restore_cursor.py test_SaveRestoreCursor_Basic, inherited by decrc.py" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/decsc-saves-graphic-rendition
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, DECSC and DECRC (graphic rendition saved and restored)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/save_restore_cursor.py introductory limitations" :agrees :not-covered :notes "The introductory prose is not an executable assertion of saved graphic rendition or saved designation.")
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/decsc-saves-character-set
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.3, DECSC and DECRC (character set saved and restored)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/save_restore_cursor.py introductory limitations" :agrees :not-covered :notes "The introductory prose is not an executable assertion of saved graphic rendition or saved designation.")
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/cursor/decsc-saves-origin-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 5, 5.5.2.6 Cursor Positioning, Save Cursor (DECSC) and Restore Cursor (DECRC) (origin mode selection saved and restored)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/save_restore_cursor.py test_SaveRestoreCursor_ResetsOriginMode" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/erase/ed-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented erase extent and cursor invariance; the DEC cursor-side rules are separate from ECMA-48 content rules. Citation: Chapter 3, 3.3.3, ED")
  :cross-suite ((:suite :libvterm :where "t/13state_edit.test: ED 0 and ED 1 leave cursor at 1,1 in zero-based coordinates" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/erase/ed-two-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented erase extent and cursor invariance; the DEC cursor-side rules are separate from ECMA-48 content rules. Citation: Chapter 3, 3.3.3, ED (parameter 2: all lines are erased, changed to single-width, and the cursor does not move)")
  :cross-suite ((:suite :libvterm :where "t/13state_edit.test: ED 2 leaves cursor at 1,1 in zero-based coordinates" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/erase/el-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the documented erase extent and cursor invariance; the DEC cursor-side rules are separate from ECMA-48 content rules. Citation: Chapter 3, 3.3.3, EL")
  :cross-suite ((:suite :libvterm :where "t/13state_edit.test: EL 0, EL 1 and EL 2 preserve cursor" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/lines/decdwl-halves-line-width
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented halving of usable line width and ED restoration of single-width lines; these scored cases do not certify pixel shapes. Citation: Chapter 3, 3.3.3, DECDWL (the use of double-width characters reduces the number of characters per line by half; the cursor moves to the right margin if it would be beyond it)")
  :cross-suite ((:suite :libvterm :where "t/28state_dbl_wh.test: Double Width, Single Height wraps after column 40" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :fail :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/lines/decdhl-halves-line-width
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented halving of usable line width and ED restoration of single-width lines; these scored cases do not certify pixel shapes. Citation: Chapter 3, 3.3.3, DECDHL (double-height double-width line; the use of double-width characters reduces the number of characters per line by half)")
  :cross-suite ((:suite :libvterm :where "t/28state_dbl_wh.test: Double Height uses double-width rendition" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :fail :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/lines/erase-restores-single-width
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented halving of usable line width and ED restoration of single-width lines; these scored cases do not certify pixel shapes. Citation: Chapter 3, 3.3.3, ED (any complete line erased by this sequence will return that line to single width mode)")
  :cross-suite ((:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/modes/deccolm-selects-column-count
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented set/reset effect; readback availability is not evidence that a Level 1 reference supports later reporting protocols. Citation: Chapter 3, 3.3.3, DECCOLM (set: 132 columns; reset: 80 columns)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decset.py test_DECSET_DECCOLM" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/modes/deccolm-clears-screen-and-homes
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented set/reset effect; readback availability is not evidence that a Level 1 reference supports later reporting protocols. Citation: Chapter 5, 5.5.2.7 Columns Per Line, note (the screen is erased and the scrolling region set to the full screen)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decset.py test_DECSET_DECCOLM" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. Promoted to verified-provisional: uncapped xterm-420 passes at tier 2 with c132 enabled, while ghostty-vt is unobservable; firmware cannot check the erased content.")

(verification :behaviour dec-vt100/modes/lnm-applies-to-vt-and-ff
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented set/reset effect; readback availability is not evidence that a Level 1 reference supports later reporting protocols. Citation: Chapter 5, 5.5.2.10 Linefeed/New Line, Table 5-8 (LF, FF, VT: cursor moves to the left margin of the next line)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/sm.py test_SM_LNM and doLinefeedModeTest" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. Qualified the attribution: ECMA-48 fifth-edition Annex F.5.2 removes the historical LF/NL interpretation. This is the DEC-specific LNM consequence for VT and FF; its test steps are unchanged.")

(verification :behaviour dec-vt100/modes/decscnm-is-a-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented set/reset effect; readback availability is not evidence that a Level 1 reference supports later reporting protocols. Citation: Chapter 3, 3.3.3, DECSCNM")
  :cross-suite ((:suite :libvterm :where "t/64screen_pen.test: DECSCNM xors reverse for entire screen; DECRQM ?5 returns set/reset" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/modes/decanm-reset-enters-vt52-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented set/reset effect; readback availability is not evidence that a Level 1 reference supports later reporting protocols. Citation: Chapter 3, 3.3.3, DECANM (reset: only VT52-compatible sequences are interpreted)")
  :cross-suite ((:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/reports/cpr-honours-origin-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the request and reply structure and the documented meaning of parameters; strict VT100 DA permits only the no-option and AVO cases by catalog scope. Citation: Chapter 3, 3.3.3, CPR and DECOM")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cup.py test_CUP_RespectsOriginMode (relative CPR expectation with DECOM set; includes Level 4 horizontal margins)" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/reports/da1-vt100-parameters
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the request and reply structure and the documented meaning of parameters; strict VT100 DA permits only the no-option and AVO cases by catalog scope. Citation: Chapter 3, 3.3.3, DA (option table)")
  :cross-suite ((:suite :libvterm :where "t/26state_query.test: DA gives ?1;2c" :agrees t)
                (:suite :vttest :where "reports.c VT100 primary-DA option table" :agrees :resolved :notes "The suite recognizes additional STP/GPO option codes; this catalog explicitly scopes dec-vt100 to no options or AVO.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-2026-11-16T011123Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-16T010750Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T011128Z" :max-level 1 :outcome :not-applicable :tier 1))
  :status :verified
  :notes "Final-run review: fixed expectations remain unchanged. Explicitly configured non-VT100 identities are inapplicable to the native VT100 assertion, rather than failures of compatibility. The fresh firmware reference still passes; the unconfigured ghostty cross-check retains the strict mismatch.")

(verification :behaviour dec-vt100/reports/decreqtparm-reply-shape
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the request and reply structure and the documented meaning of parameters; strict VT100 DA permits only the no-option and AVO cases by catalog scope. Citation: Chapter 3, 3.3.3, DECREQTPARM and DECREPTPARM (parameter table)")
  :cross-suite ((:suite :vttest :where "reports.c tst_DECREQTPARM: argument 0 begins 2; argument 1 begins 3; remaining report fields match" :agrees t)
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unsupported :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unsupported :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unsupported :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/reset/ris-resets-margins-and-origin-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked RIS power-up semantics and its locally stored-state exception, or DECALN screen pattern and documented state resets. Citation: Chapter 5, 5.5.2.4 Scrolling Region and 5.5.2.5 Origin, notes (on power-up or Reset the scrolling region is the full screen and origin mode resets)")
  :cross-suite ((:suite :libvterm :where "t/27state_reset.test: RIS homes cursor; RIS cancels scrolling region; RIS erases screen" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. RIS uses runner resynchronization without behaviour padding. Earlier firmware retries passed the margin check but reported (1,2) or (1,3) for home and (1,2) in the demo instead of (1,1); one demo picture showed only Wait. Failed demos were refused by the importer, not published as exemplars.")

(verification :behaviour dec-vt100/reset/decaln-fills-screen-with-e
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked RIS power-up semantics and its locally stored-state exception, or DECALN screen pattern and documented state resets. Citation: Chapter 3, 3.3.3, DECALN (fills the entire screen area with uppercase Es)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decaln.py test_DECALN_FillsScreen and test_DECALN_MovesCursorHome" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/reset/decaln-resets-margins-and-origin-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked RIS power-up semantics and its locally stored-state exception, or DECALN screen pattern and documented state resets. Citation: Appendix D, D.8 Screen Alignment (DECALN), State Affected and Algorithm, pp. D-19 to D-20 (origin mode absolute, top margin 1, bottom margin the last line)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decaln.py test_DECALN_ClearsMargins (margin side)" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/decstbm-homes-cursor
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, DECSTBM (the cursor is placed in the home position)")
  :cross-suite ((:suite :libvterm :where "t/12state_scroll.test: Linefeed in DECSTBM starts at the origin" :agrees t)
                (:suite :esctest2 :where "esctest/tests/decstbm.py test_DECSTBM_MovsCursorToOrigin" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/decstbm-rejects-single-line-region
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, DECSTBM (the minimum region is two lines; the top margin must be less than the bottom margin)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decstbm.py test_DECSTBM_TopBelowBottom" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/decstbm-defaults-to-full-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, DECSTBM (default is the entire screen)")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decstbm.py test_DECSTBM_DefaultRestores" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/ind-moves-down-one-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, IND")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: Index" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/ind-stays-on-bottom-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, IND and NEL (at the bottom margin a scroll up is performed)")
  :cross-suite ((:suite :libvterm :where "t/12state_scroll.test: Linefeed in DECSTBM" :agrees t)
                (:suite :esctest2 :where "esctest/tests/decstbm.py test_DECSTBM_ScrollsOnNewline" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/ind-scrolls-only-the-region
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, DECSTBM (the margins define the scrolling region) and IND")
  :cross-suite ((:suite :libvterm :where "t/12state_scroll.test: Linefeed in DECSTBM" :agrees t)
                (:suite :esctest2 :where "esctest/tests/decstbm.py test_DECSTBM_ScrollsOnNewline and test_DECSTBM_NewlineBelowRegion" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/ri-stays-on-top-margin
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, RI (at the top margin a scroll down is performed)")
  :cross-suite ((:suite :libvterm :where "t/12state_scroll.test: Index in DECSTBM" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/ri-scrolls-only-the-region
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.3, RI and DECSTBM")
  :cross-suite ((:suite :libvterm :where "t/12state_scroll.test: Index in DECSTBM" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/scroll/index-outside-region-never-scrolls
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 5, LINE FEED (LF), note 2 (below the bottom margin: no scrolling, stops at the bottom line)")
  :cross-suite ((:suite :libvterm :where "t/12state_scroll.test: Linefeed outside DECSTBM; Reverse Index in DECSTBM" :agrees t)
                (:suite :esctest2 :where "esctest/tests/ind.py test_IND_StopsAtBottomLineWhenBegunBelowScrollRegion; ri.py test_RI_StopsAtTopLineWhenBegunAboveScrollRegion" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/sgr/sgr-attributes-combine
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the SGR selection/combination or empty-rendition erase rule; the base VT100 lacks AVO and the score needs an attribute-capable route. Citation: Chapter 3, 3.3.3, SGR (all following characters are rendered according to the parameters until the next SGR)")
  :cross-suite ((:suite :libvterm :where "t/64screen_pen.test: Bold then Italic then Underline retain previously selected attributes (partial combination coverage)" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :error :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/sgr/sgr-persists-across-cursor-moves
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the SGR selection/combination or empty-rendition erase rule; the base VT100 lacks AVO and the score needs an attribute-capable route. Citation: Chapter 3, 3.3.3, SGR (all following characters are rendered according to the parameters until the next occurrence of SGR)")
  :cross-suite ((:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :error :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/sgr/erase-leaves-cells-unattributed
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the SGR selection/combination or empty-rendition erase rule; the base VT100 lacks AVO and the score needs an attribute-capable route. Citation: Chapter 5, ERASE IN DISPLAY (ED), Description (erased positions get the empty character, the empty rendition and the empty character attribute)")
  :cross-suite ((:suite :libvterm :where "t/64screen_pen.test: EL sets only colours to end of line, not other attrs (EL side; colours are outside this rule)" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :error :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 2)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :refused-by-policy :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/tabs/ht-stops-at-last-column
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked HT stopping at the right margin and the explicit VT102 note that HT never moves to the following line. Citation: Chapter 3, 3.3.1, Table 3-10 Control Characters, HT (to the right margin if no further tab stops)")
  :cross-suite ((:suite :libvterm :where "t/11state_movecursor.test: HT bounded by righthand edge" :agrees t)
                (:suite :esctest2 :where "esctest/tests/decset.py test_DECSET_DECAWM_TabDoesNotWrapAround" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/wrap/decawm-pending-wrap
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked STD 070 D.6.1 last-column flag semantics, the reset-control list, and the VT100/VT102 autowrap descriptions. Citation: Chapter 3, 3.3.3, DECAWM")
  :cross-suite ((:suite :libvterm :where "t/20state_wrapping.test: 80th Column Phantom; Line Wraparound" :agrees t)
                (:suite :esctest2 :where "esctest/tests/decset.py test_DECSET_DECAWM_CursorAtRightMargin" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked STD 070 D.6.1 last-column flag semantics, the reset-control list, and the VT100/VT102 autowrap descriptions. Citation: Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag): reset by controls that move the cursor from the end of the line, including CR, CUB and CUP")
  :cross-suite ((:suite :libvterm :where "t/20state_wrapping.test: phantom cancelled by explicit cursor move" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/wrap/pending-wrap-survives-sgr
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked STD 070 D.6.1 last-column flag semantics, the reset-control list, and the VT100/VT102 autowrap descriptions. Citation: Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag): controls that reset the flag")
  :cross-suite ((:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :esctest2 :where "esctest/tests cursor, erase, DECSET, DECSTBM, save/restore and reset modules" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite.")
                (:suite :libvterm :where "t/11state_movecursor, 12state_scroll, 13state_edit, 14state_encoding, 20state_wrapping, 22state_save, 26state_query, 27state_reset, 28state_dbl_wh and 30state_pen" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/wrap/decawm-reset-overwrites-last-column
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked STD 070 D.6.1 last-column flag semantics, the reset-control list, and the VT100/VT102 autowrap descriptions. Citation: Chapter 3, 3.3.3, DECAWM (reset: characters received at the right margin replace the previous character)")
  :cross-suite ((:suite :libvterm :where "t/20state_wrapping.test: DEC Auto Wrap Mode" :agrees t)
                (:suite :esctest2 :where "esctest/tests/decset.py test_DECSET_DECAWM" :agrees t)
                (:suite :vttest :where "main.c tst_movements/tst_screen, charsets.c, vt52.c and reports.c" :agrees :not-covered :notes "No matching independent assertion identified in the inspected sections; this is not a claim of exhaustive absence from the entire suite."))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1))
  :status :verified
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour dec-vt100/keyboard/decckm-selects-cursor-encoding
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :tightened
                 :notes "VT100 UG Chapter 3 DECCKM and Tables 3-6 through 3-8: ANSI mode plus application keypad are prerequisites; reset uses CSI and set uses SS3 for the four arrows. Both prerequisites and all four actual keys are present. Corrected Expected labels to match the independently captured escaped-byte formatter, without changing byte expectations.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test, cursor keys in reset/application modes; independently read, not copied" :agrees t))
  :reference ((:subject :xterm-102 :run "references/2026-11-16T172548Z-ee90/dec-vt100_keyboard_decckm-selects-cursor-encoding_scored" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "references/2026-11-16T172614Z-2895/dec-vt100_keyboard_decckm-selects-cursor-encoding_demo" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T173255Z-582f/v7-ghostty-vt100" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1))
  :status :draft
  :notes "Xterm and library bytes agree. Provisional eligibility only: no admitted firmware keyboard route; retain draft until complete paired generations are imported through M3c's existing freshness work.")

(verification :behaviour dec-vt100/keyboard/deckpam-selects-application-keypad
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT100 UG Chapter 3 DECKPAM and ANSI keypad table specify ESC O q for keypad 1 and ESC O M for keypad Enter. Actual keypad identities are used; LNM is reset.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test, numeric/application KP0 examples confirm the encoding family, not this exact KP1/Enter pair" :agrees t))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T173255Z-582f/v7-ghostty-vt100" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1))
  :status :draft
  :notes "Xterm acquisition aborts at cleanup with MASK 16 despite no held keys. No failed-generation shard is a reference run. Library returns 49 instead of ESC O q with its default mode-1035 preference. Keep oracle and draft; adapter/library configuration proposals are separate.")

(verification :behaviour dec-vt100/keyboard/deckpnm-restores-numeric-keypad
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT100 UG Chapter 3 DECKPNM and ANSI keypad table specify numeric keypad characters; VT102 UG Chapter 5 keypad note makes keypad Enter follow LNM. The fixture selects application first, then numeric, and resets LNM to require CR.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test, DECKPNM KP0 and Enter linefeed/newline-mode examples; exact KP1 is independently sourced" :agrees t))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T173255Z-582f/v7-ghostty-vt100" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1))
  :status :draft
  :notes "Library passes. Xterm cleanup independently rejects MASK 16 after keypad injection; no complete positive xterm generation or admitted firmware route, so retain draft.")

(verification :behaviour dec-vt100/rendering/decscnm-reverses-screen
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT100 UG Chapter 3 DECSCNM explicitly exchanges the default light characters/dark screen with dark characters/light screen. The authored target covers the whole 24-by-80 page, not only a mode bit.")
  :cross-suite ((:suite :xterm-doc :where "ctlseqs DECSET/DECRST mode 5, reverse/normal video" :agrees t))
  :reference ((:subject :xterm-102 :run "references/2026-11-16T172741Z-3cca/dec-vt100_rendering_decscnm-reverses-screen_scored" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-102 :run "references/2026-11-16T172805Z-c15d/dec-vt100_rendering_decscnm-reverses-screen_demo" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty-vt :run "references/2026-11-16T173255Z-582f/v7-ghostty-vt100" :outcome :visual-unconfirmed :tier 4 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Pixel-only diagnostic. Inspected xterm image has dark NORMAL COLOURS on a light whole-page background. No approved baseline or firmware appearance proof; library raster observer unavailable. Keep draft.")

(verification :behaviour dec-vt100/rendering/decdwl-doubles-glyph-width
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT100 UG Chapter 3 DECDWL specifies double width with unchanged height on the selected line. Identical ABCDEFGH rows isolate width. The independent usable-width and cursor-pull-in assertions remain unchanged.")
  :cross-suite ((:suite :libvterm :where "t/28state_dbl_wh.test, Double Width Single Height; glyph flags and wrap boundary, not raster appearance" :agrees t))
  :reference ((:subject :xterm-102 :run "references/2026-11-16T172831Z-fdeb/dec-vt100_rendering_decdwl-doubles-glyph-width_scored" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-102 :run "references/2026-11-16T172855Z-9a6c/dec-vt100_rendering_decdwl-doubles-glyph-width_demo" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty-vt :run "references/2026-11-16T173255Z-582f/v7-ghostty-vt100" :outcome :visual-unconfirmed :tier 4 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Pixel-only diagnostic, no approved baseline. Existing xterm CPR failures are not excused by a correctly widened image. Library raster observer unavailable; keep draft.")

(verification :behaviour dec-vt100/rendering/decdhl-draws-two-halves
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT100 UG Chapter 3 DECDHL requires matching text in top and bottom halves on adjacent lines and doubles both dimensions. Rows 8 and 9 send the same text with ESC #3 and ESC #4.")
  :cross-suite ((:suite :libvterm :where "t/28state_dbl_wh.test, Double Height; paired top/bottom glyph flags, not raster appearance" :agrees t))
  :reference ((:subject :xterm-102 :run "references/2026-11-16T172919Z-53bf/dec-vt100_rendering_decdhl-draws-two-halves_scored" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-102 :run "references/2026-11-16T172943Z-e394/dec-vt100_rendering_decdhl-draws-two-halves_demo" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty-vt :run "references/2026-11-16T173255Z-582f/v7-ghostty-vt100" :outcome :visual-unconfirmed :tier 4 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Inspected xterm picture joins the two halves into one tall wide ABCDEFGH. Pixel-only draft without approved baseline; existing CPR tests and their failures remain independent.")
