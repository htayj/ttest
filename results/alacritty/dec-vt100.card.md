# How Alacritty in an isolated X11 window did against DEC VT100 (strict; AVO optional)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 27 behaviours: 7 pass, 12 fail, 1 unsupported, 7 unobservable. 4 more were measured only in part and are not counted. Of the unobservable ones: 5 blocked by another check, 2 not checked yet.

<sub>Verification of the rules themselves: 4 verified; 5 verified-provisional; 16 awaiting re-verification; 6 draft.</sub>

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `dec-vt100`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 27 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). 4 more were measured only in part and are not counted. The remaining 80 have not been run on Alacritty in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set.<br>*Not all required rows were checked.* |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ❌ fail | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ❌ fail | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ⏸️ blocked by another check | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | Not scored: they rely on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal. |
| ❌ fail | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore.<br>*Not all required rows were checked.* |
| ❌ fail | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ⏸️ blocked by another check | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | Not scored: it relies on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ✅ pass | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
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
| ❌ fail | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks.<br>*Not all required rows were checked.* |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Alacritty in an isolated X11 window (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T003737Z-f3f6`, primary cold run of a paired acquisition, recorded 2026-12-23T00:37:37Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on Alacritty in an isolated X11 window (test demo)](../media/30/3004989f658ee1f3898c2d1373bbe7247ab81480566ad75e6c5db1b0b18d191a.png)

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

- Run `2026-12-19T193318Z-0be9`, single cold capture, recorded 2026-12-19T19:33:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: reprobed after DECSCL: level 1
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

- Run `2026-12-19T193318Z-0be9`, single cold capture, recorded 2026-12-19T19:33:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.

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

- Run `2026-12-19T193318Z-0be9`, single cold capture, recorded 2026-12-19T19:33:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Alacritty in an isolated X11 window (test demo)](../media/3f/3f3b472d35b2678a5cca081d3439d84c51b5f28315db5e5b26e165eba669ce0a.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T220030Z-5b13`, single cold capture, recorded 2026-12-20T22:00:30Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment e5cba42b9e52c48aae0db095439e9c1610b5f955129e89627acffdec08fcd072.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Alacritty in an isolated X11 window (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T003737Z-f3f6`, primary cold run of a paired acquisition, recorded 2026-12-23T00:37:37Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Alacritty in an isolated X11 window (test demo)](../media/94/949667f84d6415ea8c9758a28641be9fa89345f40b34bf5c3a915d0cf2f51ed1.png)

Screen measurements for test clamped-to-region <img src="../media/70/703af199e40fdce86e838dda7bfa7746183d79956567069e951b4b841113f38c.png" alt="cursor on a space" width="240"> <img src="../media/07/07e3ab5650006187b1305a69afee101dbb356526174b45e6a2bceac8bb0f49e4.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/ed/ed68106eaa531b29d2eeffdd7287b3f2eea6db5030ba696e5b02acfde2f38c84.png" alt="cursor on a space" width="240"> <img src="../media/6d/6daa391dad3410f0d41743b0bcf5d4eff6b60478a1ea315ac04b48a6b15c6a3c.png" alt="cursor on A" width="240"> <img src="../media/54/54eb0b27d2013475b173e643182b9b64737aa3fbf231821fa61bdb5964a40aa0.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240">

Screen measurements for test relative-line <img src="../media/af/af184bd53a6bd18d7682800e3184d1bc5f5b988ebf0414e74a4125862caff597.png" alt="cursor on a space" width="240"> <img src="../media/49/49d14c729a65458a36b2fdec891d5b2172f143419c984cc1e61babb6b654a9b2.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅, `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T134755Z-b637`, primary cold run of a paired acquisition, recorded 2026-12-22T13:47:55Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 417015b77a1ff9b819bf0a1dd8a80e1f99c76467bb38739724756d5fea901883.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ❌ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on Alacritty in an isolated X11 window (test demo)](../media/5b/5b9642c23165ee993c0b8270759387822a0783712d1054ca478b9f7aee3a1b87.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 5, column 7; it reported row 1, column 7
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 1, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ❌, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T214340Z-1193`, primary cold run of a paired acquisition, recorded 2026-12-22T21:43:40Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9a3a6b03a8acc78b3b12a78ef723945178606af0`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a8424910e6d0d3c3978af369d1a5678f5faee2a07541e1704c33c5209e868577.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ❌ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on Alacritty in an isolated X11 window (test demo)](../media/6b/6b8ab22a1c2e7cee4665fdd95679b265aa7777ebe32203f8961d49e1fedc06ba.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 10, column 7; it reported row 16, column 7
- Test *demo*: expected the terminal to report the cursor at row 14, column 10; it reported row 24, column 10

2 behaviours on this card rely on this one and were not scored: [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ❌, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210302Z-5d4e`, primary cold run of a paired acquisition, recorded 2026-12-22T21:03:02Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 117225e0c9496d15c870198b183fc0b5abd49953e1963c7a696196edd2abc2b4.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❌ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *restores-blink*: expected the cell at row 3, column 1 to hold “X”; the cell at row 3, column 1 held “X”

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ❌, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T162312Z-d563`, primary cold run of a paired acquisition, recorded 2026-12-22T16:23:12Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1a06929a395e887ab5449a5bbbe79f0624707c2b`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9aa77c4cc57c06560d40fadbe59a2e8ce7b86e0ede1062058b1c55b026bb63bc.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: Read from Alacritty's final grid after replaying the commands in the same window
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: Read from Alacritty's final grid after replaying the commands in the same window
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: Read from Alacritty's final grid after replaying the commands in the same window

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Alacritty in an isolated X11 window (test demo)](../media/df/df6e638a2074ed89b0b453980f23e493c9a95a25ac9b7633f2e0015f4c96547a.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T220030Z-5b13`, single cold capture, recorded 2026-12-20T22:00:30Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment e5cba42b9e52c48aae0db095439e9c1610b5f955129e89627acffdec08fcd072.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ❌ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on Alacritty in an isolated X11 window (test demo)](../media/52/522c6de544841132aa6ac3083e088a2baa9cbb960c9ae6558813102b942443b1.png)

Screen measurements for test demo <img src="../media/00/0003d3730d0fa8226895f257b06043e077dabf8cc6459c9c7fd1b9b82eb8a264.png" alt="cursor on a space" width="240"> <img src="../media/8b/8b77907e07667ec555e948ffa69f4bcf735970f8dc92320ecf16777c4bd8f496.png" alt="cursor on A" width="240"> <img src="../media/09/09709dd81ce7737844753c4faca40074718fc11830824e4acebb08f34da8bd07.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/0d/0d81279c78fcd1df75cbdc991d6959a1bb89085d1f84a287d72c8d6419a19870.png" alt="before reading the screen" width="240"> <img src="../media/0d/0d81279c78fcd1df75cbdc991d6959a1bb89085d1f84a287d72c8d6419a19870.png" alt="after reading the screen" width="240">

Screen measurements for test restores-origin-mode-set <img src="../media/1c/1cecec1f9906e2e74e72ef2a51c21445fb8f6fd26a51c9ab25af970e1f58899b.png" alt="cursor on a space" width="240"> <img src="../media/3e/3e5256d1ce2518b68c84cdbd58d24454124bd28b85805834727a5f8e76f7d3f8.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="before reading the screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *demo*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1
- Test *restores-origin-mode-reset*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1
- Test *restores-origin-mode-set*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#demo` ❌, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ❌, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T134755Z-b637`, primary cold run of a paired acquisition, recorded 2026-12-22T13:47:55Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 417015b77a1ff9b819bf0a1dd8a80e1f99c76467bb38739724756d5fea901883.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#demo`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Alacritty in an isolated X11 window (test demo)](../media/e6/e6d2b30e7486f4b667359faf55fab46b1e8bddf76c9db5296bffb9a0094afef3.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105616Z-032f`, single session with resets between cases, recorded 2026-12-19T10:56:16Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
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

- Run `2026-12-19T105616Z-032f`, single session with resets between cases, recorded 2026-12-19T10:56:16Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on Alacritty in an isolated X11 window (test demo)](../media/cc/ccae578d3278eca3e59e30992995117f605460032aa00f43bbd81b26dfede400.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T003737Z-f3f6`, primary cold run of a paired acquisition, recorded 2026-12-23T00:37:37Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ✅ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on Alacritty in an isolated X11 window (test demo)](../media/5e/5e9b038b2d42a11a07a6bf5e2899cdc673fb81cee52625007ed907793c88f683.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T003737Z-f3f6`, primary cold run of a paired acquisition, recorded 2026-12-23T00:37:37Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#demo`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❌ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/49/4965f8216f2c7d3fe1b795b28e852b55ada6f47664f26c8fc56ebb2eacf783ff.png" alt="letter size before the control" width="240"> <img src="../media/01/016ff947c70d2fef082e1eee9a8761b9380e53576d372dafc35cebaa5746a499.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094856Z-45ba`, primary cold run of a paired acquisition, recorded 2026-12-23T09:48:56Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b8c6d49ddc0d25ad43b41e5741ff37aa38ccd3ba0a379eb0d65dff27ce47f2dc.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❌ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/0d/0d789a2fd4fea134cc72f5e46918d20a1ffa208503394f50052add406e389ef0.png" alt="letter size before the control" width="240"> <img src="../media/36/364842a2d399a4703fa89e964bd2021eb362116ba4102178c904e5784b9174f1.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094856Z-45ba`, primary cold run of a paired acquisition, recorded 2026-12-23T09:48:56Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b8c6d49ddc0d25ad43b41e5741ff37aa38ccd3ba0a379eb0d65dff27ce47f2dc.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ❔ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

*No screenshot was captured for this behaviour in this run.*

![A wide line drawn at normal width again on Alacritty in an isolated X11 window (test demo)](../media/1f/1fe9caa5c41468ee8167c24cc56f5fac39224fdeeb77077382b750187f749234.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *glyph*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ❔, `dec-vt100/rendering/decswl-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105616Z-032f`, single session with resets between cases, recorded 2026-12-19T10:56:16Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ❔ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

*No screenshot was captured for this behaviour in this run.*

![An erased wide line drawn at normal width again on Alacritty in an isolated X11 window (test demo)](../media/40/40d8ccd8096b001cdd996fbfaedbed0a92e174a64c4d60827487e3b3d183ea47.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ed-two*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *ed-zero-from-above*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ❔, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ❔, `dec-vt100/rendering/erase-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105616Z-032f`, single session with resets between cases, recorded 2026-12-19T10:56:16Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Alacritty in an isolated X11 window (test demo)](../media/ed/ed3b162ed158ef58f32d3cb90a46fe53ecfa2647af259187ded9497b1af799f3.png)

Screen measurements for test home-of-region <img src="../media/54/54a4ce2620790ac5766a3cb340a43a28cf360cd86517605fca34437552dcfdeb.png" alt="cursor on a space" width="240"> <img src="../media/86/867a74d3d31a88979f72d13ba57d584f7bcc48cbbec5027774d169ce6926104e.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/80/80359e70f643a82c17cd0210b6a087281b44f7e68e9f6fa72b1be72994b44264.png" alt="cursor on a space" width="240"> <img src="../media/57/570ac3e3d9f18e63fb9e7092da8ce3b9ffca44408c3617887c2e095969c54114.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/37/37b0eae90aef77e04f0a8bb34e48442ff139bd36a39f823eb66afdc7366a8509.png" alt="cursor on a space" width="240"> <img src="../media/ce/ce2f3b2005f2b181ed55a51d031224f57d2dc356c297b39a2f09ec48fa98c607.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="before reading the screen" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/f0/f06476d951375cd50990b6bb0f4cc7e8e72b7b821660f111a5dbcd3c0bbf4524.png" alt="cursor on a space" width="240"> <img src="../media/23/23e49ed4e214b869f10ce03748090551a66a905a2defa6dd068ec989c71ceea2.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/58/58ad4ba6a82ea68ff7ee2b37761f07a00d325ea4ab72f40f80f4cf6789ccffd1.png" alt="before reading the screen" width="240"> <img src="../media/58/58ad4ba6a82ea68ff7ee2b37761f07a00d325ea4ab72f40f80f4cf6789ccffd1.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 10, column 4
- Test *after-margin-clamp*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *demo*: expected the cursor at row 7, column 4; the cursor was at row 10, column 4

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T134755Z-b637`, primary cold run of a paired acquisition, recorded 2026-12-22T13:47:55Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 417015b77a1ff9b819bf0a1dd8a80e1f99c76467bb38739724756d5fea901883.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on Alacritty in an isolated X11 window (test demo)](../media/2c/2cd1d66bfaae2ec28495117f2109cb3bf08a851e73311bd13ec9240be77d1394.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 c`
- Test *demo*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105616Z-032f`, single session with resets between cases, recorded 2026-12-19T10:56:16Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## 🚫 Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on Alacritty in an isolated X11 window (test demo)](../media/eb/eb51f997a58739182d274be9b3089ab2762df679c481ff1c0e3c075eac2bc197.png)

**What went wrong**

- Test *unsolicited-allowed*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *no-parameter*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *on-request-only*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105616Z-032f`, single session with resets between cases, recorded 2026-12-19T10:56:16Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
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

![How long a full reset keeps the terminal from answering on Alacritty in an isolated X11 window (test demo)](../media/dd/dd229b95d5bcb71ee3c3a3471b293ba81573ec351ac56daaf37d469607e20984.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#immediate-control` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T214340Z-1193`, primary cold run of a paired acquisition, recorded 2026-12-22T21:43:40Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9a3a6b03a8acc78b3b12a78ef723945178606af0`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a8424910e6d0d3c3978af369d1a5678f5faee2a07541e1704c33c5209e868577.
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

![Setting a scrolling region sends the cursor home on Alacritty in an isolated X11 window (test demo)](../media/88/880628f0e7c5c9eba31bc35917b92d01957c0d321a674d4a65dd39fd4617d7ae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210302Z-5d4e`, primary cold run of a paired acquisition, recorded 2026-12-22T21:03:02Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 117225e0c9496d15c870198b183fc0b5abd49953e1963c7a696196edd2abc2b4.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on Alacritty in an isolated X11 window (test demo)](../media/af/afb2eef2ea38d21c0aff6e9eef6dcc687d77cafde07b81ceadbd27c7f23f5a9f.png)

Screen measurements for test demo <img src="../media/76/76f9f90481ddecd00838396b51bb83c4924d4b65414c43c34d399cc56112a5c9.png" alt="cursor on a space" width="240"> <img src="../media/75/75e0b590969988a8bcdc629d781aad95c8db25fce2bcb2bc3b333b6a789592fb.png" alt="cursor on A" width="240"> <img src="../media/75/75c945b07847ca5111096d81eec9fe1cd87d8e9ef801ec9b4736aa808b41c52c.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/65/6592bdcde66b8046f78030322cce8148619bc6f1c2d8d1f5b5826a6377e3823d.png" alt="before reading the screen" width="240"> <img src="../media/65/6592bdcde66b8046f78030322cce8148619bc6f1c2d8d1f5b5826a6377e3823d.png" alt="after reading the screen" width="240"> <img src="../media/58/58c9db2098b1880d2890fd4938929cf5c4654b03069e199cb964f7103b46fefd.png" alt="before reading the screen" width="240"> <img src="../media/58/58c9db2098b1880d2890fd4938929cf5c4654b03069e199cb964f7103b46fefd.png" alt="after reading the screen" width="240">

Screen measurements for test origin-mode-set <img src="../media/af/af129131603008e051480b60cf529dabc015cf8ac393af2b922d2f911b79c1c9.png" alt="cursor on a space" width="240"> <img src="../media/31/31207f0b017e67a239e41eda72db41963f30402b47370236b38c64ccebdff71b.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T134755Z-b637`, primary cold run of a paired acquisition, recorded 2026-12-22T13:47:55Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 417015b77a1ff9b819bf0a1dd8a80e1f99c76467bb38739724756d5fea901883.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ⏸️ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on Alacritty in an isolated X11 window (test demo)](../media/e6/e6282b3b5fe4190507fa449c920a6b3bd629a0b2c01cd907c6a4d5ba8156db74.png)

**Why this could not be scored**

It depends on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210302Z-5d4e`, primary cold run of a paired acquisition, recorded 2026-12-22T21:03:02Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 117225e0c9496d15c870198b183fc0b5abd49953e1963c7a696196edd2abc2b4.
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

- Run `2026-12-22T210302Z-5d4e`, primary cold run of a paired acquisition, recorded 2026-12-22T21:03:02Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 117225e0c9496d15c870198b183fc0b5abd49953e1963c7a696196edd2abc2b4.
- Note from test `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters`: Cursor jumps in origin mode showed six rows without the empty margin command and all 24 rows with it. The separate cursor-down test failed.

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❌ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *one-sgr*: expected the cell at row 3, column 1 to hold “A”; the cell at row 3, column 1 held “A”

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ❌, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T162312Z-d563`, primary cold run of a paired acquisition, recorded 2026-12-22T16:23:12Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1a06929a395e887ab5449a5bbbe79f0624707c2b`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9aa77c4cc57c06560d40fadbe59a2e8ce7b86e0ede1062058b1c55b026bb63bc.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Read from Alacritty's final grid after replaying the commands in the same window
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Read from Alacritty's final grid after replaying the commands in the same window

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ❔ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T162312Z-d563`, primary cold run of a paired acquisition, recorded 2026-12-22T16:23:12Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1a06929a395e887ab5449a5bbbe79f0624707c2b`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9aa77c4cc57c06560d40fadbe59a2e8ce7b86e0ede1062058b1c55b026bb63bc.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Read from Alacritty's final grid after replaying the commands in the same window
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Read from Alacritty's final grid after replaying the commands in the same window

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T162312Z-d563`, primary cold run of a paired acquisition, recorded 2026-12-22T16:23:12Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1a06929a395e887ab5449a5bbbe79f0624707c2b`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9aa77c4cc57c06560d40fadbe59a2e8ce7b86e0ede1062058b1c55b026bb63bc.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Read from Alacritty's final grid after replaying the commands in the same window
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Read from Alacritty's final grid after replaying the commands in the same window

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
| dec-vt100 | 35% (7/20) | 74.1% (20/27) | 27 | 7 | 12 | 0 | 1 | 7 | 0 | 0 |
| dec-vt100 (own) | 33.3% (6/18) | 78.3% (18/23) | 23 | 6 | 11 | 0 | 1 | 5 | 0 | 0 |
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

- Run `2026-12-23T094856Z-45ba`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-23T003737Z-f3f6`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-22T214340Z-1193`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-22T210302Z-5d4e`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-22T162312Z-d563`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-22T134755Z-b637`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-20T220030Z-5b13`: single cold capture · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-20T012005Z-03bc`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-19T193318Z-0be9`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- Run `2026-12-19T105616Z-032f`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
