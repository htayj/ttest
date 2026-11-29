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
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T144049Z-4b0b](../../../../results/alacritty/pairs/2026-11-27T144049Z-4b0b/run.lisp.card.md), [2026-11-27T143826Z-d3e4](../../../../results/alacritty/pairs/2026-11-27T143826Z-d3e4/run.lisp.card.md), [2026-11-27T143602Z-8147](../../../../results/alacritty/pairs/2026-11-27T143602Z-8147/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/alacritty/pairs/2026-11-27T144312Z-228e/run.lisp.evidence/2026-11-27T144312Z-228e/1/7/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T043018Z-23ba](../../../../results/contour/pairs/2026-11-27T043018Z-23ba/run.lisp.card.md), [2026-11-27T042606Z-9855](../../../../results/contour/pairs/2026-11-27T042606Z-9855/run.lisp.card.md), [2026-11-27T042120Z-6ff4](../../../../results/contour/pairs/2026-11-27T042120Z-6ff4/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/contour/pairs/2026-11-27T043325Z-ebef/run.lisp.evidence/2026-11-27T043325Z-ebef/1/10/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T142120Z-3d11](../../../../results/foot/pairs/2026-11-27T142120Z-3d11/run.lisp.card.md), [2026-11-27T141829Z-3c86](../../../../results/foot/pairs/2026-11-27T141829Z-3c86/run.lisp.card.md), [2026-11-27T141531Z-0e68](../../../../results/foot/pairs/2026-11-27T141531Z-0e68/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/foot/pairs/2026-11-27T142408Z-5c6b/run.lisp.evidence/2026-11-27T142408Z-5c6b/1/5/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes) | kitty, the terminal | ❔ unobservable | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/kitty/pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/57/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T135522Z-1fc0](../../../../results/kitty/pairs/2026-11-27T135522Z-1fc0/run.lisp.card.md), [2026-11-27T135255Z-363a](../../../../results/kitty/pairs/2026-11-27T135255Z-363a/run.lisp.card.md), [2026-11-27T135026Z-166b](../../../../results/kitty/pairs/2026-11-27T135026Z-166b/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable |  |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T031033Z-3dc6](../../../../results/rio/pairs/2026-11-27T031033Z-3dc6/run.lisp.card.md), [2026-11-27T030737Z-e5c8](../../../../results/rio/pairs/2026-11-27T030737Z-e5c8/run.lisp.card.md), [2026-11-27T030427Z-45f3](../../../../results/rio/pairs/2026-11-27T030427Z-45f3/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/rio/pairs/2026-11-27T031331Z-fcd0/run.lisp.evidence/2026-11-27T031331Z-fcd0/1/10/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes)<br><sub>Earlier runs: [2026-11-27T150256Z-158d](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150256Z-158d/run.lisp.card.md), [2026-11-27T150026Z-91c3](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150026Z-91c3/run.lisp.card.md), [2026-11-27T145755Z-8554](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T145755Z-8554/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150526Z-18f9/run.lisp.evidence/2026-11-27T150526Z-18f9/1/7/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** The keyboard map does not provide every key in the table. Results for the available keys cannot establish the whole table.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Functional key definitions, lines 591–671: “Function and navigation keys have assigned codes. Some have more than one permitted representation. Being in the table does not mean a keyboard can produce the key.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Functional key definitions
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
