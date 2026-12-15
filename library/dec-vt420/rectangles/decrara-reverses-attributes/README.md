# Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

## What you should see

Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

## The original

![Flipping highlighting on and off over a block of text as the original showed it](exemplar.gif)

*Change seen during 4.0 seconds (target region).*

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-16T001237Z-9dd1`, 2026-11-16T00:12:37Z, test `dec-vt420/rectangles/decrara-reverses-attributes#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-decrara-reverses-attributes)<br><sub>Earlier runs: [2026-11-28T213734Z-792e](../../../../results/ghostty-vt/pairs/2026-11-28T213734Z-792e.tar.zst), [2026-11-19T004326Z-c3a7](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7.tar.zst), [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/12/12facb4e917eaec488b8ea4c5011d6eef88b52f05767fe489c26a82842c92e72.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/63/6362fba590b36425fc94a5476d5c68c10dce7289a82e50f70ca57fd5f1ad7d93.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-decrara-reverses-attributes)<br><sub>Earlier runs: [2026-11-28T214012Z-7ed4](../../../../results/ghostty-vt/pairs/2026-11-28T214012Z-7ed4.tar.zst), [2026-11-19T004334Z-19fd](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd.tar.zst), [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/12/12facb4e917eaec488b8ea4c5011d6eef88b52f05767fe489c26a82842c92e72.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/63/6362fba590b36425fc94a5476d5c68c10dce7289a82e50f70ca57fd5f1ad7d93.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-rectangles-decrara-reverses-attributes)<br><sub>Earlier runs: [2026-11-28T155715Z-d404](../../../../results/xterm/pairs/2026-11-28T155715Z-d404.tar.zst)</sub> | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass (animation not verified) | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/de/de1522ffa792e7722d7f697c3d49efcf2135b46918707f217d5036804215eb4a.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-decrara-reverses-attributes)<br><sub>Earlier runs: [2026-11-22T042740Z-865a](../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a.tar.zst), [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes)</sub> | DEC VT420 (DEC Level 4) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/b1/b19e8413c09ffc573335ac939d85f462639b0fa1edebe9636f788f61bb2ebadc.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-decrara-reverses-attributes) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/94/940078affae3e816126b9e538b6c5a75581a3139dd1c97c5d0b42c1bef78a3de.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-decrara-reverses-attributes)<br><sub>Earlier runs: [2026-11-22T222500Z-479a](../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a.tar.zst), [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/1b/1b61174f844fa5e867a7199532bc93cd0ba31f4399a8519cae9d6054e3812459.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-decrara-reverses-attributes)<br><sub>Earlier runs: [2026-11-22T233538Z-edf7](../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7.tar.zst), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-rectangles-decrara-reverses-attributes)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-decrara-reverses-attributes"><img src="../../../../results/media/31/31e4f3878a8119652227fd574ad6a6442d0f7b3a5bcc7dc1313a267257e8dd32.gif" alt="animation demo" width="240"></a> |

Selected cold-run evidence: [ghostty-vt--dec-vt420](../../../../results/matrix/ghostty-vt--dec-vt420.md), [ghostty-vt--dec-vt520](../../../../results/matrix/ghostty-vt--dec-vt520.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 9, Reverse Attributes in Rectangular Area (DECRARA), p. 169 to 170
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECRARA, p. 5-175
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECRARA—Reverse Attributes in Rectangular Area

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECRARA: CSI Pt;Pl;Pb;Pr;Ps$ t`</sub>
