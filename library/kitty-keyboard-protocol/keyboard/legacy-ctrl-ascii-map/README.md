# Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

## What you should see

The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)<br><sub>Earlier runs: [2026-11-27T100328Z-c977](../../../../results/alacritty/pairs/2026-11-27T100328Z-c977.tar.zst), [2026-11-27T100100Z-ceb2](../../../../results/alacritty/pairs/2026-11-27T100100Z-ceb2.tar.zst), [2026-11-27T095532Z-96df](../../../../results/alacritty/pairs/2026-11-27T095532Z-96df.tar.zst), [2026-11-27T094959Z-684b](../../../../results/alacritty/pairs/2026-11-27T094959Z-684b.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)<br><sub>Earlier runs: [2026-11-27T045100Z-5e3a](../../../../results/contour/pairs/2026-11-27T045100Z-5e3a.tar.zst), [2026-11-27T044754Z-186e](../../../../results/contour/pairs/2026-11-27T044754Z-186e.tar.zst), [2026-11-27T044039Z-d6e6](../../../../results/contour/pairs/2026-11-27T044039Z-d6e6.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)<br><sub>Earlier runs: [2026-11-27T103728Z-0aa8](../../../../results/foot/pairs/2026-11-27T103728Z-0aa8.tar.zst), [2026-11-27T103439Z-78be](../../../../results/foot/pairs/2026-11-27T103439Z-78be.tar.zst), [2026-11-27T103133Z-e93d](../../../../results/foot/pairs/2026-11-27T103133Z-e93d.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"><img src="../../../../results/media/ba/ba25ded972fa05d6df5076495ca8f63c36ed4dbf70b9db8b6eb1794d7522460d.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)<br><sub>Earlier runs: [2026-11-27T090536Z-36f4](../../../../results/kitty/pairs/2026-11-27T090536Z-36f4.tar.zst), [2026-11-27T090308Z-7843](../../../../results/kitty/pairs/2026-11-27T090308Z-7843.tar.zst), [2026-11-27T085512Z-b733](../../../../results/kitty/pairs/2026-11-27T085512Z-b733.tar.zst), [2026-11-27T085256Z-f889](../../../../results/kitty/pairs/2026-11-27T085256Z-f889.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)<br><sub>Earlier runs: [2026-11-27T032902Z-9dfd](../../../../results/rio/pairs/2026-11-27T032902Z-9dfd.tar.zst), [2026-11-27T032603Z-bc5e](../../../../results/rio/pairs/2026-11-27T032603Z-bc5e.tar.zst), [2026-11-27T031948Z-2328](../../../../results/rio/pairs/2026-11-27T031948Z-2328.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)<br><sub>Earlier runs: [2026-11-27T111529Z-4de9](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T111529Z-4de9.tar.zst), [2026-11-27T111302Z-b451](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T111302Z-b451.tar.zst), [2026-11-27T110918Z-20f4](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T110918Z-20f4.tar.zst), [2026-11-27T110630Z-a82a](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T110630Z-a82a.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"><img src="../../../../results/media/1b/1be8a3e30dbb6d016136fa0559969ecbaec1783321d4031c2fa2d5e170e1dc7b.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Some shortcuts went to Kitty instead of the program. For other shifted keys, the written rule and Kitty’s encoding differ.

## How we know

Reviewed; the sources disagree.

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy ctrl mapping of ASCII keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy text keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
