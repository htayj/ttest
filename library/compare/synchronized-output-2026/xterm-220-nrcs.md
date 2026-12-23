# xterm VT220 (German) · sync output

**0 of 6 applicable tests passed.** [Compare terminals on sync output](../synchronized-output-2026.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md)

[6 failed](#tests-failed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (6)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-4e26434c017c"></a>[Remembering the screen-update switch](../../synchronized-output-2026/modes/sync-mode-is-stored/README.md) | [`stored`](_tests-1.md#c-4e26434c017c) | Failed · expected the terminal to report mode `?2026` as set; it said it does not recognise that mode | [sync output](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) |
| <a id="t-2fe8b5b6ff1e"></a>[Remembering the screen-update switch](../../synchronized-output-2026/modes/sync-mode-is-stored/README.md) | [`demo`](_tests-1.md#c-2fe8b5b6ff1e) | Failed · expected the terminal to report mode `?2026` as set; it said it does not recognise that mode | [sync output](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) |
| <a id="t-80dbd83fadfa"></a>[Drawing commands still run while updates are held](../../synchronized-output-2026/reports/sync-keeps-parser-running/README.md) | [`cpr-during-hold`](_tests-1.md#c-80dbd83fadfa) | Failed · expected the terminal to report mode `?2026` as set; it said it does not recognise that mode | [sync output](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) |
| <a id="t-27f5407d09de"></a>[Drawing commands still run while updates are held](../../synchronized-output-2026/reports/sync-keeps-parser-running/README.md) | [`demo`](_tests-1.md#c-27f5407d09de) | Failed · expected the terminal to report mode `?2026` as set; it said it does not recognise that mode | [sync output](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) |
| <a id="t-bb7a112b7ce6"></a>[Hold keeps WAIT; explicit release shows DONE](../../synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md) | [`held-frame`](_tests-1.md#c-bb7a112b7ce6) | Failed · expected the terminal to report mode `?2026` as reset; it said it does not recognise that mode | [sync output](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) |
| <a id="t-c2d3d2fa6305"></a>[Hold keeps WAIT; explicit release shows DONE](../../synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md) | [`demo`](_tests-1.md#c-c2d3d2fa6305) | Failed · expected the terminal to report mode `?2026` as reset; it said it does not recognise that mode | [sync output](../../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
