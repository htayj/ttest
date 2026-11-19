# Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

## What you should see

The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

## The original

![Trying a tiny picture without keeping it as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **kitty in an isolated X11 window** <sub>`kitty 0.50.0` · run `2026-11-16T144928Z-f567`, 2026-11-16T14:49:28Z, test `kitty-graphics-protocol/graphics/query-rgb-replies#demo`</sub>

*Caveat:* kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--kitty-graphics-protocol](../../../../results/matrix/alacritty--kitty-graphics-protocol.md), [foot--kitty-graphics-protocol](../../../../results/matrix/foot--kitty-graphics-protocol.md), [ghostty--kitty-graphics-protocol](../../../../results/matrix/ghostty--kitty-graphics-protocol.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-graphics-protocol](../../../../results/matrix/kitty--kitty-graphics-protocol.md), [st--kitty-graphics-protocol](../../../../results/matrix/st--kitty-graphics-protocol.md), [urxvt--kitty-graphics-protocol](../../../../results/matrix/urxvt--kitty-graphics-protocol.md), [wezterm--kitty-graphics-protocol](../../../../results/matrix/wezterm--kitty-graphics-protocol.md), [xterm--kitty-graphics-protocol](../../../../results/matrix/xterm--kitty-graphics-protocol.md), [xterm-102--kitty-graphics-protocol](../../../../results/matrix/xterm-102--kitty-graphics-protocol.md), [xterm-220--kitty-graphics-protocol](../../../../results/matrix/xterm-220--kitty-graphics-protocol.md), [xterm-220-8bit--kitty-graphics-protocol](../../../../results/matrix/xterm-220-8bit--kitty-graphics-protocol.md), [xterm-220-udk--kitty-graphics-protocol](../../../../results/matrix/xterm-220-udk--kitty-graphics-protocol.md), [xterm-320--kitty-graphics-protocol](../../../../results/matrix/xterm-320--kitty-graphics-protocol.md), [xterm-420--kitty-graphics-protocol](../../../../results/matrix/xterm-420--kitty-graphics-protocol.md), [xterm-520--kitty-graphics-protocol](../../../../results/matrix/xterm-520--kitty-graphics-protocol.md), [xterm-525--kitty-graphics-protocol](../../../../results/matrix/xterm-525--kitty-graphics-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — Querying support and available transmission mediums
- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — Suppressing responses from the terminal
- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — Control data reference, keys a, q, f, t, s, v, i and p

A verification status is the catalog's recorded assessment, not a freshness check. A historical run can still be linked even when its source has changed or the case needs to be tested again.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · origin kitty · home `kitty-graphics-protocol` · sequences `APC G ST`</sub>
