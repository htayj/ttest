# When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

## What you should see

The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key)<br><sub>Earlier runs: [2026-11-27T145333Z-ac1a](../../../../results/alacritty/pairs/2026-11-27T145333Z-ac1a/run.lisp.card.md), [2026-11-27T145054Z-7a5c](../../../../results/alacritty/pairs/2026-11-27T145054Z-7a5c/run.lisp.card.md), [2026-11-27T140152Z-e658](../../../../results/alacritty/pairs/2026-11-27T140152Z-e658/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/alacritty/pairs/2026-11-27T145613Z-4548/run.lisp.evidence/2026-11-27T145613Z-4548/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key)<br><sub>Earlier runs: [2026-11-27T052617Z-94fe](../../../../results/contour/pairs/2026-11-27T052617Z-94fe/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/contour/pairs/2026-11-27T052930Z-3b9c/run.lisp.evidence/2026-11-27T052930Z-3b9c/1/9/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/foot/pairs/2026-11-27T143256Z-fe56/run.lisp.evidence/2026-11-27T143256Z-fe56/1/8/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key) | kitty, the terminal | ❔ unobservable | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/kitty/pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/15/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key)<br><sub>Earlier runs: [2026-11-27T141055Z-2e19](../../../../results/kitty/pairs/2026-11-27T141055Z-2e19/run.lisp.card.md), [2026-11-27T140808Z-4186](../../../../results/kitty/pairs/2026-11-27T140808Z-4186/run.lisp.card.md), [2026-11-27T140104Z-580e](../../../../results/kitty/pairs/2026-11-27T140104Z-580e/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/kitty/pairs/2026-11-27T141344Z-7959/run.lisp.evidence/2026-11-27T141344Z-7959/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key)<br><sub>Earlier runs: [2026-11-27T040443Z-0e39](../../../../results/rio/pairs/2026-11-27T040443Z-0e39/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/rio/pairs/2026-11-27T040803Z-9eef/run.lisp.evidence/2026-11-27T040803Z-9eef/1/9/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key)<br><sub>Earlier runs: [2026-11-27T151612Z-79b1](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151612Z-79b1/run.lisp.card.md), [2026-11-27T151323Z-cb92](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151323Z-cb92/run.lisp.card.md), [2026-11-27T140210Z-574a](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T140210Z-574a/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151856Z-92d9/run.lisp.evidence/2026-11-27T151856Z-92d9/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Not every required modifier key could be sent to Kitty. Separately, WezTerm received Scroll Lock at flag 8 but sent no bytes.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Report all keys as escape codes; Modifiers; Functional key definitions: “All-key reporting includes modifier key presses. Event reporting adds releases. Scroll Lock has key number 57359; this tests its identity, not a Scroll Lock state bit.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Report all keys as escape codes
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Functional key definitions
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
