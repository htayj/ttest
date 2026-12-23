# How WezTerm in an isolated X11 window did against DEC VT100 (strict; AVO optional)

WezTerm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 16 behaviours: 8 pass, 6 fail, 2 unobservable. 4 more were measured only in part and are not counted. Of the unobservable ones: 2 blocked by another check.

<sub>Verification of the rules themselves: 3 verified; 2 verified-provisional; 10 awaiting re-verification; 5 draft.</sub>

<sub>ttest scorecard · terminal `wezterm` 0-unstable-2026-11-08 · standard `dec-vt100`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 16 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). 4 more were measured only in part and are not counted. The remaining 91 have not been run on WezTerm in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set.<br>*Not all required rows were checked.* |
| ❌ fail | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore.<br>*Not all required rows were checked.* |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ❌ fail | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ✅ pass | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows.<br>*Not all required rows were checked.* |
| ✅ pass | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ✅ pass | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |
| ❌ fail | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| ✅ pass | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ✅ pass | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. |
| ✅ pass | [A full reset removes the scrolling region](#dec-vt100-reset-ris-resets-margins-and-origin-mode) | The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on WezTerm in an isolated X11 window (test demo)](../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T065826Z-ec0b`, primary cold run of a paired acquisition, recorded 2026-12-23T06:58:26Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b0f6c1dd98c058c1cfb626bc51655d6d8eed45c67386ea90daed27782191fecc.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on WezTerm in an isolated X11 window (test demo)](../media/4a/4a13c6a4d813f24742b84bc72365cd3fc787cd2752df56c6e88aa47c8557b99d.png)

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

- Run `2026-12-19T213358Z-7582`, single cold capture, recorded 2026-12-19T21:33:58Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 41263250d841d5aac452a8bee37e6efdb41aba81c96b9caa68ee2c1f5fc14861.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: reprobed after DECSCL: level 5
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

- Run `2026-12-19T213358Z-7582`, single cold capture, recorded 2026-12-19T21:33:58Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 41263250d841d5aac452a8bee37e6efdb41aba81c96b9caa68ee2c1f5fc14861.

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

- Run `2026-12-19T213358Z-7582`, single cold capture, recorded 2026-12-19T21:33:58Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 41263250d841d5aac452a8bee37e6efdb41aba81c96b9caa68ee2c1f5fc14861.

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on WezTerm in an isolated X11 window (test demo)](../media/05/05b54eb682d29a1147d378de079f21e4695895e61443bf06cbf06b8e2b3ea87e.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T043218Z-2250`, primary cold run of a paired acquisition, recorded 2026-12-21T04:32:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 837df8921f727a4ccff3248277f98ff79f2d1e2a7be424e74086721e785a8b3f.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ❌ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on WezTerm in an isolated X11 window (test demo)](../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png)

Screen measurements for test col-overflow <img src="../media/d0/d0f6978829c191f841603dc5c311f2b631bc7c40c11b5d6cb486e833fb4f9999.png" alt="right edge after a jump to column 999" width="240"> <img src="../media/28/287fce707f90044bc041b7ceb65cae0ef6975cf360439e51ed4069a3ddaa19f8.png" alt="right edge after writing Z" width="240"> <img src="../media/f4/f4a15be6fcea7d610a945c2263c2ddccecd6ca406840670b65030761557c6672.png" alt="cursor after a direct jump to column 80" width="240"> <img src="../media/5d/5ddaa0f0444777c4f667487be3c303c661e0dbf2176c303a8512d2daa2e07df8.png" alt="last visible cell compared with the Y and Z on row 8" width="240">

Screen measurements for test both-overflow <img src="../media/cf/cf48fd2d1a6dc8acd91dcf3df7c042120329fceec9e88e0e39ada27a18bfdf8d.png" alt="right edge after a jump to column 999" width="240"> <img src="../media/4e/4e113d8df1af2f5380321ce1198885c3fbe2848d9a6189a4456563fd11bb7294.png" alt="right edge after writing Z" width="240"> <img src="../media/0e/0e225392a544d234b28de5daaff5fb3d94897cd48c25b5cfcd58faf439a9bcfe.png" alt="cursor after a direct jump to column 80" width="240"> <img src="../media/2f/2f8073bf55cf2309a21eedefe74cbf60ed1788cfab4868766db43c85b5e32a46.png" alt="last visible cell compared with the Y and Z on row 8" width="240">

**What went wrong**

- Test *col-overflow*: expected the terminal to report the cursor at row 1, column 80; it reported row 1, column 81
- Test *both-overflow*: expected the terminal to report the cursor at row 24, column 80; it reported row 24, column 81
- Test *demo*: expected the cell at row 1, column 80 to hold “R”; the cell at row 1, column 80 held an empty cell; expected the cell at row 24, column 80 to hold “C”; the cell at row 24, column 80 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ❌, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ❌, `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T065826Z-ec0b`, primary cold run of a paired acquisition, recorded 2026-12-23T06:58:26Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b0f6c1dd98c058c1cfb626bc51655d6d8eed45c67386ea90daed27782191fecc.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#col-overflow`: After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ✅ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/0b/0b2fa21f42a7d20ff660e224d20df8d9533663a18fbdc1a016231883201b236b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T204618Z-abb9`, primary cold run of a paired acquisition, recorded 2026-12-22T20:46:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bad3a1371d3d8f35fecc7433e94af2d6b577b4d1`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7a17e90e1f82e474ead089906cbd02f42764022163c030dd678061041c1eb9ab.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on WezTerm in an isolated X11 window (test demo)](../media/dd/ddb5fff60dfe29b4b3b2895b694876adc8bd446cc6e23d1927c85c312bbbecd8.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T043218Z-2250`, primary cold run of a paired acquisition, recorded 2026-12-21T04:32:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 837df8921f727a4ccff3248277f98ff79f2d1e2a7be424e74086721e785a8b3f.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

Screen measurements for test decswl-restores <img src="../media/f8/f8aaff7ee572b00c7f5ae4900cb10ad88fdd87f6e3ad8918e7bf8d945d0a757b.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/17/174bd811ecc5bdf859d671b04925a4eed3fd47f6844bd671369c471f27d64ade.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/d0/d0f6978829c191f841603dc5c311f2b631bc7c40c11b5d6cb486e833fb4f9999.png" alt="right edge after a jump to column 999" width="240"> <img src="../media/28/287fce707f90044bc041b7ceb65cae0ef6975cf360439e51ed4069a3ddaa19f8.png" alt="right edge after writing Z" width="240"> <img src="../media/63/634135c2aa7fdb0caca1259eb8b12c174239bf1d9ff74b1bb3bbfdf1295a15ff.png" alt="cursor after a direct jump to column 80" width="240"> <img src="../media/0d/0d5a2ef8ab3cb36120b7099804276e310451a0b217bfc0730f8302d9edc53c29.png" alt="last visible cell compared with the Y and Z on row 8" width="240">

![Double-width lines hold half as many characters on WezTerm in an isolated X11 window (test demo)](../media/91/91dbe1ec664f60078ea31c37a4ed946f7c89735717a30e830a82a41858e1fe42.png)

**What went wrong**

- Test *decswl-restores*: expected the terminal to report the cursor at row 5, column 80; it reported row 5, column 81
- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ❌, `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T065826Z-ec0b`, primary cold run of a paired acquisition, recorded 2026-12-23T06:58:26Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b0f6c1dd98c058c1cfb626bc51655d6d8eed45c67386ea90daed27782191fecc.
- Note from test `dec-vt100/lines/decdwl-halves-line-width#decswl-restores`: The line grew to double width and returned to single width. After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ❌ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

![Clearing the screen makes wide lines normal again on WezTerm in an isolated X11 window (test demo)](../media/3f/3ff5b195770c4637ba97727cd00949349350e4d4f6d5b9364b9528435ac446f8.png)

Screen measurements for test ed-two <img src="../media/f8/f8aaff7ee572b00c7f5ae4900cb10ad88fdd87f6e3ad8918e7bf8d945d0a757b.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/17/174bd811ecc5bdf859d671b04925a4eed3fd47f6844bd671369c471f27d64ade.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/d0/d0f6978829c191f841603dc5c311f2b631bc7c40c11b5d6cb486e833fb4f9999.png" alt="right edge after a jump to column 999" width="240"> <img src="../media/28/287fce707f90044bc041b7ceb65cae0ef6975cf360439e51ed4069a3ddaa19f8.png" alt="right edge after writing Z" width="240"> <img src="../media/63/634135c2aa7fdb0caca1259eb8b12c174239bf1d9ff74b1bb3bbfdf1295a15ff.png" alt="cursor after a direct jump to column 80" width="240"> <img src="../media/0d/0d5a2ef8ab3cb36120b7099804276e310451a0b217bfc0730f8302d9edc53c29.png" alt="last visible cell compared with the Y and Z on row 8" width="240">

Screen measurements for test ed-zero-from-above <img src="../media/f8/f8aaff7ee572b00c7f5ae4900cb10ad88fdd87f6e3ad8918e7bf8d945d0a757b.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/17/174bd811ecc5bdf859d671b04925a4eed3fd47f6844bd671369c471f27d64ade.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/d0/d0f6978829c191f841603dc5c311f2b631bc7c40c11b5d6cb486e833fb4f9999.png" alt="right edge after a jump to column 999" width="240"> <img src="../media/28/287fce707f90044bc041b7ceb65cae0ef6975cf360439e51ed4069a3ddaa19f8.png" alt="right edge after writing Z" width="240"> <img src="../media/63/634135c2aa7fdb0caca1259eb8b12c174239bf1d9ff74b1bb3bbfdf1295a15ff.png" alt="cursor after a direct jump to column 80" width="240"> <img src="../media/0d/0d5a2ef8ab3cb36120b7099804276e310451a0b217bfc0730f8302d9edc53c29.png" alt="last visible cell compared with the Y and Z on row 8" width="240">

Screen measurements for test demo <img src="../media/f8/f8aaff7ee572b00c7f5ae4900cb10ad88fdd87f6e3ad8918e7bf8d945d0a757b.png" alt="one cursor cell before changing the line width" width="240"> <img src="../media/17/174bd811ecc5bdf859d671b04925a4eed3fd47f6844bd671369c471f27d64ade.png" alt="two cursor cells before erasing the line" width="240"> <img src="../media/2d/2daa7c8e9b8cde83ae9703e213d821fb7c0e324331f62c8cb47549ee7ae34982.png" alt="right edge after a jump to column 999" width="240"> <img src="../media/3f/3ff5b195770c4637ba97727cd00949349350e4d4f6d5b9364b9528435ac446f8.png" alt="right edge after writing Z" width="240"> <img src="../media/48/48e69b4d5109c904db9fe79b834c1c96660d28f2445019f55c03e948e048b236.png" alt="cursor after a direct jump to column 80" width="240"> <img src="../media/cb/cbbafc2ed3181dfbcb1c9ea8e5b2cecd5219a1e48042583dec065b65cb281817.png" alt="last visible cell compared with the Y and Z on row 8" width="240">

**What went wrong**

- Test *ed-two*: expected the terminal to report the cursor at row 5, column 80; it reported row 5, column 81
- Test *ed-zero-from-above*: expected the terminal to report the cursor at row 5, column 80; it reported row 5, column 81
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 5, column 81

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ❌, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ❌, `dec-vt100/lines/erase-restores-single-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T065826Z-ec0b`, primary cold run of a paired acquisition, recorded 2026-12-23T06:58:26Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b0f6c1dd98c058c1cfb626bc51655d6d8eed45c67386ea90daed27782191fecc.
- Note from test `dec-vt100/lines/erase-restores-single-width#ed-two`: The line grew to double width and returned to single width. After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.
- Note from test `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above`: The line grew to double width and returned to single width. After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.
- Note from test `dec-vt100/lines/erase-restores-single-width#demo`: The line grew to double width and returned to single width. After the jump to column 999 the terminal reported column 80. It put Z in column 81, outside the screen. A direct jump to column 80 put Y in the last visible cell.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on WezTerm in an isolated X11 window (test demo)](../media/9f/9f6e34808c22fa57697ad49e62a0db3d7196c9ec366095944db710e834bc8c43.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T005539Z-bb85`, primary cold run of a paired acquisition, recorded 2026-12-23T00:55:39Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 3765ff46459d2aa5bd66c40c0f5d53c3dc57080239ce7b7d156602d00e0bd702.
- Note from test `dec-vt100/modes/deccolm-selects-column-count#set-gives-132`: The cursor report and tty both measured 80 columns in this window. The separate test of writing at the right edge failed.
- Note from test `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80`: The cursor report and tty both measured 80 columns in this window. The separate test of writing at the right edge failed.
- Note from test `dec-vt100/modes/deccolm-selects-column-count#demo`: The cursor report and tty both measured 80 columns in this window. The separate test of writing at the right edge failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ✅ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on WezTerm in an isolated X11 window (test demo)](../media/20/209f305371f99d9d61df7ec22fe82bdb108e2ee8addb45c93c34ecb4fe6ff14f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T005539Z-bb85`, primary cold run of a paired acquisition, recorded 2026-12-23T00:55:39Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 3765ff46459d2aa5bd66c40c0f5d53c3dc57080239ce7b7d156602d00e0bd702.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#demo`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins`: A separate column request moved the cursor from row 9, column 13 to the top left. The width stayed at 80 columns. This case checks only the side effects.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/68/6848a0b9e4b51cf281d183b0859942573418bd1cdf051bd0f9c26eed970c2b61.png" alt="letter size before the control" width="240"> <img src="../media/09/09381c2004b382af0a8edc625978b4a77560ae026294d752470b1ca3c4c9cd26.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. This partial selection cannot establish a pass.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Each letter on row 8 starts at its original distance from the left of its cell. Its pixels match row 6 exactly at twice the width.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094518Z-91c7`, primary cold run of a paired acquisition, recorded 2026-12-23T09:45:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment e8357b7d5f38f0863a02d00febe43d6f59cce7066b32bb69023f473775ab4446.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Each letter on row 8 starts at its original distance from the left of its cell. Its pixels match row 6 exactly at twice the width.

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❔ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/d2/d259a74a8d903bddcf2a5972de29b5dde1eadf95f62b0e5c87fee6d206eb5626.png" alt="letter size before the control" width="240"> <img src="../media/3f/3fb93e22209596ab44fb2fed51890426c2f2fb0724803ed9677873f0ec796043.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. This partial selection cannot establish a pass.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Each letter across rows 8 and 9 keeps its original left margin. Its pixels match row 6 exactly at twice the width and height.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094518Z-91c7`, primary cold run of a paired acquisition, recorded 2026-12-23T09:45:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment e8357b7d5f38f0863a02d00febe43d6f59cce7066b32bb69023f473775ab4446.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Each letter across rows 8 and 9 keeps its original left margin. Its pixels match row 6 exactly at twice the width and height.

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ✅ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

Screen measurements for test glyph <img src="../media/91/91ad7f0a798b8c16f8d64d9f0e25e4c085e4c0eaa24a4df747c0a93ad80b9d83.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/b0/b0cdbc13af79dc16b9c284148854376682b1f089f81e1e44996c4144d1cf5ad7.png" alt="letter size before the control" width="240"> <img src="../media/48/48bac97fd0d58916be59c266b5762aff3f2892aadd5f6bd7c30bba64a771006a.png" alt="the same rows with fresh normal letters below them" width="240">

![A wide line drawn at normal width again on WezTerm in an isolated X11 window (test demo)](../media/1f/1fe9caa5c41468ee8167c24cc56f5fac39224fdeeb77077382b750187f749234.png)

Screen measurements for test demo <img src="../media/70/7046277cb29d8a06bb5125bd532c6d64d831daba60e6de3ce84d0ccd0ac3e372.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/dd/ddfab56a17f3b82d6ad49a74275869ea6d27bba527276f39b100af43d2dc285d.png" alt="the same rows with fresh normal letters below them" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ✅, `dec-vt100/rendering/decswl-draws-single-width-again#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094246Z-29c5`, primary cold run of a paired acquisition, recorded 2026-12-23T09:42:46Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b0f6c1dd98c058c1cfb626bc51655d6d8eed45c67386ea90daed27782191fecc.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#demo`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ✅ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

Screen measurements for test ed-two <img src="../media/92/92321f15331c783fabd712b4fc9254cdf562c40d4f4ba5763cb91b02c1c04119.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/b0/b0cdbc13af79dc16b9c284148854376682b1f089f81e1e44996c4144d1cf5ad7.png" alt="letter size before the control" width="240"> <img src="../media/48/48bac97fd0d58916be59c266b5762aff3f2892aadd5f6bd7c30bba64a771006a.png" alt="the same rows with fresh normal letters below them" width="240">

Screen measurements for test ed-zero-from-above <img src="../media/92/92321f15331c783fabd712b4fc9254cdf562c40d4f4ba5763cb91b02c1c04119.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/b0/b0cdbc13af79dc16b9c284148854376682b1f089f81e1e44996c4144d1cf5ad7.png" alt="letter size before the control" width="240"> <img src="../media/48/48bac97fd0d58916be59c266b5762aff3f2892aadd5f6bd7c30bba64a771006a.png" alt="the same rows with fresh normal letters below them" width="240">

![An erased wide line drawn at normal width again on WezTerm in an isolated X11 window (test demo)](../media/40/40d8ccd8096b001cdd996fbfaedbed0a92e174a64c4d60827487e3b3d183ea47.png)

Screen measurements for test demo <img src="../media/d0/d0416478f86dac28c658d32f49c47a968caa7c5eb6f664d75856d6757ea28a8f.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/03/037f7851381023fb64102a26cd8d7822acf3e177762d2910bc48a4bbea4b7c2d.png" alt="the same rows with fresh normal letters below them" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ✅, `dec-vt100/rendering/erase-draws-single-width-again#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094246Z-29c5`, primary cold run of a paired acquisition, recorded 2026-12-23T09:42:46Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b0f6c1dd98c058c1cfb626bc51655d6d8eed45c67386ea90daed27782191fecc.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#demo`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on WezTerm in an isolated X11 window (test demo)](../media/5b/5ba473db1292f33fae30e610a02c3fa501ff27b07c64f7ea49030b8f6562f914.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 5 ; 4 ; 6 ; 1 8 ; 2 2 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 5 ; 4 ; 6 ; 1 8 ; 2 2 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113501Z-c503`, single session with resets between cases, recorded 2026-12-19T11:35:01Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 39bd87a7e4bd49e233854ee5cb3df3f4db83142483568c39cd8a7325ee993902.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## ✅ Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on WezTerm in an isolated X11 window (test demo)](../media/77/77e1a9349052e2dd32d2da57c8e040f92f817ccc37db85453af850a5a23c6dd7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` ✅, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` ✅, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` ✅, `dec-vt100/reports/decreqtparm-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113501Z-c503`, single session with resets between cases, recorded 2026-12-19T11:35:01Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 39bd87a7e4bd49e233854ee5cb3df3f4db83142483568c39cd8a7325ee993902.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ✅ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![How long a full reset keeps the terminal from answering on WezTerm in an isolated X11 window (test demo)](../media/d6/d65cf4d1ba2fdf623e71fb8793e3181cb8397aaa36e808574382c94eaf2eeee4.png)

Screen measurements for test delayed <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/7f/7fd4c6831cbb9bdb015cf4492ac2195f138d17ae994d44127087457616640ca2.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

Screen measurements for test delayed-control <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/1a/1a3e2412a521f264a5948df7bad7d1637f81e7763fa4abb3ee6a613fd50d1f7a.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

Screen measurements for test demo <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/ce/cedd7bbcf294becbc906b2505076956c968c03b35f317383806e853d717c38df.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240"> <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/a4/a4f351b6d3cd8b95955471485b8040396650eeaaf86ffc41b56e00972598d00f.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

Screen measurements for test immediate <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/7f/7fd4c6831cbb9bdb015cf4492ac2195f138d17ae994d44127087457616640ca2.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

Screen measurements for test immediate-control <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/1a/1a3e2412a521f264a5948df7bad7d1637f81e7763fa4abb3ee6a613fd50d1f7a.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#immediate-control` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T204618Z-abb9`, primary cold run of a paired acquisition, recorded 2026-12-22T20:46:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bad3a1371d3d8f35fecc7433e94af2d6b577b4d1`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7a17e90e1f82e474ead089906cbd02f42764022163c030dd678061041c1eb9ab.
- Note from test `dec-vt100/reset/ris-reply-timing#delayed`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Note from test `dec-vt100/reset/ris-reply-timing#delayed-control`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Note from test `dec-vt100/reset/ris-reply-timing#demo`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Note from test `dec-vt100/reset/ris-reply-timing#immediate`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Note from test `dec-vt100/reset/ris-reply-timing#immediate-control`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![A full reset removes the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/f5/f5f6c7dfade991c2cbe70c87a7692504084990c3ab7fce8afdb6cf765001c7d1.png)

Screen measurements for test demo <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/3f/3f7c83dca65ddec0ca0a45b0bdbf1b5b9f403a2b4945858b1adc3f5435a7b61c.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240"> <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/3f/3fffaac9fb83deb3793b521a716ac3f60bd36661afb7c3c1dbafbd03941ad852.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

Screen measurements for test homes-and-clears <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/b7/b7870758b9aa6652e0bdbea65b5cbb5fdda968bb5777282d91c5ea60c0a3a45c.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

Screen measurements for test margins-and-origin <img src="../media/c7/c7fc46a2e1ce938f9ef60887de0e4867a3a6e7965c0861d8aeafd592380c79fa.png" alt="reference X and cursor on a blank cell" width="240"> <img src="../media/06/06a18987febbc785be452ef37cf252cd15b90d9eac984514fd40577b8d9c985b.png" alt="X at each position needed by the case" width="240"> <img src="../media/54/54b8f88c8de1bdcf76b963963619131a1d896f9e53fad5970bf04401f7dddc08.png" alt="markers cleared and cursor back at home" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T204618Z-abb9`, primary cold run of a paired acquisition, recorded 2026-12-22T20:46:18Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bad3a1371d3d8f35fecc7433e94af2d6b577b4d1`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7a17e90e1f82e474ead089906cbd02f42764022163c030dd678061041c1eb9ab.
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin`: Screen markers confirmed the cursor movements used by this case. The separate column overflow example failed.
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
| dec-vt100 | 57.1% (8/14) | 87.5% (14/16) | 16 | 8 | 6 | 0 | 0 | 2 | 0 | 0 |
| dec-vt100 (own) | 58.3% (7/12) | 100% (12/12) | 12 | 7 | 5 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (0/1, n<10) | 33.3% (1/3) | 3 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |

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

- Run `2026-12-23T094518Z-91c7`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-23T094246Z-29c5`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-23T065826Z-ec0b`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-23T005539Z-bb85`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-22T204618Z-abb9`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-21T043218Z-2250`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-19T213358Z-7582`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-19T113501Z-c503`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
