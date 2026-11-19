# Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

## What you should see

The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

## The original

![Telling Escape apart from the start of a command as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **kitty in an isolated X11 window** <sub>`kitty 0.50.0` · run `2026-11-16T155240Z-cde6`, 2026-11-16T15:52:40Z, test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`</sub>

*Caveat:* Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [ghostty--kitty-keyboard-protocol](../../../../results/matrix/ghostty--kitty-keyboard-protocol.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [st--kitty-keyboard-protocol](../../../../results/matrix/st--kitty-keyboard-protocol.md), [urxvt--kitty-keyboard-protocol](../../../../results/matrix/urxvt--kitty-keyboard-protocol.md), [wezterm--kitty-keyboard-protocol](../../../../results/matrix/wezterm--kitty-keyboard-protocol.md), [xterm--kitty-keyboard-protocol](../../../../results/matrix/xterm--kitty-keyboard-protocol.md), [xterm-102--kitty-keyboard-protocol](../../../../results/matrix/xterm-102--kitty-keyboard-protocol.md), [xterm-220--kitty-keyboard-protocol](../../../../results/matrix/xterm-220--kitty-keyboard-protocol.md), [xterm-220-8bit--kitty-keyboard-protocol](../../../../results/matrix/xterm-220-8bit--kitty-keyboard-protocol.md), [xterm-220-udk--kitty-keyboard-protocol](../../../../results/matrix/xterm-220-udk--kitty-keyboard-protocol.md), [xterm-320--kitty-keyboard-protocol](../../../../results/matrix/xterm-320--kitty-keyboard-protocol.md), [xterm-420--kitty-keyboard-protocol](../../../../results/matrix/xterm-420--kitty-keyboard-protocol.md), [xterm-520--kitty-keyboard-protocol](../../../../results/matrix/xterm-520--kitty-keyboard-protocol.md), [xterm-525--kitty-keyboard-protocol](../../../../results/matrix/xterm-525--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Disambiguate escape codes
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Event types

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status Awaiting re-verification (recorded: verified) · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-QUERY: CSI ? u`, `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`, `KITTY-KEYBOARD-PUSH: CSI >flags u`, `KITTY-KEYBOARD-POP: CSI <number u`</sub>
