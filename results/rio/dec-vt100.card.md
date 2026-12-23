# How Rio in an isolated X11 window did against DEC VT100 (strict; AVO optional)

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 30 behaviours: 9 pass, 13 fail, 1 unsupported, 7 unobservable. Of the unobservable ones: 5 blocked by another check, 2 not checked yet.

<sub>Verification of the rules themselves: 4 verified; 4 verified-provisional; 15 awaiting re-verification; 7 draft.</sub>

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `dec-vt100`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 30 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). The other 81 have not been run on Rio in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ❌ fail | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ❌ fail | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ❌ fail | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ⏸️ blocked by another check | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | Not scored: they rely on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ❌ fail | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ⏸️ blocked by another check | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | Not scored: it relies on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ✅ pass | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ❌ fail | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page. |
| ❌ fail | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ❌ fail | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ❔ not checked yet | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it.<br>*The picture has not been compared with an approved picture for this terminal. The final picture cannot show whether the row was double width before the request to restore normal width.* |
| ❔ not checked yet | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it.<br>*The picture has not been compared with an approved picture for this terminal. The final picture cannot show whether the row was double width before the request to restore normal width.* |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| 🚫 unsupported | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ✅ pass | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |
| ❌ fail | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Rio in an isolated X11 window (test demo)](../media/59/5960b36786470052b65233f26d6e89165ab08b4a23959d9f226ac65edf293d51.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T024410Z-158e`, primary cold run of a paired acquisition, recorded 2026-12-23T02:44:10Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `200bc2883bb6e67b5956b2560a6f9209638bf321`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 504d888e524cae871525cf7505da66de57a2bb0c94c5d54643f7d0cc4cef12c0.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on Rio in an isolated X11 window (test demo)](../media/40/40ca4a12f861ee571f77052c11c11465575f91f6a19c1d36afc7adedb83b068e.png)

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

- Run `2026-12-19T204141Z-b71a`, single cold capture, recorded 2026-12-19T20:41:41Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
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

- Run `2026-12-19T204141Z-b71a`, single cold capture, recorded 2026-12-19T20:41:41Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.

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

- Run `2026-12-19T204141Z-b71a`, single cold capture, recorded 2026-12-19T20:41:41Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Rio in an isolated X11 window (test demo)](../media/f4/f4a8d116302ed8ff78f72c172d1a1a60de7e5a5bfe7735c8aa12a4353ec8791b.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#demo` ✅, `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T220904Z-5785`, single cold capture, recorded 2026-12-20T22:09:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment e4289b21d6c98c46990e3c4683ebc8ee53fef4f54ccc69518a878fc423f4fec1.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: screen grid
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❌ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on Rio in an isolated X11 window (test demo)](../media/ce/ce859f28aa1722dae650e942aecec014d7710165babdb594ac597e64501b7665.png)

**What went wrong**

- Test *pound*: expected row 3 to read “£1£”; row 3 read “#1#”
- Test *demo*: expected row 6 to read “£1ABC”; row 6 read “#1ABC”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❌, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T204141Z-b71a`, single cold capture, recorded 2026-12-19T20:41:41Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: screen grid
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Rio in an isolated X11 window (test demo)](../media/04/0421e610ee021cfae94f1fa51c03f7afcfec41f061486fadd311269a1daa6a76.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004806Z-2e8d`, primary cold run of a paired acquisition, recorded 2026-12-23T00:48:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 8065f6a8df33c388079aabe0abba232bcd7368f4aa0165149f5ff140bae90f83.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Rio in an isolated X11 window (test demo)](../media/6f/6f11ec110ae6e58c5fac3ed6aef0e9087f398966e71d9eafe99bbc7010fb8067.png)

Screen measurements for test clamped-to-region <img src="../media/77/77e51fc069757dcd77858d932f58702520a894c3af8972c2e6df77d8c965e326.png" alt="cursor on a space" width="240"> <img src="../media/80/8043c704d2b2469d0ef8d5920db1e8b461282988b998a6b1e4c0797768775df9.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="before reading the screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="after reading the screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="before reading the screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/62/623cd038e0fd1efaff76a564d804c83004f151f26f923e890195d2ff71e1e883.png" alt="cursor on a space" width="240"> <img src="../media/f2/f2e61b8716b5c1e25e0f36edc121f38b0320cb8f191e0ab2ccee6da112c3e93a.png" alt="cursor on A" width="240"> <img src="../media/7b/7b70cd518c0a6c1fcdd805f760ef397c45c49bd511a69f41e2d9159f1f594168.png" alt="cursor on a printed character" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="before reading the screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="after reading the screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="before reading the screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="after reading the screen" width="240">

Screen measurements for test relative-line <img src="../media/f9/f98ac8563920edb801f1a1bdc82cf25565a46bf6e5dcbb68c47ba8bd5b816a79.png" alt="cursor on a space" width="240"> <img src="../media/44/4443a86614d0198c5f4bdba36c4af1e41c9bcee503c58771e9b7c96aa7256023.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="before reading the screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="after reading the screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="before reading the screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅, `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140334Z-02a2`, primary cold run of a paired acquisition, recorded 2026-12-22T14:03:34Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d8e7dd1b72d28c13ea14a36bb903284b6a5f97e7`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 7a58ca00f55f162ec2e8c199f958040594b4446d55083f56f0b16087b21c23d4.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ❌ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on Rio in an isolated X11 window (test demo)](../media/98/98d4a559f37ab7f230014e7cd7003bb6839effd81ad9e5d6e97a4d7d83343177.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 5, column 7; it reported row 1, column 7
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 1, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ❌, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T215321Z-ed7d`, primary cold run of a paired acquisition, recorded 2026-12-22T21:53:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9a3a6b03a8acc78b3b12a78ef723945178606af0`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 886d51512accd1bc430d1358d3503e691e4c1d2a0a052de7e19c1a4a477d23ca.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ❌ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on Rio in an isolated X11 window (test demo)](../media/92/92f7343e4403a66216ebfa332ac19e21d956883d432141ecb40bb4a690a2c3e5.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 10, column 7; it reported row 16, column 7
- Test *demo*: expected the terminal to report the cursor at row 14, column 10; it reported row 24, column 10

2 behaviours on this card rely on this one and were not scored: [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ❌, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T211114Z-4a2d`, primary cold run of a paired acquisition, recorded 2026-12-22T21:11:14Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 660c1bcf87a312b592266d1a09e76291d39f9de7f079324d1e669d89a47239dc.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Rio in an isolated X11 window (test demo)](../media/ad/ad37fdffef7cb1584a1dd5de27260ef15615bc4118d8e6f58920c5511159e2bb.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T220904Z-5785`, single cold capture, recorded 2026-12-20T22:09:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment e4289b21d6c98c46990e3c4683ebc8ee53fef4f54ccc69518a878fc423f4fec1.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: screen grid
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ❌ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on Rio in an isolated X11 window (test demo)](../media/af/afdd6ad71c0a53d61642ab5fcafce2550ec445f9217cea331734d7ed344cb8ba.png)

Screen measurements for test demo <img src="../media/3d/3d53e0d9383de1785fa2eea60d2d099088674f0412470a64227d02b3d0afe56e.png" alt="cursor on a space" width="240"> <img src="../media/01/0110868d89ed61a7091440b03393bafe2eec0f225163ca24a6703e3b26667e27.png" alt="cursor on A" width="240"> <img src="../media/0a/0ab1181612675d52477d36e9544fc3f6e6c88168b6d6565e955a4e55649d137e.png" alt="cursor on a printed character" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/81/81bf9807bcfe54351e4f667906eacb64e85470cd675ed00a536b792f3e9a8bbc.png" alt="before reading the screen" width="240"> <img src="../media/81/81bf9807bcfe54351e4f667906eacb64e85470cd675ed00a536b792f3e9a8bbc.png" alt="after reading the screen" width="240">

Screen measurements for test restores-origin-mode-set <img src="../media/5d/5dc5046354238f442be88118b571f4b7838fc8539294fa024fc16ed9824ec94c.png" alt="cursor on a space" width="240"> <img src="../media/69/696a29ea006d9af97503a4cc7a16fb0c227362d15ad515ba322ac9ae11387227.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/17/178d5acfc247c115df31bf1561dac90f207812552e6bc41a648060029f86ef3d.png" alt="before reading the screen" width="240"> <img src="../media/17/178d5acfc247c115df31bf1561dac90f207812552e6bc41a648060029f86ef3d.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *demo*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1
- Test *restores-origin-mode-reset*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1
- Test *restores-origin-mode-set*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#demo` ❌, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ❌, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140334Z-02a2`, primary cold run of a paired acquisition, recorded 2026-12-22T14:03:34Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d8e7dd1b72d28c13ea14a36bb903284b6a5f97e7`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 7a58ca00f55f162ec2e8c199f958040594b4446d55083f56f0b16087b21c23d4.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#demo`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Rio in an isolated X11 window (test demo)](../media/50/50ba43d81305e6fbb5a8c8700e31745a5ba01f254568550e6404c49f119b7332.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111620Z-19d9`, single session with resets between cases, recorded 2026-12-19T11:16:20Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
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

- Run `2026-12-19T111620Z-19d9`, single session with resets between cases, recorded 2026-12-19T11:16:20Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on Rio in an isolated X11 window (test demo)](../media/14/14b60656f25071c5dc23ed813d1dfc56cc431bdba76552381c0114dfaf331622.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004806Z-2e8d`, primary cold run of a paired acquisition, recorded 2026-12-23T00:48:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 8065f6a8df33c388079aabe0abba232bcd7368f4aa0165149f5ff140bae90f83.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ✅ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on Rio in an isolated X11 window (test demo)](../media/d9/d9b6be9396fd1f93033eac8550f527bdddf96d6c0dcaa603713d85d0ed26a454.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004806Z-2e8d`, primary cold run of a paired acquisition, recorded 2026-12-23T00:48:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 8065f6a8df33c388079aabe0abba232bcd7368f4aa0165149f5ff140bae90f83.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#demo`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❌ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on Rio in an isolated X11 window (test demo)](../media/60/603409808a96133652b6f103d38a6386b711cb6d31b9994a0c7bb388ad55dfa3.png)

![Reversing the screen colours on Rio in an isolated X11 window (test scored)](../media/60/603409808a96133652b6f103d38a6386b711cb6d31b9994a0c7bb388ad55dfa3.png)

Screen measurements for test demo <img src="../media/a8/a8717060733fe7ae5ccec11bd4dd1eff6ea452d861f593150dd3f765d40a32f7.png" alt="the same page redrawn with ordinary ASCII and normal colours" width="240">

Screen measurements for test scored <img src="../media/a8/a8717060733fe7ae5ccec11bd4dd1eff6ea452d861f593150dd3f765d40a32f7.png" alt="the same page redrawn with ordinary ASCII and normal colours" width="240">

**What went wrong**

- Test *demo*: The background stayed black and the text kept its original colour. They should have exchanged colours.
- Test *scored*: The background stayed black and the text kept its original colour. They should have exchanged colours.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#demo` ❌, `dec-vt100/rendering/decscnm-reverses-screen#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210224Z-3b47`, primary cold run of a paired acquisition, recorded 2026-12-22T21:02:24Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `07ab90d4eabbf713c539ea107aef46d1223fc451`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 660c1bcf87a312b592266d1a09e76291d39f9de7f079324d1e669d89a47239dc.
- Note from test `dec-vt100/rendering/decscnm-reverses-screen#demo`: The background stayed black and the text kept its original colour. They should have exchanged colours.
- Note from test `dec-vt100/rendering/decscnm-reverses-screen#scored`: The background stayed black and the text kept its original colour. They should have exchanged colours.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❌ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/38/387c50b39404239c433669809a86c4cf96a5b3d85e553307742bd1617367bbf3.png" alt="letter size before the control" width="240"> <img src="../media/a0/a015c428d532f91114d8cfcd753093bd79c351281cc7493be41455b8119ecf4d.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140210Z-b192`, primary cold run of a paired acquisition, recorded 2026-12-22T14:02:10Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6282ae11047b2fde0a0e4e97d668cac56659cb25`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9354f85e8fec3c6e8e2c88b070913ec85e76dfd12c04eef7e1dfbad01eb1aff6.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❌ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/29/29519195207f42b4595f09a5c275be6e9055ad09e7152292e5b288f379dde1de.png" alt="letter size before the control" width="240"> <img src="../media/73/73d3fd99738008c40c9537fabad4a62f88b26a261a918e35b11e1318563f6d05.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140210Z-b192`, primary cold run of a paired acquisition, recorded 2026-12-22T14:02:10Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6282ae11047b2fde0a0e4e97d668cac56659cb25`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9354f85e8fec3c6e8e2c88b070913ec85e76dfd12c04eef7e1dfbad01eb1aff6.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ❔ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

*No screenshot was captured for this behaviour in this run.*

![A wide line drawn at normal width again on Rio in an isolated X11 window (test demo)](../media/9a/9acfbf1f5e878e42b438261a8c15ac9390fda35ea5548c8e8871aa8f49bc5991.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *glyph*: The test needs a calibrated UTF-8 screenshot with a whole number of pixels per cell. This run had no such capture.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ❔, `dec-vt100/rendering/decswl-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111620Z-19d9`, single session with resets between cases, recorded 2026-12-19T11:16:20Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ❔ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

*No screenshot was captured for this behaviour in this run.*

![An erased wide line drawn at normal width again on Rio in an isolated X11 window (test demo)](../media/c7/c721f00187a12b308858abbb09bb5250a88c10b6ead7fb81cec9b1c3ca6dbbd2.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ed-two*: The test needs a calibrated UTF-8 screenshot with a whole number of pixels per cell. This run had no such capture.
- Test *ed-zero-from-above*: The test needs a calibrated UTF-8 screenshot with a whole number of pixels per cell. This run had no such capture.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ❔, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ❔, `dec-vt100/rendering/erase-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111620Z-19d9`, single session with resets between cases, recorded 2026-12-19T11:16:20Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Rio in an isolated X11 window (test demo)](../media/a5/a5d22b402c8fd10c6fa4c7e5f7c069e790c9f1854ece537b3427eaa2a35ad052.png)

Screen measurements for test home-of-region <img src="../media/ab/ab8dd54ac72d9cf92637ead29ea35a5a4421b2f3e312b72f55c52a3b6a39f483.png" alt="cursor on a space" width="240"> <img src="../media/74/7452b525b51cc404f323e3ecf91226266069f89aa6480953f7e248d445917bde.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="before reading the screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/ec/ecf1230b3e30da4887c2445ca38cecd4f2a06f69f76a0c0b655de45dce8ee9e9.png" alt="cursor on a space" width="240"> <img src="../media/ed/edeb7098f7b59fb7af46872d13b7fdc63e531ca81e07c6791ab11c83de64faaa.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/50/50ace8580b31c38059034d83dadb9459b16c440f24fc49463fa454b4a6418cc4.png" alt="cursor on a space" width="240"> <img src="../media/7f/7f19148ead5b114e8f6ecc11081c27215fbdfadb461ffccddee48d251507cf38.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="before reading the screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/db/db1bab089ea898ecb17ebd4007fab91403237a1f429ed39c98a844417635c5e1.png" alt="cursor on a space" width="240"> <img src="../media/2f/2f114e5165b88cc7321c41abda716bf295c0662d0b54d0ffb50130c842f06cd2.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/db/db01431b75bf9dc046151d80897b124b6ece9513ef2420241caf248088f276bd.png" alt="before reading the screen" width="240"> <img src="../media/db/db01431b75bf9dc046151d80897b124b6ece9513ef2420241caf248088f276bd.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 7, column 4
- Test *after-margin-clamp*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *demo*: expected an answer like `ESC [ 3 ; 4 R`; it answered `ESC [ 7 ; 4 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T141822Z-3f06`, primary cold run of a paired acquisition, recorded 2026-12-22T14:18:22Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f07597314a34b1b23bc1ad9060d7a0c5667fcf25`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 39cb0cb589b7a1b167c857eaf1ee27953cf1055a04a2e12e79232e66574c9004.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on Rio in an isolated X11 window (test demo)](../media/87/877061d35d8b451176c5053e86b4dfe473a587e74ec834080839d32668cee9e0.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111620Z-19d9`, single session with resets between cases, recorded 2026-12-19T11:16:20Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## 🚫 Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on Rio in an isolated X11 window (test demo)](../media/eb/ebb7a0da4a4e3c7a089d303512bd81a1e8eb92983aa8e6b8774cfd377bb2ea54.png)

**What went wrong**

- Test *unsolicited-allowed*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *no-parameter*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *on-request-only*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111620Z-19d9`, single session with resets between cases, recorded 2026-12-19T11:16:20Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#no-parameter`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#on-request-only`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ✅ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![How long a full reset keeps the terminal from answering on Rio in an isolated X11 window (test demo)](../media/6c/6cabbabed1eab157cbcb0b0c44314aaa3052eb1741444846784e547307eee7bf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#immediate-control` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T215321Z-ed7d`, primary cold run of a paired acquisition, recorded 2026-12-22T21:53:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9a3a6b03a8acc78b3b12a78ef723945178606af0`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 886d51512accd1bc430d1358d3503e691e4c1d2a0a052de7e19c1a4a477d23ca.
- Note from test `dec-vt100/reset/ris-reply-timing#delayed`: Mode reports and cursor jumps verified origin mode and the scrolling region outside the timed interval. The separate cursor-up test failed.
- Note from test `dec-vt100/reset/ris-reply-timing#delayed-control`: Mode reports and cursor jumps verified origin mode and the scrolling region outside the timed interval. The separate cursor-up test failed.
- Note from test `dec-vt100/reset/ris-reply-timing#demo`: Mode reports and cursor jumps verified origin mode and the scrolling region outside the timed interval. The separate cursor-up test failed.
- Note from test `dec-vt100/reset/ris-reply-timing#immediate`: Mode reports and cursor jumps verified origin mode and the scrolling region outside the timed interval. The separate cursor-up test failed.
- Note from test `dec-vt100/reset/ris-reply-timing#immediate-control`: Mode reports and cursor jumps verified origin mode and the scrolling region outside the timed interval. The separate cursor-up test failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Rio in an isolated X11 window (test demo)](../media/6f/6f0621ce81dfa022c5560b85a40732ae8312c8c701f95c7c83c3202b8888a488.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T211114Z-4a2d`, primary cold run of a paired acquisition, recorded 2026-12-22T21:11:14Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 660c1bcf87a312b592266d1a09e76291d39f9de7f079324d1e669d89a47239dc.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on Rio in an isolated X11 window (test demo)](../media/c3/c36eac96914a85f33cc85d93ffab41ad115c6737cd2adca155c5aff0653e181a.png)

Screen measurements for test demo <img src="../media/a3/a3009597dfed20bfe155f4548792d4088b6a302e1e2dcba3c08f9add4b40481f.png" alt="cursor on a space" width="240"> <img src="../media/cb/cb9ef6dce6ab019192ec8c5e05e43d0012ffdb3e862ae08350baa876327e5805.png" alt="cursor on A" width="240"> <img src="../media/f7/f7fc9b8ff581514facb389fec4184c153a1ffe147d3829e967d0e946fc2f2a19.png" alt="cursor on a printed character" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/60/60775becb00ffacb6cc61108268c0b8ee334b9ef7df5977d9f46f5e54096469d.png" alt="before reading the screen" width="240"> <img src="../media/60/60775becb00ffacb6cc61108268c0b8ee334b9ef7df5977d9f46f5e54096469d.png" alt="after reading the screen" width="240"> <img src="../media/c3/c36eac96914a85f33cc85d93ffab41ad115c6737cd2adca155c5aff0653e181a.png" alt="before reading the screen" width="240"> <img src="../media/c3/c36eac96914a85f33cc85d93ffab41ad115c6737cd2adca155c5aff0653e181a.png" alt="after reading the screen" width="240">

Screen measurements for test origin-mode-set <img src="../media/2e/2e5753848a87059384211c3105d1c7a17cf30d208bba56edeb73485129c73b39.png" alt="cursor on a space" width="240"> <img src="../media/a0/a0201cbe3e13191c587c429758d73adb11b02ef405ade086b0ba4f7ec0abcf35.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/a0/a0c8e21245f2e60540343cff71b58e21047ef86aefcecf40c043c842f024f6e3.png" alt="before reading the screen" width="240"> <img src="../media/a0/a0c8e21245f2e60540343cff71b58e21047ef86aefcecf40c043c842f024f6e3.png" alt="after reading the screen" width="240"> <img src="../media/a0/a0c8e21245f2e60540343cff71b58e21047ef86aefcecf40c043c842f024f6e3.png" alt="before reading the screen" width="240"> <img src="../media/a0/a0c8e21245f2e60540343cff71b58e21047ef86aefcecf40c043c842f024f6e3.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140334Z-02a2`, primary cold run of a paired acquisition, recorded 2026-12-22T14:03:34Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d8e7dd1b72d28c13ea14a36bb903284b6a5f97e7`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 7a58ca00f55f162ec2e8c199f958040594b4446d55083f56f0b16087b21c23d4.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ⏸️ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on Rio in an isolated X11 window (test demo)](../media/18/18e0762df246845b5b3e481d891f5f2764a966be9de5d30f5083757b0f48306e.png)

**Why this could not be scored**

It depends on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T211114Z-4a2d`, primary cold run of a paired acquisition, recorded 2026-12-22T21:11:14Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 660c1bcf87a312b592266d1a09e76291d39f9de7f079324d1e669d89a47239dc.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ⏸️ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ⏸️, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ⏸️, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T211114Z-4a2d`, primary cold run of a paired acquisition, recorded 2026-12-22T21:11:14Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 660c1bcf87a312b592266d1a09e76291d39f9de7f079324d1e669d89a47239dc.
- Note from test `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters`: Cursor jumps in origin mode showed six rows without the empty margin command and all 24 rows with it. The separate cursor-down test failed.

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❌ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/fd/fd2f77ead32c4548c9b43da55e3f0a14e57a6c0be14487cb80121010eb294dca.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/ed/ed89e46eb948f95dd866c5f8354b082f7a6e64f48f6be971d70931a3c39374e0.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/ed/ed89e46eb948f95dd866c5f8354b082f7a6e64f48f6be971d70931a3c39374e0.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/fd/fd2f77ead32c4548c9b43da55e3f0a14e57a6c0be14487cb80121010eb294dca.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/f3/f31c482bd5c1b54ba420a5cf20ce2e6e57406269d2f20ed9cf03cb30f31d134a.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/b4/b4976f8c480a8bd55d8025a5cc5ec74ceb091b9ec3f90308c540d600e3291439.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/b4/b4976f8c480a8bd55d8025a5cc5ec74ceb091b9ec3f90308c540d600e3291439.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/f3/f31c482bd5c1b54ba420a5cf20ce2e6e57406269d2f20ed9cf03cb30f31d134a.png)

1 required case still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *ed*: expected the cell at row 4, column 1 to hold an empty cell; the cell at row 4, column 1 held an empty cell

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❌, `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T024410Z-158e`, primary cold run of a paired acquisition, recorded 2026-12-23T02:44:10Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `200bc2883bb6e67b5956b2560a6f9209638bf321`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 504d888e524cae871525cf7505da66de57a2bb0c94c5d54643f7d0cc4cef12c0.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen grid attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen grid attributes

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
| dec-vt100 | 39.1% (9/23) | 76.7% (23/30) | 30 | 9 | 13 | 0 | 1 | 7 | 0 | 0 |
| dec-vt100 (own) | 38.1% (8/21) | 80.8% (21/26) | 26 | 8 | 12 | 0 | 1 | 5 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (0/1, n<10) | 33.3% (1/3) | 3 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — (2/4, n<10) | 100% (4/4) | 4 | 2 | 1 | 0 | 1 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 1 | 0 | 1 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T024410Z-158e`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-23T004806Z-2e8d`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T215321Z-ed7d`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T211114Z-4a2d`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T210224Z-3b47`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T141822Z-3f06`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T140334Z-02a2`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T140210Z-b192`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-20T220904Z-5785`: single cold capture · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T204141Z-b71a`: single cold capture · no level limit · 8 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T111620Z-19d9`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
