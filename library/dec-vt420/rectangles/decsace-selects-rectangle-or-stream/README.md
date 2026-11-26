# Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

## What you should see

Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

## The original

![Highlighting a rectangle or a run of text as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT420 (DEC Level 4) | ❔ unobservable | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a/run.lisp.evidence/2026-11-22T042740Z-865a/1/134/captures/dec-vt420-rectangles-decsace-selects-rectangle-or-stream--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/165/captures/dec-vt420-rectangles-decsace-selects-rectangle-or-stream--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/165/captures/dec-vt420-rectangles-decsace-selects-rectangle-or-stream--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 9, Select Attribute Change Extent (DECSACE), p. 166 to 167
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECSACE, p. 5-177 to 5-178
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSACE—Select Attribute Change Extent
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps \* x, Select Attribute Change Extent (DECSACE)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DECSACE: CSI Ps* x`, `DECCARA: CSI Pt;Pl;Pb;Pr;Ps$ r`</sub>
