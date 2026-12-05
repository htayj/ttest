# Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

## What you should see

The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/alacritty/pairs/2026-11-27T145054Z-7a5c/run.lisp.evidence/2026-11-27T145054Z-7a5c/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/contour/pairs/2026-11-27T052617Z-94fe/run.lisp.evidence/2026-11-27T052617Z-94fe/1/9/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits)<br><sub>Earlier runs: [2026-11-27T142959Z-59d7](../../../../results/foot/pairs/2026-11-27T142959Z-59d7/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/foot/pairs/2026-11-27T143256Z-fe56/run.lisp.evidence/2026-11-27T143256Z-fe56/1/3/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | kitty, the terminal | ❌ fail | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/kitty/pairs/2026-11-28T212255Z-d9e4/run.lisp.evidence/2026-11-28T212255Z-d9e4/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/kitty/pairs/2026-11-27T140808Z-4186/run.lisp.evidence/2026-11-27T140808Z-4186/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/rio/pairs/2026-11-27T040443Z-0e39/run.lisp.evidence/2026-11-27T040443Z-0e39/1/9/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151323Z-cb92/run.lisp.evidence/2026-11-27T151323Z-cb92/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Kitty reported the old Caps Lock or Num Lock state on the lock key itself. The next letter reported the new state, but that does not make the lock press correct.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers, lines 203–219: “Each enabled lock contributes a bit. A lock key’s own report already has to show the change made by that press. Showing it only on the next letter is too late.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Report event types

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
