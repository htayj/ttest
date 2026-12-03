(verification :behaviour ecma-48/cursor/cup
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.21 CUP, p. 36. CSI Pl ; Pc H places the active position on line Pl and column Pc, both counted from 1 at the top-left corner of the screen. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cup.py test_CUP_DefaultParams / RowOnly / ColumnOnly: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Position: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/cup-default-parameters
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.21 CUP, p. 36; 5.4.2 Parameter string format, e, g, h, p. 12. When either CUP parameter is missing or empty, the terminal uses its default of 1, so CSI H homes the cursor and CSI 6 H goes to column 1 of line 6. Fifth-edition 5.4.2 e makes empty substrings default, whereas f preserves a numeric zero. Annex F.4.2, pp. 87-88, attributes zero-as-default to the first edition and retains it under deprecated ZDM DEFAULT; it is not an unconditional fifth-edition rule. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cup.py test_CUP_DefaultParams / RowOnly / ColumnOnly: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Position: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/cuu-moves-cursor-up
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.22 CUU, p. 37; 5.4.2 Parameter string format, e, p. 12. CSI Pn A moves the active position up Pn lines without changing its column; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cuu.py test_CUU_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Up: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/cud-moves-cursor-down
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.19 CUD, p. 36; 5.4.2 Parameter string format, e, p. 12. CSI Pn B moves the active position down Pn lines without changing its column; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cud.py test_CUD_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, CSI B movement (heading Cursor Forward): matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/cuf-moves-cursor-right
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.20 CUF, p. 36; 5.4.2 Parameter string format, e, p. 12. CSI Pn C moves the active position right Pn columns on the same line; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cuf.py test_CUF_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, CSI C movement (heading Cursor Down): matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/cub-moves-cursor-left
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.18 CUB, p. 36; 5.4.2 Parameter string format, e, p. 12. CSI Pn D moves the active position left Pn columns on the same line; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cub.py test_CUB_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Backward: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/hvp-moves-cursor-to-line-and-column
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.63 HVP, p. 46; 5.4.2 Parameter string format, e, g, h, p. 12. CSI Pl ; Pc f places the active position on line Pl and column Pc, both counted from 1; an omitted or empty parameter means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/hvp.py test_HVP_DefaultParams / RowOnly / ColumnOnly: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "main.c tst_movements: addressed box and in-range cursor motions; HVP draws the top/bottom rows. Same geometry expectation; not importing the DEC boundary extensions." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test, Horizontal and Vertical Position: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/cursor/cha-moves-cursor-to-column
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.9 CHA, p. 34. CSI Pn G moves the active position to column Pn of the active line, keeping the line; an omitted or empty Pn means column 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cha.py test_CHA_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Horizonal Absolute: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/hpa-moves-cursor-to-column
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.57 HPA, p. 45. CSI Pn ` moves the active position to character position Pn of the active line, keeping the line; an omitted or empty Pn means column 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/hpa.py test_HPA_DefaultParams / DoesNotChangeRow: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Horizontal Position Absolute: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/vpa-moves-cursor-to-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.158 VPA, p. 74. CSI Pn d moves the active position to line Pn, keeping its column; an omitted or empty Pn means line 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/vpa.py test_VPA_DefaultParams / DoesNotChangeColumn: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Vertical Position Absolute: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/cnl-moves-to-start-of-later-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.12 CNL, p. 35. CSI Pn E moves the active position to the first character position of the line Pn lines below; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cnl.py test_CNL_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Next Line: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/cpl-moves-to-start-of-earlier-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.13 CPL, p. 35. CSI Pn F moves the active position to the first character position of the line Pn lines above; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cpl.py test_CPL_DefaultParam / ExplicitParam: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Previous Line: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/hpr-moves-cursor-right
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.59 HPR, p. 45. CSI Pn a moves the active position Pn character positions forward on the active line; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/hpr.py test_HPR_DefaultParams / DoesNotChangeRow: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Horizontal Position Relative: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/vpr-moves-cursor-down
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.160 VPR, p. 74. CSI Pn e moves the active position Pn lines forward, keeping its column; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/vpr.py test_VPR_DefaultParams / DoesNotChangeColumn: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Vertical Position Relative: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/cht-moves-to-later-tab-stop
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.10 CHT, p. 34. CSI Pn I moves the active position to the Pn-th character tabulation stop after it on the active line; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cht.py test_CHT_OneTabStopByDefault / ExplicitParameter: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Horizontal Tab: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/cursor/cbt-moves-to-earlier-tab-stop
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.7 CBT, p. 34. CSI Pn Z moves the active position to the Pn-th character tabulation stop before it on the active line; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cbt.py test_CBT_OneTabStopByDefault / ExplicitParameter: same in-range addressing or default/count expectation; DEC zero/clamping/margin extensions are not part of this comparison." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/11state_movecursor.test, Cursor Backward Tab: matching addressing or counted movement; its zero/default and edge extensions are compared only where this behaviour asserts them." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/edit/ich-inserts-blank-characters
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.64 ICH, p. 46; 7.2.9 HEM, p. 23; 8.3.115 SEE, p. 60. With forward character editing and line-wide editing extent, CSI Pn @ puts the active position and the following Pn-1 positions into the erased state and shifts their previous contents, and what followed, Pn positions to the right; an omitted or empty Pn means 1. Tests isolate content shifting; they do not assert cursor relocation or overflow outside the sampled content. ECMA-48 ICH/IL/DL specify line-home relocation, unlike DEC-compatible ICH cursor preservation; this untested side effect is outside this rule. SEE determines extent, so DEC line truncation is not inferred as a general ECMA rule. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ich.py test_ICH_DefaultParam / ExplicitParam: same blank insertion or gap-closing content shift." :agrees t)
                (:suite :vttest :where "main.c tst_insdel: line accordion, inserted characters and insert-mode text, then deletion closing the gap; same content expectation." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, ICH: same content displacement and erasure. It also preserves the ICH cursor, unlike ECMA-48 line-home relocation; this behaviour explicitly excludes cursor relocation and only checks shifted content." :agrees :resolved :notes "Content assertions agree; cursor relocation is excluded from this behaviour, so the differing ICH cursor convention is not imposed on ECMA-48."))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction. Scored content is grid-only because the xterm checksum path does not reliably reflect horizontal shifts; its passing screenshot demo is not counted as a scored content pass.")

(verification :behaviour ecma-48/edit/dch-deletes-characters
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.26 DCH, p. 38; 7.2.9 HEM, p. 23; 8.3.115 SEE, p. 60. With forward character editing and line-wide editing extent, CSI Pn P removes the contents of the active position and the following Pn-1 positions; the characters after them shift left to close the gap and the vacated positions at the other end become erased; an omitted or empty Pn means 1. Tests isolate content shifting; they do not assert cursor relocation or overflow outside the sampled content. ECMA-48 ICH/IL/DL specify line-home relocation, unlike DEC-compatible ICH cursor preservation; this untested side effect is outside this rule. SEE determines extent, so DEC line truncation is not inferred as a general ECMA rule. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/dch.py test_DCH_DefaultParam / ExplicitParam: same blank insertion or gap-closing content shift." :agrees t)
                (:suite :vttest :where "main.c tst_insdel: line accordion, inserted characters and insert-mode text, then deletion closing the gap; same content expectation." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, DCH: same content displacement and erasure." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction. Scored content is grid-only because the xterm checksum path does not reliably reflect horizontal shifts; its passing screenshot demo is not counted as a scored content pass.")

(verification :behaviour ecma-48/edit/il-inserts-blank-lines
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.67 IL, p. 47; 7.2.19 VEM, p. 25; 8.3.115 SEE, p. 60. With forward line editing and page-wide editing extent, CSI Pn L erases the active line and the following Pn-1 lines after shifting their previous contents, and the lines after them, Pn lines down; lines shifted past the end of the page are removed; an omitted or empty Pn means 1. Tests isolate content shifting; they do not assert cursor relocation or overflow outside the sampled content. ECMA-48 ICH/IL/DL specify line-home relocation, unlike DEC-compatible ICH cursor preservation; this untested side effect is outside this rule. SEE determines extent, so DEC line truncation is not inferred as a general ECMA rule. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/il.py test_IL_DefaultParam / ExplicitParam: same blank insertion or gap-closing content shift." :agrees t)
                (:suite :vttest :where "main.c tst_insdel: line accordion, inserted characters and insert-mode text, then deletion closing the gap; same content expectation." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, IL: same content displacement and erasure." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/edit/dl-deletes-lines
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.32 DL, p. 39; 7.2.19 VEM, p. 25; 8.3.115 SEE, p. 60. With forward line editing and page-wide editing extent, CSI Pn M removes the active line and the following Pn-1 lines; the lines after them shift up to close the gap and Pn erased lines appear at the end of the page; an omitted or empty Pn means 1. Tests isolate content shifting; they do not assert cursor relocation or overflow outside the sampled content. ECMA-48 ICH/IL/DL specify line-home relocation, unlike DEC-compatible ICH cursor preservation; this untested side effect is outside this rule. SEE determines extent, so DEC line truncation is not inferred as a general ECMA rule. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/dl.py test_DL_DefaultParam / ExplicitParam: same blank insertion or gap-closing content shift." :agrees t)
                (:suite :vttest :where "main.c tst_insdel: line accordion, inserted characters and insert-mode text, then deletion closing the gap; same content expectation." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, DL: same content displacement and erasure." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/edit/irm-inserts-written-characters
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 7.2.10 IRM, p. 24. CSI 4 h sets the insertion replacement mode to INSERT: each graphic character is inserted at the active position and what was there shifts right. CSI 4 l returns to REPLACE, where a character overwrites the one at the active position. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/sm.py test_SM_IRM: inserted text shifts existing characters instead of replacing them." :agrees t)
                (:suite :vttest :where "main.c tst_insdel: line accordion, inserted characters and insert-mode text, then deletion closing the gap; same content expectation." :agrees t)
                (:suite :libvterm :where "t/15state_mode.test, Insert/Replace Mode: normal writes replace, IRM writes move existing cells before insertion." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction. Scored content is grid-only because the xterm checksum path does not reliably reflect horizontal shifts; its passing screenshot demo is not counted as a scored content pass.")

(verification :behaviour ecma-48/erase/ed-zero-erases-to-end-of-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.39 ED, p. 41; 6.1.3 Data component, p. 15. CSI 0 J, and CSI J (parameter default 0), puts the active position and every position after it on the page into the erased state; positions before it are kept. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ed.py test_ED_0: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "main.c tst_movements: ED 0/1 and EL 0/1/2 carve a box out of an alignment pattern; erasure includes the cursor position." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, ED 0: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/erase/ed-one-erases-from-start-of-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.39 ED, p. 41; 6.1.3 Data component, p. 15. CSI 1 J puts every position from the first position of the page up to and including the active position into the erased state; positions after it are kept. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ed.py test_ED_1: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "main.c tst_movements: ED 0/1 and EL 0/1/2 carve a box out of an alignment pattern; erasure includes the cursor position." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, ED 1: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/erase/ed-two-erases-whole-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.39 ED, p. 41; 6.1.3 Data component, p. 15. CSI 2 J puts every character position of the page into the erased state, wherever the active position is. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ed.py test_ED_2: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "main.c tst_movements: ED 0/1 and EL 0/1/2 carve a box out of an alignment pattern; erasure includes the cursor position." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, ED 2: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/erase/el-zero-erases-to-end-of-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.41 EL, p. 42; 6.1.3 Data component, p. 15. CSI 0 K, and CSI K (parameter default 0), puts the active position and the rest of the active line into the erased state; earlier positions and other lines are kept. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/el.py test_EL_0: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "main.c tst_movements: ED 0/1 and EL 0/1/2 carve a box out of an alignment pattern; erasure includes the cursor position." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, EL 0: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/erase/el-one-erases-from-start-of-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.41 EL, p. 42; 6.1.3 Data component, p. 15. CSI 1 K puts the positions from the start of the active line up to and including the active position into the erased state; later positions and other lines are kept. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/el.py test_EL_1: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "main.c tst_movements: ED 0/1 and EL 0/1/2 carve a box out of an alignment pattern; erasure includes the cursor position." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, EL 1: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/erase/el-two-erases-whole-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.41 EL, p. 42; 6.1.3 Data component, p. 15. CSI 2 K puts every position of the active line into the erased state, wherever the active position is on it; other lines are kept. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/el.py test_EL_2: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "main.c tst_movements: ED 0/1 and EL 0/1/2 carve a box out of an alignment pattern; erasure includes the cursor position." :agrees t)
                (:suite :libvterm :where "t/13state_edit.test, EL 2: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/erase/ech-erases-characters-at-cursor
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.38 ECH, p. 41; 6.1.3 Data component, p. 15. CSI Pn X puts the active position and the Pn-1 positions after it into the erased state, without shifting the rest of the line; an omitted or empty Pn means 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ech.py test_ECH_DefaultParam / ExplicitParam: same inclusive erase range, retaining content outside it." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/13state_edit.test, ECH: matching erase region." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/reports/cpr-reply
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.35 DSR, parameter 6, p. 40; 8.3.14 CPR, p. 35. A device status request with parameter 6 makes the terminal send CSI Pl ; Pc R carrying the line and column of the cursor, counted from 1; a missing or empty parameter (and, in DEC terminals, 0) stands for 1. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cup.py and movement modules use GetCursorPosition for CPR-backed addressed-position checks; no separate generic CPR module." :agrees t)
                (:suite :vttest :where "reports.c tst_DSR, request 6: at row 5 column 1 expects a corresponding CPR; origin-mode extensions excluded." :agrees t)
                (:suite :libvterm :where "t/26state_query.test, CPR: reports 1;1 then 10;10 after an addressed move." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/reports/da-request-answered
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.24 DA, p. 37. CSI c, or CSI 0 c, asks the device to identify itself; it answers with a DA control function (final c) whose parameter identifies the device. ECMA-48 leaves the identification register open, so any parameter string is accepted, including a private one such as DEC's CSI ? Pp ; … c. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/da.py test_DA_NoParameter / DA_0: both requests solicit an identity; DEC-specific capability contents are outside this ECMA behaviour." :agrees t)
                (:suite :vttest :where "reports.c device-attributes tests are DEC-specific; no generic arbitrary-identity assertion isolated in this comparison." :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test, DA: answers the default request with a private device identity." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/reports/dsr-five-answered-with-status
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.35 DSR, parameters 0-5, p. 40. CSI 5 n requests a status report; the device answers with a DSR (final n) whose parameter is a status value: 0 ready, no malfunction detected; 1 to 4 busy or malfunctioning. DSR 5 requests a report; values 0-4 are legal report statuses. Ready status 0 is usual, not the only valid answer. The demo and scored assertion accept every legal status. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/decdsr.py covers private DEC status reports, not this nonprivate operating-status request." :agrees :not-covered)
                (:suite :vttest :where "reports.c tst_DSR accepts 0n or 3n, the DEC subset. ECMA-48 8.3.35 additionally permits 1n, 2n and 4n; resolved by retaining all ECMA statuses rather than imposing the DEC subset." :agrees :resolved :notes "The DEC-specific accepted subset is narrower than ECMA-48; retain every ECMA status 0-4, not only the DEC subset.")
                (:suite :libvterm :where "t/26state_query.test, DSR: answers status request 5 with ready status 0 (one allowed status, not a restriction to it)." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/scroll/su-moves-content-up
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.147 SU, p. 71. CSI Pn S moves the data in the presentation component up by Pn lines: the top Pn lines leave the screen and Pn erased lines appear at the bottom; an omitted or empty Pn means 1. Movement and unchanged active position are explicit in SU/SD. Erased newly exposed rows follow the ordinary finite-page scrolling interpretation, corroborated by the comparison suites; no bidirectional layout or scroll-region edge rule is claimed. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/su.py test_SU_DefaultParam / ExplicitParam: same in-range movement; boundary scrolling extensions excluded." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/12state_scroll.test, CSI S (heading Scroll Down): upward displacement and unchanged cursor." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/scroll/sd-moves-content-down
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.113 SD, p. 59. CSI Pn T moves the data in the presentation component down by Pn lines: the bottom Pn lines leave the screen and Pn erased lines appear at the top; an omitted or empty Pn means 1. Movement and unchanged active position are explicit in SU/SD. Erased newly exposed rows follow the ordinary finite-page scrolling interpretation, corroborated by the comparison suites; no bidirectional layout or scroll-region edge rule is claimed. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/sd.py test_SD_DefaultParam / ExplicitParam: same in-range movement; boundary scrolling extensions excluded." :agrees t)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/12state_scroll.test, CSI T (heading Scroll Up): downward displacement and unchanged cursor." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/scroll/su-sd-leave-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.147 SU, p. 71; 8.3.113 SD, p. 59. After CSI Pn S or CSI Pn T the active position is unchanged: the data moves, the cursor stays on the same line and column. Movement and unchanged active position are explicit in SU/SD. Erased newly exposed rows follow the ordinary finite-page scrolling interpretation, corroborated by the comparison suites; no bidirectional layout or scroll-region edge rule is claimed. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/su.py and sd.py inspect content, not a matching independent cursor-preservation assertion." :agrees :not-covered)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/12state_scroll.test, CSI S/T sections (headings Scroll Down/Up are inverted): both explicitly keep cursor 0,0." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/scroll/nel-moves-to-start-of-next-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.86 NEL, p. 51. ESC E (NEL) moves the active position to the line home position of the following line, which is column 1 when no line home has been set. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/nel.py test_NEL_Basic: same in-range movement; boundary scrolling extensions excluded." :agrees t)
                (:suite :vttest :where "main.c tst_movements: NEL and RI build the vertical border with the expected next/previous-line movement." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test Newline: ESC E reaches the following line at column zero." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/scroll/ri-moves-cursor-up-one-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.104 RI, p. 55. ESC M (RI, reverse line feed) moves the active position to the corresponding character position of the preceding line. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ri.py test_RI_Basic: same in-range movement; boundary scrolling extensions excluded." :agrees t)
                (:suite :vttest :where "main.c tst_movements: NEL and RI build the vertical border with the expected next/previous-line movement." :agrees t)
                (:suite :libvterm :where "t/11state_movecursor.test Reverse Index and t/12state_scroll.test Reverse Index: preceding line at same column." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/sgr/sgr-one-selects-bold
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.117 SGR, p. 61. After CSI 1 m, characters written are rendered bold or with increased intensity until another SGR changes it; text written earlier keeps its rendition. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/sgr.py test_SGR_Bold: prior character stays plain and subsequent character has bold." :agrees t)
                (:suite :vttest :where "main.c tst_screen: SGR 0/1/4/5/7 rendition samples, clearing styles for the ordinary text; same visual rendition expectation." :agrees t)
                (:suite :libvterm :where "t/30state_pen.test, Bold: matching pen attributes and selective cancellation; not a proof of visible blink timing." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235152Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235433Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235437Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar; a still frame cannot establish blinking over time. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/sgr/sgr-four-selects-underline
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.117 SGR, p. 61. After CSI 4 m, characters written are underlined until another SGR changes it; text written earlier keeps its rendition. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "Inspected esctest/tests/sgr.py: only bold has a direct assertion; no matching assertion for this rendition in that module." :agrees :not-covered)
                (:suite :vttest :where "main.c tst_screen: SGR 0/1/4/5/7 rendition samples, clearing styles for the ordinary text; same visual rendition expectation." :agrees t)
                (:suite :libvterm :where "t/30state_pen.test, Underline: matching pen attributes and selective cancellation; not a proof of visible blink timing." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235152Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235433Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235437Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar; a still frame cannot establish blinking over time. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/sgr/sgr-five-selects-blink
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.117 SGR, p. 61. After CSI 5 m, characters written blink slowly until another SGR changes it; text written earlier keeps its rendition. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "Inspected esctest/tests/sgr.py: only bold has a direct assertion; no matching assertion for this rendition in that module." :agrees :not-covered)
                (:suite :vttest :where "main.c tst_screen: SGR 0/1/4/5/7 rendition samples, clearing styles for the ordinary text; same visual rendition expectation." :agrees t)
                (:suite :libvterm :where "t/30state_pen.test, Blink: matching pen attributes and selective cancellation; not a proof of visible blink timing." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235152Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235433Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235437Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
              (:subject :xterm :run "references/2026-11-16T173508Z-6fcf/blink-after-native" :outcome :pass :tier 1)
              (:subject :xterm :run "references/2026-11-16T173508Z-6fcf/blink-after-native.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T173635Z-2759/library-ecma48-final" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48"))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar; a still frame cannot establish blinking over time. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction. V8 independently reacquired two cold native xterm animations on 2026-11-16 after replacing the stale pixel ROI with row 6 columns 23-30. Both GIFs decode to 41 frames with two target phases; the word blinks while brackets and surrounding text stay steady. The corrected ROI records 458 changed pixels instead of zero. Existing GIFs, source audit and state verdict are preserved; fresh references were emitted by verify --from-runs. Scratch import remains an M3c requirement.")

(verification :behaviour ecma-48/sgr/sgr-seven-selects-negative-image
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.117 SGR, p. 61. After CSI 7 m, characters written are shown in negative image until another SGR changes it; text written earlier keeps its rendition. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "Inspected esctest/tests/sgr.py: only bold has a direct assertion; no matching assertion for this rendition in that module." :agrees :not-covered)
                (:suite :vttest :where "main.c tst_screen: SGR 0/1/4/5/7 rendition samples, clearing styles for the ordinary text; same visual rendition expectation." :agrees t)
                (:suite :libvterm :where "t/30state_pen.test, Reverse: matching pen attributes and selective cancellation; not a proof of visible blink timing." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235152Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235433Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235437Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar; a still frame cannot establish blinking over time. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/sgr/sgr-zero-cancels-all-renditions
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.117 SGR, p. 61; 5.4.2 Parameter string format, e, p. 12. CSI 0 m, and CSI m (parameter default 0), cancels the effect of every preceding SGR, so text written after it has the default rendition. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "Inspected esctest/tests/sgr.py: only bold has a direct assertion; no matching assertion for this rendition in that module." :agrees :not-covered)
                (:suite :vttest :where "main.c tst_screen: SGR 0/1/4/5/7 rendition samples, clearing styles for the ordinary text; same visual rendition expectation." :agrees t)
                (:suite :libvterm :where "t/30state_pen.test, Reset: matching pen attributes and selective cancellation; not a proof of visible blink timing." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235152Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235433Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235437Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T235538Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235939Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235943Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T235306Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235440Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar; a still frame cannot establish blinking over time. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/sgr/sgr-cancel-codes-clear-one-rendition
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :tightened
                 :notes "Confirmed ECMA-48 fifth edition 8.3.117 SGR, parameters 22, 24, 25, 27, p. 61; 7.2.8 GRCM, p. 23. With cumulative graphic rendition, CSI 22 m cancels bold or faint (normal intensity), CSI 24 m cancels underline, CSI 25 m cancels blinking and CSI 27 m cancels negative image; each leaves the other renditions in effect. Keeping unrelated aspects is conditional on GRCM CUMULATIVE (7.2.8); each selective cancellation has its own meaning in SGR. The higher Level 2 is explicitly justified because the VT100 ignores these parameters. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "Inspected esctest/tests/sgr.py: only bold has a direct assertion; no matching assertion for this rendition in that module." :agrees :not-covered)
                (:suite :vttest :where "Inspected main.c tst_movements, tst_screen, tst_insdel and reports.c: no matching independent assertion in these sections." :agrees :not-covered)
                (:suite :libvterm :where "t/30state_pen.test, Bold/Underline/Blink/Reverse (22/24/25/27): matching pen attributes and selective cancellation; not a proof of visible blink timing." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "run-2026-11-15T235152Z" :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T235433Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235437Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :pass :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Viewing instructions match the imported exemplar; a still frame cannot establish blinking over time. No reference-subject pass: retained provisional under the M2 promotion rule, even when both modern implementations pass. A failing VT100 result for a later function is not a source contradiction.")

(verification :behaviour ecma-48/tabs/hts-sets-tab-stop
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.62 HTS, p. 46; 8.3.60 HT, p. 45; 7.2.17 TSM, p. 25. ESC H sets a character tabulation stop at the active position; a following HT (09) moves the active position to the next stop. With the tabulation stop mode in its reset state (MULTIPLE), the stop applies to every line, so a stop set on line 1 is reached from line 5. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/hts.py test_HTS_Basic: matching stop setup or removal and following HT destination." :agrees t)
                (:suite :vttest :where "main.c tst_screen: HTS/TBC tab-stop setup and clearing; no separately isolated omitted-TBC assertion here." :agrees t)
                (:suite :libvterm :where "t/21state_tabstops.test, HTS: matching next-stop destination." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/tabs/tbc-zero-clears-stop-at-cursor
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.154 TBC, parameter 0, p. 73. CSI 0 g clears the character tabulation stop at the active position; the other stops stay, so HT skips the cleared column. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/tbc.py test_TBC_0: matching stop setup or removal and following HT destination." :agrees t)
                (:suite :vttest :where "main.c tst_screen: HTS/TBC tab-stop setup and clearing; no separately isolated omitted-TBC assertion here." :agrees t)
                (:suite :libvterm :where "t/21state_tabstops.test, TBC 0 (the sent sequence has no parameter): matching next-stop destination." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/tabs/tbc-no-parameter-means-zero
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.154 TBC, parameter default value, p. 73; 5.4.2 Parameter string format, e, p. 12. CSI g with the parameter omitted takes the default value 0 and so clears only the character tabulation stop at the active position. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/tbc.py test_TBC_Default: matching stop setup or removal and following HT destination." :agrees t)
                (:suite :vttest :where "main.c tst_screen: HTS/TBC tab-stop setup and clearing; no separately isolated omitted-TBC assertion here." :agrees :not-covered)
                (:suite :libvterm :where "t/21state_tabstops.test, TBC 0 (the sent sequence has no parameter): matching next-stop destination." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar. ghostty-vt fails the omitted-parameter form while explicit TBC 0 works; VT100, xterm, ECMA-48 and the independent suites support the rule.")

(verification :behaviour ecma-48/tabs/tbc-three-clears-all-stops
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V1 independent audit" :result :confirmed
                 :notes "Confirmed ECMA-48 fifth edition 8.3.154 TBC, parameter 3, p. 73. CSI 3 g clears all character tabulation stops; a stop set afterwards is then the only one HT can reach. Origin and DEC availability level agree with standards/functions.lisp (the selective SGR cancellation Level 2 exception is documented).")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/tbc.py test_TBC_3: matching stop setup or removal and following HT destination." :agrees t)
                (:suite :vttest :where "main.c tst_screen: HTS/TBC tab-stop setup and clearing; no separately isolated omitted-TBC assertion here." :agrees t)
                (:suite :libvterm :where "t/21state_tabstops.test, TBC 3: matching next-stop destination." :agrees t))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220303Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220430Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220434Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Viewing instructions match the imported exemplar.")

(verification :behaviour ecma-48/controls/bs-moves-back-one-position
  :source-audit (:date "2026-11-15" :agent "GPT-6 Astra, independent second check" :result :tightened
                 :notes "Confirmed 8.3.5 BS - BACKSPACE, p. 34: one character position opposite implicit movement in the data component. Forward movement is the stated precondition. Origin ecma-48 and level 1 match the registry. Qualified the plain explanation for the left-to-right example; expanded the citation name.")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/bs.py test_BS_Basic" :agrees t
                 :notes "Interior backspace reduces the column by one without changing the row.")
                (:suite :vttest :where "main.c tst_movements, cursor-control characters inside ESC sequences" :agrees t
                 :notes "The equal-row drawing relies on BS moving left once before CUF moves right twice.")
                (:suite :libvterm :where "t/11state_movecursor.test Backspace" :agrees t
                 :notes "Backspace after three characters reduces the column by one.")
                (:suite :independent-audit :where "2026-11-15, GPT-6 Astra, M2c-1 independent second check" :agrees t
                 :notes "Audited the primary source, registry, cross-suite expectations, DEC duplicates and PNG independently before opening the authoring job notes. Fresh reference runs replace stale evidence."))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T221315Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221439Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221443Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Distinct from dec-vt100/cursor/bs-stops-at-left-margin: this is interior movement, not boundary clamping. Read inspected exemplar: A covers row 8 column 19 and the displayed CPR agrees; a missed move leaves the dot.")

(verification :behaviour ecma-48/controls/cr-moves-to-line-home
  :source-audit (:date "2026-11-15" :agent "GPT-6 Astra, independent second check" :result :tightened
                 :notes "Confirmed 8.3.15 CR - CARRIAGE RETURN, p. 35: with SIMD 0, the active position moves to the same line home in the selected component. The stated line-home-at-column-1 precondition is essential. Origin ecma-48 and level 1 match the registry. Qualified the plain explanation and expanded the citation name.")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/cr.py test_CR_Basic" :agrees t
                 :notes "Interior CR reaches column one without changing the row.")
                (:suite :vttest :where "main.c tst_movements, CR within CUF sequences" :agrees t
                 :notes "Equal output rows rely on CR returning to the line start before the horizontal move.")
                (:suite :libvterm :where "t/11state_movecursor.test Carriage Return" :agrees t
                 :notes "CR returns the column to zero in zero-based coordinates, keeping the row.")
                (:suite :independent-audit :where "2026-11-15, GPT-6 Astra, M2c-1 independent second check" :agrees t
                 :notes "Audited the primary source, registry, cross-suite expectations, DEC duplicates and PNG independently before opening the authoring job notes. Fresh reference runs replace stale evidence."))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T221315Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221439Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221443Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "No duplicate among the DEC BS, VT/FF fallback or LNM rules. Read inspected exemplar: A covers row 8 column 1 and the displayed CPR agrees; a missed return leaves the dot.")

(verification :behaviour ecma-48/controls/lf-moves-to-following-line
  :source-audit (:date "2026-11-15" :agent "GPT-6 Astra, independent second check" :result :confirmed
                 :notes "Confirmed 8.3.74 LF - LINE FEED, p. 49: the corresponding character position on the following line, in the component selected by DCSM. No scrolling rule is asserted. Annex F.5.2 removes LF/NL mode; resetting mode 20 is DEC-compatible setup, not a fifth-edition rule. Origin ecma-48 and level 1 match the registry. Expanded the citation name.")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/lf.py test_LF_Basic" :agrees t
                 :notes "LF advances one row from an interior non-first column while keeping that column.")
                (:suite :vttest :where "main.c tst_movements; reports.c tst_NLM" :agrees :not-covered
                 :notes "Movement drawings use newlines, but do not isolate this exact interior non-first-column LF assertion. tst_NLM tests Return-key output rather than received LF.")
                (:suite :libvterm :where "t/15state_mode.test Newline/Linefeed mode" :agrees t
                 :notes "With default mode, LF at a non-first column advances one row without returning left; the set-mode case is outside this rule.")
                (:suite :independent-audit :where "2026-11-15, GPT-6 Astra, M2c-1 independent second check" :agrees t
                 :notes "Audited the primary source, registry, cross-suite expectations, DEC duplicates and PNG independently before opening the authoring job notes. Fresh reference runs replace stale evidence."))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T221315Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221439Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221443Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Distinct from DEC scrolling-at-margin rules, VT/FF fallback, and set-LNM behaviour. Read inspected exemplar: A covers row 9 column 20 and the displayed CPR agrees; a return-left or missed move leaves the dot.")

(verification :behaviour ecma-48/controls/vt-preserves-character-position
  :source-audit (:date "2026-11-15" :agent "GPT-6 Astra, independent second check" :result :tightened
                 :notes "Confirmed only the character-position invariant in 8.3.161 VT - LINE TABULATION, p. 74. ECMA specifies the following line tabulation stop in the presentation component, not the next row. The test intentionally does not establish that destination, and a no-op passes. Origin ecma-48 and level 1 match the registry. Clarified that the viewing instructions require no particular row; expanded the citation name.")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/vt.py test_VT_Basic" :agrees :resolved
                 :notes "Expects the DEC one-row move with the same column. The column agrees; its destination differs from ECMA line tabulation and is expressly outside this partial rule.")
                (:suite :vttest :where "main.c tst_movements, VT within CUU sequences" :agrees :resolved
                 :notes "The drawing relies on VT moving down one row without moving sideways, cancelled vertically by CUU. This corroborates the column only, not ECMA tab-stop destination semantics.")
                (:suite :libvterm :where "t/90vttest_01-movement-3.test" :agrees :resolved
                 :notes "The vttest-derived expected aligned row corroborates unchanged columns under the DEC one-row fallback. It is not an independent implementation of ECMA line tabulation.")
                (:suite :independent-audit :where "2026-11-15, GPT-6 Astra, M2c-1 independent second check" :agrees t
                 :notes "Audited the primary source, registry, cross-suite expectations, DEC duplicates and PNG independently before opening the authoring job notes. Fresh reference runs replace stale evidence."))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T221315Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221439Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221443Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Distinct from dec-vt100/cursor/vt-and-ff-act-as-line-feed: that rule requires the next row; this requires only the corresponding column. Set-LNM returning to column 1 is a separate DEC case excluded by setup. Read inspected exemplar: A aligns with both bars on row 9; the visible reply ends in 20 R. Wrong-column output is visibly off-axis. Full destination coverage remains deferred; this pass must not be read as full VT conformance.")

(verification :behaviour ecma-48/controls/ff-preserves-character-position
  :source-audit (:date "2026-11-15" :agent "GPT-6 Astra, independent second check" :result :tightened
                 :notes "Confirmed only the character-position invariant in 8.3.51 FF - FORM FEED, p. 44. ECMA specifies the page home line of the next form or page in the presentation component, not the next row. The test intentionally does not establish that transition, and a no-op passes. Origin ecma-48 and level 1 match the registry. Clarified that the viewing instructions require no particular row; expanded the citation name.")
  :cross-suite ((:suite :esctest2 :where "esctest/tests/ff.py test_FF_Basic" :agrees :resolved
                 :notes "Expects the DEC one-row move with the same column. The column agrees; the destination differs from ECMA next-page semantics and is expressly outside this partial rule.")
                (:suite :vttest :where "main.c tst_movements; printer.c form-feed mode tests" :agrees :not-covered
                 :notes "No corresponding received-FF column assertion found. Printer page-eject controls are not this screen-position rule.")
                (:suite :libvterm :where "doc/seqs.txt C0 controls; t/*.test" :agrees :not-covered
                 :notes "Lists FF support, but no dedicated received-FF character-position expectation was found in the fetched tests.")
                (:suite :independent-audit :where "2026-11-15, GPT-6 Astra, M2c-1 independent second check" :agrees t
                 :notes "Audited the primary source, registry, cross-suite expectations, DEC duplicates and PNG independently before opening the authoring job notes. Fresh reference runs replace stale evidence."))
  :reference ((:subject :terminal-simulator-vt100 :run "pairs/2026-12-03T041531Z-2a1a/run" :outcome :pass :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T221315Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221439Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004342Z-8b35/ecma-48")
  (:subject :ghostty-vt :run "references/2026-11-19T004342Z-8b35/ecma-48" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221443Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T124028Z-8a39/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T124028Z-8a39/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Distinct from dec-vt100/cursor/vt-and-ff-act-as-line-feed: that rule requires the next row; this requires only the corresponding column. Set-LNM returning to column 1 is a separate DEC case excluded by setup. Read inspected exemplar: A aligns with both bars on row 9; the visible reply ends in 20 R. Wrong-column output is visibly off-axis. Full destination coverage remains deferred; this pass must not be read as full FF conformance.")
