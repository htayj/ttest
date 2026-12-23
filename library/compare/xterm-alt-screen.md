# XTerm alternate screen buffer (47, 1046-1049, ED 3)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

The alternate screen gives an editor or pager a place to draw without covering the shell transcript you want back when you quit.

### History

xterm’s early mode 47 switched between two screen buffers. In December 1998 xterm added mode 1049, which saves the cursor position, switches to a cleared alternate screen and restores the cursor when the program returns. Other modes let programs control those steps separately.

### Why it matters

Imagine opening a log file to look up one error. On return you want to see the command you ran and the output above it. Keeping a separate screen for the file means the editor can clear and redraw it freely.

### In use today

Modern full-screen programs still switch buffers on entry and exit. The tests distinguish clearing the alternate screen, restoring the cursor and erasing saved lines from scrollback.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 6 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-alt-screen"></a>

### Defined in XTerm alternate screen buffer (47, 1046-1049, ED 3)

- [Coming back from a full-screen program with the cursor where it was](#b-xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor)
- [A full-screen program starts on an empty second screen](#b-xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry)
- [The shell's text comes back after a full-screen program exits](#b-xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit)
- [Leaving the second screen wipes it behind you](#b-xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)
- [Remembering the cursor position with the screen-switching codes](#b-xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor)
- [Clearing scrollback without clearing the screen](#b-xterm-alt-screen-alt-screen-ed-three-erases-saved-lines)

<a id="b-xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor"></a>

#### [Coming back from a full-screen program with the cursor where it was](../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md)

Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command.

**In practice.** After a manual viewer closes, the shell can write its next prompt where the viewer started, even if you quit from the middle of a page.

**Expected result.** The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered.

![Correct result for “Coming back from a full-screen program with the cursor where it was”](../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-alt-screen/_tests-1.md#c-501afe289b18)

<a id="b-xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry"></a>

#### [A full-screen program starts on an empty second screen](../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md)

When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen.

**In practice.** Opening a short five-line note in a pager starts on a freshly wiped second screen with no leftover lines from an earlier editor session.

**Expected result.** The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all.

![Correct result for “A full-screen program starts on an empty second screen”](../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-alt-screen/_tests-1.md#c-5115a0a764c2)

<a id="b-xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit"></a>

#### [The shell's text comes back after a full-screen program exits](../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md)

While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen.

**In practice.** Closing an editor after fixing a file brings back the compiler error lines you were reading on the main screen a moment earlier.

**Expected result.** Row 6 reads "Normal screen text: this line must be back after the switch." The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first.

![Correct result for “The shell's text comes back after a full-screen program exits”](../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-alt-screen/_tests-1.md#c-0efc5c1a993c)

<a id="b-xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

#### [Leaving the second screen wipes it behind you](../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**In practice.** An editor can clear the second screen as it leaves. A later program that draws just a few lines there won’t show a leftover page of the previous file.

**Expected result.** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Correct result for “Leaving the second screen wipes it behind you”](../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-alt-screen/_tests-1.md#c-f52f3a545061)

<a id="b-xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"></a>

#### [Remembering the cursor position with the screen-switching codes](../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md)

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

**In practice.** A prompt helper can save the cursor, add a right-aligned clock and return to the input field without switching screens.

**Expected result.** The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

![Correct result for “Remembering the cursor position with the screen-switching codes”](../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-alt-screen/_tests-1.md#c-0257383d1303)

<a id="b-xterm-alt-screen-alt-screen-ed-three-erases-saved-lines"></a>

#### [Clearing scrollback without clearing the screen](../xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md)

One line scrolls off the top of the screen. Before clearing scrollback, scrolling up shows it again. After clearing scrollback, the same scroll leaves the current page in place.

**In practice.** A long build log can still be visible above a cleared prompt. A separate erase removes it from the terminal’s saved lines.

**Expected result.** LIVE and GUARD stay on the screen after the clear. The caption shows the text pasted from the first row after scrolling up: LIVE, not the OLD line that was there before the clear.

![Correct result for “Clearing scrollback without clearing the screen”](../../results/media/55/55113051b1e2844f97677788e41aeb03a519a93c2a8a40bffbba553125ae6105.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-alt-screen/_tests-1.md#c-33aabca0fcf8)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-alt-screen/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-alt-screen/alacritty.md) | [7/13](xterm-alt-screen/alacritty.md) | [6](xterm-alt-screen/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](xterm-alt-screen/common-term.md) | [11/13](xterm-alt-screen/common-term.md) | [2](xterm-alt-screen/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](xterm-alt-screen/contour.md) | [11/13](xterm-alt-screen/contour.md) | [2](xterm-alt-screen/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](xterm-alt-screen/foot.md) | [13/13](xterm-alt-screen/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](xterm-alt-screen/ghostty.md) | [11/13](xterm-alt-screen/ghostty.md) | [2](xterm-alt-screen/ghostty.md#tests-failed) | 0 | 0 | 0 |
| [libghostty-vt (engine)](xterm-alt-screen/ghostty-vt.md) | [11/13](xterm-alt-screen/ghostty-vt.md) | [2](xterm-alt-screen/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](xterm-alt-screen/kitty.md) | [7/13](xterm-alt-screen/kitty.md) | [6](xterm-alt-screen/kitty.md#tests-failed) | 0 | 0 | 0 |
| [rio](xterm-alt-screen/rio.md) | [7/13](xterm-alt-screen/rio.md) | [6](xterm-alt-screen/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](xterm-alt-screen/st.md) | [10/13](xterm-alt-screen/st.md) | [2](xterm-alt-screen/st.md#tests-failed) | 0 | [1](xterm-alt-screen/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](xterm-alt-screen/terminal-simulator-vt100.md) | [0/13](xterm-alt-screen/terminal-simulator-vt100.md) | [10](xterm-alt-screen/terminal-simulator-vt100.md#tests-failed) | 0 | [1](xterm-alt-screen/terminal-simulator-vt100.md#tests-inconclusive) | [2](xterm-alt-screen/terminal-simulator-vt100.md#tests-blocked) |
| [tmux in xterm](xterm-alt-screen/tmux-in-xterm.md) | [9/13](xterm-alt-screen/tmux-in-xterm.md) | [4](xterm-alt-screen/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](xterm-alt-screen/urxvt.md) | [11/13](xterm-alt-screen/urxvt.md) | [2](xterm-alt-screen/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](xterm-alt-screen/wezterm.md) | [10/13](xterm-alt-screen/wezterm.md) | [3](xterm-alt-screen/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](xterm-alt-screen/wezterm-kitty-keyboard.md) | [10/13](xterm-alt-screen/wezterm-kitty-keyboard.md) | [3](xterm-alt-screen/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](xterm-alt-screen/xterm.md) | [13/13](xterm-alt-screen/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-alt-screen/xterm-102.md) | [13/13](xterm-alt-screen/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-alt-screen/xterm-220.md) | [13/13](xterm-alt-screen/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-alt-screen/xterm-220-8bit.md) | [13/13](xterm-alt-screen/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-alt-screen/xterm-220-nrcs.md) | [13/13](xterm-alt-screen/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-alt-screen/xterm-220-udk.md) | [13/13](xterm-alt-screen/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-alt-screen/xterm-320.md) | [13/13](xterm-alt-screen/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-alt-screen/xterm-420.md) | [13/13](xterm-alt-screen/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-alt-screen/xterm-520.md) | [13/13](xterm-alt-screen/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-alt-screen/xterm-525.md) | [13/13](xterm-alt-screen/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm alternate screen buffer (47, 1046-1049, ED 3) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-alt-screen.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-alt-screen.card.md) | [contour](../../results/contour/xterm-alt-screen.card.md) | [foot](../../results/foot/xterm-alt-screen.card.md) | [Ghostty](../../results/ghostty/xterm-alt-screen.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-alt-screen.card.md) | [kitty](../../results/kitty/xterm-alt-screen.card.md) | [rio](../../results/rio/xterm-alt-screen.card.md) | [st](../../results/st/xterm-alt-screen.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-alt-screen.card.md) | [rxvt-unicode](../../results/urxvt/xterm-alt-screen.card.md) | [WezTerm](../../results/wezterm/xterm-alt-screen.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md) | [xterm](../../results/xterm/xterm-alt-screen.card.md) | [xterm VT102](../../results/xterm-102/xterm-alt-screen.card.md) | [xterm VT220](../../results/xterm-220/xterm-alt-screen.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-alt-screen.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-alt-screen.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-alt-screen.card.md) | [xterm VT320](../../results/xterm-320/xterm-alt-screen.card.md) | [xterm VT420](../../results/xterm-420/xterm-alt-screen.card.md) | [xterm VT520](../../results/xterm-520/xterm-alt-screen.card.md) | [xterm VT525](../../results/xterm-525/xterm-alt-screen.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Coming back from a full-screen program with the cursor where it was](../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) <sub>`xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor`</sub> | [✅](../../results/alacritty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/common-term/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/contour/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/foot/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/ghostty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/kitty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/rio/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/st/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [❌](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/tmux-in-xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/urxvt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/wezterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-102/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-220/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-220-8bit/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-220-nrcs/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-220-udk/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-320/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-520/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | [✅](../../results/xterm-525/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) |
| [A full-screen program starts on an empty second screen](../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) <sub>`xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry`</sub> | [✅](../../results/alacritty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/common-term/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/contour/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/foot/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/ghostty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/kitty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/rio/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/st/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [❌](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/tmux-in-xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/urxvt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/wezterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-102/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-220/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-220-8bit/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-220-nrcs/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-220-udk/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-320/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-520/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | [✅](../../results/xterm-525/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) |
| [The shell's text comes back after a full-screen program exits](../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) <sub>`xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit`</sub> | [✅](../../results/alacritty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/common-term/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/contour/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/foot/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/ghostty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/kitty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/rio/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [❔ not checked yet](../../results/st/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [❌](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/tmux-in-xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/urxvt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [❌](../../results/wezterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [❌](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-102/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-220/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-220-8bit/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-220-nrcs/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-220-udk/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-320/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-520/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | [✅](../../results/xterm-525/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |
| [Leaving the second screen wipes it behind you](../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) <sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit`</sub> | [❌](../../results/alacritty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/common-term/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/contour/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/foot/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/ghostty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [❌](../../results/kitty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [❌](../../results/rio/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/st/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [❌](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/tmux-in-xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/urxvt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/wezterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-102/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-220/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-220-8bit/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-220-nrcs/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-220-udk/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-320/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-520/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | [✅](../../results/xterm-525/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) |
| [Remembering the cursor position with the screen-switching codes](../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) <sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor`</sub> | [❌](../../results/alacritty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/common-term/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/contour/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/foot/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/ghostty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [❌](../../results/kitty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [❌](../../results/rio/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/st/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [❌](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [❌](../../results/tmux-in-xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/urxvt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/wezterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-102/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-220/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-220-8bit/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-220-nrcs/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-220-udk/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-320/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-520/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | [✅](../../results/xterm-525/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) |
| [Clearing scrollback without clearing the screen](../xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md) <sub>`xterm-alt-screen/alt-screen/ed-three-erases-saved-lines`</sub> | [❌](../../results/alacritty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/common-term/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/contour/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/foot/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/ghostty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/kitty/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/rio/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/st/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/tmux-in-xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/urxvt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/wezterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [❌](../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-102/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-220/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-220-8bit/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-220-nrcs/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-220-udk/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-320/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-520/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | [✅](../../results/xterm-525/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) |
| gave a definite result | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 5 of 6 | 5 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 | 6 of 6 |

See also: [the behaviours of XTerm alternate screen buffer (47, 1046-1049, ED 3)](../README.md#xterm-alt-screen) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
