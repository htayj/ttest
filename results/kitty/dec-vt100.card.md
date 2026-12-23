# How kitty in an isolated X11 window did against DEC VT100 (strict; AVO optional)

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 18 behaviours: 3 pass, 9 fail, 1 unsupported, 5 unobservable. 2 more were measured only in part and are not counted. Of the unobservable ones: 3 blocked by another check, 2 not checked yet.

<sub>Verification of the rules themselves: 3 verified; 2 verified-provisional; 11 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `dec-vt100`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 18 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). 2 more were measured only in part and are not counted. The remaining 91 have not been run on kitty in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set.<br>*Not all required rows were checked.* |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore.<br>*Not all required rows were checked.* |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ⏸️ blocked by another check | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | Not scored: it relies on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ❌ fail | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ❌ fail | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ❌ fail | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ❔ not checked yet | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it.<br>*The picture has not been compared with an approved picture for this terminal. The final picture cannot show whether the row was double width before the request to restore normal width.* |
| ❔ not checked yet | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it.<br>*The picture has not been compared with an approved picture for this terminal. The final picture cannot show whether the row was double width before the request to restore normal width.* |
| ❌ fail | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| 🚫 unsupported | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ❌ fail | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ❌ fail | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | After a character lands in the last column, the terminal waits to wrap until the next character arrives. |
| ✅ pass | [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr) | Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on kitty in an isolated X11 window (test demo)](../media/97/97263c476846e689fe20ebbc309dcc62930511dabfe3be82a2f73773a8ada677.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004611Z-67df`, primary cold run of a paired acquisition, recorded 2026-12-23T00:46:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 0d72dba2f55328481c8fbd7c946a78147df35644054277eded0ac43244686307.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on kitty in an isolated X11 window (test demo)](../media/9a/9a9c5332404405ad48c55df2addfa1c4ed754b74a7aa76dd29218af43f383a07.png)

**What went wrong**

- Test *middle*: expected the terminal to report the cursor at row 5, column 20; it reported row 1, column 3
- Test *home-with-spaces*: expected the terminal to report the cursor at row 1, column 1; it reported row 9, column 11
- Test *bottom-right*: expected the terminal to report the cursor at row 24, column 80; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 18, column 70; it reported row 19, column 79

2 behaviours on this card rely on this one and were not scored: [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

<sub>`dec-vt52/cursor/esc-y-addresses-line-and-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-addresses-line-and-column#middle` ❌, `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces` ❌, `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right` ❌, `dec-vt52/cursor/esc-y-addresses-line-and-column#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T202904Z-6101`, single cold capture, recorded 2026-12-19T20:29:04Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 4d5eb21a73fcb5205cf598d1b2f6259542f33a29baf8cfc389155eae64265e31.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

## ⏸️ A VT52 jump past the edge keeps that coordinate

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**What you should see:** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ⏸️, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ⏸️, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T202904Z-6101`, single cold capture, recorded 2026-12-19T20:29:04Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 4d5eb21a73fcb5205cf598d1b2f6259542f33a29baf8cfc389155eae64265e31.

</details>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ⏸️ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ⏸️, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T202904Z-6101`, single cold capture, recorded 2026-12-19T20:29:04Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 4d5eb21a73fcb5205cf598d1b2f6259542f33a29baf8cfc389155eae64265e31.

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on kitty in an isolated X11 window (test demo)](../media/d7/d71a6e801cc726f956d92e99ed0b8e480ddda0f9168efac50740dbeef2075166.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T043035Z-3ad3`, primary cold run of a paired acquisition, recorded 2026-12-21T04:30:35Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d3b830fbf1d5fcff638b6a19d0561406093f7837fb3cf504e1cf35b237069a34.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on kitty in an isolated X11 window (test demo)](../media/74/745563af6d5aa7221decca6245836c37378ba96541305ecba6a46d53ae97c99e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004611Z-67df`, primary cold run of a paired acquisition, recorded 2026-12-23T00:46:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 0d72dba2f55328481c8fbd7c946a78147df35644054277eded0ac43244686307.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on kitty in an isolated X11 window (test demo)](../media/1e/1edafe1f18ea0493dc32d4df4a8a340a739dc87c0e149716d36e384eb525563a.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T043035Z-3ad3`, primary cold run of a paired acquisition, recorded 2026-12-21T04:30:35Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d3b830fbf1d5fcff638b6a19d0561406093f7837fb3cf504e1cf35b237069a34.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on kitty in an isolated X11 window (test demo)](../media/63/63afff03ed5d9461a0a80fd957b83e8329932a1f84ea00a571c58102c2aa3f0a.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111239Z-d26a`, single session with resets between cases, recorded 2026-12-19T11:12:39Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ⏸️ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ⏸️, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ⏸️, `dec-vt100/lines/erase-restores-single-width#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111239Z-d26a`, single session with resets between cases, recorded 2026-12-19T11:12:39Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on kitty in an isolated X11 window (test demo)](../media/c1/c1bc8563892dc1bcab960ac16ac8558c3a69d582faa353701ae726802525b32c.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004611Z-67df`, primary cold run of a paired acquisition, recorded 2026-12-23T00:46:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 0d72dba2f55328481c8fbd7c946a78147df35644054277eded0ac43244686307.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ❌ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on kitty in an isolated X11 window (test demo)](../media/0c/0c456dc5fc9595b0756c3700b98f6b5b9bc4e2a00abd3db3e83daaa3d6b89d68.png)

**What went wrong**

- Test *demo*: expected the terminal to report the cursor at row 1, column 5; it reported row 5, column 5
- Test *removes-margins*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ❌, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004611Z-67df`, primary cold run of a paired acquisition, recorded 2026-12-23T00:46:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 0d72dba2f55328481c8fbd7c946a78147df35644054277eded0ac43244686307.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#demo`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❌ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/6b/6b53d0dabac171c11041427348b61ef043a1de7aaa926ff778c5b641b3d7baaf.png" alt="letter size before the control" width="240"> <img src="../media/61/61a3570ea8cd67d156a322c0ce81c9974dd25db7fa7d7541757834c34313bc36.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094956Z-1b5f`, primary cold run of a paired acquisition, recorded 2026-12-23T09:49:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a4b505d2c1868433b50da58b52f98cb47c70a1f9e7326917c260dc67f42fd092.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❌ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/78/786da14186a1f9f40d1b23e598406fda8331a9db1c5abc4dc800ceecbd2ede11.png" alt="letter size before the control" width="240"> <img src="../media/12/1216c81a5073232bff80001dca38dc4d716c0db6c741ebf1755fa3cf977223d0.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094956Z-1b5f`, primary cold run of a paired acquisition, recorded 2026-12-23T09:49:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a4b505d2c1868433b50da58b52f98cb47c70a1f9e7326917c260dc67f42fd092.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ❔ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

*No screenshot was captured for this behaviour in this run.*

![A wide line drawn at normal width again on kitty in an isolated X11 window (test demo)](../media/df/dfad58a5e1030188b84a1f176888e1f3875e69dbae90ee943647acffaee536c5.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *glyph*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ❔, `dec-vt100/rendering/decswl-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111239Z-d26a`, single session with resets between cases, recorded 2026-12-19T11:12:39Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ❔ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

*No screenshot was captured for this behaviour in this run.*

![An erased wide line drawn at normal width again on kitty in an isolated X11 window (test demo)](../media/e7/e7f84a180b36e189a2452c6cce1cb1e106f7a91ae52b289675da201a7f3b6657.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ed-two*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *ed-zero-from-above*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ❔, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ❔, `dec-vt100/rendering/erase-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111239Z-d26a`, single session with resets between cases, recorded 2026-12-19T11:12:39Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on kitty in an isolated X11 window (test demo)](../media/a8/a87dd3eb8a22bd7ec7ced00d2de54090c1fe5c5c41eb1e56430d28f4e0547713.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 2 ; 5 2 ; c`
- Test *demo*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 2 ; 5 2 ; c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111239Z-d26a`, single session with resets between cases, recorded 2026-12-19T11:12:39Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## 🚫 Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on kitty in an isolated X11 window (test demo)](../media/d9/d9e81b46ff914775e931d7526c236e6ceda41702fddfcec4e07ae7cb3085059d.png)

**What went wrong**

- Test *unsolicited-allowed*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *no-parameter*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *on-request-only*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111239Z-d26a`, single session with resets between cases, recorded 2026-12-19T11:12:39Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#no-parameter`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#on-request-only`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ❌ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on kitty in an isolated X11 window (test demo)](../media/ae/ae2a8270185041a3408d872a267c3de9bd37c9de46c2af62209d7bffe31b5fe5.png)

**What went wrong**

- Test *advance*: expected the terminal to report the cursor at row 1, column 80; it reported row 2, column 1
- Test *mid-screen*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ❌, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ❌, `dec-vt100/wrap/decawm-pending-wrap#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T203133Z-a2fa`, primary cold run of a paired acquisition, recorded 2026-12-22T20:31:33Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bad3a1371d3d8f35fecc7433e94af2d6b577b4d1`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a2dba3f2f66fd5dbee8ab531fc8baf9d5244fd9c9c105e91355f6777c9161221.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ❌ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

Screen measurements for test cr <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

Screen measurements for test cub <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

Screen measurements for test cup-elsewhere <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

![Moving the cursor away cancels a waiting wrap on kitty in an isolated X11 window (test demo)](../media/f3/f311cb683ad28e12064afd9155bec7d3aab517c3ed3123355b24b3eedea1cbb8.png)

Screen measurements for test demo <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

**What went wrong**

- Test *cub*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 80; it reported row 9, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ❌, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T203133Z-a2fa`, primary cold run of a paired acquisition, recorded 2026-12-22T20:31:33Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bad3a1371d3d8f35fecc7433e94af2d6b577b4d1`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a2dba3f2f66fd5dbee8ab531fc8baf9d5244fd9c9c105e91355f6777c9161221.
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on kitty in an isolated X11 window (test demo)](../media/30/3001208320f32c6db45a184f93f278e4c3a217ecc8eb27a229cd6cd577405535.png)

Screen measurements for test demo <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

Screen measurements for test sgr-on-and-off <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

Screen measurements for test sgr-zero <img src="../media/b2/b2cd870c4ba229fafe9245120bfaa0954bf7f595eacc1ce25ae9fcdbb981c7e5.png" alt="plain X and Y and cursor over X" width="240"> <img src="../media/ab/abd977fac85fe0a535e782d1bc18ae4a04c9df514a3f34a90a8fa8ca57722ded.png" alt="after writing X at the right edge" width="240"> <img src="../media/1c/1c5659ae00fdeb809282d9d8529d3e9584a7547128cc70beae2f7eebe610e0ba.png" alt="after writing the next letter" width="240"> <img src="../media/b4/b42775621ed579cbcb7db7e3f8d547c844604c9a15ebbe1dbb6d03f5255bcda3.png" alt="X at the bottom right before scrolling" width="240"> <img src="../media/e6/e67d3263709f365054455149b15277f0285247d7de108eae172c9e3c20e90935.png" alt="one row of scrolling after Y" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen with the cursor at home" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T203133Z-a2fa`, primary cold run of a paired acquisition, recorded 2026-12-22T20:31:33Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bad3a1371d3d8f35fecc7433e94af2d6b577b4d1`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a2dba3f2f66fd5dbee8ab531fc8baf9d5244fd9c9c105e91355f6777c9161221.
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#demo`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero`: A screen check in this window showed Y wrapping after X in column 80. At the bottom edge, scrolling waited for Y. The separate cursor report test failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | 23.1% (3/13) | 72.2% (13/18) | 18 | 3 | 9 | 0 | 1 | 5 | 0 | 0 |
| dec-vt100 (own) | 18.2% (2/11) | 78.6% (11/14) | 14 | 2 | 8 | 0 | 1 | 3 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (0/1, n<10) | 33.3% (1/3) | 3 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 1 | 0 | 1 | 0 | 0 | 0 |
| dec-vt100 (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 1 | 0 | 1 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T094956Z-1b5f`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-23T004611Z-67df`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T203133Z-a2fa`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T201614Z-a6ef`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-21T043035Z-3ad3`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-20T021802Z-c690`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T202904Z-6101`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T111239Z-d26a`: single session with resets between cases · no level limit · 6 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
