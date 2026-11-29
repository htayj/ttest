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
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T144539Z-1948](../../../../results/alacritty/pairs/2026-11-27T144539Z-1948/run.lisp.card.md), [2026-11-27T144312Z-228e](../../../../results/alacritty/pairs/2026-11-27T144312Z-228e/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/alacritty/pairs/2026-11-27T144816Z-bb05/run.lisp.evidence/2026-11-27T144816Z-bb05/1/1/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T043629Z-e547](../../../../results/contour/pairs/2026-11-27T043629Z-e547/run.lisp.card.md), [2026-11-27T043325Z-ebef](../../../../results/contour/pairs/2026-11-27T043325Z-ebef/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/contour/pairs/2026-11-27T044039Z-d6e6/run.lisp.evidence/2026-11-27T044039Z-d6e6/1/2/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T142408Z-5c6b](../../../../results/foot/pairs/2026-11-27T142408Z-5c6b/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/foot/pairs/2026-11-27T142701Z-135a/run.lisp.evidence/2026-11-27T142701Z-135a/1/10/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | kitty, the terminal | ❌ fail | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/kitty/pairs/2026-11-28T210817Z-1852/run.lisp.evidence/2026-11-28T210817Z-1852/1/22/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T135804Z-8e3a](../../../../results/kitty/pairs/2026-11-27T135804Z-8e3a/run.lisp.card.md), [2026-11-27T135522Z-1fc0](../../../../results/kitty/pairs/2026-11-27T135522Z-1fc0/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/kitty/pairs/2026-11-27T140505Z-a293/run.lisp.evidence/2026-11-27T140505Z-a293/1/1/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T031633Z-e763](../../../../results/rio/pairs/2026-11-27T031633Z-e763/run.lisp.card.md), [2026-11-27T031331Z-fcd0](../../../../results/rio/pairs/2026-11-27T031331Z-fcd0/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/rio/pairs/2026-11-27T031948Z-2328/run.lisp.evidence/2026-11-27T031948Z-2328/1/2/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity)<br><sub>Earlier runs: [2026-11-27T150755Z-7cc0](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150755Z-7cc0/run.lisp.card.md), [2026-11-27T150526Z-18f9](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T150526Z-18f9/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151041Z-07db/run.lisp.evidence/2026-11-27T151041Z-07db/1/1/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png" alt="screenshot demo" width="240"></a> |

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

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
