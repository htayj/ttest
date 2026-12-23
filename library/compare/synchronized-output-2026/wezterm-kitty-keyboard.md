# WezTerm (kitty keys) · sync output

**2 of 6 applicable tests passed.** [Compare terminals on sync output](../synchronized-output-2026.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md)

[4 inconclusive](#tests-inconclusive) · [2 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-inconclusive"></a>

## Inconclusive (4)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-4e26434c017c"></a>[Remembering the screen-update switch](../../synchronized-output-2026/modes/sync-mode-is-stored/README.md) | [`stored`](_tests-1.md#c-4e26434c017c) | Inconclusive · WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold. | [sync output](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) |
| <a id="t-2fe8b5b6ff1e"></a>[Remembering the screen-update switch](../../synchronized-output-2026/modes/sync-mode-is-stored/README.md) | [`demo`](_tests-1.md#c-2fe8b5b6ff1e) | Inconclusive · WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold. | [sync output](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) |
| <a id="t-80dbd83fadfa"></a>[Drawing commands still run while updates are held](../../synchronized-output-2026/reports/sync-keeps-parser-running/README.md) | [`cpr-during-hold`](_tests-1.md#c-80dbd83fadfa) | Inconclusive · WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold. | [sync output](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) |
| <a id="t-27f5407d09de"></a>[Drawing commands still run while updates are held](../../synchronized-output-2026/reports/sync-keeps-parser-running/README.md) | [`demo`](_tests-1.md#c-27f5407d09de) | Inconclusive · WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold. | [sync output](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) |

<a id="tests-passed"></a>

## Passed (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-bb7a112b7ce6"></a>[Hold keeps WAIT; explicit release shows DONE](../../synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md) | [`held-frame`](_tests-1.md#c-bb7a112b7ce6) | Passed | [sync output](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) |
| <a id="t-c2d3d2fa6305"></a>[Hold keeps WAIT; explicit release shows DONE](../../synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md) | [`demo`](_tests-1.md#c-c2d3d2fa6305) | Passed | [sync output](../../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
