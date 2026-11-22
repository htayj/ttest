# Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

## What you should see

The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

## The original

![Choosing how mouse reports are spelled as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the SGR mouse encoding comes from (1015 is rxvt-unicode's, adopted by xterm), so xterm is the reference; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | XTerm extensions (xterm-originated control functions, modes and protocols) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive)<br><sub>Earlier runs: [2026-11-15T194439Z-cfae](../../../../results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive), [2026-11-15T193253Z-96ca](../../../../results/ghostty-vt/run-2026-11-15T193253Z.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T194437Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive)<br><sub>Earlier runs: [2026-11-15T194437Z-a6da](../../../../results/xterm-420/run-2026-11-15T194437Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive), [2026-11-15T193251Z-3b7c](../../../../results/xterm-420/run-2026-11-15T193251Z.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T135039Z-d3a8/run.lisp.evidence/2026-11-21T135039Z-d3a8/1/28/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T135039Z-d3a8/run.lisp.evidence/2026-11-21T135039Z-d3a8/1/28/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-mouse](../../../../results/matrix/alacritty--xterm-mouse.md), [foot--xterm-mouse](../../../../results/matrix/foot--xterm-mouse.md), [ghostty--xterm-mouse](../../../../results/matrix/ghostty--xterm-mouse.md), [kitty--xterm-mouse](../../../../results/matrix/kitty--xterm-mouse.md), [st--xterm-mouse](../../../../results/matrix/st--xterm-mouse.md), [urxvt--xterm-mouse](../../../../results/matrix/urxvt--xterm-mouse.md), [wezterm--xterm-mouse](../../../../results/matrix/wezterm--xterm-mouse.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-mouse](../../../../results/matrix/xterm--xterm-mouse.md), [xterm-102--xterm-mouse](../../../../results/matrix/xterm-102--xterm-mouse.md), [xterm-220--xterm-mouse](../../../../results/matrix/xterm-220--xterm-mouse.md), [xterm-220-8bit--xterm-mouse](../../../../results/matrix/xterm-220-8bit--xterm-mouse.md), [xterm-220-udk--xterm-mouse](../../../../results/matrix/xterm-220-udk--xterm-mouse.md), [xterm-320--xterm-mouse](../../../../results/matrix/xterm-320--xterm-mouse.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-mouse](../../../../results/matrix/xterm-420--xterm-mouse.md), [xterm-520--xterm-mouse](../../../../results/matrix/xterm-520--xterm-mouse.md), [xterm-525--xterm-mouse](../../../../results/matrix/xterm-525--xterm-mouse.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 0 6, Enable SGR Mouse Mode; Ps = 1 0 1 5, Enable urxvt Mouse Mode
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Mouse Tracking, "There are two sets of mutually exclusive modes: mouse protocol, protocol encoding"

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status verified · origin xterm · home `xterm-mouse` · sequences `?1006: CSI ?1006 h`, `?1015: CSI ?1015 h`</sub>
