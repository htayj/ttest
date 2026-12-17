# Compare terminals: Indexed (88/256) and direct-colour SGR 38/48

Each row is one behaviour that the Indexed (88/256) and direct-colour SGR 38/48 scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has not been run on that terminal. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [libghostty-vt](../../results/ghostty-vt/xterm-extended-sgr-color.card.md) | [xterm VT420](../../results/xterm-420/xterm-extended-sgr-color.card.md) |
|---|---|---|
| [Picking text and background colours from a 256-colour palette](../xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md) <sub>`xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour`</sub> | [✅](../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) |
| [Picking any colour by its red, green and blue amounts](../xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md) <sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour`</sub> | [✅](../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) |
| [Picking colours with the standard colon spelling](../xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md) <sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours`</sub> | [✅](../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) |
| gave a definite result | 3 of 3 | 3 of 3 |

See also: [the behaviours of Indexed (88/256) and direct-colour SGR 38/48](../README.md#xterm-extended-sgr-color) · [overview](../../README.md) · [test coverage](../coverage.md)
