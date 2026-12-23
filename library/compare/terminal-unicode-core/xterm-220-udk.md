# xterm VT220 (UDK) · Unicode core

**0 of 14 applicable tests passed.** [Compare terminals on Unicode core](../terminal-unicode-core.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/xterm-220-udk/terminal-unicode-core.card.md)

[4 failed](#tests-failed) · [10 unsupported](#tests-unsupported)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (4)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-0623a40b6c1b"></a>[The cluster switch reports off after disabling](../../terminal-unicode-core/width/disable/README.md) | [`scored`](_tests-1.md#c-0623a40b6c1b) | Failed · expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) |
| <a id="t-ca407d901cba"></a>[The cluster switch reports off after disabling](../../terminal-unicode-core/width/disable/README.md) | [`demo`](_tests-1.md#c-ca407d901cba) | Failed · expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) |
| <a id="t-50bb3fcf221e"></a>[The cluster switch reports on after enabling](../../terminal-unicode-core/width/enable/README.md) | [`scored`](_tests-1.md#c-50bb3fcf221e) | Failed · expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) |
| <a id="t-a43fe04f1f35"></a>[The cluster switch reports on after enabling](../../terminal-unicode-core/width/enable/README.md) | [`demo`](_tests-1.md#c-a43fe04f1f35) | Failed · expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) |

<a id="tests-unsupported"></a>

## Unsupported (10)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-af940565ff2a"></a>[Adding accents does not advance the cursor](../../terminal-unicode-core/width/clusters/README.md) | [`scored`](_tests-1.md#c-af940565ff2a) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) |
| <a id="t-015ff547dc7d"></a>[Adding accents does not advance the cursor](../../terminal-unicode-core/width/clusters/README.md) | [`demo`](_tests-1.md#c-015ff547dc7d) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) |
| <a id="t-8e88a2f89701"></a>[Moving back replaces a cluster instead of extending it](../../terminal-unicode-core/width/overwrite/README.md) | [`scored`](_tests-1.md#c-8e88a2f89701) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) |
| <a id="t-e05c1f6435a7"></a>[Moving back replaces a cluster instead of extending it](../../terminal-unicode-core/width/overwrite/README.md) | [`demo`](_tests-1.md#c-e05c1f6435a7) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) |
| <a id="t-69799aa4634e"></a>[Text presentation does not narrow a wide watch](../../terminal-unicode-core/width/vs15/README.md) | [`scored`](_tests-1.md#c-69799aa4634e) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) |
| <a id="t-91ee3da33e8f"></a>[Text presentation does not narrow a wide watch](../../terminal-unicode-core/width/vs15/README.md) | [`demo`](_tests-1.md#c-91ee3da33e8f) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) |
| <a id="t-49dccb410082"></a>[Emoji presentation expands a heart to two cells](../../terminal-unicode-core/width/vs16/README.md) | [`scored`](_tests-1.md#c-49dccb410082) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) |
| <a id="t-46f55b78fa1d"></a>[Emoji presentation expands a heart to two cells](../../terminal-unicode-core/width/vs16/README.md) | [`demo`](_tests-1.md#c-46f55b78fa1d) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) |
| <a id="t-b40191677bb9"></a>[A joined emoji stays two cells wide](../../terminal-unicode-core/width/zwj/README.md) | [`scored`](_tests-1.md#c-b40191677bb9) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) |
| <a id="t-0f89061035e1"></a>[A joined emoji stays two cells wide](../../terminal-unicode-core/width/zwj/README.md) | [`demo`](_tests-1.md#c-0f89061035e1) | Unsupported · The terminal reported that it does not recognise mode ?2027 (DECRQM status 0). | [Unicode core](../../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
