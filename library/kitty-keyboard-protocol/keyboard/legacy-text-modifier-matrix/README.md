# Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

## What you should see

The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)<br><sub>Earlier runs: [2026-11-27T102358Z-a97d](../../../../results/alacritty/pairs/2026-11-27T102358Z-a97d.tar.zst), [2026-11-27T101938Z-003e](../../../../results/alacritty/pairs/2026-11-27T101938Z-003e.tar.zst), [2026-11-27T101610Z-02cc](../../../../results/alacritty/pairs/2026-11-27T101610Z-02cc.tar.zst), [2026-11-27T101344Z-ff0c](../../../../results/alacritty/pairs/2026-11-27T101344Z-ff0c.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"><img src="../../../../results/media/6d/6d76196275368f47a7fdf4c734f0e4a5f740feb99574ccfb766803f7a5926071.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)<br><sub>Earlier runs: [2026-11-27T052220Z-5204](../../../../results/contour/pairs/2026-11-27T052220Z-5204.tar.zst), [2026-11-27T051922Z-b5aa](../../../../results/contour/pairs/2026-11-27T051922Z-b5aa.tar.zst), [2026-11-27T050623Z-1138](../../../../results/contour/pairs/2026-11-27T050623Z-1138.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"><img src="../../../../results/media/6d/6d76196275368f47a7fdf4c734f0e4a5f740feb99574ccfb766803f7a5926071.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)<br><sub>Earlier runs: [2026-11-27T105759Z-e557](../../../../results/foot/pairs/2026-11-27T105759Z-e557.tar.zst), [2026-11-27T105457Z-6581](../../../../results/foot/pairs/2026-11-27T105457Z-6581.tar.zst), [2026-11-27T105032Z-4194](../../../../results/foot/pairs/2026-11-27T105032Z-4194.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"><img src="../../../../results/media/b6/b692e9fcda84677117b0d8bfddee51fb9b01808b9e2a1d97e0cef71da56c67b1.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)<br><sub>Earlier runs: [2026-11-27T094122Z-5559](../../../../results/kitty/pairs/2026-11-27T094122Z-5559.tar.zst), [2026-11-27T092331Z-3cc2](../../../../results/kitty/pairs/2026-11-27T092331Z-3cc2.tar.zst), [2026-11-27T092016Z-49eb](../../../../results/kitty/pairs/2026-11-27T092016Z-49eb.tar.zst), [2026-11-27T091532Z-067f](../../../../results/kitty/pairs/2026-11-27T091532Z-067f.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"><img src="../../../../results/media/c2/c2dd8b9ac040dfa36f2a863c4bdf76c43014842602f5df872eb23cf70999601d.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)<br><sub>Earlier runs: [2026-11-27T040028Z-6649](../../../../results/rio/pairs/2026-11-27T040028Z-6649.tar.zst), [2026-11-27T035210Z-61b4](../../../../results/rio/pairs/2026-11-27T035210Z-61b4.tar.zst), [2026-11-27T034757Z-cd49](../../../../results/rio/pairs/2026-11-27T034757Z-cd49.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"><img src="../../../../results/media/aa/aa969d9912fadd26cd0568abf2503f6ca464a11cfbe1150ab3d8d3bbe2bef299.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)<br><sub>Earlier runs: [2026-11-27T114105Z-9d2f](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T114105Z-9d2f.tar.zst), [2026-11-27T113622Z-ff28](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T113622Z-ff28.tar.zst), [2026-11-27T113229Z-1027](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T113229Z-1027.tar.zst), [2026-11-27T112911Z-538a](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T112911Z-538a.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"><img src="../../../../results/media/2c/2c775d37a40cc6b0179065629095ace7f859ca04a389927ffeb636735b781ede.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Kitty kept most Ctrl+Shift letter, digit and punctuation chords for its own shortcuts, and four of them stopped the run. For some shifted characters it also encoded the legacy control character rather than the report in the written rule.

## How we know

Reviewed; the sources disagree.

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy text keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy ctrl mapping of ASCII keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
