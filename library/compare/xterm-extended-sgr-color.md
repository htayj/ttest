# Indexed (88/256) and direct-colour SGR 38/48

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

An application can choose a colour by its position in a palette or specify the red, green and blue components directly. The controls apply separately to text and background.

### History

Todd Larason contributed 256-colour support to xterm in July 1999. The new sequences used semicolons between parameters. Konsole helped spread a similar spelling for direct RGB colour. The formal syntax in ECMA-48 and ITU-T T.416 uses colons within a colour specification.

xterm added direct rendering of RGB colours in December 2017. Earlier versions could approximate them with colours in the palette.

### Why it matters

A graph may need several shades of the same colour to show a trend. With an indexed colour the result depends on the palette. Direct colour lets a plotting program specify the shade it wants.

### In use today

Applications in circulation use both spellings. The tests check whether the terminal reads each colour as a unit, since interpreting a component as a separate styling command can turn on an unrelated effect such as underline.

### References

- [xterm FAQ](https://invisible-island.net/xterm/xterm.faq.html)
- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 3 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-extended-sgr-color"></a>

### Defined in Indexed (88/256) and direct-colour SGR 38/48

- [Picking text and background colours from a 256-colour palette](#b-xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour)
- [Picking any colour by its red, green and blue amounts](#b-xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour)
- [Picking colours with the standard colon spelling](#b-xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)

<a id="b-xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour"></a>

#### [Picking text and background colours from a 256-colour palette](../xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md)

The original colour codes offer only eight colours. Most terminals also have a palette of 256 colours that a program can pick from by number, for text and for the background behind it. Editors, prompts and listing programs use it for their colour themes.

**In practice.** A status bar or syntax theme picks muted greys and accent shades by number from the 256-colour palette for both text and backgrounds.

**Expected result.** Three blocks are coloured from the 256-colour palette: bright red (colour 196) on row 5, deep blue (21) on row 6 and green (46) on row 7, each after a label saying which colour to expect. A missing, grey or wrongly coloured block means the colour number was not understood. Below, the terminal was asked for its current text colour after choosing colour 196; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Correct result for “Picking text and background colours from a 256-colour palette”](../xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-extended-sgr-color/_tests-1.md#c-fdb5e1c23008)

<a id="b-xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

#### [Picking any colour by its red, green and blue amounts](../xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**In practice.** A colour picker can preview a particular shade by sending its three components, even when the current palette has no exact match.

**Expected result.** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Correct result for “Picking any colour by its red, green and blue amounts”](../xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-extended-sgr-color/_tests-1.md#c-cd1d334c6f2c)

<a id="b-xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"></a>

#### [Picking colours with the standard colon spelling](../xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md)

The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles.

**In practice.** In a colour such as red 4, green 5 and blue 80, the first two numbers also mean underline and blink. Colons tell the parser that all three belong to the colour.

**Expected result.** Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Correct result for “Picking colours with the standard colon spelling”](../xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 4 tests](xterm-extended-sgr-color/_tests-1.md#c-955da26a8a3e)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-extended-sgr-color/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-extended-sgr-color/alacritty.md) | [0/10](xterm-extended-sgr-color/alacritty.md) | 0 | 0 | [10](xterm-extended-sgr-color/alacritty.md#tests-inconclusive) | 0 |
| [common-term (cross-check)](xterm-extended-sgr-color/common-term.md) | [10/10](xterm-extended-sgr-color/common-term.md) | 0 | 0 | 0 | 0 |
| [contour](xterm-extended-sgr-color/contour.md) | [10/10](xterm-extended-sgr-color/contour.md) | 0 | 0 | 0 | 0 |
| [foot](xterm-extended-sgr-color/foot.md) | [10/10](xterm-extended-sgr-color/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](xterm-extended-sgr-color/ghostty.md) | [10/10](xterm-extended-sgr-color/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](xterm-extended-sgr-color/ghostty-vt.md) | [10/10](xterm-extended-sgr-color/ghostty-vt.md) | 0 | 0 | 0 | 0 |
| [kitty](xterm-extended-sgr-color/kitty.md) | [10/10](xterm-extended-sgr-color/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](xterm-extended-sgr-color/rio.md) | [0/10](xterm-extended-sgr-color/rio.md) | 0 | 0 | [10](xterm-extended-sgr-color/rio.md#tests-inconclusive) | 0 |
| [st](xterm-extended-sgr-color/st.md) | [0/10](xterm-extended-sgr-color/st.md) | 0 | 0 | [10](xterm-extended-sgr-color/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](xterm-extended-sgr-color/terminal-simulator-vt100.md) | [0/10](xterm-extended-sgr-color/terminal-simulator-vt100.md) | 0 | 0 | [10](xterm-extended-sgr-color/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](xterm-extended-sgr-color/tmux-in-xterm.md) | [0/10](xterm-extended-sgr-color/tmux-in-xterm.md) | 0 | [10](xterm-extended-sgr-color/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](xterm-extended-sgr-color/urxvt.md) | [0/10](xterm-extended-sgr-color/urxvt.md) | 0 | 0 | [10](xterm-extended-sgr-color/urxvt.md#tests-inconclusive) | 0 |
| [WezTerm](xterm-extended-sgr-color/wezterm.md) | [0/10](xterm-extended-sgr-color/wezterm.md) | 0 | [10](xterm-extended-sgr-color/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](xterm-extended-sgr-color/wezterm-kitty-keyboard.md) | [0/10](xterm-extended-sgr-color/wezterm-kitty-keyboard.md) | 0 | [10](xterm-extended-sgr-color/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](xterm-extended-sgr-color/xterm.md) | [10/10](xterm-extended-sgr-color/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-extended-sgr-color/xterm-102.md) | [10/10](xterm-extended-sgr-color/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-extended-sgr-color/xterm-220.md) | [10/10](xterm-extended-sgr-color/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-extended-sgr-color/xterm-220-8bit.md) | [10/10](xterm-extended-sgr-color/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-extended-sgr-color/xterm-220-nrcs.md) | [10/10](xterm-extended-sgr-color/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-extended-sgr-color/xterm-220-udk.md) | [10/10](xterm-extended-sgr-color/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-extended-sgr-color/xterm-320.md) | [10/10](xterm-extended-sgr-color/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-extended-sgr-color/xterm-420.md) | [10/10](xterm-extended-sgr-color/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-extended-sgr-color/xterm-520.md) | [10/10](xterm-extended-sgr-color/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-extended-sgr-color/xterm-525.md) | [10/10](xterm-extended-sgr-color/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the Indexed (88/256) and direct-colour SGR 38/48 scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-extended-sgr-color.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-extended-sgr-color.card.md) | [contour](../../results/contour/xterm-extended-sgr-color.card.md) | [foot](../../results/foot/xterm-extended-sgr-color.card.md) | [Ghostty](../../results/ghostty/xterm-extended-sgr-color.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-extended-sgr-color.card.md) | [kitty](../../results/kitty/xterm-extended-sgr-color.card.md) | [rio](../../results/rio/xterm-extended-sgr-color.card.md) | [st](../../results/st/xterm-extended-sgr-color.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-extended-sgr-color.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-extended-sgr-color.card.md) | [rxvt-unicode](../../results/urxvt/xterm-extended-sgr-color.card.md) | [WezTerm](../../results/wezterm/xterm-extended-sgr-color.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-extended-sgr-color.card.md) | [xterm](../../results/xterm/xterm-extended-sgr-color.card.md) | [xterm VT102](../../results/xterm-102/xterm-extended-sgr-color.card.md) | [xterm VT220](../../results/xterm-220/xterm-extended-sgr-color.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-extended-sgr-color.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-extended-sgr-color.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-extended-sgr-color.card.md) | [xterm VT320](../../results/xterm-320/xterm-extended-sgr-color.card.md) | [xterm VT420](../../results/xterm-420/xterm-extended-sgr-color.card.md) | [xterm VT520](../../results/xterm-520/xterm-extended-sgr-color.card.md) | [xterm VT525](../../results/xterm-525/xterm-extended-sgr-color.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Picking text and background colours from a 256-colour palette](../xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md) <sub>`xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour`</sub> | [❔ not checked yet](../../results/alacritty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/common-term/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/contour/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/foot/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/ghostty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/kitty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [❔ not checked yet](../../results/rio/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [❔ not checked yet](../../results/st/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [🚫](../../results/tmux-in-xterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [❔ not checked yet](../../results/urxvt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [🚫](../../results/wezterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [🚫](../../results/wezterm-kitty-keyboard/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-102/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-220/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-220-8bit/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-220-nrcs/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-220-udk/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-320/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-520/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | [✅](../../results/xterm-525/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) |
| [Picking any colour by its red, green and blue amounts](../xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md) <sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour`</sub> | [❔ not checked yet](../../results/alacritty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/common-term/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/contour/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/foot/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/ghostty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/kitty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [❔ not checked yet](../../results/rio/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [❔ not checked yet](../../results/st/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [🚫](../../results/tmux-in-xterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [❔ not checked yet](../../results/urxvt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [🚫](../../results/wezterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [🚫](../../results/wezterm-kitty-keyboard/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-102/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-220/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-220-8bit/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-220-nrcs/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-220-udk/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-320/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-520/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | [✅](../../results/xterm-525/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) |
| [Picking colours with the standard colon spelling](../xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md) <sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours`</sub> | [❔ not checked yet](../../results/alacritty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/common-term/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/contour/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/foot/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/ghostty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/kitty/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [❔ not checked yet](../../results/rio/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [❔ not checked yet](../../results/st/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [🚫](../../results/tmux-in-xterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [❔ not checked yet](../../results/urxvt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [🚫](../../results/wezterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [🚫](../../results/wezterm-kitty-keyboard/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-102/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-220/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-220-8bit/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-220-nrcs/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-220-udk/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-320/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-520/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | [✅](../../results/xterm-525/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) |
| gave a definite result | 0 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 0 of 3 | 0 of 3 | 0 of 3 | 3 of 3 | 0 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 |

See also: [the behaviours of Indexed (88/256) and direct-colour SGR 38/48](../README.md#xterm-extended-sgr-color) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
