# Compare terminals: XTerm window and icon titles (OSC 0/1/2, title stack, title modes)

Each row is one behaviour that the XTerm window and icon titles (OSC 0/1/2, title stack, title modes) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has not been run on that terminal. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [libghostty-vt](../../results/ghostty-vt/xterm-title.card.md) | [xterm VT420](../../results/xterm-420/xterm-title.card.md) |
|---|---|---|
| [Setting the window title](../xterm-title/title/osc-two-sets-window-title/README.md) <sub>`xterm-title/title/osc-two-sets-window-title`</sub> | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) |
| [Setting the window title and the icon name together](../xterm-title/title/osc-zero-sets-title-and-icon-label/README.md) <sub>`xterm-title/title/osc-zero-sets-title-and-icon-label`</sub> | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) |
| [Saving the window title and putting it back later](../xterm-title/title/title-stack-push-and-pop/README.md) <sub>`xterm-title/title/title-stack-push-and-pop`</sub> | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) |
| [Getting the window title back as hexadecimal digits](../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md) <sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal`</sub> | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) |
| gave a definite result | 4 of 4 | 4 of 4 |

See also: [the behaviours of XTerm window and icon titles (OSC 0/1/2, title stack, title modes)](../README.md#xterm-title) · [overview](../../README.md) · [test coverage](../coverage.md)
