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
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/media/e4/e4354ea38e1932ccf39c6cfb42776869b70dcbc28c8e42c362b57bd0dddfa5cb.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)<br><sub>Earlier runs: [2026-11-27T041703Z-c1c8](../../../../results/contour/pairs/2026-11-27T041703Z-c1c8.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/media/e4/e4354ea38e1932ccf39c6cfb42776869b70dcbc28c8e42c362b57bd0dddfa5cb.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/media/c5/c50edf9eaa242ab200ec857666246e1a528fcdaa1cb22d608206057089024470.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)<br><sub>Earlier runs: [2026-11-27T192637Z-eef0](../../../../results/kitty/pairs/2026-11-27T192637Z-eef0.tar.zst), [2026-11-27T084926Z-4a18](../../../../results/kitty/pairs/2026-11-27T084926Z-4a18.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/media/a2/a27399aea38d125f1883baca73f8352dec7137ee3299f5470a1b7b3ab7d64632.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)<br><sub>Earlier runs: [2026-11-27T025859Z-4be5](../../../../results/rio/pairs/2026-11-27T025859Z-4be5.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/media/40/40573447b3275dd55657806373625225499fa43f242b25e267c7ab597cb71061.png" alt="screenshot demo" width="240"></a> |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"><img src="../../../../results/media/04/0406442e92080a2276f9d740fb168a110d512e4c86e832b04ae96d3a81888839.png" alt="screenshot demo" width="240"></a> |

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
