# XTerm extensions (xterm-originated control functions, modes and protocols)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

This comparison covers extensions that xterm added to the DEC command set. It includes identification replies, saved settings, text attributes and the way backspace works across a wrapped line.

### History

xterm began as a terminal emulator for the X Window System in the 1980s. As it gained features, its maintainers documented additional commands alongside the older DEC sequences. Many of their names start with XT.

### Why it matters

A short-lived helper might turn on mouse tracking or colour part of a prompt. Resetting everything on exit would lose the settings of the program that called it. xterm offers commands to save selected modes and text attributes for later restoration.

### In use today

Use this comparison to look at the extensions on their own. The xterm terminal profile also includes the underlying VT420 behaviour.

### References

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)
- [xterm FAQ](https://invisible-island.net/xterm/xterm.faq.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 7 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm"></a>

### Defined in XTerm extensions (xterm-originated control functions, modes and protocols)

[Modes](#from-xterm-area-modes) · [Queries](#from-xterm-area-queries) · [Text styles](#from-xterm-area-sgr) · [Line wrapping](#from-xterm-area-wrap)

<a id="from-xterm-area-modes"></a>

#### Modes

<a id="b-xterm-modes-xtsave-xtrestore-private-modes"></a>

##### [Saving terminal settings and putting them back later](../xterm/modes/xtsave-xtrestore-private-modes/README.md)

A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. For example, a program can save whether lines wrap at the right edge, switch wrapping off while it draws, and restore it afterwards.

**In practice.** A file picker opened at the command prompt can save the current mouse and wrap settings, use its own and restore both before returning to the shell.

**Expected result.** Wrapping at the right edge (setting 7) was on; it was saved, switched off and then restored. Asked afterwards, the terminal must answer "DECRQM says ?7 is set (1)" on the line "Terminal answered:", like the line "Correct answer:" above it. "reset (2)" means the saved value was not put back.

![Correct result for “Saving terminal settings and putting them back later”](../xterm/modes/xtsave-xtrestore-private-modes/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm/_tests-1.md#c-445fb669db53)

<a id="from-xterm-area-queries"></a>

#### Queries

- [Three numbers in xterm's model and version answer](#b-xterm-queries-da2-has-three-parameters)
- [xterm's unit number is eight zeros](#b-xterm-queries-da3-uses-zero-unit-id)
- [Asking how many colours are available for pictures](#b-xterm-queries-xtsmgraphics-answers-in-same-form)
- [Asking which risky features the user has allowed](#b-xterm-queries-xtqallowed-lists-allowed-features)

<a id="b-xterm-queries-da2-has-three-parameters"></a>

##### [Three numbers in xterm's model and version answer](../xterm/queries/da2-has-three-parameters/README.md)

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

**In practice.** A program asking xterm for its model and version reads the middle number of the three-field reply to check which release is running.

**Expected result.** The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

![Correct result for “Three numbers in xterm's model and version answer”](../xterm/queries/da2-has-three-parameters/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](xterm/_tests-1.md#c-b1a9e53034aa)

<a id="b-xterm-queries-da3-uses-zero-unit-id"></a>

##### [xterm's unit number is eight zeros](../xterm/queries/da3-uses-zero-unit-id/README.md)

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

**In practice.** A script polling connected terminals for their factory unit number receives eight zeros from an xterm window, showing that no hardware serial number is attached.

**Expected result.** Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

![Correct result for “xterm's unit number is eight zeros”](../xterm/queries/da3-uses-zero-unit-id/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](xterm/_tests-1.md#c-99423c8c96d3)

<a id="b-xterm-queries-xtsmgraphics-answers-in-same-form"></a>

##### [Asking how many colours are available for pictures](../xterm/queries/xtsmgraphics-answers-in-same-form/README.md)

Terminals that can show pictures inside the text keep a set of colour slots for them. A program that wants to draw a picture can ask how many slots there are, or whether pictures are available at all, and a terminal that supports this question answers either way. A terminal with picture support built in but switched off still answers that pictures are unavailable.

**In practice.** An image previewer asks the terminal how many picture colour slots are available before reducing a photograph's palette to fit.

**Expected result.** The terminal was asked how many colour slots it has for pictures. The line "Terminal answered:" must have the form of the line "Correct answer:" above it: ESC \[ ? 1 ;, a status number, and possibly ; and the number of slots, then S. Status 0 means success; xterm set up as a VT420, which has no picture support, answers ESC \[ ? 1 ; 3 S, status 3 meaning "not available". "(no answer)" means the terminal ignored the question.

![Correct result for “Asking how many colours are available for pictures”](../xterm/queries/xtsmgraphics-answers-in-same-form/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm/_tests-1.md#c-24274fcf74df)

<a id="b-xterm-queries-xtqallowed-lists-allowed-features"></a>

##### [Asking which risky features the user has allowed](../xterm/queries/xtqallowed-lists-allowed-features/README.md)

Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. A program can ask which of these feature groups are allowed instead of trying each and waiting for answers that never come.

**In practice.** An editor starting up asks which restricted feature groups the user permits so it can skip clipboard or window-title queries right away when they are disallowed.

**Expected result.** The terminal was asked which feature groups are allowed. The line "Terminal answered:" (it may run over several lines) must start ESC \] 6 0 ; and continue with names separated by commas, such as a l l o w W i n d o w O p s, ending with ESC \\. xterm set up for ttest allows six groups. "(no answer)" means the terminal does not support the question.

![Correct result for “Asking which risky features the user has allowed”](../xterm/queries/xtqallowed-lists-allowed-features/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm/_tests-1.md#c-e1adaf4b5be4)

<a id="from-xterm-area-sgr"></a>

#### Text styles

<a id="b-xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"></a>

##### [Saving the text style and getting it back later](../xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md)

A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt.

**In practice.** A spellchecker can underline a word halfway through a coloured line. Restoring the saved style removes the underline and preserves the colour.

**Expected result.** Row 6 shows three words written one after another: "bold" in bold letters, then "underlined-reverse" still bold but also underlined and in reverse colours, then "bold-again" in bold only, because the style was saved before the middle word and restored after it. If "bold-again" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Correct result for “Saving the text style and getting it back later”](../xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm/_tests-1.md#c-4c4db92e608d)

<a id="from-xterm-area-wrap"></a>

#### Line wrapping

<a id="b-xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

##### [Backspacing from the start of a line into the line above](../xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**In practice.** When you rub out a 120-character command that wrapped onto a second row, the host sends backspace bytes that step from column 1 back onto column 80 of the row above.

**Expected result.** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Correct result for “Backspacing from the start of a line into the line above”](../xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm/_tests-1.md#c-27dc024affc0)

<a id="results"></a>

## Results

**[Compare individual tests](xterm/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm/alacritty.md) | [3/20](xterm/alacritty.md) | [5](xterm/alacritty.md#tests-failed) | [9](xterm/alacritty.md#tests-unsupported) | [3](xterm/alacritty.md#tests-inconclusive) | 0 |
| [common-term (cross-check)](xterm/common-term.md) | [6/20](xterm/common-term.md) | [8](xterm/common-term.md#tests-failed) | [6](xterm/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](xterm/contour.md) | [15/20](xterm/contour.md) | [4](xterm/contour.md#tests-failed) | [1](xterm/contour.md#tests-unsupported) | 0 | 0 |
| [foot](xterm/foot.md) | [11/20](xterm/foot.md) | [6](xterm/foot.md#tests-failed) | [3](xterm/foot.md#tests-unsupported) | 0 | 0 |
| [Ghostty](xterm/ghostty.md) | [8/20](xterm/ghostty.md) | [3](xterm/ghostty.md#tests-failed) | [9](xterm/ghostty.md#tests-unsupported) | 0 | 0 |
| [libghostty-vt (engine)](xterm/ghostty-vt.md) | [11/20](xterm/ghostty-vt.md) | [3](xterm/ghostty-vt.md#tests-failed) | [6](xterm/ghostty-vt.md#tests-unsupported) | 0 | 0 |
| [kitty](xterm/kitty.md) | [8/20](xterm/kitty.md) | [3](xterm/kitty.md#tests-failed) | [9](xterm/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](xterm/rio.md) | [6/20](xterm/rio.md) | [5](xterm/rio.md#tests-failed) | [6](xterm/rio.md#tests-unsupported) | [3](xterm/rio.md#tests-inconclusive) | 0 |
| [st](xterm/st.md) | [0/20](xterm/st.md) | [2](xterm/st.md#tests-failed) | [12](xterm/st.md#tests-unsupported) | [6](xterm/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](xterm/terminal-simulator-vt100.md) | [0/20](xterm/terminal-simulator-vt100.md) | [8](xterm/terminal-simulator-vt100.md#tests-failed) | [6](xterm/terminal-simulator-vt100.md#tests-unsupported) | [6](xterm/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](xterm/tmux-in-xterm.md) | [8/20](xterm/tmux-in-xterm.md) | [3](xterm/tmux-in-xterm.md#tests-failed) | [9](xterm/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](xterm/urxvt.md) | [8/20](xterm/urxvt.md) | 0 | [9](xterm/urxvt.md#tests-unsupported) | [3](xterm/urxvt.md#tests-inconclusive) | 0 |
| [WezTerm](xterm/wezterm.md) | [11/20](xterm/wezterm.md) | [3](xterm/wezterm.md#tests-failed) | [6](xterm/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](xterm/wezterm-kitty-keyboard.md) | [11/20](xterm/wezterm-kitty-keyboard.md) | [3](xterm/wezterm-kitty-keyboard.md#tests-failed) | [6](xterm/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](xterm/xterm.md) | [20/20](xterm/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm/xterm-102.md) | [17/20](xterm/xterm-102.md) | 0 | [3](xterm/xterm-102.md#tests-unsupported) | 0 | 0 |
| [xterm VT220](xterm/xterm-220.md) | [17/20](xterm/xterm-220.md) | 0 | [3](xterm/xterm-220.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (8-bit)](xterm/xterm-220-8bit.md) | [17/20](xterm/xterm-220-8bit.md) | 0 | [3](xterm/xterm-220-8bit.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (German)](xterm/xterm-220-nrcs.md) | [17/20](xterm/xterm-220-nrcs.md) | 0 | [3](xterm/xterm-220-nrcs.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (UDK)](xterm/xterm-220-udk.md) | [17/20](xterm/xterm-220-udk.md) | 0 | [3](xterm/xterm-220-udk.md#tests-unsupported) | 0 | 0 |
| [xterm VT320](xterm/xterm-320.md) | [17/20](xterm/xterm-320.md) | 0 | [3](xterm/xterm-320.md#tests-unsupported) | 0 | 0 |
| [xterm VT420](xterm/xterm-420.md) | [20/20](xterm/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm/xterm-520.md) | [20/20](xterm/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm/xterm-525.md) | [20/20](xterm/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm extensions (xterm-originated control functions, modes and protocols) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm.card.md) | [common-term · cross-checks only](../../results/common-term/xterm.card.md) | [contour](../../results/contour/xterm.card.md) | [foot](../../results/foot/xterm.card.md) | [Ghostty](../../results/ghostty/xterm.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm.card.md) | [kitty](../../results/kitty/xterm.card.md) | [rio](../../results/rio/xterm.card.md) | [st](../../results/st/xterm.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm.card.md) | [rxvt-unicode](../../results/urxvt/xterm.card.md) | [WezTerm](../../results/wezterm/xterm.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm.card.md) | [xterm](../../results/xterm/xterm.card.md) | [xterm VT102](../../results/xterm-102/xterm.card.md) | [xterm VT220](../../results/xterm-220/xterm.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm.card.md) | [xterm VT320](../../results/xterm-320/xterm.card.md) | [xterm VT420](../../results/xterm-420/xterm.card.md) | [xterm VT520](../../results/xterm-520/xterm.card.md) | [xterm VT525](../../results/xterm-525/xterm.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Three numbers in xterm's model and version answer](../xterm/queries/da2-has-three-parameters/README.md) <sub>`xterm/queries/da2-has-three-parameters`</sub> | [✅](../../results/alacritty/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/common-term/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/contour/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/foot/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/ghostty/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/ghostty-vt/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/kitty/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/rio/xterm.card.md#xterm-queries-da2-has-three-parameters) | [🚫](../../results/st/xterm.card.md#xterm-queries-da2-has-three-parameters) | [❌](../../results/terminal-simulator-vt100/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/tmux-in-xterm/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/urxvt/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/wezterm/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-102/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-220/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-220-8bit/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-220-nrcs/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-220-udk/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-320/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-420/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-520/xterm.card.md#xterm-queries-da2-has-three-parameters) | [✅](../../results/xterm-525/xterm.card.md#xterm-queries-da2-has-three-parameters) |
| [xterm's unit number is eight zeros](../xterm/queries/da3-uses-zero-unit-id/README.md) <sub>`xterm/queries/da3-uses-zero-unit-id`</sub> | [🚫](../../results/alacritty/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/common-term/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [❌](../../results/contour/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [❌](../../results/foot/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/ghostty/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/ghostty-vt/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/kitty/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/rio/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/st/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [❌](../../results/terminal-simulator-vt100/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/tmux-in-xterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/urxvt/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/wezterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/xterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/xterm-102/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/xterm-220/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/xterm-220-8bit/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/xterm-220-nrcs/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/xterm-220-udk/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [🚫](../../results/xterm-320/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/xterm-420/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/xterm-520/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) | [✅](../../results/xterm-525/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) |
| [Saving terminal settings and putting them back later](../xterm/modes/xtsave-xtrestore-private-modes/README.md) <sub>`xterm/modes/xtsave-xtrestore-private-modes`</sub> | [❌](../../results/alacritty/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❌](../../results/common-term/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/contour/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/foot/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/ghostty/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/ghostty-vt/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/kitty/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❌](../../results/rio/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❔ not checked yet](../../results/st/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❌](../../results/tmux-in-xterm/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/urxvt/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❌](../../results/wezterm/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [❌](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-102/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-220/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-220-8bit/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-220-nrcs/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-220-udk/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-320/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-420/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-520/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) | [✅](../../results/xterm-525/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) |
| [Asking how many colours are available for pictures](../xterm/queries/xtsmgraphics-answers-in-same-form/README.md) <sub>`xterm/queries/xtsmgraphics-answers-in-same-form`</sub> | [🚫](../../results/alacritty/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/common-term/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/contour/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/foot/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/ghostty/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/ghostty-vt/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/kitty/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/rio/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/st/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/terminal-simulator-vt100/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/tmux-in-xterm/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [🚫](../../results/urxvt/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/wezterm/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-102/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-220/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-220-8bit/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-220-nrcs/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-220-udk/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-320/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-420/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-520/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) | [✅](../../results/xterm-525/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) |
| [Asking which risky features the user has allowed](../xterm/queries/xtqallowed-lists-allowed-features/README.md) <sub>`xterm/queries/xtqallowed-lists-allowed-features`</sub> | [🚫](../../results/alacritty/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/common-term/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/contour/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/foot/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/ghostty/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/ghostty-vt/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/kitty/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/rio/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/st/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/terminal-simulator-vt100/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/tmux-in-xterm/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/urxvt/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/wezterm/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [🚫](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-102/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-220/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-220-8bit/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-220-nrcs/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-220-udk/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-320/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-420/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-520/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) | [✅](../../results/xterm-525/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) |
| [Saving the text style and getting it back later](../xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md) <sub>`xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes`</sub> | [❔ not checked yet](../../results/alacritty/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❌](../../results/common-term/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❌](../../results/contour/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❌](../../results/foot/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❌](../../results/ghostty/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❌](../../results/ghostty-vt/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❌](../../results/kitty/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❔ not checked yet](../../results/rio/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❔ not checked yet](../../results/st/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [🚫](../../results/tmux-in-xterm/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [❔ not checked yet](../../results/urxvt/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [🚫](../../results/wezterm/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [🚫](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-102/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-220/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-220-8bit/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-220-nrcs/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-220-udk/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-320/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-420/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-520/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | [✅](../../results/xterm-525/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) |
| [Backspacing from the start of a line into the line above](../xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md) <sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line`</sub> | [❌](../../results/alacritty/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [❌](../../results/common-term/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/contour/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/foot/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/ghostty/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/ghostty-vt/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/kitty/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [❌](../../results/rio/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [❌](../../results/st/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [❌](../../results/terminal-simulator-vt100/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/tmux-in-xterm/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/urxvt/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/wezterm/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/wezterm-kitty-keyboard/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-102/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-220/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-220-8bit/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-220-nrcs/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-220-udk/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-320/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-420/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-520/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | [✅](../../results/xterm-525/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) |
| gave a definite result | 6 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 6 of 7 | 5 of 7 | 5 of 7 | 7 of 7 | 6 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 | 7 of 7 |

See also: [the behaviours of XTerm extensions (xterm-originated control functions, modes and protocols)](../README.md#xterm) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
