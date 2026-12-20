# Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

## What you should see

Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

## The original

![Turning off bold without turning off faint as the original showed it](exemplar.png)

Captured on **kitty in an isolated X11 window**.

<details><summary>About this capture</summary>

- `kitty 0.50.0` · run `2026-11-16T172317Z-ebf9`, 2026-11-16T17:23:17Z, test `kitty/sgr/sgr-221-resets-only-bold#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Native kitty on an owned virtual X display. This is kitty's own extension; a state reply and an unreviewed image remain separate observations, not automatic appearance verification.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❔ not checked yet | <a href="../../../../results/alacritty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/56/564c8346cdf298fb0079cf89fed97724d89c6e22a6ab87275721952f411dea59.png" alt="screenshot demo" width="240"></a> |
| [common-term in an isolated X11 window](../../../../results/common-term/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/common-term/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/b1/b1c249ec55e56a623ebac219cce9a62beec72ddf43bbc97467d143a30a775d21.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/contour/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/b8/b8c27ee366470aaa01eeb1bf43566771073055f76d6b55d9d0368ea3f11c80a9.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/foot/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/27/275cd4f1f6c6f027b0a94103512d82962adc19ac54abbfe12ed30c8fc73def7c.png" alt="screenshot demo" width="240"></a> |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/ghostty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/03/039cc94cf93ef38b04c84129a7bc3351726dc2a2c2016a6763835f3cf840620c.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold)<br><sub>Earlier runs: [2026-11-20T203015Z-675e](../../../../results/ghostty-vt/references/2026-11-20T203015Z-675e.tar.zst), [2026-11-20T203001Z-b65d](../../../../results/ghostty-vt/references/2026-11-20T203001Z-b65d.tar.zst), [2026-11-16T172228Z-cc77](../../../../results/ghostty-vt/references/2026-11-16T172228Z-cc77.tar.zst), [2026-11-16T172228Z-62fe](../../../../results/ghostty-vt/references/2026-11-16T172228Z-62fe.tar.zst)</sub> | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/ea/eae9e7b5ef9ce6568a1496e3bb9faee4fbb6dc913e95c0aa6fa6deb735ef7180.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ce/cefa1ddbd371090b3bbeddc3ed55f65bb9f1638605909e5c7dc8969fc4f30852.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold)<br><sub>Earlier runs: [2026-12-19T093143Z-bb55](../../../../results/ghostty-vt/references/2026-12-19T093143Z-bb55.tar.zst)</sub> | kitty, the terminal | ❌ fail | <a href="../../../../results/ghostty-vt/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/ea/eae9e7b5ef9ce6568a1496e3bb9faee4fbb6dc913e95c0aa6fa6deb735ef7180.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ce/cefa1ddbd371090b3bbeddc3ed55f65bb9f1638605909e5c7dc8969fc4f30852.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold)<br><sub>Earlier runs: [2026-11-18T235038Z-e6e3](../../../../results/kitty/pairs/2026-11-18T235038Z-e6e3.tar.zst), [2026-11-17T100542Z-2de7](../../../../results/kitty/pairs/2026-11-17T100542Z-2de7.tar.zst)</sub> | kitty terminal protocol extensions | ✅ pass | <a href="../../../../results/kitty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/3c/3cc312bcc62a7b863bf116bab781cfedcd8fdb137e945dea8064b002792061d9.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty, the terminal | ✅ pass | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/3c/3cc312bcc62a7b863bf116bab781cfedcd8fdb137e945dea8064b002792061d9.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❔ not checked yet | <a href="../../../../results/rio/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/3e/3efa39a11fedbdcfab39b96a0a93a5b14236402bd80c209acdc616db2cc55810.png" alt="screenshot demo" width="240"></a> |
| [st in an isolated X11 window](../../../../results/st/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❔ not checked yet | <a href="../../../../results/st/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/a0/a0c331fbc029e81282fb34efed149df84a1b4fb53c6e3f75390fb65d4c952d9f.png" alt="screenshot demo" width="240"></a> |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❔ not checked yet | <a href="../../../../results/terminal-simulator-vt100/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/b9/b96e9f3f0f9bed9078b3c0147fb0bae39191bfcc1f0d67ca3db328310bf25310.png" alt="screenshot demo" width="240"></a> |
| [tmux inside xterm](../../../../results/tmux-in-xterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/tmux-in-xterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/05/05b8e952739e62c6805375c1b4d0707e3a293548b81e0aae9de9fdefda2d42f5.png" alt="screenshot demo" width="240"></a> |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❔ not checked yet | <a href="../../../../results/urxvt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/8d/8d10d623d827f2466945405bab092b54d6e297ad7a3c4e30e0519f36363bfaf9.png" alt="screenshot demo" width="240"></a> |
| [WezTerm in an isolated X11 window](../../../../results/wezterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/wezterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/d5/d5d19479d1cca3a9c8cfcb6c8ab66d4abea6d026b4e24d9f7a830f601700ba66.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/d5/d5d19479d1cca3a9c8cfcb6c8ab66d4abea6d026b4e24d9f7a830f601700ba66.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-102/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-220/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-220-8bit/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm requesting an eight-bit German VT220 dialect](../../../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-220-udk/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-320/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-420/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-520/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/xterm-525/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/2e/2e9fa502907c68a7aaeb3ec749f1a3c5ada202376268205317b90d7c069ad6c8.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [common-term--kitty](../../../../results/matrix/common-term--kitty.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties: “SGR 221 cancels bold independently of faint, unlike SGR 22 which cancels both.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties; SGR 221 and 222

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · origin kitty · home `kitty` · sequences `SGR: CSI 221 m`</sub>
