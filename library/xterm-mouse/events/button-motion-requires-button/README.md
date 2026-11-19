# Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Reporting motion only while a button is held as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **Native xterm in an isolated X11 window** <sub>`xterm 412` · run `2026-11-16T172207Z-c3ba`, 2026-11-16T17:22:07Z, test `xterm-mouse/events/button-motion-requires-button#demo`</sub>

*Caveat:* Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--xterm-mouse](../../../../results/matrix/alacritty--xterm-mouse.md), [foot--xterm-mouse](../../../../results/matrix/foot--xterm-mouse.md), [ghostty--xterm-mouse](../../../../results/matrix/ghostty--xterm-mouse.md), [kitty--xterm-mouse](../../../../results/matrix/kitty--xterm-mouse.md), [st--xterm-mouse](../../../../results/matrix/st--xterm-mouse.md), [urxvt--xterm-mouse](../../../../results/matrix/urxvt--xterm-mouse.md), [wezterm--xterm-mouse](../../../../results/matrix/wezterm--xterm-mouse.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-mouse](../../../../results/matrix/xterm--xterm-mouse.md), [xterm-102--xterm-mouse](../../../../results/matrix/xterm-102--xterm-mouse.md), [xterm-220--xterm-mouse](../../../../results/matrix/xterm-220--xterm-mouse.md), [xterm-220-8bit--xterm-mouse](../../../../results/matrix/xterm-220-8bit--xterm-mouse.md), [xterm-220-udk--xterm-mouse](../../../../results/matrix/xterm-220-udk--xterm-mouse.md), [xterm-320--xterm-mouse](../../../../results/matrix/xterm-320--xterm-mouse.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Mouse Tracking, Button-event tracking

A verification status is the catalog's recorded assessment, not a freshness check. A historical run can still be linked even when its source has changed or the case needs to be tested again.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · origin xterm · home `xterm-mouse` · sequences `?1002: CSI ?1002 h`</sub>
