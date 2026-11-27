# Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

## What you should see

The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: written down in its manual or standard.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys, lines 486–510: “Cursor-key mode changes the sequence for a plain arrow key; it does not change the sequence for a modified arrow. Compare the codes with the terminal’s own key descriptions.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Modifiers

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
