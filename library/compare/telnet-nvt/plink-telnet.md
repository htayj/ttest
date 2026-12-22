# Plink · Telnet NVT

**2 of 4 applicable tests passed.** [Compare terminals on Telnet NVT](../telnet-nvt.md) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/plink-telnet/telnet-nvt.card.md)

[2 blocked](#tests-blocked) · [2 passed](#tests-passed) · [8 not applicable](#tests-excluded)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-blocked"></a>

## Blocked (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-2eb258126636"></a>[Return sends a line break](../../telnet-nvt/input/return-sends-nvt-newline/README.md) | [`demo`](_tests-1.md#c-2eb258126636) | Blocked · Input not confirmed. the client's terminal passes Return as a bare carriage return, so no independent newline mapping exists | [Telnet NVT](../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline) |
| <a id="t-c1cbfba8304e"></a>[A reserved byte travels as data](../../telnet-nvt/input/doubles-iac-in-binary-data/README.md) | [`demo`](_tests-1.md#c-c1cbfba8304e) | Blocked · Input not confirmed. the client's terminal does not pass 8-bit input unchanged | [Telnet NVT](../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data) |

<a id="tests-passed"></a>

## Passed (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-a7ef669ef90b"></a>[The client declines an option it cannot use](../../telnet-nvt/negotiation/refuses-unsupported-option/README.md) | [`demo`](_tests-1.md#c-a7ef669ef90b) | Passed | [Telnet NVT](../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) |
| <a id="t-57f980f5f186"></a>[The client declines an option it cannot use](../../telnet-nvt/negotiation/refuses-unsupported-option/README.md) | [`second-option`](_tests-1.md#c-57f980f5f186) | Passed | [Telnet NVT](../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) |

<a id="tests-excluded"></a>

## Not applicable (8)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-76e3155085bf"></a>[Wrapping at the right edge](../../dumb/output/auto-margin-wraps/README.md) | [`demo`](_tests-1.md#c-76e3155085bf) | Not applicable · transport client has no terminal display |  |
| <a id="t-ea808f963a25"></a>[Leaving unfamiliar controls uninterpreted](../../dumb/output/unknown-controls-have-no-effect/README.md) | [`demo`](_tests-1.md#c-ea808f963a25) | Not applicable · transport client has no terminal display |  |
| <a id="t-0e9698818674"></a>[Leaving unfamiliar controls uninterpreted](../../dumb/output/unknown-controls-have-no-effect/README.md) | [`erase`](_tests-1.md#c-0e9698818674) | Not applicable · transport client has no terminal display |  |
| <a id="t-1135f1de9f8b"></a>[Leaving unfamiliar controls uninterpreted](../../dumb/output/unknown-controls-have-no-effect/README.md) | [`colour`](_tests-1.md#c-1135f1de9f8b) | Not applicable · transport client has no terminal display |  |
| <a id="t-378ae7c49b53"></a>[Returning to the start of a line](../../ecma-48/controls/cr-moves-to-line-home/README.md) | [`interior`](_tests-1.md#c-378ae7c49b53) | Not applicable · transport client has no terminal display |  |
| <a id="t-0f4aa024aa27"></a>[Returning to the start of a line](../../ecma-48/controls/cr-moves-to-line-home/README.md) | [`demo`](_tests-1.md#c-0f4aa024aa27) | Not applicable · transport client has no terminal display |  |
| <a id="t-1a49a3a678c8"></a>[Moving down without returning left](../../ecma-48/controls/lf-moves-to-following-line/README.md) | [`interior`](_tests-1.md#c-1a49a3a678c8) | Not applicable · transport client has no terminal display |  |
| <a id="t-b83d65ced371"></a>[Moving down without returning left](../../ecma-48/controls/lf-moves-to-following-line/README.md) | [`demo`](_tests-1.md#c-b83d65ced371) | Not applicable · transport client has no terminal display |  |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
