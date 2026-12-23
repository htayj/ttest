# Terminal Unicode Core (DEC mode 2027 grapheme clustering)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

Terminal Unicode Core proposes a way for programs and terminals to agree on the width of a group of characters. A program can ask for this behaviour by enabling mode 2027.

### History

The proposal grew out of work on the Contour terminal. It applies Unicode’s rules for extended grapheme clusters to a screen made of cells. A cluster can be as simple as a letter followed by a combining accent.

### Why it matters

Counting the parts of a joined emoji separately can make a program and a terminal disagree about the next cursor position. Replacing a letter can also leave its old accent behind. The tests check both movement and what remains on screen.

### In use today

A program can query mode 2027 before relying on cluster widths. The opt-in setting lets older applications keep their existing width calculations. For the width tests, look at the cursor readings. A missing character may appear as a box.

### References

- [Terminal Unicode Core](https://github.com/contour-terminal/terminal-unicode-core)
- [Grapheme clusters in terminals](https://mitchellh.com/writing/grapheme-clusters-in-terminals)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 7 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-terminal-unicode-core"></a>

### Defined in Terminal Unicode Core (DEC mode 2027 grapheme clustering)

- [Adding accents does not advance the cursor](#b-terminal-unicode-core-width-clusters)
- [The cluster switch reports off after disabling](#b-terminal-unicode-core-width-disable)
- [The cluster switch reports on after enabling](#b-terminal-unicode-core-width-enable)
- [Moving back replaces a cluster instead of extending it](#b-terminal-unicode-core-width-overwrite)
- [Text presentation does not narrow a wide watch](#b-terminal-unicode-core-width-vs15)
- [Emoji presentation expands a heart to two cells](#b-terminal-unicode-core-width-vs16)
- [A joined emoji stays two cells wide](#b-terminal-unicode-core-width-zwj)

<a id="b-terminal-unicode-core-width-clusters"></a>

#### [Adding accents does not advance the cursor](../terminal-unicode-core/width/clusters/README.md)

With mode 2027 on, the program prints a lower-case a followed by an acute accent and a diaeresis (U+0061 U+0301 U+0308).

**In practice.** An editor can place the next letter after an accented character without counting each of three stacked accents as a separate column.

**Expected result.** The cursor advances 1 cell to column 11.

```
Before  [10] 11  12
After    10 [11] 12
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Adding accents does not advance the cursor”](../../results/media/c0/c0497186e8b27cf211dd0367ac8d7c8a069670de1a2296f76f1b5c95d1bf4bc4.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-af940565ff2a)

<a id="b-terminal-unicode-core-width-disable"></a>

#### [The cluster switch reports off after disabling](../terminal-unicode-core/width/disable/README.md)

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**In practice.** Before handing the screen to a program that measures one code point at a time, an editor can check that cluster mode is off.

**Expected result.** The Observed state line should say ?2027 is reset (2).

![Correct result for “The cluster switch reports off after disabling”](../../results/media/af/af9df4c4d76a3580ad058fcd6a9b37affbb74f5cd2f8c5d76f4a210d0e7b515c.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-0623a40b6c1b)

<a id="b-terminal-unicode-core-width-enable"></a>

#### [The cluster switch reports on after enabling](../terminal-unicode-core/width/enable/README.md)

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**In practice.** A table formatter can check that the terminal accepted cluster mode before relying on it to line up names containing emoji.

**Expected result.** The Observed state line should say ?2027 is set (1).

![Correct result for “The cluster switch reports on after enabling”](../../results/media/b4/b449b393df7f62b69cc5eaf59e6877e870b76ccd82c211072eb5199e5119a11a.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-50bb3fcf221e)

<a id="b-terminal-unicode-core-width-overwrite"></a>

#### [Moving back replaces a cluster instead of extending it](../terminal-unicode-core/width/overwrite/README.md)

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

**In practice.** Correcting an accented letter to a plain B in a name should remove the accent too. Otherwise the new letter inherits a mark from the old one.

**Expected result.** A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

![Correct result for “Moving back replaces a cluster instead of extending it”](../../results/media/be/bef3d57191cdcfe8005130f293e2bf1480d2d132fd102c7691aca22030b5d346.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-8e88a2f89701)

<a id="b-terminal-unicode-core-width-vs15"></a>

#### [Text presentation does not narrow a wide watch](../terminal-unicode-core/width/vs15/README.md)

With mode 2027 on, the program prints a watch with a selector requesting text presentation (U+231A U+FE0E).

**In practice.** A clock in a status bar must reserve two cells for a watch symbol even when it requests the text version. Reserving one would put the next field in the middle of the symbol.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Text presentation does not narrow a wide watch”](../../results/media/0c/0c22c823ee46848bbf21be9c3e386ad3955078fb047701d2b490c9b47c1c5df1.png)

*Passing demo on **Contour in an isolated X11 window**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-69799aa4634e)

<a id="b-terminal-unicode-core-width-vs16"></a>

#### [Emoji presentation expands a heart to two cells](../terminal-unicode-core/width/vs16/README.md)

With mode 2027 on, the program prints a heart with a selector requesting emoji presentation (U+2764 U+FE0F).

**In practice.** In a chat message, asking for the emoji version of a heart makes it two cells wide. The next word must start beyond both cells.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Emoji presentation expands a heart to two cells”](../../results/media/8e/8e05c59e57ce92be0b070038ce4d74c5df7aca8ee2bf43c7c4f11c7ad521b60c.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-49dccb410082)

<a id="b-terminal-unicode-core-width-zwj"></a>

#### [A joined emoji stays two cells wide](../terminal-unicode-core/width/zwj/README.md)

With mode 2027 on, the program prints a woman and a laptop linked by a zero-width joiner (U+1F469 U+200D U+1F4BB).

**In practice.** A chat client can put the time beside a joined family emoji without leaving a gap for each family member.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “A joined emoji stays two cells wide”](../../results/media/b1/b14d2695c6742967827ae6cc29d9dbca1d8253d03a76e5d25a19917ea435fed0.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](terminal-unicode-core/_tests-1.md#c-b40191677bb9)

<a id="results"></a>

## Results

**[Compare individual tests](terminal-unicode-core/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](terminal-unicode-core/alacritty.md) | [0/14](terminal-unicode-core/alacritty.md) | [4](terminal-unicode-core/alacritty.md#tests-failed) | [10](terminal-unicode-core/alacritty.md#tests-unsupported) | 0 | 0 |
| [common-term (cross-check)](terminal-unicode-core/common-term.md) | [0/14](terminal-unicode-core/common-term.md) | [4](terminal-unicode-core/common-term.md#tests-failed) | [10](terminal-unicode-core/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](terminal-unicode-core/contour.md) | [14/14](terminal-unicode-core/contour.md) | 0 | 0 | 0 | 0 |
| [foot](terminal-unicode-core/foot.md) | [12/14](terminal-unicode-core/foot.md) | [2](terminal-unicode-core/foot.md#tests-failed) | 0 | 0 | 0 |
| [Ghostty](terminal-unicode-core/ghostty.md) | [12/14](terminal-unicode-core/ghostty.md) | [2](terminal-unicode-core/ghostty.md#tests-failed) | 0 | 0 | 0 |
| [libghostty-vt (engine)](terminal-unicode-core/ghostty-vt.md) | [12/14](terminal-unicode-core/ghostty-vt.md) | [2](terminal-unicode-core/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](terminal-unicode-core/kitty.md) | [0/14](terminal-unicode-core/kitty.md) | [4](terminal-unicode-core/kitty.md#tests-failed) | [10](terminal-unicode-core/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](terminal-unicode-core/rio.md) | [12/14](terminal-unicode-core/rio.md) | [2](terminal-unicode-core/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](terminal-unicode-core/st.md) | [0/14](terminal-unicode-core/st.md) | 0 | 0 | [14](terminal-unicode-core/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](terminal-unicode-core/terminal-simulator-vt100.md) | [n/a](terminal-unicode-core/terminal-simulator-vt100.md) | 0 | 0 | 0 | 0 |
| [tmux in xterm](terminal-unicode-core/tmux-in-xterm.md) | [0/14](terminal-unicode-core/tmux-in-xterm.md) | [4](terminal-unicode-core/tmux-in-xterm.md#tests-failed) | [10](terminal-unicode-core/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](terminal-unicode-core/urxvt.md) | [0/14](terminal-unicode-core/urxvt.md) | [4](terminal-unicode-core/urxvt.md#tests-failed) | [10](terminal-unicode-core/urxvt.md#tests-unsupported) | 0 | 0 |
| [WezTerm](terminal-unicode-core/wezterm.md) | [0/14](terminal-unicode-core/wezterm.md) | [14](terminal-unicode-core/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](terminal-unicode-core/wezterm-kitty-keyboard.md) | [0/14](terminal-unicode-core/wezterm-kitty-keyboard.md) | [14](terminal-unicode-core/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](terminal-unicode-core/xterm.md) | [0/14](terminal-unicode-core/xterm.md) | [4](terminal-unicode-core/xterm.md#tests-failed) | [10](terminal-unicode-core/xterm.md#tests-unsupported) | 0 | 0 |
| [xterm VT102](terminal-unicode-core/xterm-102.md) | [0/14](terminal-unicode-core/xterm-102.md) | [4](terminal-unicode-core/xterm-102.md#tests-failed) | [10](terminal-unicode-core/xterm-102.md#tests-unsupported) | 0 | 0 |
| [xterm VT220](terminal-unicode-core/xterm-220.md) | [0/14](terminal-unicode-core/xterm-220.md) | [4](terminal-unicode-core/xterm-220.md#tests-failed) | [10](terminal-unicode-core/xterm-220.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (8-bit)](terminal-unicode-core/xterm-220-8bit.md) | [n/a](terminal-unicode-core/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](terminal-unicode-core/xterm-220-nrcs.md) | [n/a](terminal-unicode-core/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](terminal-unicode-core/xterm-220-udk.md) | [0/14](terminal-unicode-core/xterm-220-udk.md) | [4](terminal-unicode-core/xterm-220-udk.md#tests-failed) | [10](terminal-unicode-core/xterm-220-udk.md#tests-unsupported) | 0 | 0 |
| [xterm VT320](terminal-unicode-core/xterm-320.md) | [0/14](terminal-unicode-core/xterm-320.md) | [4](terminal-unicode-core/xterm-320.md#tests-failed) | [10](terminal-unicode-core/xterm-320.md#tests-unsupported) | 0 | 0 |
| [xterm VT420](terminal-unicode-core/xterm-420.md) | [0/14](terminal-unicode-core/xterm-420.md) | [4](terminal-unicode-core/xterm-420.md#tests-failed) | [10](terminal-unicode-core/xterm-420.md#tests-unsupported) | 0 | 0 |
| [xterm VT520](terminal-unicode-core/xterm-520.md) | [0/14](terminal-unicode-core/xterm-520.md) | [4](terminal-unicode-core/xterm-520.md#tests-failed) | [10](terminal-unicode-core/xterm-520.md#tests-unsupported) | 0 | 0 |
| [xterm VT525](terminal-unicode-core/xterm-525.md) | [0/14](terminal-unicode-core/xterm-525.md) | [4](terminal-unicode-core/xterm-525.md#tests-failed) | [10](terminal-unicode-core/xterm-525.md#tests-unsupported) | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the Terminal Unicode Core (DEC mode 2027 grapheme clustering) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/terminal-unicode-core.card.md) | [common-term · cross-checks only](../../results/common-term/terminal-unicode-core.card.md) | [contour](../../results/contour/terminal-unicode-core.card.md) | [foot](../../results/foot/terminal-unicode-core.card.md) | [Ghostty](../../results/ghostty/terminal-unicode-core.card.md) | [libghostty-vt](../../results/ghostty-vt/terminal-unicode-core.card.md) | [kitty](../../results/kitty/terminal-unicode-core.card.md) | [rio](../../results/rio/terminal-unicode-core.card.md) | [st](../../results/st/terminal-unicode-core.card.md) | [tmux in xterm](../../results/tmux-in-xterm/terminal-unicode-core.card.md) | [rxvt-unicode](../../results/urxvt/terminal-unicode-core.card.md) | [WezTerm](../../results/wezterm/terminal-unicode-core.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md) | [xterm](../../results/xterm/terminal-unicode-core.card.md) | [xterm VT102](../../results/xterm-102/terminal-unicode-core.card.md) | [xterm VT220](../../results/xterm-220/terminal-unicode-core.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/terminal-unicode-core.card.md) | [xterm VT320](../../results/xterm-320/terminal-unicode-core.card.md) | [xterm VT420](../../results/xterm-420/terminal-unicode-core.card.md) | [xterm VT520](../../results/xterm-520/terminal-unicode-core.card.md) | [xterm VT525](../../results/xterm-525/terminal-unicode-core.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Adding accents does not advance the cursor](../terminal-unicode-core/width/clusters/README.md) <sub>`terminal-unicode-core/width/clusters`</sub> | [🚫](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [✅](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [✅](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [✅](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [✅](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | [🚫](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) |
| [The cluster switch reports off after disabling](../terminal-unicode-core/width/disable/README.md) <sub>`terminal-unicode-core/width/disable`</sub> | [❌](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [✅](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [✅](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [✅](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [✅](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | [❌](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) |
| [The cluster switch reports on after enabling](../terminal-unicode-core/width/enable/README.md) <sub>`terminal-unicode-core/width/enable`</sub> | [❌](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [✅](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [✅](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [✅](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [✅](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) | [❌](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-enable) |
| [Moving back replaces a cluster instead of extending it](../terminal-unicode-core/width/overwrite/README.md) <sub>`terminal-unicode-core/width/overwrite`</sub> | [🚫](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [✅](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [✅](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [✅](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [✅](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) | [🚫](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-overwrite) |
| [Text presentation does not narrow a wide watch](../terminal-unicode-core/width/vs15/README.md) <sub>`terminal-unicode-core/width/vs15`</sub> | [🚫](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❌](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❌](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❌](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❌](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) | [🚫](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-vs15) |
| [Emoji presentation expands a heart to two cells](../terminal-unicode-core/width/vs16/README.md) <sub>`terminal-unicode-core/width/vs16`</sub> | [🚫](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [✅](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [✅](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [✅](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [✅](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) | [🚫](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-vs16) |
| [A joined emoji stays two cells wide](../terminal-unicode-core/width/zwj/README.md) <sub>`terminal-unicode-core/width/zwj`</sub> | [🚫](../../results/alacritty/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/common-term/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [✅](../../results/contour/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [✅](../../results/foot/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [✅](../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [✅](../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [✅](../../results/rio/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [❔ not checked yet](../../results/st/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/tmux-in-xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/urxvt/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [❌](../../results/wezterm/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [❌](../../results/wezterm-kitty-keyboard/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-102/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-220/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-220-udk/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-320/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-420/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-520/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) | [🚫](../../results/xterm-525/terminal-unicode-core.card.md#terminal-unicode-core-width-zwj) |
| gave a definite result | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 0 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 |

See also: [the behaviours of Terminal Unicode Core (DEC mode 2027 grapheme clustering)](../README.md#terminal-unicode-core) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
