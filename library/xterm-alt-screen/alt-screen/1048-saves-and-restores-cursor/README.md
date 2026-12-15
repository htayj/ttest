# Remembering the cursor position with the screen-switching codes

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

## What you should see

The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

## The original

![Remembering the cursor position with the screen-switching codes as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1048 comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/ab/abbad0652530876dae5feac1c879172f9d8f935a085c66b5881bb6d748e9d662.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/9f/9f6dd6eaa831d8eb21a5d53162ab6058bb7e6597a59843c463fb295e85e2e6fb.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-20T210211Z-06b1](../../../../results/ghostty-vt/references/2026-11-20T210211Z-06b1.tar.zst), [2026-11-15T194433Z-b4bb](../../../../results/ghostty-vt/run-2026-11-15T194433Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T193247Z-2cb8](../../../../results/ghostty-vt/run-2026-11-15T193247Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm alternate screen buffer (47, 1046-1049, ED 3) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/ab/abbad0652530876dae5feac1c879172f9d8f935a085c66b5881bb6d748e9d662.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/9f/9f6dd6eaa831d8eb21a5d53162ab6058bb7e6597a59843c463fb295e85e2e6fb.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/09/09e5342b13002c29fde582605e3444265a83083e9b5f6a136a7d72a8188eb67f.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/09/09e5342b13002c29fde582605e3444265a83083e9b5f6a136a7d72a8188eb67f.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/09/09e5342b13002c29fde582605e3444265a83083e9b5f6a136a7d72a8188eb67f.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-15T194431Z-3802](../../../../results/xterm-420/run-2026-11-15T194431Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T193245Z-5601](../../../../results/xterm-420/run-2026-11-15T193245Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm alternate screen buffer (47, 1046-1049, ED 3) | ✅ pass | <a href="../../../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/09/09e5342b13002c29fde582605e3444265a83083e9b5f6a136a7d72a8188eb67f.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/media/63/63d45f18e4a13b5c03a957968fe24117c132576afcca08853c18b124f56a76bc.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-alt-screen](../../../../results/matrix/xterm-420--xterm-alt-screen.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 4 8, Save cursor as in DECSC
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 8, Restore cursor as in DECRC

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-alt-screen` · sequences `?1048: CSI ?1048 h`, `?1048: CSI ?1048 l`</sub>
