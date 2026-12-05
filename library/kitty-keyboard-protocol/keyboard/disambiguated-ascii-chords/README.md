# Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

## What you should see

The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/alacritty/pairs/2026-11-27T094659Z-c9d6/run.lisp.evidence/2026-11-27T094659Z-c9d6/1/9/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)<br><sub>Earlier runs: [2026-11-27T041703Z-c1c8](../../../../results/contour/pairs/2026-11-27T041703Z-c1c8/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/contour/pairs/2026-11-27T042120Z-6ff4/run.lisp.evidence/2026-11-27T042120Z-6ff4/1/6/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/foot/pairs/2026-11-27T102723Z-6b4d/run.lisp.evidence/2026-11-27T102723Z-6b4d/1/8/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)<br><sub>Earlier runs: [2026-11-27T192637Z-eef0](../../../../results/kitty/pairs/2026-11-27T192637Z-eef0/run.lisp.card.md), [2026-11-27T084926Z-4a18](../../../../results/kitty/pairs/2026-11-27T084926Z-4a18/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/kitty/pairs/2026-11-27T193718Z-e0bf/run.lisp.evidence/2026-11-27T193718Z-e0bf/1/11/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)<br><sub>Earlier runs: [2026-11-27T025859Z-4be5](../../../../results/rio/pairs/2026-11-27T025859Z-4be5/run.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/rio/pairs/2026-11-27T030427Z-45f3/run.lisp.evidence/2026-11-27T030427Z-45f3/1/6/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T110257Z-5724/run.lisp.evidence/2026-11-27T110257Z-5724/1/9/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes, lines 353–374: “The escape key and the listed ASCII shortcuts get distinguishable reports. Enter, Tab and Backspace retain their old forms until all-key reporting is requested.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy text keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
