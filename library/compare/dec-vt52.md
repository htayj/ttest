# DEC VT52 DECscope

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

A VT52 program could change a price in the middle of an order form with a four-byte jump and a handful of digits. The rest of the form stayed on the screen.

### History

Digital Equipment Corporation (DEC) introduced the VT52 in September 1975. Its 24 rows of 80 characters held twice as many lines as the VT50 and could display lower-case letters as well as capitals.

The VT52 predates the ANSI X3.64 terminal standard. When DEC switched to ANSI commands on the VT100 in 1978, it kept a VT52 mode for programs that already spoke the older language.

### Why it matters

On a serial line carrying 30 characters a second, sending all 1,920 characters on the screen takes 64 seconds. To replace 12.50 with 13.75, a program can send ESC Y, two bytes for the row and column, then the five characters of the new price. Those nine bytes take three tenths of a second.

### In use today

When an older program sends ESC Z to identify the terminal, a VT100 in VT52 mode answers ESC / Z. The tests check that today’s emulators give that reply and can switch back to ANSI commands.

### References

- [Digital’s Video Terminals (vt100.net)](https://vt100.net/dec/vt_history)
- [VT52 mode commands in the VT100 User Guide](https://vt100.net/docs/vt100-ug/chapter3.html#S3.3.5)
- [VT52 (Wikipedia)](https://en.wikipedia.org/wiki/VT52)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 10 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-dec-vt52"></a>

<details><summary>VT52 · 10 behaviours with examples</summary>

[Cursor](#from-dec-vt52-area-cursor) · [Erasing](#from-dec-vt52-area-erase) · [Modes](#from-dec-vt52-area-modes) · [Reports](#from-dec-vt52-area-reports) · [Scrolling](#from-dec-vt52-area-scroll)

<a id="from-dec-vt52-area-cursor"></a>

#### Cursor

- [VT52 arrow commands move one step and stop at the edge](#b-dec-vt52-cursor-cursor-moves-stop-at-edges)
- [The VT52 home command](#b-dec-vt52-cursor-esc-h-homes-cursor)
- [The VT52 jump to a row and column](#b-dec-vt52-cursor-esc-y-addresses-line-and-column)
- [A VT52 jump past the edge keeps that coordinate](#b-dec-vt52-cursor-esc-y-ignores-out-of-range-values)
- [The VT52 reverse line feed moves up a row](#b-dec-vt52-cursor-esc-i-moves-cursor-up)

<a id="b-dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

##### [VT52 arrow commands move one step and stop at the edge](../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**In practice.** A menu program can send ESC A each time you press Up. If the first item is on row 1, another press leaves the cursor there.

**Expected result.** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![Correct result for “VT52 arrow commands move one step and stop at the edge”](../dec-vt52/cursor/cursor-moves-stop-at-edges/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 7 tests](dec-vt52/_tests-1.md#c-f0fbc161aa78)

<a id="b-dec-vt52-cursor-esc-h-homes-cursor"></a>

##### [The VT52 home command](../dec-vt52/cursor/esc-h-homes-cursor/README.md)

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**In practice.** A directory listing can start each new page with its heading in the same place, even if the previous page ended halfway down the screen.

**Expected result.** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![Correct result for “The VT52 home command”](../dec-vt52/cursor/esc-h-homes-cursor/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt52/_tests-1.md#c-55b9eea68d6c)

<a id="b-dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

##### [The VT52 jump to a row and column](../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**In practice.** A timetable can update a departure at row 12, column 30 without redrawing all the other trains.

**Expected result.** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![Correct result for “The VT52 jump to a row and column”](../dec-vt52/cursor/esc-y-addresses-line-and-column/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 4 tests](dec-vt52/_tests-1.md#c-37ced52ccb1d)

<a id="b-dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

##### [A VT52 jump past the edge keeps that coordinate](../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**In practice.** On a 24-line screen, asking for row 25 and column 1 takes you to the start of the current line. A program that expects to reach the bottom could overwrite the wrong entry.

**Expected result.** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![Correct result for “A VT52 jump past the edge keeps that coordinate”](../dec-vt52/cursor/esc-y-ignores-out-of-range-values/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 3 tests](dec-vt52/_tests-1.md#c-5d2d4b0b398c)

<a id="b-dec-vt52-cursor-esc-i-moves-cursor-up"></a>

##### [The VT52 reverse line feed moves up a row](../dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**In practice.** A form editor can go back to the figure just above a total without working out its column again.

**Expected result.** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![Correct result for “The VT52 reverse line feed moves up a row”](../dec-vt52/cursor/esc-i-moves-cursor-up/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt52/_tests-1.md#c-4df53e8119f6)

<a id="from-dec-vt52-area-erase"></a>

#### Erasing

- [The VT52 erase to the end of the screen](#b-dec-vt52-erase-esc-j-erases-to-end-of-screen)
- [The VT52 erase to the end of the line](#b-dec-vt52-erase-esc-k-erases-to-end-of-line)

<a id="b-dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

##### [The VT52 erase to the end of the screen](../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**In practice.** If a help viewer replaces twenty lines with eight, two bytes suffice to clear the twelve lines left over.

**Expected result.** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![Correct result for “The VT52 erase to the end of the screen”](../dec-vt52/erase/esc-j-erases-to-end-of-screen/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 3 tests](dec-vt52/_tests-1.md#c-fb1e47ece3e7)

<a id="b-dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

##### [The VT52 erase to the end of the line](../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**In practice.** When a status line changes from “Reading accounts.dat” to “Ready”, the program can clear the old file name in one go.

**Expected result.** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![Correct result for “The VT52 erase to the end of the line”](../dec-vt52/erase/esc-k-erases-to-end-of-line/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 3 tests](dec-vt52/_tests-1.md#c-bf94d2d27e37)

<a id="from-dec-vt52-area-modes"></a>

#### Modes

<a id="b-dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

##### [Leaving VT52 mode](../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**In practice.** A launch script can switch back to ANSI mode after a VT52 program exits. Otherwise the next editor’s cursor commands may appear as text.

**Expected result.** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Correct result for “Leaving VT52 mode”](../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt52/_tests-1.md#c-cb7f8a220015)

<a id="from-dec-vt52-area-reports"></a>

#### Reports

<a id="b-dec-vt52-reports-esc-z-identifies-as-vt52"></a>

##### [Identifying VT52 compatibility mode](../dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**In practice.** A login program can use the three-byte reply to choose the right commands for drawing its sign-in screen.

**Expected result.** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Correct result for “Identifying VT52 compatibility mode”](../dec-vt52/reports/esc-z-identifies-as-vt52/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt52/_tests-1.md#c-9f8625bac3e8)

<a id="from-dec-vt52-area-scroll"></a>

#### Scrolling

<a id="b-dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

##### [The VT52 reverse line feed scrolls back at the top](../dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**In practice.** To show the preceding line of a file, the viewer can shift rows 1 to 23 down and write just the new first line. The old bottom line drops off the screen.

**Expected result.** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![Correct result for “The VT52 reverse line feed scrolls back at the top”](../dec-vt52/scroll/esc-i-at-top-scrolls-down/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt52/_tests-1.md#c-3869253581d9)

</details>

<a id="results"></a>

## Results

**[Compare individual tests](dec-vt52/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](dec-vt52/alacritty.md) | [0/30](dec-vt52/alacritty.md) | [25](dec-vt52/alacritty.md#tests-failed) | 0 | 0 | [5](dec-vt52/alacritty.md#tests-blocked) |
| [common-term (cross-check)](dec-vt52/common-term.md) | [30/30](dec-vt52/common-term.md) | 0 | 0 | 0 | 0 |
| [contour](dec-vt52/contour.md) | [16/30](dec-vt52/contour.md) | [14](dec-vt52/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](dec-vt52/foot.md) | [0/30](dec-vt52/foot.md) | [23](dec-vt52/foot.md#tests-failed) | [2](dec-vt52/foot.md#tests-unsupported) | 0 | [5](dec-vt52/foot.md#tests-blocked) |
| [Ghostty](dec-vt52/ghostty.md) | [0/30](dec-vt52/ghostty.md) | [25](dec-vt52/ghostty.md#tests-failed) | 0 | 0 | [5](dec-vt52/ghostty.md#tests-blocked) |
| [libghostty-vt (engine)](dec-vt52/ghostty-vt.md) | [0/30](dec-vt52/ghostty-vt.md) | [25](dec-vt52/ghostty-vt.md#tests-failed) | 0 | 0 | [5](dec-vt52/ghostty-vt.md#tests-blocked) |
| [kitty](dec-vt52/kitty.md) | [0/30](dec-vt52/kitty.md) | [23](dec-vt52/kitty.md#tests-failed) | [2](dec-vt52/kitty.md#tests-unsupported) | 0 | [5](dec-vt52/kitty.md#tests-blocked) |
| [rio](dec-vt52/rio.md) | [0/30](dec-vt52/rio.md) | [25](dec-vt52/rio.md#tests-failed) | 0 | 0 | [5](dec-vt52/rio.md#tests-blocked) |
| [st](dec-vt52/st.md) | [0/30](dec-vt52/st.md) | [25](dec-vt52/st.md#tests-failed) | 0 | 0 | [5](dec-vt52/st.md#tests-blocked) |
| [VT100 (emulated)](dec-vt52/terminal-simulator-vt100.md) | [30/30](dec-vt52/terminal-simulator-vt100.md) | 0 | 0 | 0 | 0 |
| [tmux in xterm](dec-vt52/tmux-in-xterm.md) | [0/30](dec-vt52/tmux-in-xterm.md) | [23](dec-vt52/tmux-in-xterm.md#tests-failed) | [2](dec-vt52/tmux-in-xterm.md#tests-unsupported) | 0 | [5](dec-vt52/tmux-in-xterm.md#tests-blocked) |
| [rxvt-unicode](dec-vt52/urxvt.md) | [27/30](dec-vt52/urxvt.md) | [3](dec-vt52/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](dec-vt52/wezterm.md) | [0/30](dec-vt52/wezterm.md) | [23](dec-vt52/wezterm.md#tests-failed) | [2](dec-vt52/wezterm.md#tests-unsupported) | 0 | [5](dec-vt52/wezterm.md#tests-blocked) |
| [WezTerm (kitty keys)](dec-vt52/wezterm-kitty-keyboard.md) | [0/30](dec-vt52/wezterm-kitty-keyboard.md) | [23](dec-vt52/wezterm-kitty-keyboard.md#tests-failed) | [2](dec-vt52/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | [5](dec-vt52/wezterm-kitty-keyboard.md#tests-blocked) |
| [xterm](dec-vt52/xterm.md) | [30/30](dec-vt52/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](dec-vt52/xterm-102.md) | [30/30](dec-vt52/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](dec-vt52/xterm-220.md) | [30/30](dec-vt52/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](dec-vt52/xterm-220-8bit.md) | [30/30](dec-vt52/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](dec-vt52/xterm-220-nrcs.md) | [30/30](dec-vt52/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](dec-vt52/xterm-220-udk.md) | [30/30](dec-vt52/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](dec-vt52/xterm-320.md) | [30/30](dec-vt52/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](dec-vt52/xterm-420.md) | [30/30](dec-vt52/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](dec-vt52/xterm-520.md) | [30/30](dec-vt52/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](dec-vt52/xterm-525.md) | [30/30](dec-vt52/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row covers one behaviour in DEC VT52 DECscope. The columns follow the order of the [overview](../../README.md). Select a mark to open the terminal’s scorecard at that behaviour, or the behaviour’s name to open its page in the [behaviour library](../README.md). Each result comes from that terminal’s own scorecard for this standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, shows how many applicable behaviours gave a definite result for each terminal.

| behaviour | [Alacritty](../../results/alacritty/dec-vt52.card.md) | [common-term · cross-checks only](../../results/common-term/dec-vt52.card.md) | [contour](../../results/contour/dec-vt52.card.md) | [foot](../../results/foot/dec-vt52.card.md) | [Ghostty](../../results/ghostty/dec-vt52.card.md) | [libghostty-vt](../../results/ghostty-vt/dec-vt52.card.md) | [kitty](../../results/kitty/dec-vt52.card.md) | [rio](../../results/rio/dec-vt52.card.md) | [st](../../results/st/dec-vt52.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/dec-vt52.card.md) | [tmux in xterm](../../results/tmux-in-xterm/dec-vt52.card.md) | [rxvt-unicode](../../results/urxvt/dec-vt52.card.md) | [WezTerm](../../results/wezterm/dec-vt52.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/dec-vt52.card.md) | [xterm](../../results/xterm/dec-vt52.card.md) | [xterm VT102](../../results/xterm-102/dec-vt52.card.md) | [xterm VT220](../../results/xterm-220/dec-vt52.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/dec-vt52.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/dec-vt52.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/dec-vt52.card.md) | [xterm VT320](../../results/xterm-320/dec-vt52.card.md) | [xterm VT420](../../results/xterm-420/dec-vt52.card.md) | [xterm VT520](../../results/xterm-520/dec-vt52.card.md) | [xterm VT525](../../results/xterm-525/dec-vt52.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [VT52 arrow commands move one step and stop at the edge](../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) <sub>`dec-vt52/cursor/cursor-moves-stop-at-edges`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❔ not every required step measured](../../results/xterm-102/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| [The VT52 home command](../dec-vt52/cursor/esc-h-homes-cursor/README.md) <sub>`dec-vt52/cursor/esc-h-homes-cursor`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❔ not every required step measured](../../results/xterm-102/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) |
| [The VT52 jump to a row and column](../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) <sub>`dec-vt52/cursor/esc-y-addresses-line-and-column`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-102/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |
| [A VT52 jump past the edge keeps that coordinate](../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md) <sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/foot/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/ghostty/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/kitty/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/rio/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/st/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❌](../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/wezterm/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ not every required step measured](../../results/xterm-102/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |
| [The VT52 reverse line feed moves up a row](../dec-vt52/cursor/esc-i-moves-cursor-up/README.md) <sub>`dec-vt52/cursor/esc-i-moves-cursor-up`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❔ not every required step measured](../../results/xterm-102/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) |
| [The VT52 erase to the end of the screen](../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md) <sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-102/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |
| [The VT52 erase to the end of the line](../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md) <sub>`dec-vt52/erase/esc-k-erases-to-end-of-line`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-102/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |
| [Leaving VT52 mode](../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md) <sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/foot/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/ghostty/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/kitty/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/rio/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/st/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/wezterm/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-102/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) |
| [Identifying VT52 compatibility mode](../dec-vt52/reports/esc-z-identifies-as-vt52/README.md) <sub>`dec-vt52/reports/esc-z-identifies-as-vt52`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/contour/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [🚫](../../results/foot/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [🚫](../../results/kitty/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [🚫](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [🚫](../../results/wezterm/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [🚫](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-102/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) |
| [The VT52 reverse line feed scrolls back at the top](../dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md) <sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down`</sub> | [❌](../../results/alacritty/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/common-term/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/contour/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/foot/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/ghostty/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/ghostty-vt/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/kitty/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/rio/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/st/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/terminal-simulator-vt100/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/tmux-in-xterm/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/urxvt/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/wezterm/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [❌](../../results/wezterm-kitty-keyboard/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-102/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-220/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-220-8bit/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-220-nrcs/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-220-udk/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-320/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-420/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-520/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-525/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) |
| gave a definite result | 8 of 10 | 10 of 10 | 10 of 10 | 8 of 10 | 8 of 10 | 8 of 10 | 8 of 10 | 8 of 10 | 8 of 10 | 10 of 10 | 8 of 10 | 10 of 10 | 8 of 10 | 8 of 10 | 10 of 10 | 6 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 |

See also: [the behaviours of DEC VT52 DECscope](../README.md#dec-vt52) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
