# Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

## What you should see

The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys)<br><sub>Earlier runs: [2026-11-27T100611Z-3a22](../../../../results/alacritty/pairs/2026-11-27T100611Z-3a22/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"><img src="../../../../results/alacritty/pairs/2026-11-27T100855Z-36c0/run.lisp.evidence/2026-11-27T100855Z-36c0/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys)<br><sub>Earlier runs: [2026-11-27T045446Z-aa66](../../../../results/contour/pairs/2026-11-27T045446Z-aa66/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"><img src="../../../../results/contour/pairs/2026-11-27T045809Z-cc27/run.lisp.evidence/2026-11-27T045809Z-cc27/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"><img src="../../../../results/foot/pairs/2026-11-27T104652Z-f7e4/run.lisp.evidence/2026-11-27T104652Z-f7e4/1/5/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys)<br><sub>Earlier runs: [2026-11-27T090937Z-a38e](../../../../results/kitty/pairs/2026-11-27T090937Z-a38e/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"><img src="../../../../results/kitty/pairs/2026-11-27T093429Z-b2a6/run.lisp.evidence/2026-11-27T093429Z-b2a6/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys)<br><sub>Earlier runs: [2026-11-27T033349Z-638e](../../../../results/rio/pairs/2026-11-27T033349Z-638e/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"><img src="../../../../results/rio/pairs/2026-11-27T033818Z-8bc8/run.lisp.evidence/2026-11-27T033818Z-8bc8/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys)<br><sub>Earlier runs: [2026-11-27T112326Z-ebbf](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T112326Z-ebbf/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T112619Z-9944/run.lisp.evidence/2026-11-27T112619Z-9944/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Some editing-key shortcuts are used by the terminal itself. The completed cases do not establish all five required keys.

## How we know

Documented: written down in its manual or standard.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys, lines 475–523: “Kitty’s Insert, Delete, Page Up, Page Down and Menu reports end in a tilde. A modifier adds its own number. Other terminals use their own terminal descriptions.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
