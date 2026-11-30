# Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

## What you should see

The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

## The original

![Setting the window title as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222105Z-2399`, 2026-11-15T22:21:05Z, test `xterm-title/title/osc-two-sets-window-title#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm needs before it reports its title. Setting the title began in CDE dtterm; xterm is the reference implementation here. The picture shows xterm's text area only, without the title bar, so the title appears only as the terminal's answer.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-title-title-osc-two-sets-window-title)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-title/title/osc-two-sets-window-title--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-title/title/osc-two-sets-window-title--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title)<br><sub>Earlier runs: [2026-11-15T222107Z-2d04](../../../../results/ghostty-vt/run-2026-11-15T222106Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/osc-two-sets-window-title--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/osc-two-sets-window-title--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-title-title-osc-two-sets-window-title)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/103/captures/xterm-title-title-osc-two-sets-window-title--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-title-title-osc-two-sets-window-title) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/25/captures/xterm-title-title-osc-two-sets-window-title--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-title-title-osc-two-sets-window-title)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/103/captures/xterm-title-title-osc-two-sets-window-title--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title)<br><sub>Earlier runs: [2026-11-15T222105Z-2399](../../../../results/xterm-420/run-2026-11-15T222105Z.lisp.card.md#xterm-title-title-osc-two-sets-window-title)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | ✅ pass | <a href="../../../../results/xterm-420/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/xterm-420/pairs/2026-11-21T140054Z-13ea/run.lisp.evidence/2026-11-21T140054Z-13ea/1/2/captures/xterm-title-title-osc-two-sets-window-title--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-title-title-osc-two-sets-window-title) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-title-title-osc-two-sets-window-title"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-title/title/osc-two-sets-window-title--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-title](../../../../results/matrix/xterm-420--xterm-title.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Operating System Commands, OSC Ps ; Pt ST, Ps = 2, Change Window Title to Pt
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 2 1, Report xterm window's title
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — RESOURCES, VT100 Widget Resources, allowWindowOps

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · origin dtterm · home `xterm-title` · sequences `OSC 2;Pt ST`, `XTWINOPS: CSI 21 t`</sub>
