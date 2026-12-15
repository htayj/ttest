# Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

## What you should see

Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

## The original

![Picking any colour by its red, green and blue amounts as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222116Z-2429`, 2026-11-15T22:21:16Z, test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The semicolon spelling comes from KDE Konsole; xterm, which adopted it, is the reference here, and the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/57/5726f8852707a466ff84f8d1ade795645360ea03a8b6b24600c0c7eed9fa329f.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/0f/0fa11cc45e1ef5d0466179dcc5d8ddfc63754d8c2979055e2db06437a8fd6111.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)<br><sub>Earlier runs: [2026-11-15T222118Z-cab0](../../../../results/ghostty-vt/run-2026-11-15T222118Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)</sub> | Indexed (88/256) and direct-colour SGR 38/48 | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/57/5726f8852707a466ff84f8d1ade795645360ea03a8b6b24600c0c7eed9fa329f.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/0f/0fa11cc45e1ef5d0466179dcc5d8ddfc63754d8c2979055e2db06437a8fd6111.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/38/38bea5ae7b1e7b8a98fae51fdf4c21c4a2919bb000ac8a315b4dba7234a91ad6.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/38/38bea5ae7b1e7b8a98fae51fdf4c21c4a2919bb000ac8a315b4dba7234a91ad6.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/38/38bea5ae7b1e7b8a98fae51fdf4c21c4a2919bb000ac8a315b4dba7234a91ad6.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)<br><sub>Earlier runs: [2026-11-15T222116Z-2429](../../../../results/xterm-420/run-2026-11-15T222116Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)</sub> | Indexed (88/256) and direct-colour SGR 38/48 | ✅ pass | <a href="../../../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/38/38bea5ae7b1e7b8a98fae51fdf4c21c4a2919bb000ac8a315b4dba7234a91ad6.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"><img src="../../../../results/media/28/28e90c32d905a665c80c62eca63003b85c7a78c5496974c0dabe0006ec28ad44.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-extended-sgr-color](../../../../results/matrix/xterm-420--xterm-extended-sgr-color.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Pm m, Character Attributes (SGR), "This variation on ISO-8613-6 is supported for compatibility with KDE konsole", Ps = 3 8 ; 2 ; Pr ; Pg ; Pb and Ps = 4 8 ; 2 ; Pr ; Pg ; Pb
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), m -&gt; SGR

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · origin konsole · home `xterm-extended-sgr-color` · sequences `SGR: CSI 38;2;Pr;Pg;Pb m`, `SGR: CSI 48;2;Pr;Pg;Pb m`</sub>
