# XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

A program can ask xterm which colours a palette entry, the default text or the background actually use. It can also change them while the window stays open.

### History

Early colour controls let a program request a named colour such as blue. The terminal chose the shade. xterm’s dynamic colour controls added a way to set and inspect those choices. OSC 4 addresses palette entries, while OSC 10 and OSC 11 address the default foreground and background.

### Why it matters

The same blue text can stand out on a pale background and almost disappear on a dark one. A program can request the background colour, read the red, green and blue values and choose a more legible highlight.

### In use today

A theme switcher can recolour an existing terminal session. The tests query the colours after a change so the comparison can show which settings the terminal remembered.

### References

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)
- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 3 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-color-control"></a>

### Defined in XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)

- [Asking what colour a palette entry really is](#b-xterm-color-control-colour-osc-four-reports-palette-colour)
- [Changing a colour of the terminal's palette](#b-xterm-color-control-colour-osc-four-sets-palette-colour)
- [Changing the terminal's own text and background colours](#b-xterm-color-control-colour-osc-ten-eleven-set-default-colours)

<a id="b-xterm-color-control-colour-osc-four-reports-palette-colour"></a>

#### [Asking what colour a palette entry really is](../xterm-color-control/colour/osc-four-reports-palette-colour/README.md)

The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. A program can ask what colour an entry really is, for example to pick text colours that stay readable, or to save the palette before changing it and put it back later.

**In practice.** Before loading a temporary colour scheme, a theme tool asks the terminal for the red, green, and blue values of its numbered palette entries so it can restore them later.

**Expected result.** The terminal was asked what colour entry 1 of its palette is (the colour programs get when they ask for red). The line "Terminal answered:" must start like the line "Correct answer:" above it, ESC \] 4 ; 1 ; r g b :, followed by three groups of hexadecimal digits for red, green and blue, and end with ESC \\. xterm's default red is c d c d / 0 0 0 0 / 0 0 0 0; other terminals have other reds. "(no answer)" means the terminal does not tell.

![Correct result for “Asking what colour a palette entry really is”](../xterm-color-control/colour/osc-four-reports-palette-colour/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 4 tests](xterm-color-control/_tests-1.md#c-8034dd784a65)

<a id="b-xterm-color-control-colour-osc-four-sets-palette-colour"></a>

#### [Changing a colour of the terminal's palette](../xterm-color-control/colour/osc-four-sets-palette-colour/README.md)

A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish.

**In practice.** A daylight theme can change what a program’s choice of “blue” looks like without editing the program’s colour settings.

**Expected result.** The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line "Terminal answered:" must read ESC \] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line "Correct answer:" above it. Red text, or an answer with other digits, means the colour was not changed.

![Correct result for “Changing a colour of the terminal's palette”](../xterm-color-control/colour/osc-four-sets-palette-colour/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-color-control/_tests-1.md#c-9694fbb59d32)

<a id="b-xterm-color-control-colour-osc-ten-eleven-set-default-colours"></a>

#### [Changing the terminal's own text and background colours](../xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md)

Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. A program can change them, which recolours the whole window at once, and can ask for them; editors ask for the background to decide whether a light or a dark colour theme will be readable.

**In practice.** A remote login can tint the background and choose a contrasting text colour, making the remote session easier to pick out among several windows.

**Expected result.** The default text colour was changed to yellow and the default background to dark navy blue, so the whole window must show yellow text on navy. Below, the terminal was asked for both; the two "Terminal answered:" lines must read ESC \] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\ and ESC \] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\, each like the "Correct answer:" line above it. The terminal's usual colours, or other digits, mean the change was ignored.

![Correct result for “Changing the terminal's own text and background colours”](../xterm-color-control/colour/osc-ten-eleven-set-default-colours/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-color-control/_tests-1.md#c-1fd1305a24ae)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-color-control/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-color-control/alacritty.md) | [10/10](xterm-color-control/alacritty.md) | 0 | 0 | 0 | 0 |
| [common-term (cross-check)](xterm-color-control/common-term.md) | [9/10](xterm-color-control/common-term.md) | [1](xterm-color-control/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](xterm-color-control/contour.md) | [9/10](xterm-color-control/contour.md) | [1](xterm-color-control/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](xterm-color-control/foot.md) | [10/10](xterm-color-control/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](xterm-color-control/ghostty.md) | [10/10](xterm-color-control/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](xterm-color-control/ghostty-vt.md) | [10/10](xterm-color-control/ghostty-vt.md) | 0 | 0 | 0 | 0 |
| [kitty](xterm-color-control/kitty.md) | [9/10](xterm-color-control/kitty.md) | [1](xterm-color-control/kitty.md#tests-failed) | 0 | 0 | 0 |
| [rio](xterm-color-control/rio.md) | [10/10](xterm-color-control/rio.md) | 0 | 0 | 0 | 0 |
| [st](xterm-color-control/st.md) | [1/10](xterm-color-control/st.md) | [9](xterm-color-control/st.md#tests-failed) | 0 | 0 | 0 |
| [VT100 (emulated)](xterm-color-control/terminal-simulator-vt100.md) | [0/10](xterm-color-control/terminal-simulator-vt100.md) | 0 | [10](xterm-color-control/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](xterm-color-control/tmux-in-xterm.md) | [10/10](xterm-color-control/tmux-in-xterm.md) | 0 | 0 | 0 | 0 |
| [rxvt-unicode](xterm-color-control/urxvt.md) | [6/10](xterm-color-control/urxvt.md) | [4](xterm-color-control/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](xterm-color-control/wezterm.md) | [9/10](xterm-color-control/wezterm.md) | [1](xterm-color-control/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](xterm-color-control/wezterm-kitty-keyboard.md) | [9/10](xterm-color-control/wezterm-kitty-keyboard.md) | [1](xterm-color-control/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](xterm-color-control/xterm.md) | [10/10](xterm-color-control/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-color-control/xterm-102.md) | [10/10](xterm-color-control/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-color-control/xterm-220.md) | [10/10](xterm-color-control/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-color-control/xterm-220-8bit.md) | [10/10](xterm-color-control/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-color-control/xterm-220-nrcs.md) | [10/10](xterm-color-control/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-color-control/xterm-220-udk.md) | [10/10](xterm-color-control/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-color-control/xterm-320.md) | [10/10](xterm-color-control/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-color-control/xterm-420.md) | [10/10](xterm-color-control/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-color-control/xterm-520.md) | [10/10](xterm-color-control/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-color-control/xterm-525.md) | [10/10](xterm-color-control/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-color-control.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-color-control.card.md) | [contour](../../results/contour/xterm-color-control.card.md) | [foot](../../results/foot/xterm-color-control.card.md) | [Ghostty](../../results/ghostty/xterm-color-control.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-color-control.card.md) | [kitty](../../results/kitty/xterm-color-control.card.md) | [rio](../../results/rio/xterm-color-control.card.md) | [st](../../results/st/xterm-color-control.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-color-control.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-color-control.card.md) | [rxvt-unicode](../../results/urxvt/xterm-color-control.card.md) | [WezTerm](../../results/wezterm/xterm-color-control.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-color-control.card.md) | [xterm](../../results/xterm/xterm-color-control.card.md) | [xterm VT102](../../results/xterm-102/xterm-color-control.card.md) | [xterm VT220](../../results/xterm-220/xterm-color-control.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-color-control.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-color-control.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-color-control.card.md) | [xterm VT320](../../results/xterm-320/xterm-color-control.card.md) | [xterm VT420](../../results/xterm-420/xterm-color-control.card.md) | [xterm VT520](../../results/xterm-520/xterm-color-control.card.md) | [xterm VT525](../../results/xterm-525/xterm-color-control.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Asking what colour a palette entry really is](../xterm-color-control/colour/osc-four-reports-palette-colour/README.md) <sub>`xterm-color-control/colour/osc-four-reports-palette-colour`</sub> | [✅](../../results/alacritty/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [❌](../../results/common-term/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [❌](../../results/contour/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/foot/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/ghostty/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [❌](../../results/kitty/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/rio/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [❌](../../results/st/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [🚫](../../results/terminal-simulator-vt100/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/tmux-in-xterm/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/urxvt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [❌](../../results/wezterm/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [❌](../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-102/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-220/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-220-8bit/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-220-nrcs/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-220-udk/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-320/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-520/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) | [✅](../../results/xterm-525/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) |
| [Changing a colour of the terminal's palette](../xterm-color-control/colour/osc-four-sets-palette-colour/README.md) <sub>`xterm-color-control/colour/osc-four-sets-palette-colour`</sub> | [✅](../../results/alacritty/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/common-term/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/contour/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/foot/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/ghostty/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/kitty/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/rio/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [❌](../../results/st/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [🚫](../../results/terminal-simulator-vt100/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/tmux-in-xterm/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [❌](../../results/urxvt/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/wezterm/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-102/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-220/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-220-8bit/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-220-nrcs/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-220-udk/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-320/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-520/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) | [✅](../../results/xterm-525/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) |
| [Changing the terminal's own text and background colours](../xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md) <sub>`xterm-color-control/colour/osc-ten-eleven-set-default-colours`</sub> | [✅](../../results/alacritty/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/common-term/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/contour/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/foot/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/ghostty/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/ghostty-vt/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/kitty/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/rio/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [❌](../../results/st/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [🚫](../../results/terminal-simulator-vt100/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/tmux-in-xterm/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [❌](../../results/urxvt/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/wezterm/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-102/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-220/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-220-8bit/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-220-nrcs/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-220-udk/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-320/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-420/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-520/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | [✅](../../results/xterm-525/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) |
| gave a definite result | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 |

See also: [the behaviours of XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)](../README.md#xterm-color-control) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
