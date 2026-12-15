# Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

## What you should see

Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

## The original

![Setting the left and right margins as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/e0/e0d110b08f2f28ab2634b2132323b9f4a8153ec3230a075f216ec4fa8bc09ae9.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ce/ce424d4cd9ca7d27623fd4c33f109b81196fb984375016d6723bc22baeddca1b.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/e0/e0d110b08f2f28ab2634b2132323b9f4a8153ec3230a075f216ec4fa8bc09ae9.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ce/ce424d4cd9ca7d27623fd4c33f109b81196fb984375016d6723bc22baeddca1b.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/87/8757e0fc50be89f9d3964262d736a906cc1e59b9c678f30debeb3d0659927983.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/87/8757e0fc50be89f9d3964262d736a906cc1e59b9c678f30debeb3d0659927983.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/55/55c97cdb4af6046c4044c48d3f620943f1decd902f08155fc038865399932073.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/87/8757e0fc50be89f9d3964262d736a906cc1e59b9c678f30debeb3d0659927983.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-margins-decslrm-sets-left-and-right-margins"><img src="../../../../results/media/87/8757e0fc50be89f9d3964262d736a906cc1e59b9c678f30debeb3d0659927983.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 6, Set Left and Right Margins (DECSLRM), p. 133
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.3, SET LEFT AND RIGHT MARGINS DECSLRM, p. 5-27
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.4, CURSOR POSITION CUP, Notes 1-2 and algorithm, p. 5-49 to 5-50
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSLRM—Set Left and Right Margins
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECRQSS—Request Selection or Setting, DECSLRM selector s

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DECSLRM: CSI Pl;Pr s`, `DECLRMM: CSI ?69 h`</sub>
