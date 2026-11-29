# Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

## What you should see

The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)<br><sub>Earlier runs: [2026-11-27T100328Z-c977](../../../../results/alacritty/pairs/2026-11-27T100328Z-c977/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/alacritty/pairs/2026-11-27T100611Z-3a22/run.lisp.evidence/2026-11-27T100611Z-3a22/1/1/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)<br><sub>Earlier runs: [2026-11-27T045100Z-5e3a](../../../../results/contour/pairs/2026-11-27T045100Z-5e3a/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/contour/pairs/2026-11-27T045446Z-aa66/run.lisp.evidence/2026-11-27T045446Z-aa66/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)<br><sub>Earlier runs: [2026-11-27T104016Z-fdb1](../../../../results/foot/pairs/2026-11-27T104016Z-fdb1/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/foot/pairs/2026-11-27T104317Z-bf9a/run.lisp.evidence/2026-11-27T104317Z-bf9a/1/5/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | kitty, the terminal | ❌ fail | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/kitty/pairs/2026-11-28T203114Z-dccc/run.lisp.evidence/2026-11-28T203114Z-dccc/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)<br><sub>Earlier runs: [2026-11-27T090536Z-36f4](../../../../results/kitty/pairs/2026-11-27T090536Z-36f4/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/kitty/pairs/2026-11-27T090937Z-a38e/run.lisp.evidence/2026-11-27T090937Z-a38e/1/1/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)<br><sub>Earlier runs: [2026-11-27T032902Z-9dfd](../../../../results/rio/pairs/2026-11-27T032902Z-9dfd/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/rio/pairs/2026-11-27T033349Z-638e/run.lisp.evidence/2026-11-27T033349Z-638e/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)<br><sub>Earlier runs: [2026-11-27T112036Z-ae19](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T112036Z-ae19/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T112326Z-ebbf/run.lisp.evidence/2026-11-27T112326Z-ebbf/1/1/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Kitty kept every Ctrl+Shift arrow, Home and End chord for its own shortcuts, for example scroll\_line\_up for Ctrl+Shift+Up. The application received nothing for those chords.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys, lines 486–510: “Cursor-key mode changes the sequence for a plain arrow key; it does not change the sequence for a modified arrow. Compare the codes with the terminal’s own key descriptions.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
