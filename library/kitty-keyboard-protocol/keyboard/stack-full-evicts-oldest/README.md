# Which keyboard settings survive when the history fills up?

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

## What you should see

The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* A pinned kitty on a private virtual display, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ➖ not-applicable |  |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/kitty/pairs/2026-11-27T192637Z-eef0/run.lisp.evidence/2026-11-27T192637Z-eef0/1/21/captures/kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest--demo.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ➖ not-applicable |  |

Selected cold-run evidence: [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** Both cold Kitty runs matched. This round promoted only rules with a complete list of required rows, and this rule has no such list.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Progressive enhancement, lines 321–331: “Pushing onto a full settings stack discards its oldest entry. The specification does not choose the stack size; eight is specific to the implementations tested here.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Progressive enhancement: capacity and overflow

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-PUSH: CSI >flags u`, `KITTY-KEYBOARD-POP: CSI <number u`, `KITTY-KEYBOARD-QUERY: CSI ? u`</sub>
