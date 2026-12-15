# Text wraps at the right margin, back to the left margin

With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. This keeps text flowing inside a panel, like a column in a newspaper.

## What you should see

The sentence "Text that reaches the right margin carries on at the left margin." is broken across four rows, up to 21 characters including spaces per row, all between the bars at columns 19 and 41. If the margins are not honoured, the sentence runs over the right bar to the screen edge and continues at the very start of the next row.

## The original

![Text wraps at the right margin, back to the left margin as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/margins/decawm-wraps-at-right-margin#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/9b/9b2f5fb7a022b0daea0689926e45862224b164950fa5121f9fe7d474c876cbd7.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/3b/3b1a1c11b3821e699e63b51d3239eb00eb070a28ac0031ad19e14488971c4b6d.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/9b/9b2f5fb7a022b0daea0689926e45862224b164950fa5121f9fe7d474c876cbd7.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/3b/3b1a1c11b3821e699e63b51d3239eb00eb070a28ac0031ad19e14488971c4b6d.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-margins-decawm-wraps-at-right-margin) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/b4/b44dd3070ed2ce16ca2f79ed487aa774d342e40ff859b2048dc49f5b6a58af19.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/b4/b44dd3070ed2ce16ca2f79ed487aa774d342e40ff859b2048dc49f5b6a58af19.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-margins-decawm-wraps-at-right-margin) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/9f/9ff835404623fe2ca52b8fab109b4a5e987cb5640b578df8feb90f37ee2f715a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/b4/b44dd3070ed2ce16ca2f79ed487aa774d342e40ff859b2048dc49f5b6a58af19.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-margins-decawm-wraps-at-right-margin)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-margins-decawm-wraps-at-right-margin"><img src="../../../../results/media/b4/b44dd3070ed2ce16ca2f79ed487aa774d342e40ff859b2048dc49f5b6a58af19.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 6, Set Left and Right Margins (DECSLRM), p. 133
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11, INSERT OR REPLACE GRAPHIC CHARACTER, Description and algorithm, p. 5-139 to 5-141
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.3, Margins And Scrolling, p. 5-23

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/margins/decawm-wraps-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DECAWM: CSI ?7 h`, `DECSLRM: CSI Pl;Pr s`</sub>
