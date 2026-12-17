# Compare terminals: XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)

Each row is one behaviour that the XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has not been run on that terminal. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [libghostty-vt](../../results/ghostty-vt/xterm-color-control.card.md) | [xterm VT420](../../results/xterm-420/xterm-color-control.card.md) |
|---|---|---|
| [Asking what colour a palette entry really is](../xterm-color-control/colour/osc-four-reports-palette-colour/README.md) <sub>`xterm-color-control/colour/osc-four-reports-palette-colour`</sub> | [✅](../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) |
| [Changing a colour of the terminal's palette](../xterm-color-control/colour/osc-four-sets-palette-colour/README.md) <sub>`xterm-color-control/colour/osc-four-sets-palette-colour`</sub> | [✅](../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) |
| [Changing the terminal's own text and background colours](../xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md) <sub>`xterm-color-control/colour/osc-ten-eleven-set-default-colours`</sub> | [✅](../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) |
| gave a definite result | 3 of 3 | 3 of 3 |

See also: [the behaviours of XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)](../README.md#xterm-color-control) · [overview](../../README.md) · [test coverage](../coverage.md)
