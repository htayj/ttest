# Compare terminals · TELNET Network Virtual Terminal (RFC 854)

**[Compare individual tests](telnet-nvt/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [GNU Telnet](telnet-nvt/inetutils-telnet.md) | [4/4](telnet-nvt/inetutils-telnet.md) | 0 | 0 | 0 | 0 |
| [Plink](telnet-nvt/plink-telnet.md) | [2/4](telnet-nvt/plink-telnet.md) | 0 | 0 | 0 | [2](telnet-nvt/plink-telnet.md#tests-blocked) |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Behaviour scorecards for direct runs</summary>

One behaviour can require several tests. These scorecards use direct runs for this target. The totals above also include identical tests recorded on the same terminal for other targets.

Each row is one behaviour that the TELNET Network Virtual Terminal (RFC 854) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [inetutils-telnet · transport validation only](../../results/inetutils-telnet/telnet-nvt.card.md) | [plink-telnet · transport validation only](../../results/plink-telnet/telnet-nvt.card.md) |
|---|---|---|
| [The client declines an option it cannot use](../telnet-nvt/negotiation/refuses-unsupported-option/README.md) <sub>`telnet-nvt/negotiation/refuses-unsupported-option`</sub> | [✅](../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) | [✅](../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) |
| [Return sends a line break](../telnet-nvt/input/return-sends-nvt-newline/README.md) <sub>`telnet-nvt/input/return-sends-nvt-newline`</sub> | [✅](../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline) | [❔ not checked yet](../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline) |
| [A reserved byte travels as data](../telnet-nvt/input/doubles-iac-in-binary-data/README.md) <sub>`telnet-nvt/input/doubles-iac-in-binary-data`</sub> | [✅](../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data) | [❔ not checked yet](../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data) |
| [Wrapping at the right edge](../dumb/output/auto-margin-wraps/README.md) <sub>`dumb/output/auto-margin-wraps`</sub> |  |  |
| [Leaving unfamiliar controls uninterpreted](../dumb/output/unknown-controls-have-no-effect/README.md) <sub>`dumb/output/unknown-controls-have-no-effect`</sub> |  |  |
| [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md) <sub>`ecma-48/controls/cr-moves-to-line-home`</sub> |  |  |
| [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md) <sub>`ecma-48/controls/lf-moves-to-following-line`</sub> |  |  |
| gave a definite result | 3 of 7 | 1 of 7 |

See also: [the behaviours of TELNET Network Virtual Terminal (RFC 854)](../README.md#telnet-nvt) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
