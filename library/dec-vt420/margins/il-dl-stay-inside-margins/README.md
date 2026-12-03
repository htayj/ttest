# Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

## What you should see

Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

## The original

![Inserting and deleting lines stays inside the side margins as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/margins/il-dl-stay-inside-margins#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-margins-il-dl-stay-inside-margins)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-margins-il-dl-stay-inside-margins)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-margins-il-dl-stay-inside-margins) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/xterm/pairs/2026-11-28T155035Z-3d52/run.lisp.evidence/2026-11-28T155035Z-3d52/1/29/captures/dec-vt420-margins-il-dl-stay-inside-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-margins-il-dl-stay-inside-margins)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a/run.lisp.evidence/2026-11-22T042740Z-865a/1/106/captures/dec-vt420-margins-il-dl-stay-inside-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-margins-il-dl-stay-inside-margins) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-margins-il-dl-stay-inside-margins)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/137/captures/dec-vt420-margins-il-dl-stay-inside-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-margins-il-dl-stay-inside-margins)<br><sub>Earlier runs: [2026-11-22T233538Z-edf7](../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.card.md), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-margins-il-dl-stay-inside-margins"><img src="../../../../results/xterm-525/pairs/2026-12-03T001715Z-4c26/run.lisp.evidence/2026-12-03T001715Z-4c26/1/36/captures/dec-vt420-margins-il-dl-stay-inside-margins--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 6, Set Left and Right Margins (DECSLRM), p. 133
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11, INSERT LINE IL, Description and algorithm, p. 5-146 to 5-147
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11, DELETE LINE DL, Description and algorithm, p. 5-148 to 5-149
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.14.2, Scroll Up and 5.14.3 Scroll Down, p. 5-210 to 5-211

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `IL: CSI Pn L`, `DL: CSI Pn M`, `DECSLRM: CSI Pl;Pr s`</sub>
