# Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

## What you should see

The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

## The original

![Keeping main and alternate screen settings separate as the original showed it](exemplar.png)

Captured on **kitty in an isolated X11 window**.

<details><summary>About this capture</summary>

- `kitty 0.50.0` · run `2026-11-16T143939Z-07be`, 2026-11-16T14:39:39Z, test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-independent-screen-stacks)<br><sub>Earlier runs: [2026-11-16T142850Z-9243](../../../../results/ghostty-vt/references/2026-11-16T142850Z-9243/ghostty-final.lisp)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004344Z-16bc/kitty-keyboard-protocol.lisp.evidence/kitty-keyboard-protocol/keyboard/independent-screen-stacks--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004344Z-16bc/kitty-keyboard-protocol.lisp.evidence/kitty-keyboard-protocol/keyboard/independent-screen-stacks--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004344Z-16bc/kitty-keyboard-protocol.lisp.evidence/kitty-keyboard-protocol/keyboard/independent-screen-stacks--demo.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-independent-screen-stacks)<br><sub>Earlier runs: [2026-11-16T143939Z-07be](../../../../results/kitty/references/2026-11-16T143939Z-07be/independent-screen-stacks-demo-first.lisp.card.md), [2026-11-16T143933Z-4775](../../../../results/kitty/references/2026-11-16T143933Z-4775/independent-screen-stacks-scored-first.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/16/captures/kitty-keyboard-protocol-keyboard-independent-screen-stacks--demo.png"><img src="../../../../results/kitty/pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/16/captures/kitty-keyboard-protocol-keyboard-independent-screen-stacks--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [ghostty--kitty-keyboard-protocol](../../../../results/matrix/ghostty--kitty-keyboard-protocol.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [st--kitty-keyboard-protocol](../../../../results/matrix/st--kitty-keyboard-protocol.md), [urxvt--kitty-keyboard-protocol](../../../../results/matrix/urxvt--kitty-keyboard-protocol.md), [wezterm--kitty-keyboard-protocol](../../../../results/matrix/wezterm--kitty-keyboard-protocol.md), [xterm--kitty-keyboard-protocol](../../../../results/matrix/xterm--kitty-keyboard-protocol.md), [xterm-102--kitty-keyboard-protocol](../../../../results/matrix/xterm-102--kitty-keyboard-protocol.md), [xterm-220--kitty-keyboard-protocol](../../../../results/matrix/xterm-220--kitty-keyboard-protocol.md), [xterm-220-8bit--kitty-keyboard-protocol](../../../../results/matrix/xterm-220-8bit--kitty-keyboard-protocol.md), [xterm-220-udk--kitty-keyboard-protocol](../../../../results/matrix/xterm-220-udk--kitty-keyboard-protocol.md), [xterm-320--kitty-keyboard-protocol](../../../../results/matrix/xterm-320--kitty-keyboard-protocol.md), [xterm-420--kitty-keyboard-protocol](../../../../results/matrix/xterm-420--kitty-keyboard-protocol.md), [xterm-520--kitty-keyboard-protocol](../../../../results/matrix/xterm-520--kitty-keyboard-protocol.md), [xterm-525--kitty-keyboard-protocol](../../../../results/matrix/xterm-525--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Progressive enhancement: flag update modes, query and stack operations

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-QUERY: CSI ? u`, `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`, `KITTY-KEYBOARD-PUSH: CSI >flags u`, `KITTY-KEYBOARD-POP: CSI <number u`</sub>
