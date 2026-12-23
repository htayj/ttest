# kitty terminal protocol extensions

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

kitty adds two text controls for switching off bold and faint independently. This comparison also includes its keyboard and graphics protocols.

### History

The older ECMA-48 text controls give bold and faint separate numbers for turning them on, but one number, 22, for clearing both. kitty extended the same family of commands with 221 to cancel bold and 222 to cancel faint.

### Why it matters

An editor might mark a word in bold inside a faint comment. At the end of the word it needs to turn off bold while the rest of the comment stays faint.

### In use today

The tests ask the terminal which attributes remain after each cancellation. That makes the result independent of how a particular font draws bold or faint text.

### References

- [kitty’s miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 2 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-kitty"></a>

### Defined in kitty terminal protocol extensions

- [Turning off bold without turning off faint](#b-kitty-sgr-sgr-221-resets-only-bold)
- [Turning off faint without turning off bold](#b-kitty-sgr-sgr-222-resets-only-faint)

<a id="b-kitty-sgr-sgr-221-resets-only-bold"></a>

#### [Turning off bold without turning off faint](../kitty/sgr/sgr-221-resets-only-bold/README.md)

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**In practice.** A log viewer printing a bold error code inside a faint timestamp line turns off bold alone afterwards so the rest of the timestamp stays faint.

**Expected result.** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Correct result for “Turning off bold without turning off faint”](../kitty/sgr/sgr-221-resets-only-bold/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty/_tests-1.md#c-a3e32b61d19e)

<a id="b-kitty-sgr-sgr-222-resets-only-faint"></a>

#### [Turning off faint without turning off bold](../kitty/sgr/sgr-222-resets-only-faint/README.md)

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**In practice.** Inside a bold section heading, a viewer dims a bracketed revision number and cancels only the faintness afterwards so the closing words stay bold.

**Expected result.** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Correct result for “Turning off faint without turning off bold”](../kitty/sgr/sgr-222-resets-only-faint/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty/_tests-1.md#c-2b1c4c0ab042)

<a id="results"></a>

## Results

**[Compare individual tests](kitty/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](kitty/alacritty.md) | [0/4](kitty/alacritty.md) | 0 | 0 | [4](kitty/alacritty.md#tests-inconclusive) | 0 |
| [common-term (cross-check)](kitty/common-term.md) | [0/4](kitty/common-term.md) | [4](kitty/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](kitty/contour.md) | [0/4](kitty/contour.md) | [4](kitty/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](kitty/foot.md) | [0/4](kitty/foot.md) | [4](kitty/foot.md#tests-failed) | 0 | 0 | 0 |
| [Ghostty](kitty/ghostty.md) | [0/4](kitty/ghostty.md) | [4](kitty/ghostty.md#tests-failed) | 0 | 0 | 0 |
| [libghostty-vt (engine)](kitty/ghostty-vt.md) | [0/4](kitty/ghostty-vt.md) | [4](kitty/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](kitty/kitty.md) | [4/4](kitty/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](kitty/rio.md) | [0/4](kitty/rio.md) | 0 | 0 | [4](kitty/rio.md#tests-inconclusive) | 0 |
| [st](kitty/st.md) | [0/4](kitty/st.md) | 0 | 0 | [4](kitty/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](kitty/terminal-simulator-vt100.md) | [0/4](kitty/terminal-simulator-vt100.md) | 0 | 0 | [4](kitty/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](kitty/tmux-in-xterm.md) | [0/4](kitty/tmux-in-xterm.md) | [4](kitty/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](kitty/urxvt.md) | [0/4](kitty/urxvt.md) | 0 | 0 | [4](kitty/urxvt.md#tests-inconclusive) | 0 |
| [WezTerm](kitty/wezterm.md) | [0/4](kitty/wezterm.md) | [4](kitty/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](kitty/wezterm-kitty-keyboard.md) | [0/4](kitty/wezterm-kitty-keyboard.md) | [4](kitty/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](kitty/xterm.md) | [0/4](kitty/xterm.md) | [4](kitty/xterm.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT102](kitty/xterm-102.md) | [0/4](kitty/xterm-102.md) | [4](kitty/xterm-102.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220](kitty/xterm-220.md) | [0/4](kitty/xterm-220.md) | [4](kitty/xterm-220.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](kitty/xterm-220-8bit.md) | [0/4](kitty/xterm-220-8bit.md) | [4](kitty/xterm-220-8bit.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (German)](kitty/xterm-220-nrcs.md) | [0/4](kitty/xterm-220-nrcs.md) | [4](kitty/xterm-220-nrcs.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (UDK)](kitty/xterm-220-udk.md) | [0/4](kitty/xterm-220-udk.md) | [4](kitty/xterm-220-udk.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT320](kitty/xterm-320.md) | [0/4](kitty/xterm-320.md) | [4](kitty/xterm-320.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT420](kitty/xterm-420.md) | [0/4](kitty/xterm-420.md) | [4](kitty/xterm-420.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT520](kitty/xterm-520.md) | [0/4](kitty/xterm-520.md) | [4](kitty/xterm-520.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT525](kitty/xterm-525.md) | [0/4](kitty/xterm-525.md) | [4](kitty/xterm-525.md#tests-failed) | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the kitty terminal protocol extensions scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/kitty.card.md) | [common-term · cross-checks only](../../results/common-term/kitty.card.md) | [contour](../../results/contour/kitty.card.md) | [foot](../../results/foot/kitty.card.md) | [Ghostty](../../results/ghostty/kitty.card.md) | [libghostty-vt](../../results/ghostty-vt/kitty.card.md) | [kitty](../../results/kitty/kitty.card.md) | [rio](../../results/rio/kitty.card.md) | [st](../../results/st/kitty.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/kitty.card.md) | [tmux in xterm](../../results/tmux-in-xterm/kitty.card.md) | [rxvt-unicode](../../results/urxvt/kitty.card.md) | [WezTerm](../../results/wezterm/kitty.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/kitty.card.md) | [xterm](../../results/xterm/kitty.card.md) | [xterm VT102](../../results/xterm-102/kitty.card.md) | [xterm VT220](../../results/xterm-220/kitty.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/kitty.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/kitty.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/kitty.card.md) | [xterm VT320](../../results/xterm-320/kitty.card.md) | [xterm VT420](../../results/xterm-420/kitty.card.md) | [xterm VT520](../../results/xterm-520/kitty.card.md) | [xterm VT525](../../results/xterm-525/kitty.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Turning off bold without turning off faint](../kitty/sgr/sgr-221-resets-only-bold/README.md) <sub>`kitty/sgr/sgr-221-resets-only-bold`</sub> | [❔ not checked yet](../../results/alacritty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/common-term/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/contour/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/foot/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/ghostty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [✅](../../results/kitty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/rio/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/st/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/terminal-simulator-vt100/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/tmux-in-xterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/urxvt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/wezterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/wezterm-kitty-keyboard/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-102/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220-8bit/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220-udk/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-320/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-420/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-520/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-525/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) |
| [Turning off faint without turning off bold](../kitty/sgr/sgr-222-resets-only-faint/README.md) <sub>`kitty/sgr/sgr-222-resets-only-faint`</sub> | [❔ not checked yet](../../results/alacritty/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/common-term/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/contour/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/foot/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/ghostty/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [✅](../../results/kitty/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❔ not checked yet](../../results/rio/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❔ not checked yet](../../results/st/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❔ not checked yet](../../results/terminal-simulator-vt100/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/tmux-in-xterm/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❔ not checked yet](../../results/urxvt/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/wezterm/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/wezterm-kitty-keyboard/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-102/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-220/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-220-8bit/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-220-udk/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-320/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-420/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-520/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) | [❌](../../results/xterm-525/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) |
| gave a definite result | 0 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 0 of 2 | 0 of 2 | 0 of 2 | 2 of 2 | 0 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 | 2 of 2 |

See also: [the behaviours of kitty terminal protocol extensions](../README.md#kitty) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
