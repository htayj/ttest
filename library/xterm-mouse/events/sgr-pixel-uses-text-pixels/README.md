# Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Reporting mouse position in pixels as the original showed it](exemplar.png)

Captured on **Native xterm in an isolated X11 window**.

<details><summary>About this capture</summary>

- `xterm 412` · run `2026-11-16T172207Z-c3ba`, 2026-11-16T17:22:07Z, test `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels)<br><sub>Earlier runs: [2026-11-16T171914Z-d73a](../../../../results/ghostty-vt/references/2026-11-16T171914Z-d73a/xterm-mouse-events-sgr-pixel-uses-text-pixels-scored.lisp), [2026-11-16T171914Z-b2e8](../../../../results/ghostty-vt/references/2026-11-16T171914Z-b2e8/xterm-mouse-events-sgr-pixel-uses-text-pixels-demo.lisp)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/events/sgr-pixel-uses-text-pixels--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/events/sgr-pixel-uses-text-pixels--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/events/sgr-pixel-uses-text-pixels--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels)<br><sub>Earlier runs: [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/36/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/36/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels)<br><sub>Earlier runs: [2026-11-17T035027Z-c4bd](../../../../results/xterm/pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.card.md), [2026-11-16T172207Z-c3ba](../../../../results/xterm/references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-21T000500Z-6519/run.lisp.evidence/2026-11-21T000500Z-6519/1/16/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png"><img src="../../../../results/xterm/pairs/2026-11-21T000500Z-6519/run.lisp.evidence/2026-11-21T000500Z-6519/1/16/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels)<br><sub>Earlier runs: [2026-11-18T164151Z-66d4](../../../../results/xterm-420/pairs/2026-11-18T164151Z-66d4/run.lisp.card.md), [2026-11-18T164125Z-764b](../../../../results/xterm-420/pairs/2026-11-18T164125Z-764b/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017/run.lisp.evidence/2026-11-21T131023Z-c017/1/10/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017/run.lisp.evidence/2026-11-21T131023Z-c017/1/10/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-mouse](../../../../results/matrix/alacritty--xterm-mouse.md), [foot--xterm-mouse](../../../../results/matrix/foot--xterm-mouse.md), [ghostty--xterm-mouse](../../../../results/matrix/ghostty--xterm-mouse.md), [kitty--xterm-mouse](../../../../results/matrix/kitty--xterm-mouse.md), [st--xterm-mouse](../../../../results/matrix/st--xterm-mouse.md), [urxvt--xterm-mouse](../../../../results/matrix/urxvt--xterm-mouse.md), [wezterm--xterm-mouse](../../../../results/matrix/wezterm--xterm-mouse.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-mouse](../../../../results/matrix/xterm--xterm-mouse.md), [xterm-102--xterm-mouse](../../../../results/matrix/xterm-102--xterm-mouse.md), [xterm-220--xterm-mouse](../../../../results/matrix/xterm-220--xterm-mouse.md), [xterm-220-8bit--xterm-mouse](../../../../results/matrix/xterm-220-8bit--xterm-mouse.md), [xterm-220-udk--xterm-mouse](../../../../results/matrix/xterm-220-udk--xterm-mouse.md), [xterm-320--xterm-mouse](../../../../results/matrix/xterm-320--xterm-mouse.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-mouse](../../../../results/matrix/xterm-420--xterm-mouse.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Mouse Tracking, Extended coordinates, SGR-Pixels (1016)
- [xterm selection and mouse implementation (button.c)](https://invisible-island.net/archives/xterm/xterm-412.tgz), XTerm Patch #412 (2026-10-11); button.c SHA256 a14b0dd0b177d54a1a339b5be13050c346178b065295195bf1b9763f82d714ec; X11-style licence; research only — EmitMousePosition: SET\_PIXEL\_POSITION\_MOUSE emits the zero-based text position plus one

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · origin xterm · home `xterm-mouse` · sequences `?1000: CSI ?1000 h`, `?1016: CSI ?1016 h`</sub>
