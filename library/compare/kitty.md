# Compare terminals: kitty terminal protocol extensions

Each row is one behaviour that the kitty terminal protocol extensions scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has not been run on that terminal. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [libghostty-vt](../../results/ghostty-vt/kitty.card.md) | [kitty](../../results/kitty/kitty.card.md) |
|---|---|---|
| [Turning off bold without turning off faint](../kitty/sgr/sgr-221-resets-only-bold/README.md) <sub>`kitty/sgr/sgr-221-resets-only-bold`</sub> | [❌](../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [✅](../../results/kitty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) |
| [Turning off faint without turning off bold](../kitty/sgr/sgr-222-resets-only-faint/README.md) <sub>`kitty/sgr/sgr-222-resets-only-faint`</sub> | [❌](../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [✅](../../results/kitty/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) |
| gave a definite result | 2 of 2 | 2 of 2 |

See also: [the behaviours of kitty terminal protocol extensions](../README.md#kitty) · [overview](../../README.md) · [test coverage](../coverage.md)
