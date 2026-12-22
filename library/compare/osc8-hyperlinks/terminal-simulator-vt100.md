# VT100 (emulated) · hyperlinks

**0 of 10 applicable tests passed.** [Compare terminals on hyperlinks](../osc8-hyperlinks.md) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md)

[2 failed](#tests-failed) · [8 inconclusive](#tests-inconclusive)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-e30352e2d932"></a>[Link instructions stay invisible](../../osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) | [`scored`](_tests-1.md#c-e30352e2d932) | Failed · expected row 6 to read “ABC”; row 6 read “A8;;https://example.invalid/aB8;;C” | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) |
| <a id="t-a0e424f9e93f"></a>[Link instructions stay invisible](../../osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) | [`demo`](_tests-1.md#c-a0e424f9e93f) | Failed · expected row 6 to read “ABC”; row 6 read “A8;;https://example.invalid/aB8;;C” | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) |

<a id="tests-inconclusive"></a>

## Inconclusive (8)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-7f91b9871d70"></a>[Closing a link twice leaves ordinary text](../../osc8-hyperlinks/cells/close-already-closed/README.md) | [`scored`](_tests-1.md#c-7f91b9871d70) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) |
| <a id="t-591422fec8c1"></a>[Closing a link twice leaves ordinary text](../../osc8-hyperlinks/cells/close-already-closed/README.md) | [`demo`](_tests-1.md#c-591422fec8c1) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) |
| <a id="t-4b36aa55f8de"></a>[Switching directly to a different link](../../osc8-hyperlinks/cells/direct-switch-changes-target/README.md) | [`scored`](_tests-1.md#c-4b36aa55f8de) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) |
| <a id="t-74b86fa49be1"></a>[Switching directly to a different link](../../osc8-hyperlinks/cells/direct-switch-changes-target/README.md) | [`demo`](_tests-1.md#c-74b86fa49be1) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) |
| <a id="t-e16fe92098bf"></a>[A link stops before the next letter](../../osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) | [`scored`](_tests-1.md#c-e16fe92098bf) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) |
| <a id="t-913cc52fbd9a"></a>[A link stops before the next letter](../../osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) | [`demo`](_tests-1.md#c-913cc52fbd9a) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) |
| <a id="t-851c58aa7883"></a>[Replacing a letter removes its old link](../../osc8-hyperlinks/cells/overwrite-clears-link/README.md) | [`scored`](_tests-1.md#c-851c58aa7883) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) |
| <a id="t-8ee9c6703474"></a>[Replacing a letter removes its old link](../../osc8-hyperlinks/cells/overwrite-clears-link/README.md) | [`demo`](_tests-1.md#c-8ee9c6703474) | Inconclusive · The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink. | [hyperlinks](../../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
