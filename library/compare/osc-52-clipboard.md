# OSC 52 Manipulate Selection Data

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

OSC 52 lets a program copy text to the clipboard of the machine displaying the terminal, even when the program runs at the far end of an SSH connection.

### History

In July 2005 xterm added an experimental way to read and write X selections, adapted from a contribution by Joe Allen. The command names a selection and carries the text encoded in Base64. A question mark in place of the text requests a read.

### Why it matters

A remote editor can print text on your screen but usually has no direct connection to your desktop clipboard. OSC 52 gives it a way to send a selection over the terminal connection it already has.

### In use today

A terminal may allow copying and refuse requests to read the clipboard. The tests use known text in an isolated session and check the clipboard and primary selection separately.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 1 behaviour. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-osc-52-clipboard"></a>

### Defined in OSC 52 Manipulate Selection Data

<a id="b-osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"></a>

#### [Copying to the clipboard from a program, and reading it back](../osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md)

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

**In practice.** If the terminal permits it, a remote editor can copy an error message to your desktop clipboard and read it back to check the transfer.

**Expected result.** The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

![Correct result for “Copying to the clipboard from a program, and reading it back”](../osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](osc-52-clipboard/_tests-1.md#c-b62b24929171)

<a id="results"></a>

## Results

**[Compare individual tests](osc-52-clipboard/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](osc-52-clipboard/alacritty.md) | [0/3](osc-52-clipboard/alacritty.md) | 0 | [3](osc-52-clipboard/alacritty.md#tests-unsupported) | 0 | 0 |
| [common-term (cross-check)](osc-52-clipboard/common-term.md) | [0/3](osc-52-clipboard/common-term.md) | 0 | [3](osc-52-clipboard/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](osc-52-clipboard/contour.md) | [0/3](osc-52-clipboard/contour.md) | 0 | [3](osc-52-clipboard/contour.md#tests-unsupported) | 0 | 0 |
| [foot](osc-52-clipboard/foot.md) | [0/3](osc-52-clipboard/foot.md) | 0 | [3](osc-52-clipboard/foot.md#tests-unsupported) | 0 | 0 |
| [Ghostty](osc-52-clipboard/ghostty.md) | [0/3](osc-52-clipboard/ghostty.md) | 0 | [3](osc-52-clipboard/ghostty.md#tests-unsupported) | 0 | 0 |
| [libghostty-vt (engine)](osc-52-clipboard/ghostty-vt.md) | [0/3](osc-52-clipboard/ghostty-vt.md) | 0 | [3](osc-52-clipboard/ghostty-vt.md#tests-unsupported) | 0 | 0 |
| [kitty](osc-52-clipboard/kitty.md) | [0/3](osc-52-clipboard/kitty.md) | 0 | [3](osc-52-clipboard/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](osc-52-clipboard/rio.md) | [3/3](osc-52-clipboard/rio.md) | 0 | 0 | 0 | 0 |
| [st](osc-52-clipboard/st.md) | [0/3](osc-52-clipboard/st.md) | 0 | [3](osc-52-clipboard/st.md#tests-unsupported) | 0 | 0 |
| [VT100 (emulated)](osc-52-clipboard/terminal-simulator-vt100.md) | [0/3](osc-52-clipboard/terminal-simulator-vt100.md) | 0 | [3](osc-52-clipboard/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](osc-52-clipboard/tmux-in-xterm.md) | [0/3](osc-52-clipboard/tmux-in-xterm.md) | 0 | [3](osc-52-clipboard/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](osc-52-clipboard/urxvt.md) | [0/3](osc-52-clipboard/urxvt.md) | 0 | [3](osc-52-clipboard/urxvt.md#tests-unsupported) | 0 | 0 |
| [WezTerm](osc-52-clipboard/wezterm.md) | [0/3](osc-52-clipboard/wezterm.md) | 0 | [3](osc-52-clipboard/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](osc-52-clipboard/wezterm-kitty-keyboard.md) | [0/3](osc-52-clipboard/wezterm-kitty-keyboard.md) | 0 | [3](osc-52-clipboard/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](osc-52-clipboard/xterm.md) | [3/3](osc-52-clipboard/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](osc-52-clipboard/xterm-102.md) | [3/3](osc-52-clipboard/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](osc-52-clipboard/xterm-220.md) | [3/3](osc-52-clipboard/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](osc-52-clipboard/xterm-220-8bit.md) | [3/3](osc-52-clipboard/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](osc-52-clipboard/xterm-220-nrcs.md) | [3/3](osc-52-clipboard/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](osc-52-clipboard/xterm-220-udk.md) | [3/3](osc-52-clipboard/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](osc-52-clipboard/xterm-320.md) | [3/3](osc-52-clipboard/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](osc-52-clipboard/xterm-420.md) | [3/3](osc-52-clipboard/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](osc-52-clipboard/xterm-520.md) | [3/3](osc-52-clipboard/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](osc-52-clipboard/xterm-525.md) | [0/3](osc-52-clipboard/xterm-525.md) | 0 | [3](osc-52-clipboard/xterm-525.md#tests-unsupported) | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the OSC 52 Manipulate Selection Data scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/osc-52-clipboard.card.md) | [common-term · cross-checks only](../../results/common-term/osc-52-clipboard.card.md) | [contour](../../results/contour/osc-52-clipboard.card.md) | [foot](../../results/foot/osc-52-clipboard.card.md) | [Ghostty](../../results/ghostty/osc-52-clipboard.card.md) | [libghostty-vt](../../results/ghostty-vt/osc-52-clipboard.card.md) | [kitty](../../results/kitty/osc-52-clipboard.card.md) | [rio](../../results/rio/osc-52-clipboard.card.md) | [st](../../results/st/osc-52-clipboard.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/osc-52-clipboard.card.md) | [tmux in xterm](../../results/tmux-in-xterm/osc-52-clipboard.card.md) | [rxvt-unicode](../../results/urxvt/osc-52-clipboard.card.md) | [WezTerm](../../results/wezterm/osc-52-clipboard.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/osc-52-clipboard.card.md) | [xterm](../../results/xterm/osc-52-clipboard.card.md) | [xterm VT102](../../results/xterm-102/osc-52-clipboard.card.md) | [xterm VT220](../../results/xterm-220/osc-52-clipboard.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/osc-52-clipboard.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/osc-52-clipboard.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/osc-52-clipboard.card.md) | [xterm VT320](../../results/xterm-320/osc-52-clipboard.card.md) | [xterm VT420](../../results/xterm-420/osc-52-clipboard.card.md) | [xterm VT520](../../results/xterm-520/osc-52-clipboard.card.md) | [xterm VT525](../../results/xterm-525/osc-52-clipboard.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Copying to the clipboard from a program, and reading it back](../osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md) <sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection`</sub> | [🚫](../../results/alacritty/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/common-term/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/contour/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/foot/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/ghostty/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/ghostty-vt/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/kitty/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/rio/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/st/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/terminal-simulator-vt100/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/tmux-in-xterm/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/urxvt/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/wezterm/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/wezterm-kitty-keyboard/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-102/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-220/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-220-8bit/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-220-nrcs/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-220-udk/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-320/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-420/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [✅](../../results/xterm-520/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | [🚫](../../results/xterm-525/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) |
| gave a definite result | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 | 1 of 1 |

See also: [the behaviours of OSC 52 Manipulate Selection Data](../README.md#osc-52-clipboard) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
