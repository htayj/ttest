# Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

## What you should see

Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

## The original

![Asking to be told when the window gains or loses focus as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-mouse/modes/focus-event-mode-is-stored#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where focus events come from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored)<br><sub>Earlier runs: [2026-11-15T194439Z-cfae](../../../../results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored), [2026-11-15T193253Z-96ca](../../../../results/ghostty-vt/run-2026-11-15T193253Z.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T194437Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored)<br><sub>Earlier runs: [2026-11-15T194437Z-a6da](../../../../results/xterm-420/run-2026-11-15T194437Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored), [2026-11-15T193251Z-3b7c](../../../../results/xterm-420/run-2026-11-15T193251Z.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T135039Z-d3a8/run.lisp.evidence/2026-11-21T135039Z-d3a8/1/30/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T135039Z-d3a8/run.lisp.evidence/2026-11-21T135039Z-d3a8/1/30/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-mouse](../../../../results/matrix/alacritty--xterm-mouse.md), [foot--xterm-mouse](../../../../results/matrix/foot--xterm-mouse.md), [ghostty--xterm-mouse](../../../../results/matrix/ghostty--xterm-mouse.md), [kitty--xterm-mouse](../../../../results/matrix/kitty--xterm-mouse.md), [st--xterm-mouse](../../../../results/matrix/st--xterm-mouse.md), [urxvt--xterm-mouse](../../../../results/matrix/urxvt--xterm-mouse.md), [wezterm--xterm-mouse](../../../../results/matrix/wezterm--xterm-mouse.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-mouse](../../../../results/matrix/xterm--xterm-mouse.md), [xterm-102--xterm-mouse](../../../../results/matrix/xterm-102--xterm-mouse.md), [xterm-220--xterm-mouse](../../../../results/matrix/xterm-220--xterm-mouse.md), [xterm-220-8bit--xterm-mouse](../../../../results/matrix/xterm-220-8bit--xterm-mouse.md), [xterm-220-udk--xterm-mouse](../../../../results/matrix/xterm-220-udk--xterm-mouse.md), [xterm-320--xterm-mouse](../../../../results/matrix/xterm-320--xterm-mouse.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-mouse](../../../../results/matrix/xterm-420--xterm-mouse.md), [xterm-520--xterm-mouse](../../../../results/matrix/xterm-520--xterm-mouse.md), [xterm-525--xterm-mouse](../../../../results/matrix/xterm-525--xterm-mouse.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 0 4, Send FocusIn/FocusOut events
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Mouse Tracking, FocusIn/FocusOut, "can be combined with any of the mouse events"

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status verified · origin xterm · home `xterm-mouse` · sequences `?1004: CSI ?1004 h`</sub>
