# Inserting or deleting a line sends the cursor to the start of the line

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

## What you should see

The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

## The original

![Inserting or deleting a line sends the cursor to the start of the line as the original showed it](exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-102 412` · run `2026-11-15T221101Z-aaa6`, 2026-11-15T22:11:01Z, test `dec-vt102/edit/il-dl-move-cursor-to-column-one#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one)<br><sub>Earlier runs: [2026-11-15T225943Z-f4f4](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one), [2026-11-15T221131Z-2275](../../../../results/ghostty-vt/run-2026-11-15T221131Z.lisp.card.md)</sub> | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.txt) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.png"><img src="../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [st--st](../../../../results/matrix/st--st.md), [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11 Editing Functions, INSERT LINE (IL), p. 5-146, Note 2 and algorithm p. 5-147
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11 Editing Functions, DELETE LINE (DL), p. 5-148, Note 2 and algorithm p. 5-149
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.11 Editing, Insert Line (IL) and Delete Line (DL) ("The cursor is reset to the first column")
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.21 Computer Editing, introduction ("The cursor position does not change when inserting or deleting lines" — says otherwise)
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.67 IL and 8.3.32 DL ("moved to the line home position in the active line")

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one` · status draft · origin disputed between dec-vt102, dec-vt220 · home `dec-vt102` · sequences `IL: CSI Pn L`, `DL: CSI Pn M`</sub>
