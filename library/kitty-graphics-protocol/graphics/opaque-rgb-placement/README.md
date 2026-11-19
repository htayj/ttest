# Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

## What you should see

In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The bottom line warns that replies alone do not prove these squares appeared. The earlier placement-checkpoint capture is preparation evidence: the squares may not have appeared yet, and the bottom warning is not written until afterward.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The independently inspected images remain diagnostic: no approved regression baseline or automated pixel-conformance verdict is implied.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--kitty-graphics-protocol](../../../../results/matrix/alacritty--kitty-graphics-protocol.md), [foot--kitty-graphics-protocol](../../../../results/matrix/foot--kitty-graphics-protocol.md), [ghostty--kitty-graphics-protocol](../../../../results/matrix/ghostty--kitty-graphics-protocol.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-graphics-protocol](../../../../results/matrix/kitty--kitty-graphics-protocol.md), [st--kitty-graphics-protocol](../../../../results/matrix/st--kitty-graphics-protocol.md), [urxvt--kitty-graphics-protocol](../../../../results/matrix/urxvt--kitty-graphics-protocol.md), [wezterm--kitty-graphics-protocol](../../../../results/matrix/wezterm--kitty-graphics-protocol.md), [xterm--kitty-graphics-protocol](../../../../results/matrix/xterm--kitty-graphics-protocol.md), [xterm-102--kitty-graphics-protocol](../../../../results/matrix/xterm-102--kitty-graphics-protocol.md), [xterm-220--kitty-graphics-protocol](../../../../results/matrix/xterm-220--kitty-graphics-protocol.md), [xterm-220-8bit--kitty-graphics-protocol](../../../../results/matrix/xterm-220-8bit--kitty-graphics-protocol.md), [xterm-220-udk--kitty-graphics-protocol](../../../../results/matrix/xterm-220-udk--kitty-graphics-protocol.md), [xterm-320--kitty-graphics-protocol](../../../../results/matrix/xterm-320--kitty-graphics-protocol.md), [xterm-420--kitty-graphics-protocol](../../../../results/matrix/xterm-420--kitty-graphics-protocol.md), [xterm-520--kitty-graphics-protocol](../../../../results/matrix/xterm-520--kitty-graphics-protocol.md), [xterm-525--kitty-graphics-protocol](../../../../results/matrix/xterm-525--kitty-graphics-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — RGB and RGBA data, f=24
- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — Display images on screen; Controlling displayed image layout
- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — Control data reference, keys a, q, s, v, c, r and C

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · origin kitty · home `kitty-graphics-protocol` · sequences `APC G ST`</sub>
