# Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

## What you should see

The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"><img src="../../../../results/media/fc/fc2f813905dff308694a3ba5b06703613f9ac210d4b1f224e5fbd1d362a19afd.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"><img src="../../../../results/media/dd/ddb2774ec0f118fbea894d492e4fc7e024e43b2361b2f25dec234991d6997375.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"><img src="../../../../results/media/0f/0f5ce72c75bfc8d0f267ca7cc555ad657cd62edbd776d5fa1df4089ee41f9d35.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask)<br><sub>Earlier runs: [2026-11-27T192637Z-eef0](../../../../results/kitty/pairs/2026-11-27T192637Z-eef0.tar.zst), [2026-11-27T141344Z-7959](../../../../results/kitty/pairs/2026-11-27T141344Z-7959.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"><img src="../../../../results/media/d2/d2680b45fadfbd74f0165f5fa4dddc28b6c4d35616bade18f4a28019a6d69a18.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"><img src="../../../../results/media/68/680b39db855d5dee92b8791ec31f8afd0b9fe5b416e29b1b1f7f51165e215b24.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"><img src="../../../../results/media/bc/bc2f906d5e92879fdd384a299775a090f84da243cc1188f588c7c1241df4ce6d.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers, lines 195–219; Report all keys as escape codes: “Super, Hyper and Meta have distinct values. When several are held their bits combine; the report of the modifier key itself includes the effect of the event.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Report all keys as escape codes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
