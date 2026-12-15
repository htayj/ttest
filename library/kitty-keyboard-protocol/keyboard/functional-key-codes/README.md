# Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

## What you should see

The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T144049Z-4b0b](../../../../results/alacritty/pairs/2026-11-27T144049Z-4b0b.tar.zst), [2026-11-27T143826Z-d3e4](../../../../results/alacritty/pairs/2026-11-27T143826Z-d3e4.tar.zst), [2026-11-27T143602Z-8147](../../../../results/alacritty/pairs/2026-11-27T143602Z-8147.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/media/70/708f3f59ed7a99e8f5b90f95d78179db961d15db2305420ceea2744f1d59e831.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T043018Z-23ba](../../../../results/contour/pairs/2026-11-27T043018Z-23ba.tar.zst), [2026-11-27T042606Z-9855](../../../../results/contour/pairs/2026-11-27T042606Z-9855.tar.zst), [2026-11-27T042120Z-6ff4](../../../../results/contour/pairs/2026-11-27T042120Z-6ff4.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/media/70/708f3f59ed7a99e8f5b90f95d78179db961d15db2305420ceea2744f1d59e831.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T142120Z-3d11](../../../../results/foot/pairs/2026-11-27T142120Z-3d11.tar.zst), [2026-11-27T141829Z-3c86](../../../../results/foot/pairs/2026-11-27T141829Z-3c86.tar.zst), [2026-11-27T141531Z-0e68](../../../../results/foot/pairs/2026-11-27T141531Z-0e68.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/media/b8/b8aeb2df0d047a83d457fe6ea3a3e52748b3663d1dd066ebbdecd8a6bad99e6c.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes) | kitty, the terminal | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/media/b7/b7490fc04b3c24d5dfbf8d876dddc536dd637529df3356210ce2124d9ca2292c.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T135522Z-1fc0](../../../../results/kitty/pairs/2026-11-27T135522Z-1fc0.tar.zst), [2026-11-27T135255Z-363a](../../../../results/kitty/pairs/2026-11-27T135255Z-363a.tar.zst), [2026-11-27T135026Z-166b](../../../../results/kitty/pairs/2026-11-27T135026Z-166b.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> |  |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T031033Z-3dc6](../../../../results/rio/pairs/2026-11-27T031033Z-3dc6.tar.zst), [2026-11-27T030737Z-e5c8](../../../../results/rio/pairs/2026-11-27T030737Z-e5c8.tar.zst), [2026-11-27T030427Z-45f3](../../../../results/rio/pairs/2026-11-27T030427Z-45f3.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/media/99/999c65d74e775f1adced12cc02ec2e547199f968fafe9db01ec531a9f557c6b6.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T150256Z-158d](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150256Z-158d.tar.zst), [2026-11-27T150026Z-91c3](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150026Z-91c3.tar.zst), [2026-11-27T145755Z-8554](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T145755Z-8554.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/media/69/69ff84b01b2f6d82453f9ebca2d32b92aec1e1265ea180958c33e025fb1d6e6b.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** The keyboard map does not provide every key in the table. Results for the available keys cannot establish the whole table.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Functional key definitions, lines 591–671: “Function and navigation keys have assigned codes. Some have more than one permitted representation. Being in the table does not mean a keyboard can produce the key.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Functional key definitions
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
