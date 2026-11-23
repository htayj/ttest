# Setting the page width to 80 or 132 columns without clearing the screen

A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen.

## What you should see

The screen is wide: on row 8 the sentence "the screen is 132 columns wide -&gt;|" ends with its bar in the last column, 132, at the far right. The line "Terminal answered:" must match the line "Correct answer: row 8, column 132" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80.

## The original

![Setting the page width to 80 or 132 columns without clearing the screen as the original showed it](exemplar.png)

Legacy capture: rendering environment unpinned.

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/geometry/decscpp-selects-132-columns#demo`</sub>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm widens its window instead of switching to a narrower font, so the screenshot is wider than an 80-column one, and the X screen must be at least 792 pixels wide for the window to reach 132 columns.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-geometry-decscpp-selects-132-columns), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-geometry-decscpp-selects-132-columns) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-geometry-decscpp-selects-132-columns) | DEC VT420 (DEC Level 4) · all levels | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) · capped at level 4 | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.evidence/2026-11-22T032414Z-44f2/1/23/captures/dec-vt420-geometry-decscpp-selects-132-columns--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.evidence/2026-11-22T032414Z-44f2/1/23/captures/dec-vt420-geometry-decscpp-selects-132-columns--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt420-geometry-decscpp-selects-132-columns) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-geometry-decscpp-selects-132-columns) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-geometry-decscpp-selects-132-columns) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 6, Set Columns per Page (DECSCPP), p. 130, and Notes on DECSCPP, p. 131
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECSCPP, p. 5-73
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCPP—Select 80 or 132 Columns per Page
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps $ |, Select columns per page (DECSCPP)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/geometry/decscpp-selects-132-columns` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECSCPP: CSI Pn$ |`</sub>
