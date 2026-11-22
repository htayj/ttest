# A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

## What you should see

Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

## The original

![A count of zero deletes or inserts one as the original showed it](exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-102 412` · run `2026-11-15T221101Z-aaa6`, 2026-11-15T22:11:01Z, test `dec-vt102/edit/dch-il-dl-zero-means-one#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one)<br><sub>Earlier runs: [2026-11-15T225943Z-f4f4](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one), [2026-11-15T221131Z-2275](../../../../results/ghostty-vt/run-2026-11-15T221131Z.lisp.card.md)</sub> | DEC VT102 (DEC Level 1) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.txt) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT102 (DEC Level 1) | ❔ unobservable | <a href="../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.png"><img src="../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [st--st](../../../../results/matrix/st--st.md), [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11 Editing Functions, DELETE CHARACTER (DCH), p. 5-144; INSERT LINE (IL), p. 5-146; DELETE LINE (DL), p. 5-148 ("A parameter value of zero or one causes a single …")
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.11 Editing, note on Pn ("no parameter or a parameter value of 0 … assumes a parameter value of 1")
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.6 Cursor Positioning, note on Pn
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — F.4.2 ZDM, note 1 (zero as default in the first edition)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · origin ecma-48 · home `dec-vt102` · sequences `DCH: CSI 0 P`, `IL: CSI 0 L`, `DL: CSI 0 M`</sub>
