# WezTerm (kitty keys) · xterm queries

**5 of 13 applicable tests passed.** [Compare terminals on xterm queries](../xterm-queries.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md)

[3 failed](#tests-failed) · [5 unsupported](#tests-unsupported) · [5 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (3)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-c63bf6ff5468"></a>[Asking the terminal for one of its capabilities by name](../../xterm-queries/queries/xtgettcap-answers-known-capability/README.md) | [`colours`](_tests-1.md#c-c63bf6ff5468) | Failed · expected an answer like `ESC P 4 3 6 f = … ESC \ (ST terminator)`; it answered `ESC P 1 + r 4 3 6 F = 3 2 3 5 3 6 ESC \` | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) |
| <a id="t-c9ed7794a5d9"></a>[Asking the terminal for one of its capabilities by name](../../xterm-queries/queries/xtgettcap-answers-known-capability/README.md) | [`terminal-name`](_tests-1.md#c-c9ed7794a5d9) | Failed · expected an answer like `ESC P 5 4 4 e = … ESC \ (ST terminator)`; it answered `ESC P 1 + r 5 4 4 E = 5 7 6 5 7 A 5 4 6 5 7 2 6 D ESC \` | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) |
| <a id="t-90bd7c83e018"></a>[Asking the terminal for one of its capabilities by name](../../xterm-queries/queries/xtgettcap-answers-known-capability/README.md) | [`demo`](_tests-1.md#c-90bd7c83e018) | Failed · expected an answer like `ESC P 4 3 6 f = … ESC \ (ST terminator)`; it answered `ESC P 1 + r 4 3 6 F = 3 2 3 5 3 6 ESC \` | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) |

<a id="tests-unsupported"></a>

## Unsupported (5)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-15df344c3c3a"></a>[Switching how the screen checksum is worked out](../../xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md) | [`plain-total`](_tests-1.md#c-15df344c3c3a) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) |
| <a id="t-f553162412ca"></a>[Switching how the screen checksum is worked out](../../xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md) | [`demo`](_tests-1.md#c-f553162412ca) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) |
| <a id="t-ca9e0ed601cc"></a>[Asking which text styles a stretch of the screen has](../../xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md) | [`shared-attributes`](_tests-1.md#c-ca9e0ed601cc) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) |
| <a id="t-09f3e4c20832"></a>[Asking which text styles a stretch of the screen has](../../xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md) | [`nothing-in-common`](_tests-1.md#c-09f3e4c20832) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) |
| <a id="t-af069a719ab2"></a>[Asking which text styles a stretch of the screen has](../../xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md) | [`demo`](_tests-1.md#c-af069a719ab2) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) |

<a id="tests-passed"></a>

## Passed (5)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-3474498655b4"></a>[Asking the terminal for its name and version](../../xterm-queries/queries/xtversion-reports-name-and-version/README.md) | [`no-parameter`](_tests-1.md#c-3474498655b4) | Passed | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) |
| <a id="t-10a1c47fe80e"></a>[Asking the terminal for its name and version](../../xterm-queries/queries/xtversion-reports-name-and-version/README.md) | [`zero-parameter`](_tests-1.md#c-10a1c47fe80e) | Passed | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) |
| <a id="t-b962c0c3993e"></a>[Asking the terminal for its name and version](../../xterm-queries/queries/xtversion-reports-name-and-version/README.md) | [`demo`](_tests-1.md#c-b962c0c3993e) | Passed | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) |
| <a id="t-44993203a015"></a>[Being told plainly that a capability is unknown](../../xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md) | [`unknown-name`](_tests-1.md#c-44993203a015) | Passed | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) |
| <a id="t-3fbac2b16e6e"></a>[Being told plainly that a capability is unknown](../../xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md) | [`demo`](_tests-1.md#c-3fbac2b16e6e) | Passed | [xterm queries](../../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
