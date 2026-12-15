# The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

## What you should see

The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T144816Z-bb05](../../../../results/alacritty/pairs/2026-11-27T144816Z-bb05.tar.zst), [2026-11-27T144312Z-228e](../../../../results/alacritty/pairs/2026-11-27T144312Z-228e.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T043629Z-e547](../../../../results/contour/pairs/2026-11-27T043629Z-e547.tar.zst), [2026-11-27T043325Z-ebef](../../../../results/contour/pairs/2026-11-27T043325Z-ebef.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/media/42/42fd78e957e9fd00bcb739327e5adc35a6dd39c4dbe330a3e9b7e8540369284f.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T142408Z-5c6b](../../../../results/foot/pairs/2026-11-27T142408Z-5c6b.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/media/8e/8e7163550ea36db0bb9f97426031b1c0536bf66a1443ccbd59b1d345072dc075.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | kitty, the terminal | ❌ fail | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/media/c3/c315cd3484af774cdb1a907028afe078be0eb6a37358562125adaec3e9491a8a.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T140505Z-a293](../../../../results/kitty/pairs/2026-11-27T140505Z-a293.tar.zst), [2026-11-27T135522Z-1fc0](../../../../results/kitty/pairs/2026-11-27T135522Z-1fc0.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T031633Z-e763](../../../../results/rio/pairs/2026-11-27T031633Z-e763.tar.zst), [2026-11-27T031331Z-fcd0](../../../../results/rio/pairs/2026-11-27T031331Z-fcd0.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/media/5f/5f795a6c22b244101b3aca7f32043fce2207acbe30191b63216aa6f1d78a58cf.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T151041Z-07db](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151041Z-07db.tar.zst), [2026-11-27T150526Z-18f9](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150526Z-18f9.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Kitty reports the previous Num Lock state on the lock press. Some keypad gestures also cannot be produced on the test layout.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes; Functional key definitions: “Keypad keys have their own identities in enhanced reports, including separate numbers for digit and navigation keys. The lock key’s own report must also account for its change of state.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Functional key definitions
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Report all keys as escape codes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
