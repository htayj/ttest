# XTerm window and icon titles (OSC 0/1/2, title stack, title modes)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

A shell can put the current directory in the window title. A program it starts can replace that title for a while, then restore it when it exits.

### History

Window and icon labels were already part of the controls used by graphical terminals such as dtterm. In xterm, OSC 2 changes the window title and OSC 0 changes both labels. In November 2009 xterm added a stack for saving and restoring titles.

### Why it matters

A remote login might change a carefully chosen title to the name of the remote host. Saving the old title inside the terminal means the login program can restore it without reading its contents back over the connection.

### In use today

A title can help distinguish several otherwise identical terminal tabs. The tests cover both labels, saving and restoring a title, and returning title text in hexadecimal.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 4 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-title"></a>

### Defined in XTerm window and icon titles (OSC 0/1/2, title stack, title modes)

- [Setting the window title](#b-xterm-title-title-osc-two-sets-window-title)
- [Setting the window title and the icon name together](#b-xterm-title-title-osc-zero-sets-title-and-icon-label)
- [Saving the window title and putting it back later](#b-xterm-title-title-title-stack-push-and-pop)
- [Getting the window title back as hexadecimal digits](#b-xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)

<a id="b-xterm-title-title-osc-two-sets-window-title"></a>

#### [Setting the window title](../xterm-title/title/osc-two-sets-window-title/README.md)

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**In practice.** A shell updates the window title with the current project folder before each prompt so you can spot the right build window in your desktop window list.

**Expected result.** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Correct result for “Setting the window title”](../xterm-title/title/osc-two-sets-window-title/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-title/_tests-1.md#c-778b83bda229)

<a id="b-xterm-title-title-osc-zero-sets-title-and-icon-label"></a>

#### [Setting the window title and the icon name together](../xterm-title/title/osc-zero-sets-title-and-icon-label/README.md)

Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place.

**In practice.** A prompt script updates both the main window title bar and the minimised taskbar label together in a single command.

**Expected result.** Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line "Terminal answered:" must read ESC \] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC \] l t t e s t - b o t h ESC \\ (small l), each matching the "Correct answer:" line above it. A different name on either line means only one of the two was set; "(no answer)" means the terminal does not report the name.

![Correct result for “Setting the window title and the icon name together”](../xterm-title/title/osc-zero-sets-title-and-icon-label/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-title/_tests-1.md#c-a50e85da9922)

<a id="b-xterm-title-title-title-stack-push-and-pop"></a>

#### [Saving the window title and putting it back later](../xterm-title/title/title-stack-push-and-pop/README.md)

A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone.

**In practice.** An editor saves the shell's window title onto the terminal's title stack on startup, shows the open filename while running, and pops the shell's title back on exit.

**Expected result.** The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC \] l t t e s t - s e c o n d ESC \\; asked at the end, ESC \] l t t e s t - f i r s t ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. If the last answer still says ttest-second, the saved title was not put back; "(no answer)" means the terminal does not report its title.

![Correct result for “Saving the window title and putting it back later”](../xterm-title/title/title-stack-push-and-pop/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-title/_tests-1.md#c-0ce528239757)

<a id="b-xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"></a>

#### [Getting the window title back as hexadecimal digits](../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md)

A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards.

**In practice.** A script can read a title containing accented letters as pairs of hexadecimal digits and decode the original bytes without losing a letter.

**Expected result.** The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC \] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC \] l a b c ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. Plain abc in the first answer means the setting was ignored; "(no answer)" means the terminal does not report its title.

![Correct result for “Getting the window title back as hexadecimal digits”](../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-title/_tests-1.md#c-33b8306fe3d9)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-title/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-title/alacritty.md) | [0/10](xterm-title/alacritty.md) | 0 | [9](xterm-title/alacritty.md#tests-unsupported) | [1](xterm-title/alacritty.md#tests-inconclusive) | 0 |
| [common-term (cross-check)](xterm-title/common-term.md) | [0/10](xterm-title/common-term.md) | 0 | [10](xterm-title/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](xterm-title/contour.md) | [9/10](xterm-title/contour.md) | 0 | 0 | [1](xterm-title/contour.md#tests-inconclusive) | 0 |
| [foot](xterm-title/foot.md) | [0/10](xterm-title/foot.md) | 0 | [10](xterm-title/foot.md#tests-unsupported) | 0 | 0 |
| [Ghostty](xterm-title/ghostty.md) | [0/10](xterm-title/ghostty.md) | 0 | [9](xterm-title/ghostty.md#tests-unsupported) | [1](xterm-title/ghostty.md#tests-inconclusive) | 0 |
| [libghostty-vt (engine)](xterm-title/ghostty-vt.md) | [0/10](xterm-title/ghostty-vt.md) | 0 | [9](xterm-title/ghostty-vt.md#tests-unsupported) | [1](xterm-title/ghostty-vt.md#tests-inconclusive) | 0 |
| [kitty](xterm-title/kitty.md) | [0/10](xterm-title/kitty.md) | 0 | [10](xterm-title/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](xterm-title/rio.md) | [0/10](xterm-title/rio.md) | 0 | [9](xterm-title/rio.md#tests-unsupported) | [1](xterm-title/rio.md#tests-inconclusive) | 0 |
| [st](xterm-title/st.md) | [0/10](xterm-title/st.md) | 0 | [9](xterm-title/st.md#tests-unsupported) | [1](xterm-title/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](xterm-title/terminal-simulator-vt100.md) | [0/10](xterm-title/terminal-simulator-vt100.md) | 0 | [9](xterm-title/terminal-simulator-vt100.md#tests-unsupported) | [1](xterm-title/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](xterm-title/tmux-in-xterm.md) | [0/10](xterm-title/tmux-in-xterm.md) | 0 | [10](xterm-title/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](xterm-title/urxvt.md) | [0/10](xterm-title/urxvt.md) | [9](xterm-title/urxvt.md#tests-failed) | 0 | [1](xterm-title/urxvt.md#tests-inconclusive) | 0 |
| [WezTerm](xterm-title/wezterm.md) | [0/10](xterm-title/wezterm.md) | 0 | [10](xterm-title/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](xterm-title/wezterm-kitty-keyboard.md) | [0/10](xterm-title/wezterm-kitty-keyboard.md) | 0 | [10](xterm-title/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](xterm-title/xterm.md) | [10/10](xterm-title/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-title/xterm-102.md) | [10/10](xterm-title/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-title/xterm-220.md) | [10/10](xterm-title/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-title/xterm-220-8bit.md) | [10/10](xterm-title/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-title/xterm-220-nrcs.md) | [10/10](xterm-title/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-title/xterm-220-udk.md) | [10/10](xterm-title/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-title/xterm-320.md) | [10/10](xterm-title/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-title/xterm-420.md) | [10/10](xterm-title/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-title/xterm-520.md) | [10/10](xterm-title/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-title/xterm-525.md) | [1/10](xterm-title/xterm-525.md) | 0 | [9](xterm-title/xterm-525.md#tests-unsupported) | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm window and icon titles (OSC 0/1/2, title stack, title modes) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-title.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-title.card.md) | [contour](../../results/contour/xterm-title.card.md) | [foot](../../results/foot/xterm-title.card.md) | [Ghostty](../../results/ghostty/xterm-title.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-title.card.md) | [kitty](../../results/kitty/xterm-title.card.md) | [rio](../../results/rio/xterm-title.card.md) | [st](../../results/st/xterm-title.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-title.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-title.card.md) | [rxvt-unicode](../../results/urxvt/xterm-title.card.md) | [WezTerm](../../results/wezterm/xterm-title.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-title.card.md) | [xterm](../../results/xterm/xterm-title.card.md) | [xterm VT102](../../results/xterm-102/xterm-title.card.md) | [xterm VT220](../../results/xterm-220/xterm-title.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-title.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-title.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-title.card.md) | [xterm VT320](../../results/xterm-320/xterm-title.card.md) | [xterm VT420](../../results/xterm-420/xterm-title.card.md) | [xterm VT520](../../results/xterm-520/xterm-title.card.md) | [xterm VT525](../../results/xterm-525/xterm-title.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Setting the window title](../xterm-title/title/osc-two-sets-window-title/README.md) <sub>`xterm-title/title/osc-two-sets-window-title`</sub> | [🚫](../../results/alacritty/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/common-term/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/contour/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/foot/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/ghostty/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/kitty/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/rio/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/st/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/terminal-simulator-vt100/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/tmux-in-xterm/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [❌](../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/wezterm/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/wezterm-kitty-keyboard/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-102/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-220/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-220-8bit/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-220-nrcs/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-220-udk/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-320/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [✅](../../results/xterm-520/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) | [🚫](../../results/xterm-525/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) |
| [Setting the window title and the icon name together](../xterm-title/title/osc-zero-sets-title-and-icon-label/README.md) <sub>`xterm-title/title/osc-zero-sets-title-and-icon-label`</sub> | [🚫](../../results/alacritty/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/common-term/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/contour/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/foot/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/ghostty/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/kitty/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/rio/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/st/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/terminal-simulator-vt100/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/tmux-in-xterm/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [❌](../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/wezterm/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/wezterm-kitty-keyboard/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-102/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-220/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-220-8bit/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-220-nrcs/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-220-udk/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-320/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [✅](../../results/xterm-520/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | [🚫](../../results/xterm-525/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) |
| [Saving the window title and putting it back later](../xterm-title/title/title-stack-push-and-pop/README.md) <sub>`xterm-title/title/title-stack-push-and-pop`</sub> | [🚫](../../results/alacritty/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/common-term/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/contour/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/foot/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/ghostty/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/kitty/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/rio/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/st/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/terminal-simulator-vt100/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/tmux-in-xterm/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [❌](../../results/urxvt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/wezterm/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/wezterm-kitty-keyboard/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-102/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-220/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-220-8bit/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-220-nrcs/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-220-udk/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-320/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [✅](../../results/xterm-520/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) | [🚫](../../results/xterm-525/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) |
| [Getting the window title back as hexadecimal digits](../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md) <sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal`</sub> | [🚫](../../results/alacritty/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/common-term/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [❔ not checked yet](../../results/contour/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/foot/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/ghostty/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/kitty/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/rio/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/st/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/terminal-simulator-vt100/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/tmux-in-xterm/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [❌](../../results/urxvt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/wezterm/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/wezterm-kitty-keyboard/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-102/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-220/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-220-8bit/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-220-nrcs/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-220-udk/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-320/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-420/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [✅](../../results/xterm-520/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | [🚫](../../results/xterm-525/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) |
| gave a definite result | 4 of 4 | 4 of 4 | 3 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 |

See also: [the behaviours of XTerm window and icon titles (OSC 0/1/2, title stack, title modes)](../README.md#xterm-title) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
