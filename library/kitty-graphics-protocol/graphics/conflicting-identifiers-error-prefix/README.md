# Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

## What you should see

No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

## The original

![Rejecting two conflicting picture identifiers as the original showed it](exemplar.png)

Captured on **kitty in an isolated X11 window**.

<details><summary>About this capture</summary>

- `kitty 0.50.0` · run `2026-11-16T144928Z-f567`, 2026-11-16T14:49:28Z, test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | kitty terminal graphics protocol (APC G) | ✅ pass | <a href="../../../../results/ghostty/references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.evidence/2026-11-16T144936Z-37c7/1/6/captures/kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix--demo.png"><img src="../../../../results/ghostty/references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.evidence/2026-11-16T144936Z-37c7/1/6/captures/kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | kitty terminal graphics protocol (APC G) | ✅ pass | <a href="../../../../results/kitty/references/2026-11-16T144928Z-f567/kitty-final-render.lisp.evidence/2026-11-16T144928Z-f567/1/6/captures/kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix--demo.png"><img src="../../../../results/kitty/references/2026-11-16T144928Z-f567/kitty-final-render.lisp.evidence/2026-11-16T144928Z-f567/1/6/captures/kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--kitty-graphics-protocol](../../../../results/matrix/alacritty--kitty-graphics-protocol.md), [foot--kitty-graphics-protocol](../../../../results/matrix/foot--kitty-graphics-protocol.md), [ghostty--kitty-graphics-protocol](../../../../results/matrix/ghostty--kitty-graphics-protocol.md), [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-graphics-protocol](../../../../results/matrix/kitty--kitty-graphics-protocol.md), [st--kitty-graphics-protocol](../../../../results/matrix/st--kitty-graphics-protocol.md), [urxvt--kitty-graphics-protocol](../../../../results/matrix/urxvt--kitty-graphics-protocol.md), [wezterm--kitty-graphics-protocol](../../../../results/matrix/wezterm--kitty-graphics-protocol.md), [xterm--kitty-graphics-protocol](../../../../results/matrix/xterm--kitty-graphics-protocol.md), [xterm-102--kitty-graphics-protocol](../../../../results/matrix/xterm-102--kitty-graphics-protocol.md), [xterm-220--kitty-graphics-protocol](../../../../results/matrix/xterm-220--kitty-graphics-protocol.md), [xterm-220-8bit--kitty-graphics-protocol](../../../../results/matrix/xterm-220-8bit--kitty-graphics-protocol.md), [xterm-220-udk--kitty-graphics-protocol](../../../../results/matrix/xterm-220-udk--kitty-graphics-protocol.md), [xterm-320--kitty-graphics-protocol](../../../../results/matrix/xterm-320--kitty-graphics-protocol.md), [xterm-420--kitty-graphics-protocol](../../../../results/matrix/xterm-420--kitty-graphics-protocol.md), [xterm-520--kitty-graphics-protocol](../../../../results/matrix/xterm-520--kitty-graphics-protocol.md), [xterm-525--kitty-graphics-protocol](../../../../results/matrix/xterm-525--kitty-graphics-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty: Terminal graphics protocol](https://github.com/kovidgoyal/kitty/blob/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst), 3dc4f8d5aa0092b77c839145aff5602ca8664cd4; GPLv3 research reference; paraphrase only — Requesting image ids from the terminal, note forbidding both i and I

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · origin kitty · home `kitty-graphics-protocol` · sequences `APC G ST`</sub>
