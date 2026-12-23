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
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/a3/a31f984ab7d1de219c47012666e07d11bd32a9651605141d008ce5c006022741.png" alt="screenshot demo" width="240"></a> |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/ghostty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/3c/3c9d30fd1167a6a3eb6a4631c930fb0027d79400538d5b390b072f3ccdb70914.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty terminal protocol extensions | ✅ pass | <a href="../../../../results/ghostty-vt/kitty.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/05/05e3f2ccd89fe448c13e287ced6f6b9804eb2e0afa7d7f6afb3940f068a5f5a6.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ec/ec523166e09799cee52a395d16a3024384aca12b79a18d2e0be05a7e775532cc.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest)<br><sub>Earlier runs: [2026-12-22T160740Z-0746](../../../../results/ghostty-vt/references/2026-12-22T160740Z-0746.tar.zst), [2026-12-19T111950Z-020c](../../../../results/ghostty-vt/references/2026-12-19T111950Z-020c.tar.zst), [2026-12-19T093143Z-bb55](../../../../results/ghostty-vt/references/2026-12-19T093143Z-bb55.tar.zst)</sub> | kitty, the terminal | ✅ pass | <a href="../../../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/05/05e3f2ccd89fe448c13e287ced6f6b9804eb2e0afa7d7f6afb3940f068a5f5a6.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ec/ec523166e09799cee52a395d16a3024384aca12b79a18d2e0be05a7e775532cc.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest)<br><sub>Earlier runs: [2026-12-22T160532Z-47f1](../../../../results/ghostty-vt/references/2026-12-22T160532Z-47f1.tar.zst), [2026-12-19T111742Z-4322](../../../../results/ghostty-vt/references/2026-12-19T111742Z-4322.tar.zst), [2026-12-19T093427Z-3085](../../../../results/ghostty-vt/references/2026-12-19T093427Z-3085.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/ghostty-vt/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/05/05e3f2ccd89fe448c13e287ced6f6b9804eb2e0afa7d7f6afb3940f068a5f5a6.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ec/ec523166e09799cee52a395d16a3024384aca12b79a18d2e0be05a7e775532cc.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty, the terminal | ✅ pass | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/3f/3f650eca3b0f0c84c811b68f47445e7879b1f5d3835aa135852ebb2a94193a98.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/3f/3f650eca3b0f0c84c811b68f47445e7879b1f5d3835aa135852ebb2a94193a98.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ✅ pass | <a href="../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"><img src="../../../../results/media/3b/3b0200cf57ca2b720eda4bc7d1d1e3bb03e03917ff908efee8e6036044f4bd57.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [ghostty--kitty-keyboard-protocol](../../../../results/matrix/ghostty--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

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
