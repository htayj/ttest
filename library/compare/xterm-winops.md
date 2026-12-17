# Compare terminals: XTWINOPS window manipulation (CSI Ps;Ps;Ps t)

Each row is one behaviour that the XTWINOPS window manipulation (CSI Ps;Ps;Ps t) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has not been run on that terminal. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [libghostty-vt](../../results/ghostty-vt/xterm-winops.card.md) | [xterm VT420](../../results/xterm-420/xterm-winops.card.md) |
|---|---|---|
| [Asking how many rows and columns the screen has](../xterm-winops/winops/xtwinops-18-reports-text-area-in-characters/README.md) <sub>`xterm-winops/winops/xtwinops-18-reports-text-area-in-characters`</sub> | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) |
| [Asking how much text would fit on the whole display](../xterm-winops/winops/xtwinops-19-reports-screen-in-characters/README.md) <sub>`xterm-winops/winops/xtwinops-19-reports-screen-in-characters`</sub> | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) |
| [Asking how big the text area and one character are in pixels](../xterm-winops/winops/xtwinops-14-16-report-pixel-sizes/README.md) <sub>`xterm-winops/winops/xtwinops-14-16-report-pixel-sizes`</sub> | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) |
| [Asking whether the terminal window is open or minimised](../xterm-winops/winops/xtwinops-11-reports-window-state/README.md) <sub>`xterm-winops/winops/xtwinops-11-reports-window-state`</sub> | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) |
| gave a definite result | 4 of 4 | 4 of 4 |

See also: [the behaviours of XTWINOPS window manipulation (CSI Ps;Ps;Ps t)](../README.md#xterm-winops) · [overview](../../README.md) · [test coverage](../coverage.md)
