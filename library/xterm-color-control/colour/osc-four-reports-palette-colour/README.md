# Asking what colour a palette entry really is

The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. A program can ask what colour an entry really is, for example to pick text colours that stay readable, or to save the palette before changing it and put it back later.

## What you should see

The terminal was asked what colour entry 1 of its palette is (the colour programs get when they ask for red). The line "Terminal answered:" must start like the line "Correct answer:" above it, ESC \] 4 ; 1 ; r g b :, followed by three groups of hexadecimal digits for red, green and blue, and end with ESC \\. xterm's default red is c d c d / 0 0 0 0 / 0 0 0 0; other terminals have other reds. "(no answer)" means the terminal does not tell.

## The original

![Asking what colour a palette entry really is as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222111Z-46fe`, 2026-11-15T22:21:11Z, test `xterm-color-control/colour/osc-four-reports-palette-colour#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the palette controls come from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/2b/2bd0681994aac5a50b3bdd708787d2f747c6bdf2cee088bc4a97cb1e3d0812e3.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/03/03d20ceffad38a853d1b037d3c832f40e702ee7868b6c3276dbfce3ab0962f6d.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)<br><sub>Earlier runs: [2026-11-20T210713Z-2aa0](../../../../results/ghostty-vt/references/2026-11-20T210713Z-2aa0.tar.zst), [2026-11-15T222112Z-8653](../../../../results/ghostty-vt/run-2026-11-15T222112Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)</sub> | XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/2b/2bd0681994aac5a50b3bdd708787d2f747c6bdf2cee088bc4a97cb1e3d0812e3.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/03/03d20ceffad38a853d1b037d3c832f40e702ee7868b6c3276dbfce3ab0962f6d.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/c4/c49ad412fa8ec0f6520a5e497fdb5f112f9879971f88f646187b8165490b26ba.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/c4/c49ad412fa8ec0f6520a5e497fdb5f112f9879971f88f646187b8165490b26ba.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/c4/c49ad412fa8ec0f6520a5e497fdb5f112f9879971f88f646187b8165490b26ba.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)<br><sub>Earlier runs: [2026-11-15T222111Z-46fe](../../../../results/xterm-420/run-2026-11-15T222110Z.lisp.card.md#xterm-color-control-colour-osc-four-reports-palette-colour)</sub> | XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) | ✅ pass | <a href="../../../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/c4/c49ad412fa8ec0f6520a5e497fdb5f112f9879971f88f646187b8165490b26ba.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-color-control-colour-osc-four-reports-palette-colour"><img src="../../../../results/media/42/42c343d38a8d95e06556653a1155e1ebfa75256f53ef5775b1a27045e9faa05b.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-color-control](../../../../results/matrix/xterm-420--xterm-color-control.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Operating System Commands, OSC Ps ; Pt ST, Ps = 4 ; c ; spec, Change Color Number c; "If a ? is given rather than a name or RGB specification, xterm replies with a control sequence of the same form"

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-color-control/colour/osc-four-reports-palette-colour` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-color-control` · sequences `OSC 4;Pc;? ST`</sub>
