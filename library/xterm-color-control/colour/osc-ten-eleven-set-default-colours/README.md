# Changing the terminal's own text and background colours

Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. A program can change them, which recolours the whole window at once, and can ask for them; editors ask for the background to decide whether a light or a dark colour theme will be readable.

## What you should see

The default text colour was changed to yellow and the default background to dark navy blue, so the whole window must show yellow text on navy. Below, the terminal was asked for both; the two "Terminal answered:" lines must read ESC \] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\ and ESC \] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\, each like the "Correct answer:" line above it. The terminal's usual colours, or other digits, mean the change was ignored.

## The original

![Changing the terminal's own text and background colours as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222111Z-46fe`, 2026-11-15T22:21:11Z, test `xterm-color-control/colour/osc-ten-eleven-set-default-colours#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where these dynamic colour controls come from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-color-control/colour/osc-ten-eleven-set-default-colours--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-color-control/colour/osc-ten-eleven-set-default-colours--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)<br><sub>Earlier runs: [2026-11-20T210713Z-2aa0](../../../../results/ghostty-vt/references/2026-11-20T210713Z-2aa0/run.lisp.card.md), [2026-11-15T222112Z-8653](../../../../results/ghostty-vt/run-2026-11-15T222112Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)</sub> | XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/ghostty-vt/references/2026-11-20T210721Z-b31c/run.lisp.evidence/xterm-color-control/colour/osc-ten-eleven-set-default-colours--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T210721Z-b31c/run.lisp.evidence/xterm-color-control/colour/osc-ten-eleven-set-default-colours--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/80/captures/xterm-color-control-colour-osc-ten-eleven-set-default-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/xterm/pairs/2026-11-28T172839Z-5c75/run.lisp.evidence/2026-11-28T172839Z-5c75/1/42/captures/xterm-color-control-colour-osc-ten-eleven-set-default-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/80/captures/xterm-color-control-colour-osc-ten-eleven-set-default-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)<br><sub>Earlier runs: [2026-11-15T222111Z-46fe](../../../../results/xterm-420/run-2026-11-15T222110Z.lisp.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours)</sub> | XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) | ✅ pass | <a href="../../../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/xterm-420/pairs/2026-11-21T134134Z-bfbf/run.lisp.evidence/2026-11-21T134134Z-bfbf/1/10/captures/xterm-color-control-colour-osc-ten-eleven-set-default-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-color-control/colour/osc-ten-eleven-set-default-colours--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-color-control](../../../../results/matrix/xterm-420--xterm-color-control.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Operating System Commands, OSC Ps ; Pt ST, Ps = 1 0, Change VT100 text foreground color to Pt; Ps = 1 1, Change VT100 text background color to Pt; "If a ? is given ... xterm replies with a control sequence of the same form"
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — RESOURCES, VT100 Widget Resources, allowColorOps

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-color-control/colour/osc-ten-eleven-set-default-colours` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-color-control` · sequences `OSC 10;Pt ST`, `OSC 11;Pt ST`</sub>
