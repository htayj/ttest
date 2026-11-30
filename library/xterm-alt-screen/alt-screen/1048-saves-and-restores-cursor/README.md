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
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-20T210211Z-06b1](../../../../results/ghostty-vt/references/2026-11-20T210211Z-06b1/run.lisp.card.md), [2026-11-15T194433Z-b4bb](../../../../results/ghostty-vt/run-2026-11-15T194433Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T193247Z-2cb8](../../../../results/ghostty-vt/run-2026-11-15T193247Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm alternate screen buffer (47, 1046-1049, ED 3) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/ghostty-vt/references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/101/captures/xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/21/captures/xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/101/captures/xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)<br><sub>Earlier runs: [2026-11-15T194431Z-3802](../../../../results/xterm-420/run-2026-11-15T194431Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor), [2026-11-15T193245Z-5601](../../../../results/xterm-420/run-2026-11-15T193245Z.lisp.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)</sub> | XTerm alternate screen buffer (47, 1046-1049, ED 3) | ✅ pass | <a href="../../../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp.evidence/2026-11-21T133650Z-0604/1/11/captures/xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-alt-screen](../../../../results/matrix/xterm-420--xterm-alt-screen.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 4 8, Save cursor as in DECSC
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 8, Restore cursor as in DECRC

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-alt-screen` · sequences `?1048: CSI ?1048 h`, `?1048: CSI ?1048 l`</sub>
