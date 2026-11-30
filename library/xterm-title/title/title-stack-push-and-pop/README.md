# Saving the window title and putting it back later

A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone.

## What you should see

The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC \] l t t e s t - s e c o n d ESC \\; asked at the end, ESC \] l t t e s t - f i r s t ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. If the last answer still says ttest-second, the saved title was not put back; "(no answer)" means the terminal does not report its title.

## The original

![Saving the window title and putting it back later as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222105Z-2399`, 2026-11-15T22:21:05Z, test `xterm-title/title/title-stack-push-and-pop#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the title stack comes from, so it is the reference itself; the picture shows xterm's text area only, so the titles appear only as the terminal's answers.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-title-title-title-stack-push-and-pop)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-title/title/title-stack-push-and-pop--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-title/title/title-stack-push-and-pop--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop)<br><sub>Earlier runs: [2026-11-15T222107Z-2d04](../../../../results/ghostty-vt/run-2026-11-15T222106Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/title-stack-push-and-pop--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/title-stack-push-and-pop--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-title-title-title-stack-push-and-pop)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/108/captures/xterm-title-title-title-stack-push-and-pop--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-title-title-title-stack-push-and-pop) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/30/captures/xterm-title-title-title-stack-push-and-pop--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-title-title-title-stack-push-and-pop)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/108/captures/xterm-title-title-title-stack-push-and-pop--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop)<br><sub>Earlier runs: [2026-11-15T222105Z-2399](../../../../results/xterm-420/run-2026-11-15T222105Z.lisp.card.md#xterm-title-title-title-stack-push-and-pop)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | ✅ pass | <a href="../../../../results/xterm-420/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/xterm-420/pairs/2026-11-21T140054Z-13ea/run.lisp.evidence/2026-11-21T140054Z-13ea/1/7/captures/xterm-title-title-title-stack-push-and-pop--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-title-title-title-stack-push-and-pop) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-title-title-title-stack-push-and-pop"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-title/title/title-stack-push-and-pop--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-title](../../../../results/matrix/xterm-420--xterm-title.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 2 2 ; 0, Save xterm icon and window title on stack; Ps = 2 3 ; 0, Restore xterm icon and window title from stack

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-title/title/title-stack-push-and-pop` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-title` · sequences `XTWINOPS: CSI 22;0 t`, `XTWINOPS: CSI 23;0 t`, `OSC 2;Pt ST`</sub>
