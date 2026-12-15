# Showing more lines on the screen

A VT420 can fit more lines on the screen by switching to a smaller font. It chooses among sizes that fit 24, 39 or 49 lines of text, but shows no more text than the page holds. Here a program asks to see all 36 lines of a 36-line page, then checks how many are actually on view.

## What you should see

The screen shows 36 lines. The terminal was asked how much of the page it displays, and the line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 3 6 ; 8 0 ; 1 ; 1 ; 1 " w: 36 lines and 80 columns, starting at line 1, column 1 of page 1. An answer starting with 24 means the screen still shows 24 lines.

## The original

![Showing more lines on the screen as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/geometry/decsnls-sets-lines-per-screen#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm makes its window taller instead of switching to a smaller font.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)</sub> | DEC VT420 (DEC Level 4) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/c8/c88885170573a8ea7defbf7d9ddbd9ac1f499f59539134c0072bad1ab6f90173.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/69/69ad1f56378b5549c53b3c02faba879e80f795f204ecf6e9f30a8f827564d655.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)</sub> | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/c8/c88885170573a8ea7defbf7d9ddbd9ac1f499f59539134c0072bad1ab6f90173.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/69/69ad1f56378b5549c53b3c02faba879e80f795f204ecf6e9f30a8f827564d655.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/5d/5d0010209f5d51ffe4054b2147a545a592b4c94d72ac7f5e5869e2cd8f09377a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/5d/5d0010209f5d51ffe4054b2147a545a592b4c94d72ac7f5e5869e2cd8f09377a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/ff/ff7ffc36af7a617daa1bb9a3cef1602840c7e0c5cd7b8a6e7596462adc381594.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/5d/5d0010209f5d51ffe4054b2147a545a592b4c94d72ac7f5e5869e2cd8f09377a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-geometry-decsnls-sets-lines-per-screen"><img src="../../../../results/media/5d/5d0010209f5d51ffe4054b2147a545a592b4c94d72ac7f5e5869e2cd8f09377a.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 11 DECSNLS, p. 218; chapter 12 DECRPDE, p. 272: “Screen height rounds up to a supported font size (24, 39 or 49 lines), capped at the largest. A 36-line page limits the reported extent to 36 even with the 39-line font.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 11, Select Number of Lines/Screen (DECSNLS), p. 218
- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12, Report Displayed Extent (DECRPDE), p. 272
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECSNLS, p. 5-89
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSNLS—Set Lines Per Screen
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps \* |, Select number of lines per screen (DECSNLS)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/geometry/decsnls-sets-lines-per-screen` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DECSNLS: CSI Pn* |`, `DECSLPP: CSI Pn t`, `DECRQDE: CSI " v`</sub>
