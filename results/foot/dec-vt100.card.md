# How foot on an isolated Wayland display did against DEC VT100 (strict; AVO optional)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results counted 21 behaviours: 4 pass, 8 fail, 1 unsupported, 8 unobservable. 5 more were measured only in part and are not counted. Of the unobservable ones: 6 blocked by another check, 2 not checked yet.

<sub>Verification of the rules themselves: 4 verified; 4 verified-provisional; 13 awaiting re-verification; 5 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `dec-vt100`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 21 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). 5 more were measured only in part and are not counted. The remaining 85 have not been run on foot on an isolated Wayland display for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set.<br>*Not all required rows were checked.* |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ❌ fail | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ❌ fail | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ⏸️ blocked by another check | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | Not scored: they rely on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore.<br>*Not all required rows were checked.* |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ⏸️ blocked by another check | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | Not scored: it relies on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ⏸️ blocked by another check | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Not scored: it relies on [“Switching between 80 and 132 columns”](#dec-vt100-modes-deccolm-selects-column-count), which came out fail on this terminal. |
| ❌ fail | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ❌ fail | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ❔ not checked yet | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it.<br>*The picture has not been compared with an approved picture for this terminal. The final picture cannot show whether the row was double width before the request to restore normal width.* |
| ❔ not checked yet | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it.<br>*The picture has not been compared with an approved picture for this terminal. The final picture cannot show whether the row was double width before the request to restore normal width.* |
| ❌ fail | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| 🚫 unsupported | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ✅ pass | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks.<br>*Not all required rows were checked.* |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on foot on an isolated Wayland display (test demo)](../media/91/91ee0b4974dbd29be9b98fbd303352d73d5669d96c247301deb957ae35df3592.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T024301Z-9402`, primary cold run of a paired acquisition, recorded 2026-12-23T02:43:01Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `200bc2883bb6e67b5956b2560a6f9209638bf321`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 2188b47211124f9a43b77d872d11e710f357f19c95167ca6c7317e34cdbccfa6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on foot on an isolated Wayland display (test demo)](../media/8f/8f2e412e42439b20e59d49dcbc30f68a5e0319f8aa0fa75bfd3dff1aedc074d4.png)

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

- Run `2026-12-19T200116Z-2ca4`, single cold capture, recorded 2026-12-19T20:01:16Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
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

- Run `2026-12-19T200116Z-2ca4`, single cold capture, recorded 2026-12-19T20:01:16Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.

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

- Run `2026-12-19T200116Z-2ca4`, single cold capture, recorded 2026-12-19T20:01:16Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on foot on an isolated Wayland display (test demo)](../media/e0/e07ad5c37cf9ba191d33c4aa6afae97f74c4eb6d0a2d9c0adf4089cd4735244c.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T225439Z-bdc1`, single cold capture, recorded 2026-12-20T22:54:39Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on foot on an isolated Wayland display (test demo)](../media/fa/fa25919255f329a581aa8db7b07823fc1fea02a377608f0ff196dee6079db0f5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004134Z-6279`, primary cold run of a paired acquisition, recorded 2026-12-23T00:41:34Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment a021c736686f5247ce811323f7064867e3d35a153ee57f4d75e6846ef92002fa.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ❌ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on foot on an isolated Wayland display (test demo)](../media/7f/7fa4f3dbcb5bb74393d9794383884c03899ebbb2f5f0aaa5052f6eebc354eef3.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 5, column 7; it reported row 1, column 7
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 1, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ❌, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T214756Z-e951`, primary cold run of a paired acquisition, recorded 2026-12-22T21:47:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9a3a6b03a8acc78b3b12a78ef723945178606af0`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 748c87c00a8565df16bc8c8339e027c06df56346812cf5d6881beed89947bbc9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ❌ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on foot on an isolated Wayland display (test demo)](../media/7b/7b50a965972e0e9b3e336acd3b45b2730fad43a8320bb86458eb1165e1316914.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 10, column 7; it reported row 16, column 7
- Test *demo*: expected the terminal to report the cursor at row 14, column 10; it reported row 24, column 10

2 behaviours on this card rely on this one and were not scored: [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ❌, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210623Z-f97f`, primary cold run of a paired acquisition, recorded 2026-12-22T21:06:23Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 2e7f8b14903ae9fa0c938886593517832a18dbf800d8f9e8a7afbcdd30b4a0f4.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❔ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on foot on an isolated Wayland display (test demo)](../media/3d/3d8061ddb626e56ce717eacbab415ea68a112b945d780b08135f1bf30d20ae46.gif)

*Change seen during 4.0 seconds (target region).*

3 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on foot on an isolated Wayland display (test demo)](../media/60/60dadafe352de7be1f5a40ac5c4a0d99de60681fd32551121cbd7291705702c1.png)

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T225439Z-bdc1`, single cold capture, recorded 2026-12-20T22:54:39Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on foot on an isolated Wayland display (test demo)](../media/e0/e0f412032faa2648cc71c13eaab9d739ace6d5a1ae4c2cef9c09f9c2d14c561a.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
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

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on foot on an isolated Wayland display (test demo)](../media/bc/bcca292bb0e7234ef3c3dd7fc0571e63b86078deef8a35dd008525d04eccb94a.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

One behaviour on this card relies on this one and was not scored: [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004134Z-6279`, primary cold run of a paired acquisition, recorded 2026-12-23T00:41:34Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment a021c736686f5247ce811323f7064867e3d35a153ee57f4d75e6846ef92002fa.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ⏸️ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Switching between 80 and 132 columns”](#dec-vt100-modes-deccolm-selects-column-count), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T004134Z-6279`, primary cold run of a paired acquisition, recorded 2026-12-23T00:41:34Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment a021c736686f5247ce811323f7064867e3d35a153ee57f4d75e6846ef92002fa.

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❌ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/01/01a97b523fcc1db9cb0fdb53990147047d3bd214fc84fc0e3858e676c711229b.png" alt="letter size before the control" width="240"> <img src="../media/85/858cf74da29f680eb2d0e519d98d8d8c7d3265bac0dc0c4196b66f94a1c92ffb.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140115Z-f319`, primary cold run of a paired acquisition, recorded 2026-12-22T14:01:15Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6282ae11047b2fde0a0e4e97d668cac56659cb25`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1fbe743d7751c0efc39d1b9c80e3fbfde53db4f9162e70101b8f2032794c1df.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❌ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/f8/f8015c9d238b348ff5d44e48eb73a4ebc719e91b3065a0c0b43a0a8aa7eaf1c5.png" alt="letter size before the control" width="240"> <img src="../media/1a/1a0fe75d0bcbf7c0b4e39ae39fd67cdfc9870bc15e7cbc70edac5d26408f3105.png" alt="the same rows with fresh normal letters below them" width="240">

2 required cases still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *glyph*: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T140115Z-f319`, primary cold run of a paired acquisition, recorded 2026-12-22T14:01:15Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6282ae11047b2fde0a0e4e97d668cac56659cb25`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1fbe743d7751c0efc39d1b9c80e3fbfde53db4f9162e70101b8f2032794c1df.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ❔ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

*No screenshot was captured for this behaviour in this run.*

![A wide line drawn at normal width again on foot on an isolated Wayland display (test demo)](../media/cd/cd2ed70c7d28c37746fb99b44a249a45fd294b0b7a235baaf9a86b813de1c6a6.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *glyph*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ❔, `dec-vt100/rendering/decswl-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ❔ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

*No screenshot was captured for this behaviour in this run.*

![An erased wide line drawn at normal width again on foot on an isolated Wayland display (test demo)](../media/d0/d054a77efeced82ce21f6b24859b44d59e5c0208c72dd940fb2426e764d99ab0.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ed-two*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *ed-zero-from-above*: This run calibrated the size comparison only for eight UTF-8 xterm configurations. This terminal was outside that group.
- Test *demo*: The final picture cannot show whether the row was double width before the request to restore normal width.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ❔, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ❔, `dec-vt100/rendering/erase-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on foot on an isolated Wayland display (test demo)](../media/f8/f8075cd24a928829472aa29eca390883d70de6febdbc78267eeb04b02ed0d715.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 2 ; 4 ; 2 2 ; 2 8 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 1 ; (0 or 2) c`; it answered `ESC [ ? 6 2 ; 4 ; 2 2 ; 2 8 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## 🚫 Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on foot on an isolated Wayland display (test demo)](../media/c2/c2a3ec1fcaf5aff61ba670c302e417523b4b15a91bc2adeba2449005d990142f.png)

**What went wrong**

- Test *unsolicited-allowed*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *no-parameter*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *on-request-only*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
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

![How long a full reset keeps the terminal from answering on foot on an isolated Wayland display (test demo)](../media/4c/4c335c4f412afdfb7c353c2077e7de1317d52330afb6075ef67f2d79c900e2eb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#immediate-control` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T214756Z-e951`, primary cold run of a paired acquisition, recorded 2026-12-22T21:47:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9a3a6b03a8acc78b3b12a78ef723945178606af0`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 748c87c00a8565df16bc8c8339e027c06df56346812cf5d6881beed89947bbc9.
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

![Setting a scrolling region sends the cursor home on foot on an isolated Wayland display (test demo)](../media/37/37ba001225e91af4cc197e8c5922e16605e15cf82057835986ffe6d10bf8b8da.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210623Z-f97f`, primary cold run of a paired acquisition, recorded 2026-12-22T21:06:23Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 2e7f8b14903ae9fa0c938886593517832a18dbf800d8f9e8a7afbcdd30b4a0f4.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ⏸️ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on foot on an isolated Wayland display (test demo)](../media/c9/c9d4d86c4f712205a0cf289a58beba97a3748300ea7d3c87a06e08bc71c83f42.png)

**Why this could not be scored**

It depends on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T210623Z-f97f`, primary cold run of a paired acquisition, recorded 2026-12-22T21:06:23Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 2e7f8b14903ae9fa0c938886593517832a18dbf800d8f9e8a7afbcdd30b4a0f4.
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

- Run `2026-12-22T210623Z-f97f`, primary cold run of a paired acquisition, recorded 2026-12-22T21:06:23Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2db932e5a2364b7a42d4cfb1bd9be3a9ca4f77e1`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 2e7f8b14903ae9fa0c938886593517832a18dbf800d8f9e8a7afbcdd30b4a0f4.
- Note from test `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters`: Cursor jumps in origin mode showed six rows without the empty margin command and all 24 rows with it. The separate cursor-down test failed.

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❔ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on foot on an isolated Wayland display (test demo)](../media/0b/0b0ab90dc86744a51d85df547dfc204e77dbc68c2ddad895023932bf468919d3.gif)

*No change seen during 4.0 seconds (target region).*

2 required cases still lack a current result. This partial selection cannot establish a pass.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110552Z-99fe`, single session with resets between cases, recorded 2026-12-19T11:05:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test ed)](../media/de/de078f2aaaf3acde41901180e67de7834bb11131cd843da896c91a162dbea11d.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test ed)](../media/91/91ce29551a4807088741f2ea40ec15199e8ffb314fc070e922042643607c6564.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test ed)](../media/a9/a997139bd689500a0e219719845db3b1ae208284e4ffbbd334d26c646f470df0.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test ed)](../media/de/de078f2aaaf3acde41901180e67de7834bb11131cd843da896c91a162dbea11d.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test el)](../media/de/de078f2aaaf3acde41901180e67de7834bb11131cd843da896c91a162dbea11d.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test el)](../media/97/972bbbf0445e8db3c18640727a8350b1b3e58d6ed1f450abb25409d2d0d5c5e9.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test el)](../media/11/11f1841380f1795b9a47c920dfe1b5eede164d6b4fdbf5d38381d4dde4f2b970.png)

![Erasing leaves plain blanks, whatever the style on foot on an isolated Wayland display (test el)](../media/de/de078f2aaaf3acde41901180e67de7834bb11131cd843da896c91a162dbea11d.png)

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T024301Z-9402`, primary cold run of a paired acquisition, recorded 2026-12-23T02:43:01Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `200bc2883bb6e67b5956b2560a6f9209638bf321`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 2188b47211124f9a43b77d872d11e710f357f19c95167ca6c7317e34cdbccfa6.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen grid attributes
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
| dec-vt100 | 30.8% (4/13) | 61.9% (13/21) | 21 | 4 | 8 | 0 | 1 | 8 | 0 | 0 |
| dec-vt100 (own) | 27.3% (3/11) | 64.7% (11/17) | 17 | 3 | 7 | 0 | 1 | 6 | 0 | 0 |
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

- Run `2026-12-23T024301Z-9402`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-23T004134Z-6279`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-22T214756Z-e951`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-22T210623Z-f97f`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-22T140115Z-f319`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-20T225439Z-bdc1`: single cold capture · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-20T012108Z-5cdb`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-19T200116Z-2ca4`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-19T110552Z-99fe`: single session with resets between cases · no level limit · 9 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
