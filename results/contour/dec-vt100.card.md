# How Contour in an isolated X11 window did against DEC VT100 (strict; AVO optional)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 20 behaviours: 10 pass, 9 fail, 1 unobservable. 2 more were measured only in part and are not counted. Of the unobservable ones: 1 blocked by another check.

<sub>Verification of the rules themselves: 3 verified; 3 verified-provisional; 11 awaiting re-verification; 5 draft.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `dec-vt100`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 20 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). 2 more were measured only in part and are not counted. The remaining 89 have not been run on Contour in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ❌ fail | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. |
| ❌ fail | [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ✅ pass | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ❌ fail | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ⏸️ blocked by another check | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | Not scored: it relies on [“Cursor jumps inside a scrolling region (origin mode)”](#dec-vt100-cursor-cup-honours-origin-mode), which came out fail on this terminal. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ✅ pass | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ❌ fail | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows.<br>*Not all required rows were checked.* |
| ✅ pass | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ✅ pass | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| ✅ pass | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Contour in an isolated X11 window (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T031950Z-4eaf`, primary cold run of a paired acquisition, recorded 2026-12-23T03:19:50Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f90eae2608d556bedb5e85afe1002094487d7dc1`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e1610ebf882a32e328bed22735664696efae02558e607af5275a5c55ede8ac9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on Contour in an isolated X11 window (test demo)](../media/2b/2b87f355294fc51e29b36d9f4897871be659d99f9a32ac1440f21e36fdfb6c56.png)

**What went wrong**

- Test *demo*: expected the cell at row 5, column 20 to hold “A”; the cell at row 5, column 20 held an empty cell; expected the cell at row 12, column 40 to hold “B”; the cell at row 12, column 40 held an empty cell; expected the cell at row 18, column 70 to hold “C”; the cell at row 18, column 70 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

<sub>`dec-vt52/cursor/esc-y-addresses-line-and-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-addresses-line-and-column#middle` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T205746Z-4c65`, primary cold run of a paired acquisition, recorded 2026-12-22T20:57:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e2ce06b9c2c6d88c963434bd0493147ae2e82ec4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

## ❌ A VT52 jump past the edge keeps that coordinate

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**What you should see:** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![A VT52 jump past the edge keeps that coordinate on Contour in an isolated X11 window (test demo)](../media/31/31e276617c7c06f25397c89f2b36508edb8b46377cb7bcdc8b8260c2a9fe2a84.png)

**What went wrong**

- Test *column-out-of-range*: expected the terminal to report the cursor at row 9, column 10; it reported row 9, column 80
- Test *demo*: expected the terminal to report the cursor at row 6, column 30; it reported row 24, column 30
- Test *line-out-of-range*: expected the terminal to report the cursor at row 6, column 30; it reported row 24, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ❌, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ❌, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T205746Z-4c65`, primary cold run of a paired acquisition, recorded 2026-12-22T20:57:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e2ce06b9c2c6d88c963434bd0493147ae2e82ec4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range`: reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo`: reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range`: reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ❌ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Leaving VT52 mode on Contour in an isolated X11 window (test demo)](../media/0c/0c080d286dbd047a5e5d170723cc4a65ac5afc9cbe8d86ac4cdd75ef739059e0.png)

**What went wrong**

- Test *demo*: expected the cell at row 6, column 11 to hold “A”; the cell at row 6, column 11 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ✅, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T205746Z-4c65`, primary cold run of a paired acquisition, recorded 2026-12-22T20:57:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e2ce06b9c2c6d88c963434bd0493147ae2e82ec4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Contour in an isolated X11 window (test demo)](../media/ff/ff3fdf5d2159e7015cc1cccd55aa0f3a2b05bc0f41050e3a46371dcf7628ad05.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T073207Z-8484`, primary cold run of a paired acquisition, recorded 2026-12-20T07:32:07Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment da02b636ea95fe013224823a3003418d4a2602097851a24a03cffaa75a94a121.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: screen grid
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ✅ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on Contour in an isolated X11 window (test demo)](../media/e3/e3f94c90f3e4d7675d70f6d60ec2213c9657ce1cf736d48c8c9ecd214b0257a4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ✅, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T073207Z-8484`, primary cold run of a paired acquisition, recorded 2026-12-20T07:32:07Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment da02b636ea95fe013224823a3003418d4a2602097851a24a03cffaa75a94a121.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: screen grid
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Contour in an isolated X11 window (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T031950Z-4eaf`, primary cold run of a paired acquisition, recorded 2026-12-23T03:19:50Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f90eae2608d556bedb5e85afe1002094487d7dc1`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e1610ebf882a32e328bed22735664696efae02558e607af5275a5c55ede8ac9.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ❌ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Contour in an isolated X11 window (test demo)](../media/61/61fc232e6c87fa005aa67c3cad5e8373cf89259aa989060a5af5cf2b41a0c72e.png)

Screen measurements for test clamped-to-region <img src="../media/2a/2a90e520acb368c6ceb0b7c818532a26eddee47251e96339f18747729f93241a.png" alt="cursor on a space" width="240"> <img src="../media/f0/f01a976f6b3c210c2c88a1608e26159354a8b83355bc09dcd9a4247aaf086b71.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="before reading the screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/ab/ab107e2365814cba0cc27c9f7e9a7fb785986809158e8eb7760c0a62d1adb9d2.png" alt="cursor on a space" width="240"> <img src="../media/b0/b0a52c35bc2818af089eee646295f0089d4299a64b0b32f5c9c4b3667cefb363.png" alt="cursor on A" width="240"> <img src="../media/1d/1dfdd96a80ff38926f4c6c56b6e511464f1a5280f08c161af6e6cee9171bb697.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="before reading the screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="after reading the screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="before reading the screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="after reading the screen" width="240">

Screen measurements for test relative-line <img src="../media/60/602a9d11f87a0c27a36ff3f4c8c030e60c9dc21188d17c9be88324276e236f10.png" alt="cursor on a space" width="240"> <img src="../media/81/81da5b28913021a165d73a9cfea224924cc2f8dc88ec164711262f8fb349e10f.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *clamped-to-region*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1
- Test *demo*: expected the cell at row 10, column 1 to hold “B”; the cell at row 10, column 1 held “.”

One behaviour on this card relies on this one and was not scored: [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ❌, `dec-vt100/cursor/cup-honours-origin-mode#demo` ❌, `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T135003Z-d7ba`, primary cold run of a paired acquisition, recorded 2026-12-22T13:50:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e6c81c663411fb9805fc76374d06c75dece32e62f462df6c28f189e8df8c43f.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Contour in an isolated X11 window (test demo)](../media/df/df6e638a2074ed89b0b453980f23e493c9a95a25ac9b7633f2e0015f4c96547a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T073207Z-8484`, primary cold run of a paired acquisition, recorded 2026-12-20T07:32:07Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment da02b636ea95fe013224823a3003418d4a2602097851a24a03cffaa75a94a121.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: screen grid
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ⏸️ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor jumps inside a scrolling region (origin mode)”](#dec-vt100-cursor-cup-honours-origin-mode), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#demo` ⏸️, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ⏸️, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T135003Z-d7ba`, primary cold run of a paired acquisition, recorded 2026-12-22T13:50:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e6c81c663411fb9805fc76374d06c75dece32e62f462df6c28f189e8df8c43f.

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Contour in an isolated X11 window (test demo)](../media/5a/5a2241966174e1258a3152a4ee334962293e306668d22819e03cc1f789a8562b.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T031950Z-4eaf`, primary cold run of a paired acquisition, recorded 2026-12-23T03:19:50Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f90eae2608d556bedb5e85afe1002094487d7dc1`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e1610ebf882a32e328bed22735664696efae02558e607af5275a5c55ede8ac9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ✅ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

![Clearing the screen makes wide lines normal again on Contour in an isolated X11 window (test demo)](../media/90/901e63f4ec40177fb2159041978411ad5b3c7672264e7ed018244098e5bf6018.png)

Screen measurements for test ed-two <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/04/044626a636041c6be38f28e65592808cd28e389fbe8937a7e8ba08b7ec39888e.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/8e/8e4c8455d3f978032a9550ae22bd2832574bc936353c6ca1fa56ef4289643d80.png" alt="cursor at the right edge after erasure" width="240">

Screen measurements for test ed-zero-from-above <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/04/044626a636041c6be38f28e65592808cd28e389fbe8937a7e8ba08b7ec39888e.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/8e/8e4c8455d3f978032a9550ae22bd2832574bc936353c6ca1fa56ef4289643d80.png" alt="cursor at the right edge after erasure" width="240">

Screen measurements for test demo <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/04/044626a636041c6be38f28e65592808cd28e389fbe8937a7e8ba08b7ec39888e.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/5b/5b59d905f5f21b630a09628c1c145f3614a83fd52ab5b6209fdcad01f2547d54.png" alt="cursor at the right edge after erasure" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ✅, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ✅, `dec-vt100/lines/erase-restores-single-width#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T031950Z-4eaf`, primary cold run of a paired acquisition, recorded 2026-12-23T03:19:50Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f90eae2608d556bedb5e85afe1002094487d7dc1`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e1610ebf882a32e328bed22735664696efae02558e607af5275a5c55ede8ac9.
- Note from test `dec-vt100/lines/erase-restores-single-width#ed-two`: On row 5 the cursor grew from one cell to two before erasure. After erasure it filled one cell at column 80. The separate width report test failed.
- Note from test `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above`: On row 5 the cursor grew from one cell to two before erasure. After erasure it filled one cell at column 80. The separate width report test failed.
- Note from test `dec-vt100/lines/erase-restores-single-width#demo`: On row 5 the cursor grew from one cell to two before erasure. After erasure it filled one cell at column 80. The separate width report test failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on Contour in an isolated X11 window (test demo)](../media/cc/ccae578d3278eca3e59e30992995117f605460032aa00f43bbd81b26dfede400.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T003948Z-1aff`, primary cold run of a paired acquisition, recorded 2026-12-23T00:39:48Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 29f0a1623760bd5f81983a634a44380942eb5f99310963f83ef44aa3ed318971.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ❌ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on Contour in an isolated X11 window (test demo)](../media/47/47137c65c1f51479427cb2bcab26a1a56607803f83601927f278136ae71453ac.png)

**What went wrong**

- Test *clears-screen*: expected the cell at row 5, column 5 to hold an empty cell; the cell at row 5, column 5 held “m”; expected the cursor at row 1, column 1; the cursor was at row 5, column 6
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 40
- Test *homes-cursor*: expected the terminal to report the cursor at row 1, column 1; it reported row 10, column 10
- Test *removes-margins*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ❌, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ❌, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ❌, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T003948Z-1aff`, primary cold run of a paired acquisition, recorded 2026-12-23T00:39:48Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 29f0a1623760bd5f81983a634a44380942eb5f99310963f83ef44aa3ed318971.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: Readback: screen checksum (DECRQCRA); Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#demo`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins`: Column mode switched on and off in this window. The width stayed at 80 columns. This case checks only the side effects.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/36/36a9e18c951783580ef43c861895b220330646e71c0f49d26355a43380f7a695.png" alt="letter size before the control" width="240"> <img src="../media/da/da9354415a1878efb28ac839755f3091715f490f74f948b7b692d7e54f16cd4c.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. This partial selection cannot establish a pass.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 8 repeats every pixel column of the letters on row 6 twice, with the same height.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140058Z-627d`, primary cold run of a paired acquisition, recorded 2026-12-22T14:00:58Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6282ae11047b2fde0a0e4e97d668cac56659cb25`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e6c81c663411fb9805fc76374d06c75dece32e62f462df6c28f189e8df8c43f.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Row 8 repeats every pixel column of the letters on row 6 twice, with the same height.

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❔ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/64/642f228b9c599e9cd9e6c071af6ba21007ce68482b782875ab24d433ae13d704.png" alt="letter size before the control" width="240"> <img src="../media/38/3807e9db9520ff07979e9250f8cef878f2b94e51927d2bd2e38e1d5edd391045.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. This partial selection cannot establish a pass.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140058Z-627d`, primary cold run of a paired acquisition, recorded 2026-12-22T14:00:58Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6282ae11047b2fde0a0e4e97d668cac56659cb25`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e6c81c663411fb9805fc76374d06c75dece32e62f462df6c28f189e8df8c43f.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down.

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ✅ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![A wide line drawn at normal width again on Contour in an isolated X11 window (test demo)](../media/1f/1fe9caa5c41468ee8167c24cc56f5fac39224fdeeb77077382b750187f749234.png)

Screen measurements for test demo <img src="../media/22/22ebe61a14b60fdfc41b288f7b8fc2a228cfd7d12e04fab71e4b6d414c7f57a5.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/dd/ddfab56a17f3b82d6ad49a74275869ea6d27bba527276f39b100af43d2dc285d.png" alt="the same rows with fresh normal letters below them" width="240">

Screen measurements for test glyph <img src="../media/ef/ef032687fd29055caf0c1cf5617a5f1640a03981e5c5c6c66636f851437b5dbb.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/8a/8af9e2b7df0867494dc7f3165a8f30d657695ef4beb4c3f73e6138166503fc39.png" alt="letter size before the control" width="240"> <img src="../media/ca/caf0dc43aa4dab770d2f8e72a189595bbe4a07f8f12f88518dea3404e8c5ff61.png" alt="the same rows with fresh normal letters below them" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#demo` ✅, `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094837Z-008f`, primary cold run of a paired acquisition, recorded 2026-12-23T09:48:37Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#demo`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ✅ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![An erased wide line drawn at normal width again on Contour in an isolated X11 window (test demo)](../media/40/40d8ccd8096b001cdd996fbfaedbed0a92e174a64c4d60827487e3b3d183ea47.png)

Screen measurements for test demo <img src="../media/9f/9f817f14f14f844cd9b12f122ca4b2f9b3d3c3511ccdf7ff2be65b14ab17e35d.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/03/037f7851381023fb64102a26cd8d7822acf3e177762d2910bc48a4bbea4b7c2d.png" alt="the same rows with fresh normal letters below them" width="240">

Screen measurements for test ed-two <img src="../media/9f/9f817f14f14f844cd9b12f122ca4b2f9b3d3c3511ccdf7ff2be65b14ab17e35d.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/8a/8af9e2b7df0867494dc7f3165a8f30d657695ef4beb4c3f73e6138166503fc39.png" alt="letter size before the control" width="240"> <img src="../media/ca/caf0dc43aa4dab770d2f8e72a189595bbe4a07f8f12f88518dea3404e8c5ff61.png" alt="the same rows with fresh normal letters below them" width="240">

Screen measurements for test ed-zero-from-above <img src="../media/9f/9f817f14f14f844cd9b12f122ca4b2f9b3d3c3511ccdf7ff2be65b14ab17e35d.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/8a/8af9e2b7df0867494dc7f3165a8f30d657695ef4beb4c3f73e6138166503fc39.png" alt="letter size before the control" width="240"> <img src="../media/ca/caf0dc43aa4dab770d2f8e72a189595bbe4a07f8f12f88518dea3404e8c5ff61.png" alt="the same rows with fresh normal letters below them" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#demo` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094837Z-008f`, primary cold run of a paired acquisition, recorded 2026-12-23T09:48:37Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#demo`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Contour in an isolated X11 window (test demo)](../media/ed/ed3b162ed158ef58f32d3cb90a46fe53ecfa2647af259187ded9497b1af799f3.png)

Screen measurements for test home-of-region <img src="../media/29/2912efd7d92689fb2e0241924ddd96b9536cc09a5980f1fc7db6df026f4ee7eb.png" alt="cursor on a space" width="240"> <img src="../media/66/6658bf9fdc1e478a5b2fa5480a6c2af0ce0ada0e931cf74924ae7ec56d3219a9.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/f1/f1cb7ecb63137c8f33d1eff4ec8d5e005fca368ee9a8878168d064f97c97c97c.png" alt="cursor on a space" width="240"> <img src="../media/aa/aaa56b0cd9bef8816d470bf1346d4ba6e4da93ebdd22484de41d79a8aa7999f8.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/05/05882413fb90f0c0cd7b8b1663cc37d215d95ab0090d11a87f4cffad2fef198e.png" alt="cursor on a space" width="240"> <img src="../media/a1/a1d1d02938c4f52f425b67f51029f0bff38c1d4af0f60d0b065429ad9ea80419.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/66/66c850c9ed19edf9b1c6f04c27ec3bab7b84c1dab2ee000305f60968711292b9.png" alt="cursor on a space" width="240"> <img src="../media/76/76e673272708495aa29a5fae84120dfe11dfa0a1a6b7b3e4ad3bb905dad802d3.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/86/8694d5e8d5cf0f0d7ae189fee05dcb4c180cf70f5c9988e8bd370c4537d7b9e1.png" alt="before reading the screen" width="240"> <img src="../media/86/8694d5e8d5cf0f0d7ae189fee05dcb4c180cf70f5c9988e8bd370c4537d7b9e1.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it answered `ESC [ - 3 ; 1 R`
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it answered `ESC [ - 1 ; 4 R`
- Test *demo*: expected the cursor at row 7, column 4; the cursor was at row 3, column 4

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T141719Z-fa43`, primary cold run of a paired acquisition, recorded 2026-12-22T14:17:19Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f07597314a34b1b23bc1ad9060d7a0c5667fcf25`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 150e5fa45c52ccb5d366180aa48302ce24db25429c56ef2593f871d5eaebaf8c.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: A cursor report cannot have a negative row.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: A cursor report cannot have a negative row.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on Contour in an isolated X11 window (test demo)](../media/c8/c8d0295ed783426c438b1cc471d630bf22ce4e8825a20cfd748a1b779e26c309.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 5 ; 1 ; 3 ; 4 ; 7 ; 9 ; 1 8 ; 2 1 ; 2 2 ; 2 9 ; 5 2 ; 3 1 4 c`
- Test *demo*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 5 ; 1 ; 3 ; 4 ; 7 ; 9 ; 1 8 ; 2 1 ; 2 2 ; 2 9 ; 5 2 ; 3 1 4 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110101Z-4d3e`, single session with resets between cases, recorded 2026-12-19T11:01:01Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## ✅ Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on Contour in an isolated X11 window (test demo)](../media/5c/5ca6f83169841f989ce0883e48128834cdf463cc13b11c383706b91a5830a1ed.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` ✅, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` ✅, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` ✅, `dec-vt100/reports/decreqtparm-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110101Z-4d3e`, single session with resets between cases, recorded 2026-12-19T11:01:01Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on Contour in an isolated X11 window (test demo)](../media/af/afb2eef2ea38d21c0aff6e9eef6dcc687d77cafde07b81ceadbd27c7f23f5a9f.png)

Screen measurements for test demo <img src="../media/98/98c7a19a428ce8ddd1fb942431102010c0f60f192213cb7a84b8fe03aaacb550.png" alt="cursor on a space" width="240"> <img src="../media/ad/adb7d901b5f91990ce1011e6f4aebd9946e22d72499782779de062a53a06513e.png" alt="cursor on A" width="240"> <img src="../media/c4/c4b5d8a6486abecede5d1d71655bf22ddfe31ae499cfc1d657cfb5f769980540.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/65/6592bdcde66b8046f78030322cce8148619bc6f1c2d8d1f5b5826a6377e3823d.png" alt="before reading the screen" width="240"> <img src="../media/65/6592bdcde66b8046f78030322cce8148619bc6f1c2d8d1f5b5826a6377e3823d.png" alt="after reading the screen" width="240"> <img src="../media/58/58c9db2098b1880d2890fd4938929cf5c4654b03069e199cb964f7103b46fefd.png" alt="before reading the screen" width="240"> <img src="../media/58/58c9db2098b1880d2890fd4938929cf5c4654b03069e199cb964f7103b46fefd.png" alt="after reading the screen" width="240">

Screen measurements for test origin-mode-set <img src="../media/49/493879b93279d68148c4bfb8746e1b09d0ddd4ff2bd9ede0204ea24141cd1fd6.png" alt="cursor on a space" width="240"> <img src="../media/02/0277afa9e34b88dc9806d0df96726b8f940ebf6c0d13dfa93dbe8d257fb287b4.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T135003Z-d7ba`, primary cold run of a paired acquisition, recorded 2026-12-22T13:50:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c814a99ccebfc04fda54e03222fc5c91d9e0da4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 0e6c81c663411fb9805fc76374d06c75dece32e62f462df6c28f189e8df8c43f.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: Measured on two matching screen images without a cursor report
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
| dec-vt100 | 52.6% (10/19) | 95% (19/20) | 20 | 10 | 9 | 0 | 0 | 1 | 0 | 0 |
| dec-vt100 (own) | 60% (9/15) | 93.8% (15/16) | 16 | 9 | 6 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — (2/3, n<10) | 100% (3/3) | 3 | 2 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/2, n<10) | 100% (2/2) | 2 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T094837Z-008f`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-23T031950Z-4eaf`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-23T003948Z-1aff`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T205746Z-4c65`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T144706Z-e13d`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T141719Z-fa43`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T140058Z-627d`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T135003Z-d7ba`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-20T073207Z-8484`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T110101Z-4d3e`: single session with resets between cases · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
