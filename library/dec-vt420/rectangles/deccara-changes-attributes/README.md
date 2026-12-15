# Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

## What you should see

Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

## The original

![Highlighting a block of text that is already on the screen as the original showed it](exemplar.gif)

*Change seen during 4.0 seconds (target region).*

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-16T001237Z-9dd1`, 2026-11-16T00:12:37Z, test `dec-vt420/rectangles/deccara-changes-attributes#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-deccara-changes-attributes)<br><sub>Earlier runs: [2026-11-28T213734Z-792e](../../../../results/ghostty-vt/pairs/2026-11-28T213734Z-792e.tar.zst), [2026-11-19T004326Z-c3a7](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7.tar.zst), [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/65/651e9cb788935b38683626bb3d58173dd438f74556bed56723d6ea9267fae88a.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/89/893481c2ee2846da67e9a9b8b49ce8c0061f6d9fd70b6b85f17df7c37ffdfb4b.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-deccara-changes-attributes)<br><sub>Earlier runs: [2026-11-28T214012Z-7ed4](../../../../results/ghostty-vt/pairs/2026-11-28T214012Z-7ed4.tar.zst), [2026-11-19T004334Z-19fd](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd.tar.zst), [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/65/651e9cb788935b38683626bb3d58173dd438f74556bed56723d6ea9267fae88a.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/89/893481c2ee2846da67e9a9b8b49ce8c0061f6d9fd70b6b85f17df7c37ffdfb4b.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-rectangles-deccara-changes-attributes)<br><sub>Earlier runs: [2026-11-28T155715Z-d404](../../../../results/xterm/pairs/2026-11-28T155715Z-d404.tar.zst)</sub> | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass (animation not verified) | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/09/09cba4de89469f3bf2b5a974b8bead7065ebaf6497e655a1796a051a7904a584.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-deccara-changes-attributes)<br><sub>Earlier runs: [2026-11-22T042740Z-865a](../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a.tar.zst), [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes)</sub> | DEC VT420 (DEC Level 4) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/c7/c7f5865f120f0396cf9b2beca7c307c3ff88f839bca3d05f765a3ea196ec7e8c.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-deccara-changes-attributes) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/8c/8c733bc52328276e1de7a657922177be6f41aca6a6d0600061969d51ccb8aef7.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-deccara-changes-attributes)<br><sub>Earlier runs: [2026-11-22T222500Z-479a](../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a.tar.zst), [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/2e/2e2341c058e5dc576f50dc9345d0097ab78887134d6774d2d036f14c3e832f9c.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-deccara-changes-attributes)<br><sub>Earlier runs: [2026-11-22T233538Z-edf7](../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7.tar.zst), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-rectangles-deccara-changes-attributes)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ not checked yet | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-deccara-changes-attributes"><img src="../../../../results/media/87/87f0cb68f4f82d933519ce4bd4c991b4979b46e233769e04e558d01b8060a3f0.gif" alt="animation demo" width="240"></a> |

Selected cold-run evidence: [ghostty-vt--dec-vt420](../../../../results/matrix/ghostty-vt--dec-vt420.md), [ghostty-vt--dec-vt520](../../../../results/matrix/ghostty-vt--dec-vt520.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 9, Change Attributes in Rectangular Area (DECCARA), p. 167 to 168, and Notes on DECCARA, p. 169
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECCARA, p. 5-173
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECCARA—Change Attributes in Rectangular Area

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECCARA: CSI Pt;Pl;Pb;Pr;Ps$ r`</sub>
