# Ghostty · Unicode core

**10 of 14 applicable tests passed.** [Compare terminals on Unicode core](../terminal-unicode-core.md) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/ghostty/terminal-unicode-core.card.md)

[2 failed](#tests-failed) · [2 inconclusive](#tests-inconclusive) · [10 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-69799aa4634e"></a>[Text presentation does not narrow a wide watch](../../terminal-unicode-core/width/vs15/README.md) | [`scored`](_tests-1.md#c-69799aa4634e) | Failed · expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) |
| <a id="t-91ee3da33e8f"></a>[Text presentation does not narrow a wide watch](../../terminal-unicode-core/width/vs15/README.md) | [`demo`](_tests-1.md#c-91ee3da33e8f) | Failed · expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) |

<a id="tests-inconclusive"></a>

## Inconclusive (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-8e88a2f89701"></a>[Moving back replaces a cluster instead of extending it](../../terminal-unicode-core/width/overwrite/README.md) | [`scored`](_tests-1.md#c-8e88a2f89701) | Inconclusive · The test could not read the complete character in the cell. The cursor position cannot show whether the old accent remained on the B. | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) |
| <a id="t-e05c1f6435a7"></a>[Moving back replaces a cluster instead of extending it](../../terminal-unicode-core/width/overwrite/README.md) | [`demo`](_tests-1.md#c-e05c1f6435a7) | Inconclusive · The test could not read the complete character in the cell. The cursor position cannot show whether the old accent remained on the B. | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) |

<a id="tests-passed"></a>

## Passed (10)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-af940565ff2a"></a>[Adding accents does not advance the cursor](../../terminal-unicode-core/width/clusters/README.md) | [`scored`](_tests-1.md#c-af940565ff2a) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) |
| <a id="t-015ff547dc7d"></a>[Adding accents does not advance the cursor](../../terminal-unicode-core/width/clusters/README.md) | [`demo`](_tests-1.md#c-015ff547dc7d) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) |
| <a id="t-0623a40b6c1b"></a>[The cluster switch reports off after disabling](../../terminal-unicode-core/width/disable/README.md) | [`scored`](_tests-1.md#c-0623a40b6c1b) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) |
| <a id="t-ca407d901cba"></a>[The cluster switch reports off after disabling](../../terminal-unicode-core/width/disable/README.md) | [`demo`](_tests-1.md#c-ca407d901cba) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) |
| <a id="t-50bb3fcf221e"></a>[The cluster switch reports on after enabling](../../terminal-unicode-core/width/enable/README.md) | [`scored`](_tests-1.md#c-50bb3fcf221e) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) |
| <a id="t-a43fe04f1f35"></a>[The cluster switch reports on after enabling](../../terminal-unicode-core/width/enable/README.md) | [`demo`](_tests-1.md#c-a43fe04f1f35) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) |
| <a id="t-49dccb410082"></a>[Emoji presentation expands a heart to two cells](../../terminal-unicode-core/width/vs16/README.md) | [`scored`](_tests-1.md#c-49dccb410082) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) |
| <a id="t-46f55b78fa1d"></a>[Emoji presentation expands a heart to two cells](../../terminal-unicode-core/width/vs16/README.md) | [`demo`](_tests-1.md#c-46f55b78fa1d) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) |
| <a id="t-b40191677bb9"></a>[A joined emoji stays two cells wide](../../terminal-unicode-core/width/zwj/README.md) | [`scored`](_tests-1.md#c-b40191677bb9) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) |
| <a id="t-0f89061035e1"></a>[A joined emoji stays two cells wide](../../terminal-unicode-core/width/zwj/README.md) | [`demo`](_tests-1.md#c-0f89061035e1) | Passed | [Unicode core](../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
