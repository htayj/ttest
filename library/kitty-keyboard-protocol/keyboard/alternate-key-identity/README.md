# Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

## What you should see

The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

## The original

![Including a shifted shortcut identity as the original showed it](exemplar.png)

Captured on **kitty in an isolated X11 window**.

<details><summary>About this capture</summary>

- `kitty 0.50.0` · run `2026-11-16T155129Z-128e`, 2026-11-16T15:51:29Z, test `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-alternate-key-identity)<br><sub>Earlier runs: [2026-11-16T154753Z-3fa4](../../../../results/ghostty-vt/references/2026-11-16T154753Z-3fa4/ghostty-input.lisp)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004344Z-16bc/kitty-keyboard-protocol.lisp.evidence/kitty-keyboard-protocol/keyboard/alternate-key-identity--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004344Z-16bc/kitty-keyboard-protocol.lisp.evidence/kitty-keyboard-protocol/keyboard/alternate-key-identity--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004344Z-16bc/kitty-keyboard-protocol.lisp.evidence/kitty-keyboard-protocol/keyboard/alternate-key-identity--demo.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-alternate-key-identity)<br><sub>Earlier runs: [2026-11-16T155129Z-faee](../../../../results/kitty/references/2026-11-16T155129Z-faee/alternate-key-identity-scored-1.lisp.card.md), [2026-11-16T155129Z-128e](../../../../results/kitty/references/2026-11-16T155129Z-128e/alternate-key-identity-demo-1.lisp.card.md)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/4/captures/kitty-keyboard-protocol-keyboard-alternate-key-identity--demo.png"><img src="../../../../results/kitty/pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/4/captures/kitty-keyboard-protocol-keyboard-alternate-key-identity--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [ghostty--kitty-keyboard-protocol](../../../../results/matrix/ghostty--kitty-keyboard-protocol.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [st--kitty-keyboard-protocol](../../../../results/matrix/st--kitty-keyboard-protocol.md), [urxvt--kitty-keyboard-protocol](../../../../results/matrix/urxvt--kitty-keyboard-protocol.md), [wezterm--kitty-keyboard-protocol](../../../../results/matrix/wezterm--kitty-keyboard-protocol.md), [xterm--kitty-keyboard-protocol](../../../../results/matrix/xterm--kitty-keyboard-protocol.md), [xterm-102--kitty-keyboard-protocol](../../../../results/matrix/xterm-102--kitty-keyboard-protocol.md), [xterm-220--kitty-keyboard-protocol](../../../../results/matrix/xterm-220--kitty-keyboard-protocol.md), [xterm-220-8bit--kitty-keyboard-protocol](../../../../results/matrix/xterm-220-8bit--kitty-keyboard-protocol.md), [xterm-220-udk--kitty-keyboard-protocol](../../../../results/matrix/xterm-220-udk--kitty-keyboard-protocol.md), [xterm-320--kitty-keyboard-protocol](../../../../results/matrix/xterm-320--kitty-keyboard-protocol.md), [xterm-420--kitty-keyboard-protocol](../../../../results/matrix/xterm-420--kitty-keyboard-protocol.md), [xterm-520--kitty-keyboard-protocol](../../../../results/matrix/xterm-520--kitty-keyboard-protocol.md), [xterm-525--kitty-keyboard-protocol](../../../../results/matrix/xterm-525--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Report alternate keys
- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Key codes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-QUERY: CSI ? u`, `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`, `KITTY-KEYBOARD-PUSH: CSI >flags u`, `KITTY-KEYBOARD-POP: CSI <number u`</sub>
