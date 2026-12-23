# How foot on an isolated Wayland display did against DEC VT420 (DEC Level 4)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results recorded outcomes for 51 behaviours: 18 pass, 20 fail, 5 unsupported, 6 unobservable, 2 not-applicable. Of the unobservable ones: 5 blocked by another check, 1 not checked yet.

<sub>Verification of the rules themselves: 3 verified; 8 verified-provisional; 37 awaiting re-verification; 3 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `dec-vt420`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 51 of the 221 behaviours in [DEC VT420 (DEC Level 4)](../../library/README.md#dec-vt420) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 170 have not been run on foot on an isolated Wayland display for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ✅ pass | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT420](#dec-vt100-reports-da1-vt100-parameters) | A VT420 answers a device-identification question with 64, followed by numbers for its optional features. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ✅ pass | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ❌ fail | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ⏸️ blocked by another check | [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells) | Not scored: it relies on [“Selective erase of the screen spares protected text”](#dec-vt220-erase-decsed-skips-protected-cells), which came out fail on this terminal. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [An older operating mode does not change the VT420's identity](#dec-vt320-level-da1-keeps-level-three-after-decscl), [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| 🚫 unsupported | [Asking for a checksum of part of the screen](#dec-vt420-checksum-decrqcra-echoes-request-id) | A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. |
| 🚫 unsupported | [The same text gives the same checksum](#dec-vt420-checksum-decrqcra-same-text-same-sum) | A checksum is only useful if the same screen contents always give the same number. |
| 🚫 unsupported | [A single changed letter changes the checksum](#dec-vt420-checksum-decrqcra-one-cell-changes-sum) | A checksum is only useful if it notices changes. |
| ❌ fail | [Inserting blank columns](#dec-vt420-edit-decic-inserts-columns) | A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. |
| ❌ fail | [Deleting columns](#dec-vt420-edit-decdc-deletes-columns) | A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. |
| ❌ fail | [Setting the page width to 80 or 132 columns without clearing the screen](#dec-vt420-geometry-decscpp-selects-132-columns) | A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. |
| ❌ fail | [Making the page taller](#dec-vt420-geometry-decslpp-sets-lines-per-page) | A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. |
| ❌ fail | [Backarrow can send Backspace or Delete](#dec-vt420-keyboard-decbkm-selects-backarrow-byte) | The demo taps Backspace twice. |
| ✅ pass | [Side margins only work after they are switched on](#dec-vt420-margins-declrmm-gates-left-right-margins) | A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. |
| ❌ fail | [Setting the left and right margins](#dec-vt420-margins-decslrm-sets-left-and-right-margins) | Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. |
| ❌ fail | [Setting side margins sends the cursor home](#dec-vt420-margins-decslrm-homes-cursor) | When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. |
| ❌ fail | [Impossible side margins are ignored](#dec-vt420-margins-decslrm-ignores-invalid-margins) | If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. |
| ❌ fail | [With origin mode, rows and columns count from the margins](#dec-vt420-margins-cup-honours-left-right-margins) | In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. |
| ❌ fail | [Text wraps at the right margin, back to the left margin](#dec-vt420-margins-decawm-wraps-at-right-margin) | With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. |
| ❌ fail | [Carriage return goes back to the left margin](#dec-vt420-margins-cr-returns-to-left-margin) | A carriage return sends the cursor back to the start of the line. |
| ❌ fail | [Scrolling stays inside the margin box](#dec-vt420-margins-ind-scrolls-only-margin-box) | When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. |
| ❌ fail | [Inserting and deleting characters stays inside the side margins](#dec-vt420-margins-ich-dch-stay-inside-margins) | When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. |
| ❌ fail | [Inserting and deleting lines stays inside the side margins](#dec-vt420-margins-il-dl-stay-inside-margins) | When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. |
| ➖ not-applicable | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page) | A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. |
| ➖ not-applicable | [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | A VT420 keeps several pages of text in its memory. |
| ✅ pass | [Copying a block of text to another place](#dec-vt420-rectangles-deccra-copies-rectangle) | A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. |
| ✅ pass | [Filling a block of the screen with one character](#dec-vt420-rectangles-decfra-fills-rectangle) | A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character. |
| ✅ pass | [Erasing a block of the screen](#dec-vt420-rectangles-decera-erases-rectangle) | A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. |
| ❔ not checked yet | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again.<br>*The screen copy shows a space. Comparing pictures cannot tell whether that blank cell also carries bold or blinking text attributes.* |
| ✅ pass (animation not verified) | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ❌ fail | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |
| 🚫 unsupported | [Asking how much of the page is on view](#dec-vt420-reports-decrqde-reports-displayed-extent) | A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. |
| ⏸️ blocked by another check | [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen) | Not scored: it relies on [“Asking how much of the page is on view”](#dec-vt420-reports-decrqde-reports-displayed-extent), which came out unsupported on this terminal. |
| 🚫 unsupported | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| ✅ pass | [Asking for the terminal's unit number](#dec-vt420-reports-da3-reports-unit-id) | Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. |
| ❌ fail | [Stepping right, or scrolling sideways at the right margin](#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window. |
| ❌ fail | [Stepping left, or scrolling sideways at the left margin](#dec-vt420-scroll-decbi-scrolls-right-at-left-margin) | This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on foot on an isolated Wayland display (test demo)](../media/f0/f04154634198331e4bf63b0c2e89a5f4fafc7467401ff9288531dda0a80e8544.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T094012Z-7dbc`, primary cold run of a paired acquisition, recorded 2026-12-21T09:40:12Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on foot on an isolated Wayland display (test demo)](../media/7f/7f20cc86f80d3df0646af777dbdf0a8e1dfd459a2840d31b5417b33499730668.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#demo` ✅, `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T094012Z-7dbc`, primary cold run of a paired acquisition, recorded 2026-12-21T09:40:12Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on foot on an isolated Wayland display (test demo)](../media/64/6460101f443eef742feb45d1a9510ca91787c426594bf694c9d0ae17d14ca46e.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#demo` ✅, `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T094012Z-7dbc`, primary cold run of a paired acquisition, recorded 2026-12-21T09:40:12Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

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

- Run `2026-12-23T045954Z-2c1f`, primary cold run of a paired acquisition, recorded 2026-12-23T04:59:54Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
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

- Run `2026-12-20T230011Z-5580`, single cold capture, recorded 2026-12-20T23:00:11Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on foot on an isolated Wayland display (test demo)](../media/a2/a25ff7dcd8946b79eb450f7098c2a45d4fb8c2c753ca87179a3bed0076e9c1bf.png)

Screen measurements for test relative-line <img src="../media/5c/5c2ba2665e64b5cc85c253f031b68e7a4f5ce41dc3cf145d997f0d998441dbb5.png" alt="cursor on a space" width="240"> <img src="../media/29/2971bc412ac90b305760778773ff56718f3f34e6bfa6d067f69d8c7c5fef3875.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/6a/6a9c22bce385bc2817d71ccb18f979cefb6985c1635632628a85198e6239bf94.png" alt="before reading the screen" width="240"> <img src="../media/6a/6a9c22bce385bc2817d71ccb18f979cefb6985c1635632628a85198e6239bf94.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/be/bea9ff6b744172240d025b7f3e3675f904d07987918fe93130bd2be7407a9fb7.png" alt="cursor on a space" width="240"> <img src="../media/4c/4c417d6c8b0d598eac052081f351acc820469e3c30fbba31702b4c768509c83b.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/cd/cd8e5ec054fdea6878c59feee30aac51639c9eafa88252b8a3d59cfcaa916f09.png" alt="before reading the screen" width="240"> <img src="../media/cd/cd8e5ec054fdea6878c59feee30aac51639c9eafa88252b8a3d59cfcaa916f09.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/26/263e88e078cf78b0e7fa1b82aeafa0cc94c830a7079e7fdb70d79af934cdc0cb.png" alt="cursor on a space" width="240"> <img src="../media/65/658a6206d4312c46ee356389765bd93faf5df36a90b1a615da716ab71a1a99b5.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/65/65fe6e811640dd0b7c81f6dc68c02f75b3e275e1823a36387e28a9fe0dbe5c14.png" alt="before reading the screen" width="240"> <img src="../media/65/65fe6e811640dd0b7c81f6dc68c02f75b3e275e1823a36387e28a9fe0dbe5c14.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T230011Z-5580`, single cold capture, recorded 2026-12-20T23:00:11Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on foot on an isolated Wayland display (test demo)](../media/ac/ac1a4c64c9d662d35256a3050412acee1dc03c4d02b2473c100396257391e500.png)

Screen measurements for test home-of-region <img src="../media/b9/b9734c17d9d815994bed8a905cfa9a60c679c52f7d0ef54d19d1fab0a8cbdcda.png" alt="cursor on a space" width="240"> <img src="../media/b3/b339196e78ab3f2d0c5eb29cda26bc9b7c6e9137aeff9fe0ba7d7b3fcb1d26fd.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/b1/b10f75744976ca497f2c1dcdd41493e92928d3283631ce54f12e7d0bf5a024d4.png" alt="before reading the screen" width="240"> <img src="../media/b1/b10f75744976ca497f2c1dcdd41493e92928d3283631ce54f12e7d0bf5a024d4.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/9c/9ceda237c317c21c4c18f2f2800ab5692d5ba0e5f9df1d7bd09e181673f10500.png" alt="cursor on a space" width="240"> <img src="../media/83/836d085b8bd9026763de44f80db7fd5b272ae0357f3b7e0613bed1f1c7c09c8b.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/6a/6a9c22bce385bc2817d71ccb18f979cefb6985c1635632628a85198e6239bf94.png" alt="before reading the screen" width="240"> <img src="../media/6a/6a9c22bce385bc2817d71ccb18f979cefb6985c1635632628a85198e6239bf94.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/6e/6ee628dfa14f8f1cd82d3069f687489e0d31344e15f324c668f63064b31b8646.png" alt="cursor on a space" width="240"> <img src="../media/32/3252b65c28b8cb8def0dd190a6792e2b90dd309098db932195f9a7f4a4083d3e.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/b1/b10f75744976ca497f2c1dcdd41493e92928d3283631ce54f12e7d0bf5a024d4.png" alt="before reading the screen" width="240"> <img src="../media/b1/b10f75744976ca497f2c1dcdd41493e92928d3283631ce54f12e7d0bf5a024d4.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/34/34a250473dfab10f94e490535017bc9dfc2558ff94d4e3bf00d35a2a273ff309.png" alt="cursor on a space" width="240"> <img src="../media/40/40032d9d86a0a0ae5f007dd1eced9288892e6d13c0adc4cf1fcfd04136be8ddd.png" alt="cursor on A" width="240"> <img src="../media/16/16e03bd1cd3cf74526ef25911feef92bc24c3a7c24674cf70ab1704ebcccb649.png" alt="cleared screen" width="240"> <img src="../media/1f/1f6b968c6c7bc955be0d607883be27aa1949b83eb8b961a907a94b2f1979c390.png" alt="before reading the screen" width="240"> <img src="../media/1f/1f6b968c6c7bc955be0d607883be27aa1949b83eb8b961a907a94b2f1979c390.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T230011Z-5580`, single cold capture, recorded 2026-12-20T23:00:11Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT420

A VT420 answers a device-identification question with 64, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![Identifying as a VT420 on foot on an isolated Wayland display (test demo)](../media/b5/b55acd5e5a152166508900bf29a6a3fc3c2f0f5cdd6ab53e12e26d8bd49a4525.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 2 ; 4 ; 2 2 ; 2 8 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 2 ; 4 ; 2 2 ; 2 8 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt420)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt420 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110813Z-777d`, single session with resets between cases, recorded 2026-12-19T11:08:13Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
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

- Run `2026-12-21T083659Z-69d0`, primary cold run of a paired acquisition, recorded 2026-12-21T08:36:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

*No screenshot was captured for this behaviour in this run.*

![Scrolling up moves only the rows of the scrolling region on foot on an isolated Wayland display (test demo)](../media/cd/cd23cb233b57a6f3b5fbe86717526d8c392dfdfec5cf066479053fa839099ef1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T083659Z-69d0`, primary cold run of a paired acquisition, recorded 2026-12-21T08:36:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on foot on an isolated Wayland display (test demo)](../media/4e/4e226b7070415d2905c415962c42272d610997f0208ebfac114d6a40c7d72207.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T230011Z-5580`, single cold capture, recorded 2026-12-20T23:00:11Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

*No screenshot was captured for this behaviour in this run.*

![Inserting lines inside a scrolling region on foot on an isolated Wayland display (test demo)](../media/1e/1ecda62fa5ced1b9e4c6a2511891b5d2344fa4bbcd3682d2baf7363e92ec0ec6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T083659Z-69d0`, primary cold run of a paired acquisition, recorded 2026-12-21T08:36:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

*No screenshot was captured for this behaviour in this run.*

![Deleting lines inside a scrolling region on foot on an isolated Wayland display (test demo)](../media/89/89032fd54673b231416bbc1b78eb258d0f0b320ec7cfe1089b4e009b5b0b6c44.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T083659Z-69d0`, primary cold run of a paired acquisition, recorded 2026-12-21T08:36:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ❌ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on foot on an isolated Wayland display (test demo)](../media/08/087484115fc6d23a6bff6fba769a42934a46af57ebd43b5e86beafc5695941f6.png)

**What went wrong**

- Test *above*: expected row 2 to read “”; row 2 read “zz”; expected the cell at row 3, column 1 to hold an empty cell; the cell at row 3, column 1 held “a”; expected the cell at row 3, column 2 to hold an empty cell; the cell at row 3, column 2 held “b”; expected the cell at row 3, column 5 to hold an empty cell; the cell at row 3, column 5 held “e”
- Test *all*: expected row 2 to read “”; row 2 read “zz”; expected the cell at row 3, column 1 to hold an empty cell; the cell at row 3, column 1 held “a”; expected the cell at row 3, column 4 to hold an empty cell; the cell at row 3, column 4 held “d”; expected row 4 to read “”; row 4 read “gh”
- Test *below*: expected the cell at row 3, column 2 to hold an empty cell; the cell at row 3, column 2 held “b”; expected the cell at row 3, column 5 to hold an empty cell; the cell at row 3, column 5 held “e”; expected the cell at row 3, column 6 to hold an empty cell; the cell at row 3, column 6 held “f”; expected row 4 to read “”; row 4 read “gh”
- Test *demo*: expected the cell at row 6, column 7 to hold an empty cell; the cell at row 6, column 7 held “A”; expected the cell at row 6, column 18 to hold an empty cell; the cell at row 6, column 18 held “e”; expected the cell at row 7, column 7 to hold an empty cell; the cell at row 7, column 7 held “L”; expected the cell at row 7, column 12 to hold an empty cell; the cell at row 7, column 12 held “n”

One behaviour on this card relies on this one and was not scored: [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#above` ❌, `dec-vt220/erase/decsed-skips-protected-cells#all` ❌, `dec-vt220/erase/decsed-skips-protected-cells#below` ❌, `dec-vt220/erase/decsed-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T132258Z-7485`, primary cold run of a paired acquisition, recorded 2026-12-22T13:22:58Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `844c00a5e920fe039949675f6f3625139a5de5fa`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment a3e26991317ffb6b81559d2b132b2dcba9c30e85b99dd56b217475f3206ce53f.
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#above`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#all`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#below`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#demo`: native screen copy cannot show the protected attribute
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on foot on an isolated Wayland display (test demo)](../media/ee/eee10df16865a73d993537bbd64c0904a3720b2fc3978530e224439ad36cb420.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2

3 behaviours on this card rely on this one and were not scored: [An older operating mode does not change the VT420's identity](#dec-vt320-level-da1-keeps-level-three-after-decscl), [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-da1-keeps-level-three-after-decscl"></a>

## ⏸️ An older operating mode does not change the VT420's identity

A VT420 can run programs written for older terminals without concealing which terminal it really is. Its identity answer should still start with 64 after selecting an older mode.

**What you should see:** After selecting VT100 mode, the terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt420)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt420 · tests `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#back-to-level-three` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## ⏸️ Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` ⏸️, `dec-vt320/reports/decrqss-reports-conformance-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.

</details>

<a id="dec-vt420-checksum-decrqcra-echoes-request-id"></a>

## 🚫 Asking for a checksum of part of the screen

A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. Test tools use this to check what is on the screen without seeing it.

**What you should see:** The line "Terminal answered:" shows a checksum report for row 8, columns 1 to 12, tagged "pid 11" like the request, with some value after it, as the line "Correct answer:" above it describes. The value itself does not matter here. "(no answer)" means the terminal does not report checksums; a different pid means it lost the request's tag.

![Asking for a checksum of part of the screen on foot on an isolated Wayland display (test demo)](../media/b3/b386b1e4eacc248aa7888e8aad0051aaecee95c62544464424c2e2a9da58809b.png)

**What went wrong**

- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *reply-shape*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-echoes-request-id/README.md)

<sub>`dec-vt420/checksum/decrqcra-echoes-request-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-echoes-request-id#demo` 🚫, `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145251Z-25b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:52:51Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment c8e705c1a786be31c4b220f421d9fd442f8f694d606a34e91d6e6564d3b65791.
- Note from test `dec-vt420/checksum/decrqcra-echoes-request-id#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-same-text-same-sum"></a>

## 🚫 The same text gives the same checksum

A checksum is only useful if the same screen contents always give the same number. Asked for checksums of two places on the screen that hold identical text, the terminal must report the same value for both.

**What you should see:** Rows 8 and 10 both read "Hello, world". Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must be the same. Different numbers mean the checksum depends on something other than the text; "(no answer)" means the terminal does not report checksums.

![The same text gives the same checksum on foot on an isolated Wayland display (test demo)](../media/09/09ac9e68f9da13439e3729a7ad63b3685156670f5bbae3b9a6bee9c313994552.png)

**What went wrong**

- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *equal*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *equal-with-offset*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-same-text-same-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-same-text-same-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-same-text-same-sum#demo` 🚫, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal` 🚫, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145251Z-25b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:52:51Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment c8e705c1a786be31c4b220f421d9fd442f8f694d606a34e91d6e6564d3b65791.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#equal`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-one-cell-changes-sum"></a>

## 🚫 A single changed letter changes the checksum

A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values.

**What you should see:** Row 8 reads "Hello, world" and row 10 "Hello, World", with a capital W. Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must differ. Equal numbers mean the checksum missed the change; "(no answer)" means the terminal does not report checksums.

![A single changed letter changes the checksum on foot on an isolated Wayland display (test demo)](../media/d0/d05985de4cde419c478063433c46fad7e205bb64f9aa1df49a16206f33ec4be2.png)

**What went wrong**

- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *differs*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *differs-by-blank*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-one-cell-changes-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-one-cell-changes-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo` 🚫, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs` 🚫, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145251Z-25b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:52:51Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment c8e705c1a786be31c4b220f421d9fd442f8f694d606a34e91d6e6564d3b65791.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decic-inserts-columns"></a>

## ❌ Inserting blank columns

A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored.

![Inserting blank columns on foot on an isolated Wayland display (test demo)](../media/ce/ce1422bc1dc2715ed6639f68e808090c8599ed5f80c3e72b2dcff6ba88469dc8.png)

**What went wrong**

- Test *insert*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “ABCDEFGHIJ”; expected row 5 to read “AB  CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *within-top-bottom-margins*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/edit/decic-inserts-columns/README.md)

<sub>`dec-vt420/edit/decic-inserts-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decic-inserts-columns#insert` ❌, `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decic-inserts-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decdc-deletes-columns"></a>

## ❌ Deleting columns

A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. Spreadsheets and tables use it to remove a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, the letters K, L and M have been removed, so N follows J directly. The top and bottom rows lie outside the margins and still show the whole alphabet. If K, L and M are still on the middle rows, the request was ignored; if they are missing from every row, the margins were ignored.

![Deleting columns on foot on an isolated Wayland display (test demo)](../media/46/4626be3035399bbc2a7b4d0e0abe3c0c5c7ba01991c3e09f3f8d61422d493864.png)

**What went wrong**

- Test *delete*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “ABCDEFGHIJ”; expected row 5 to read “ABEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *within-top-bottom-margins*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/edit/decdc-deletes-columns/README.md)

<sub>`dec-vt420/edit/decdc-deletes-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decdc-deletes-columns#delete` ❌, `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decdc-deletes-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decscpp-selects-132-columns"></a>

## ❌ Setting the page width to 80 or 132 columns without clearing the screen

A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen.

**What you should see:** The screen is wide: on row 8 the sentence "the screen is 132 columns wide -&gt;|" ends with its bar in the last column, 132, at the far right. The line "Terminal answered:" must match the line "Correct answer: row 8, column 132" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80.

![Setting the page width to 80 or 132 columns without clearing the screen on foot on an isolated Wayland display (test demo)](../media/f2/f2b6fb2bc9787ce2e49428fc9affeb4f921f1fed9a26a9d15409c3eaec0cdca2.png)

**What went wrong**

- Test *wide*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 132; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/geometry/decscpp-selects-132-columns/README.md)

<sub>`dec-vt420/geometry/decscpp-selects-132-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decscpp-selects-132-columns#wide` ❌, `dec-vt420/geometry/decscpp-selects-132-columns#default-is-80` ✅, `dec-vt420/geometry/decscpp-selects-132-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decslpp-sets-lines-per-page"></a>

## ❌ Making the page taller

A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. On a VT420 the page lives in the terminal's memory and the screen shows the part around the cursor; terminals in a window simply grow taller.

**What you should see:** The page is 36 lines long: the line "this is line 36, the last line of the page" sits on the bottom row, with the cursor on it, and the report under "Correct answer:" says row 36. If the page stayed 24 lines long, that line ends up on row 24 and the report says row 24.

![Making the page taller on foot on an isolated Wayland display (test demo)](../media/1f/1f081fda5284dfe180b7d792f03f0d9a8afaab9d4eead791f9ec429969e8037d.png)

**What went wrong**

- Test *thirty-six*: expected the terminal to report the cursor at row 36, column 1; it reported row 24, column 1
- Test *demo*: expected the terminal to report the cursor at row 36, column 43; it reported row 24, column 43

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/geometry/decslpp-sets-lines-per-page/README.md)

<sub>`dec-vt420/geometry/decslpp-sets-lines-per-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decslpp-sets-lines-per-page#thirty-six` ❌, `dec-vt420/geometry/decslpp-sets-lines-per-page#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decsnls-sets-lines-per-screen"></a>

## ⏸️ Showing more lines on the screen

A VT420 can fit more lines on the screen by switching to a smaller font. It chooses among sizes that fit 24, 39 or 49 lines of text, but shows no more text than the page holds. Here a program asks to see all 36 lines of a 36-line page, then checks how many are actually on view.

**What you should see:** The screen shows 36 lines. The terminal was asked how much of the page it displays, and the line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 3 6 ; 8 0 ; 1 ; 1 ; 1 " w: 36 lines and 80 columns, starting at line 1, column 1 of page 1. An answer starting with 24 means the screen still shows 24 lines.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Asking how much of the page is on view”](#dec-vt420-reports-decrqde-reports-displayed-extent), which came out unsupported on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/geometry/decsnls-sets-lines-per-screen/README.md)

<sub>`dec-vt420/geometry/decsnls-sets-lines-per-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decsnls-sets-lines-per-screen#twenty-four-then-thirty-six` ⏸️, `dec-vt420/geometry/decsnls-sets-lines-per-screen#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.

</details>

<a id="dec-vt420-keyboard-decbkm-selects-backarrow-byte"></a>

## ❌ Backarrow can send Backspace or Delete

The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Backarrow can send Backspace or Delete on foot on an isolated Wayland display (test demo)](../media/4c/4cd6a15d9d3f9622d6906a79acf334d380ba2e96c0a6195e6c8079bdf2f9653c.png)

**What went wrong**

- Test *scored*: expected the terminal to send `0x08`; it sent `0x7F`
- Test *demo*: expected the terminal to send `0x08`; it sent `0x7F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/keyboard/decbkm-selects-backarrow-byte/README.md)

<sub>`dec-vt420/keyboard/decbkm-selects-backarrow-byte` · status draft · tests `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored` ❌, `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Exact check for test `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored`: expected `(:INPUT (:BYTES 8))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Exact check for test `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo`: expected `(:INPUT (:BYTES 8))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-level-decscl-sixty-four-selects-level-four"></a>

## ⏸️ Choosing to work as a VT420

A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4.

**What you should see:** The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line "Terminal answered:" must match the line "Correct answer:" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; "answered nothing" or "(no answer)" means the terminal does not report its level.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Asking which terminal generation the terminal is imitating”](#dec-vt320-reports-decrqss-reports-conformance-level), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt420/level/decscl-sixty-four-selects-level-four/README.md)

<sub>`dec-vt420/level/decscl-sixty-four-selects-level-four` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/level/decscl-sixty-four-selects-level-four#level-four` ⏸️, `dec-vt420/level/decscl-sixty-four-selects-level-four#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.

</details>

<a id="dec-vt420-margins-declrmm-gates-left-right-margins"></a>

## ✅ Side margins only work after they are switched on

A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. Other terminals use the same code to save the cursor position, so the switch keeps older programs from narrowing the screen by accident.

**What you should see:** Two long sentences, on rows 6 and 12, each run in one unbroken line from column 10 to near the right edge. The first was written after side margins at columns 10 to 30 were requested while the feature was off; the second after margins were switched on, set and switched off again. If the margins took hold either time, that sentence breaks at column 30 and its end continues on the line below, starting at column 10.

*No screenshot was captured for this behaviour in this run.*

![Side margins only work after they are switched on on foot on an isolated Wayland display (test demo)](../media/c8/c87455562d737637aef9a81feede1461648f1770921b245fd2b7e090b2edffb0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/margins/declrmm-gates-left-right-margins/README.md)

<sub>`dec-vt420/margins/declrmm-gates-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/declrmm-gates-left-right-margins#ignored-while-off` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#switching-off-clears` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T230011Z-5580`, single cold capture, recorded 2026-12-20T23:00:11Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0e88b1f207453f5e3f5d146f4c1d77d169bad0f3f7ac7351f469387d97473486.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-sets-left-and-right-margins"></a>

## ❌ Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

**What you should see:** Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

![Setting the left and right margins on foot on an isolated Wayland display (test demo)](../media/44/44cb19ff42da59e40e0805a126d4287028fbe87b59726d74ca280233f82cb336.png)

**What went wrong**

- Test *margins*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *clamped-by-right-margin*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-sets-left-and-right-margins/README.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-homes-cursor"></a>

## ❌ Setting side margins sends the cursor home

When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. Programs rely on this so that, after changing the margins, they know exactly where the next text will appear.

**What you should see:** A star covers the dot in the top-left corner of the screen. The cursor had been placed on row 12, column 30, on the second dot, before the side margins were set, and the star was written straight afterwards. If setting the margins did not send the cursor home, the star covers the dot on row 12 instead and the top-left dot stays visible.

![Setting side margins sends the cursor home on foot on an isolated Wayland display (test demo)](../media/b1/b187184b6ca39e49e30dc51b90af58b8e710c323a50c543792f239914e3bfa86.png)

**What went wrong**

- Test *with-margins*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 5
- Test *defaulted*: expected the terminal to report the cursor at row 1, column 1; it reported row 7, column 30
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-homes-cursor/README.md)

<sub>`dec-vt420/margins/decslrm-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-homes-cursor#with-margins` ❌, `dec-vt420/margins/decslrm-homes-cursor#defaulted` ❌, `dec-vt420/margins/decslrm-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-ignores-invalid-margins"></a>

## ❌ Impossible side margins are ignored

If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. Ignoring a mistaken request is safer than squeezing all the text into a strip that makes no sense.

**What you should see:** The alphabet is written between two columns of bars at columns 9 and 21: abcdefghijk on row 8, lmnopqrstuv on row 9 and wxyz on row 10, all inside the bars. Margins at columns 10 and 20 were set first, then two impossible requests were sent, which must be ignored. If one of them was obeyed, the alphabet runs straight across the bars instead of wrapping inside them.

![Impossible side margins are ignored on foot on an isolated Wayland display (test demo)](../media/93/93104367acee7c40b2933387f3f968a02dd0d99053a14c38f05dbfb8ccb4c523.png)

**What went wrong**

- Test *reversed*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *single-column*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *wrap-unchanged*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *demo*: expected the terminal to report the cursor at row 10, column 14; it reported row 8, column 36

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-ignores-invalid-margins/README.md)

<sub>`dec-vt420/margins/decslrm-ignores-invalid-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#wrap-unchanged` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Note from test `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: cursor position report (CPR)
- Note from test `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cup-honours-left-right-margins"></a>

## ❌ With origin mode, rows and columns count from the margins

In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen.

**What you should see:** A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen.

*No screenshot was captured for this behaviour in this run.*

![With origin mode, rows and columns count from the margins on foot on an isolated Wayland display (test demo)](../media/93/93af26194008d8b6df288869daffabae3bd5c858381c416a65c6f2a3fd2878b6.png)

**What went wrong**

- Test *counts-from-margins*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held an empty cell; expected the cell at row 7, column 13 to hold “Y”; the cell at row 7, column 13 held an empty cell
- Test *clamped-at-right-margin*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 4, column 21; it reported row 4, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cup-honours-left-right-margins/README.md)

<sub>`dec-vt420/margins/cup-honours-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins` ❌, `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin` ❌, `dec-vt420/margins/cup-honours-left-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decawm-wraps-at-right-margin"></a>

## ❌ Text wraps at the right margin, back to the left margin

With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. This keeps text flowing inside a panel, like a column in a newspaper.

**What you should see:** The sentence "Text that reaches the right margin carries on at the left margin." is broken across four rows, up to 21 characters including spaces per row, all between the bars at columns 19 and 41. If the margins are not honoured, the sentence runs over the right bar to the screen edge and continues at the very start of the next row.

![Text wraps at the right margin, back to the left margin on foot on an isolated Wayland display (test demo)](../media/07/07174a2f30eeb8f2df8cd3a943df61e2a857c2e4b4c0cd1ff70a903cbded7f4d.png)

**What went wrong**

- Test *wraps*: expected the terminal to report the cursor at row 5, column 20; it reported row 5, column 21
- Test *demo*: expected the terminal to report the cursor at row 9, column 22; it reported row 7, column 5

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decawm-wraps-at-right-margin/README.md)

<sub>`dec-vt420/margins/decawm-wraps-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decawm-wraps-at-right-margin#wraps` ❌, `dec-vt420/margins/decawm-wraps-at-right-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cr-returns-to-left-margin"></a>

## ❌ Carriage return goes back to the left margin

A carriage return sends the cursor back to the start of the line. With side margins set, the start of the line is the left margin when the cursor is inside the margins, and the edge of the screen when the cursor is to the left of them. Programs that write a panel line by line depend on this to start every line inside the panel.

**What you should see:** On rows 6, 7 and 8 a star covers the dot in column 10, the left margin: each star was written after a carriage return from column 30. On row 10 a star covers the dot in column 1: that carriage return came from column 5, left of the margin. If carriage return ignores the margin, the stars on rows 6 to 8 land in column 1 and their dots stay visible; if it always goes to the margin, the star on row 10 lands in column 10.

![Carriage return goes back to the left margin on foot on an isolated Wayland display (test demo)](../media/9f/9f29a2043cbd9809909f4f1c6f7195c9201e09ba71f5960089536468adf5a040.png)

**What went wrong**

- Test *inside-margins*: expected the terminal to report the cursor at row 5, column 10; it reported row 5, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 8, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cr-returns-to-left-margin/README.md)

<sub>`dec-vt420/margins/cr-returns-to-left-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cr-returns-to-left-margin#inside-margins` ❌, `dec-vt420/margins/cr-returns-to-left-margin#left-of-margin` ✅, `dec-vt420/margins/cr-returns-to-left-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ind-scrolls-only-margin-box"></a>

## ❌ Scrolling stays inside the margin box

When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. This is what lets a program scroll one pane of a split screen while the panes beside it stand still.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. Inside the frame the letters moved up one row, so the rows there read b, c, d, e and then a blank row at the bottom; outside the frame, on both sides, the rows still read a to e. If the whole lines scrolled, the side parts moved up too and the bottom row is blank all the way across.

![Scrolling stays inside the margin box on foot on an isolated Wayland display (test demo)](../media/29/290d8ec6cfe39afadbeebe7197b1223b229e2c64e75fa74cb86d129705d8c166.png)

**What went wrong**

- Test *index*: expected row 2 to read “BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB”; row 2 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 3 to read “CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC”; row 3 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 4 to read “DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD”; row 4 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 5 to read “EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE”; row 5 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”; expected row 6 to read “FFFFFFFFF           FFFFFFFFFF”; row 6 was blank
- Test *line-feed*: expected row 2 to read “BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB”; row 2 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 3 to read “CCCCCCCCC           CCCCCCCCCC”; row 3 was blank
- Test *demo*: expected row 6 to read “         aaaaaaaaaaaaaaaaaaa|bbbbbbbbbbbbbbbbbbbbb|aaaaaaaaaaaaaaaaaaa”; row 6 read “         bbbbbbbbbbbbbbbbbbb|bbbbbbbbbbbbbbbbbbbbb|bbbbbbbbbbbbbbbbbbb”; expected row 10 to read “         eeeeeeeeeeeeeeeeeee|                     |eeeeeeeeeeeeeeeeeee”; row 10 was blank

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/ind-scrolls-only-margin-box/README.md)

<sub>`dec-vt420/margins/ind-scrolls-only-margin-box` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ind-scrolls-only-margin-box#index` ❌, `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed` ❌, `dec-vt420/margins/ind-scrolls-only-margin-box#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ich-dch-stay-inside-margins"></a>

## ❌ Inserting and deleting characters stays inside the side margins

When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. With the cursor outside the margins nothing happens. This lets an editor change one pane of a split screen without disturbing the pane next to it.

**What you should see:** Rows 8 and 10 each hold a line of letters between two bars, with arrows outside the bars on both sides. On row 8 three blanks were inserted after "abcde": the letters after them moved right and the last three letters (2, 3, 4) were pushed out at the right bar. On row 10 three letters (f, g, h) were deleted: the rest moved left and a three-column gap opened just before the right bar. The bars and the arrows did not move. If the margins are ignored, the right bar and its arrows shift right on row 8 and left on row 10.

![Inserting and deleting characters stays inside the side margins on foot on an isolated Wayland display (test demo)](../media/81/81199d84b99fbabab76ab65e204b5f28c35aa0901ff98e708ad229cc80a84080.png)

**What went wrong**

- Test *insert*: expected row 5 to read “ABCDEFGHIJK  LMNOPQRUVWXYZ0123”; row 5 read “ABCDEFGHIJK  LMNOPQRSTUVWXYZ0123”
- Test *delete*: expected row 5 to read “ABCDEFGHIJKNOPQRST  UVWXYZ0123”; row 5 read “ABCDEFGHIJKNOPQRSTUVWXYZ0123”
- Test *outside-ignored*: expected row 5 to read “ABCDEFGHIJKLMNOPQRSTUVWXYZ0123”; row 5 read “ABCDGHIJKLMNOPQRSTUVWX  YZ0123”
- Test *demo*: expected row 8 to read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcde   fghijklmnopqrstuvwxyz01|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 8 read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcde   fghijklmnopqrstuvwxyz01234|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 10 to read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcdeijklmnopqrstuvwxyz01234   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 10 read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcdeijklmnopqrstuvwxyz01234|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/ich-dch-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/ich-dch-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ich-dch-stay-inside-margins#insert` ❌, `dec-vt420/margins/ich-dch-stay-inside-margins#delete` ❌, `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored` ❌, `dec-vt420/margins/ich-dch-stay-inside-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-il-dl-stay-inside-margins"></a>

## ❌ Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

![Inserting and deleting lines stays inside the side margins on foot on an isolated Wayland display (test demo)](../media/c6/c6eb2b75f0a153aeeef34103d57a21a4bba4944f60e27c114bf2a446c219e0bf.png)

**What went wrong**

- Test *insert*: expected row 3 to read “CCCCCCCCC           CCCCCCCCCC”; row 3 was blank; expected row 4 to read “DDDDDDDDDCCCCCCCCCCCDDDDDDDDDD”; row 4 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 5 to read “EEEEEEEEEDDDDDDDDDDDEEEEEEEEEE”; row 5 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 6 to read “FFFFFFFFFEEEEEEEEEEEFFFFFFFFFF”; row 6 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 7 to read “         FFFFFFFFFFF”; row 7 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”
- Test *delete*: expected row 3 to read “CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC”; row 3 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 4 to read “DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD”; row 4 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 5 to read “EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE”; row 5 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”; expected row 6 to read “FFFFFFFFF           FFFFFFFFFF”; row 6 was blank
- Test *demo*: expected row 7 to read “         bbbbbbbbbbbbbbbbbbb|                     |bbbbbbbbbbbbbbbbbbb”; row 7 was blank; expected row 10 to read “         eeeeeeeeeeeeeeeeeee|ddddddddddddddddddddd|eeeeeeeeeeeeeeeeeee”; row 10 read “         ddddddddddddddddddd|ddddddddddddddddddddd|ddddddddddddddddddd”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/il-dl-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/il-dl-stay-inside-margins#insert` ❌, `dec-vt420/margins/il-dl-stay-inside-margins#delete` ❌, `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-pages-np-moves-to-home-of-next-page"></a>

## ➖ Turning to the next page of the terminal's memory

A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows a page with just the line "Page 2: the terminal turned to a new, empty page." at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md)

<sub>`dec-vt420/pages/np-moves-to-home-of-next-page` · status draft · tests `dec-vt420/pages/np-moves-to-home-of-next-page#demo` ➖, `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T045954Z-2c1f`, primary cold run of a paired acquisition, recorded 2026-12-23T04:59:54Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-pages-pp-moves-to-home-of-preceding-page"></a>

## ➖ Turning back to the previous page of the terminal's memory

A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows page 1 again: the title and the explanation written there, with the line "Back on page 1" on row 10. Page 2 was used in between and its text, "This is page 2", is not on the screen. If the terminal has no pages, both texts are mixed on one screen.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md)

<sub>`dec-vt420/pages/pp-moves-to-home-of-preceding-page` · status draft · tests `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo` ➖, `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T045954Z-2c1f`, primary cold run of a paired acquisition, recorded 2026-12-23T04:59:54Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-rectangles-deccra-copies-rectangle"></a>

## ✅ Copying a block of text to another place

A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections.

**What you should see:** Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box.

![Copying a block of text to another place on foot on an isolated Wayland display (test demo)](../media/85/856f779047f7996aff5ebffb7df6433a79ebed3ef4b80d1e9305f9f52a4f8fe4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/deccra-copies-rectangle/README.md)

<sub>`dec-vt420/rectangles/deccra-copies-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/deccra-copies-rectangle#copy` ✅, `dec-vt420/rectangles/deccra-copies-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decfra-fills-rectangle"></a>

## ✅ Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

**What you should see:** A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

![Filling a block of the screen with one character on foot on an isolated Wayland display (test demo)](../media/58/588f24af2ac41a8621957298db389501bff7fcefcae1a8cd37c95c6d81ac976b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decfra-fills-rectangle/README.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decfra-fills-rectangle#fill` ✅, `dec-vt420/rectangles/decfra-fills-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decera-erases-rectangle"></a>

## ✅ Erasing a block of the screen

A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines.

**What you should see:** A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken.

![Erasing a block of the screen on foot on an isolated Wayland display (test demo)](../media/59/591eb2914553433be39305ddeb6204bf8b878256cdaa9f8926dc4348e7f94773.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decera-erases-rectangle/README.md)

<sub>`dec-vt420/rectangles/decera-erases-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decera-erases-rectangle#erase` ✅, `dec-vt420/rectangles/decera-erases-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123627Z-ed51`, single session with resets between cases, recorded 2026-12-19T12:36:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsera-skips-protected-cells"></a>

## ⏸️ Erasing a block but keeping protected text

Text can be marked as protected when it is written. A selective block erase then clears a rectangle of the screen but leaves protected text in place, which is how forms keep their labels while the answers typed into them are cleared.

**What you should see:** Row 8 shows only the words THESE WORDS WERE PROTECTED; the rows of x's on rows 8 and 10 have been erased. The words were written as protected text between unprotected x's, and the whole area was then selectively erased. If the protected words are gone too, protection was ignored; if x's remain, the erase did not happen.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Selective erase of the screen spares protected text”](#dec-vt220-erase-decsed-skips-protected-cells), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/rectangles/decsera-skips-protected-cells/README.md)

<sub>`dec-vt420/rectangles/decsera-skips-protected-cells` · status verified-provisional · tests `dec-vt420/rectangles/decsera-skips-protected-cells#selective` ⏸️, `dec-vt420/rectangles/decsera-skips-protected-cells#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110720Z-0267`, single session with resets between cases, recorded 2026-12-19T11:07:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.

</details>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ❔ Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test bold)](../media/bb/bb47bcbc5fb51142a8f72e6083b4781b37158c7797be7bc6054f40a6ff289383.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test bold)](../media/0d/0d455b92e1a11a2763a9dbd2db9406eacbfd505e7620885fb4b5f5e8171a0c57.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test bold)](../media/86/8655f7ef0cf7e9608ad0f10550f2a9912e45e7976c53121502813b65d2bfa059.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test bold)](../media/bb/bb47bcbc5fb51142a8f72e6083b4781b37158c7797be7bc6054f40a6ff289383.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test clear-then-reverse)](../media/70/70eb387db6784a8efc1c5e93b4a82e44fd508a3d7024c2f68f168c57adbfed59.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test clear-then-reverse)](../media/9d/9d98c28a5f1d2e6bd3ca117aa42c745164e8fd96b9e2bcd9b336a8e2646a64ea.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test clear-then-reverse)](../media/8a/8ad7b5665b4d8e79b0936ce80eda399b4b6a9b62626e12f518e81ee90e9a036c.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test clear-then-reverse)](../media/70/70eb387db6784a8efc1c5e93b4a82e44fd508a3d7024c2f68f168c57adbfed59.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test set-clear-blink)](../media/dc/dc5fd455b7a6126b64b5abbbc53a8a11911cc82d0eabcb9daec1c2d2d28f2d00.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test set-clear-blink)](../media/d7/d767e6b90fa4c146aaf5e1f5dd19f55a789810164f5a20af67362edb964132c3.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test set-clear-blink)](../media/a0/a01324ec612ecb14c30f32a5a7913d0e322b46f4c6f4ae8366481cf244cae8b7.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test set-clear-blink)](../media/dc/dc5fd455b7a6126b64b5abbbc53a8a11911cc82d0eabcb9daec1c2d2d28f2d00.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test demo)](../media/03/0318fc2fffe7aeafaea137c360e5282839ce69c4d4887adf4b972a3fe3041f37.gif)

*No change seen during 4.0 seconds (target region).*

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test demo)](../media/e3/e3657df9e50e854a8aec72409b68fea992fe0cdd22d9976f8069375d602767a0.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test demo)](../media/83/83b68162afa82ceb88635fc7afc6cf57556246c0fd59cff9c5da9f0c385ad605.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test demo)](../media/df/dfaed8a42e97911637e6c1e3b927d757fa8162db16b5ee733de7332142b551f9.png)

![Highlighting a block of text that is already on the screen on foot on an isolated Wayland display (test demo)](../media/e3/e3657df9e50e854a8aec72409b68fea992fe0cdd22d9976f8069375d602767a0.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The screen copy shows a space. Comparing pictures cannot tell whether that blank cell also carries bold or blinking text attributes.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status verified-provisional · tests `dec-vt420/rectangles/deccara-changes-attributes#bold` ✅, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ✅, `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ✅, `dec-vt420/rectangles/deccara-changes-attributes#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T182709Z-4471`, primary cold run of a paired acquisition, recorded 2026-12-22T18:27:09Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0b85994af6b60305274f307c3aeff5db60ac5e0b079409298add7074b4bac15f.
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#bold`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#demo`: Readback: screen grid attributes unavailable: The style chart cannot show all attributes of a blank cell.; no route: needs one of :checksum, :grid-attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ✅ (animation not verified) Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test demo)](../media/d1/d1692b4dc4f2042c2e4a7ae0c48a5ae6839dfb890f68421b3f4370435090081d.gif)

*No change seen during 4.0 seconds (target region).*

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test demo)](../media/01/01d9c05ce7e05f733c793f6af4af9357358b09e0426ff435fe4f71983ceab796.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test demo)](../media/e6/e621064c1f6f9a0c6aea1132285842e6e2f643dd4fef9a23762e70abf8e6097d.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test demo)](../media/2f/2f3df99a815ae841b497266e1361468dc8ee06b006a185a398af18240b5b9eef.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test demo)](../media/01/01d9c05ce7e05f733c793f6af4af9357358b09e0426ff435fe4f71983ceab796.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-blink)](../media/a2/a215439689f7c45cdfe3947e5403012ffdf8b76a56149b1a1ba588b6a7cd20df.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-blink)](../media/67/6773fd5a3e9f70eae1ad97578f43e2b931db9f0ef1719daaefe88cc16e2a6da6.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-blink)](../media/bf/bf4e8f55c9a2955bf0126548c64ce27c94708c25f6a55af8a865bee1240b1154.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-blink)](../media/dc/dc5fd455b7a6126b64b5abbbc53a8a11911cc82d0eabcb9daec1c2d2d28f2d00.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-blink)](../media/a2/a215439689f7c45cdfe3947e5403012ffdf8b76a56149b1a1ba588b6a7cd20df.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-bold)](../media/49/495c6640e63751904551b4398c4d1a439157aad39b7f00890d77f811ea798462.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-bold)](../media/f1/f17886a38a889afdece89847f3d39bdf4042b216f7a2897e29259260984307c0.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-bold)](../media/52/524d1a8319f86fd48146dc68c1d77000e416538bfe2858c206d5c2086892dda8.png)

![Flipping highlighting on and off over a block of text on foot on an isolated Wayland display (test toggle-bold)](../media/49/495c6640e63751904551b4398c4d1a439157aad39b7f00890d77f811ea798462.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status verified-provisional · tests `dec-vt420/rectangles/decrara-reverses-attributes#demo` ✅, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ✅, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T182709Z-4471`, primary cold run of a paired acquisition, recorded 2026-12-22T18:27:09Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0b85994af6b60305274f307c3aeff5db60ac5e0b079409298add7074b4bac15f.
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#demo`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ❌ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test demo)](../media/76/76f9c96af32e9cb2d3bbc3b417b188e97f3bcc63c7c97d35c7b4d18a783a0751.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test demo)](../media/b4/b4af1dc4b691e13d3dc4600f5dbf23510bb7cce245d045b588437af91b686c84.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test demo)](../media/79/79ec888e586a191155d65d95e604cdbeb2be54076fa423df1f8195e16c2b6bb3.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test demo)](../media/b4/b410e47c84274e94599218461fdd35e5a5297d0cffdbea71bf735b84c5a724a7.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test demo)](../media/b4/b4af1dc4b691e13d3dc4600f5dbf23510bb7cce245d045b588437af91b686c84.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test rectangle)](../media/fc/fcf464d7760f0afa1df35a6e580c2b8f5f4718e96fda9dc6f9da43999fce3797.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test rectangle)](../media/36/365b4055c1c091b027aaad768117537ce725482201eefd1ed0d52da9c7f57caf.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test rectangle)](../media/87/8700a8622c4dacbbc0b488cf99056c60cbf7ec96cb535fa838904ee90aca7dec.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test rectangle)](../media/fc/fcf464d7760f0afa1df35a6e580c2b8f5f4718e96fda9dc6f9da43999fce3797.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test stream)](../media/fc/fcf464d7760f0afa1df35a6e580c2b8f5f4718e96fda9dc6f9da43999fce3797.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test stream)](../media/a2/a23146a9ccb259fc821614de7896a9807ee9f4234527ff14803e986ae91f33b0.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test stream)](../media/09/09116a1baea155d57d91089f8b2e3712436f3fa65ff433e539df4305aaf2c6f0.png)

![Highlighting a rectangle or a run of text on foot on an isolated Wayland display (test stream)](../media/fc/fcf464d7760f0afa1df35a6e580c2b8f5f4718e96fda9dc6f9da43999fce3797.png)

**What went wrong**

- Test *demo*: expected the cell at row 12, column 46 to hold “b”; the cell at row 12, column 46 held “b”
- Test *stream*: expected the cell at row 5, column 8 to hold “H”; the cell at row 5, column 8 held “H”; expected the cell at row 6, column 2 to hold “B”; the cell at row 6, column 2 held “B”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status verified-provisional · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ✅, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T182709Z-4471`, primary cold run of a paired acquisition, recorded 2026-12-22T18:27:09Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 0b85994af6b60305274f307c3aeff5db60ac5e0b079409298add7074b4bac15f.
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decrqde-reports-displayed-extent"></a>

## 🚫 Asking how much of the page is on view

A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. Programs use the answer to find out the size of the window they are drawing in.

**What you should see:** The terminal was asked how much of the page it shows. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 2 4 ; 8 0 ; 1 ; 1 ; 1 " w: 24 lines and 80 columns, starting at column 1, line 1, of page 1. "(no answer)" means the terminal does not support the request; other numbers mean it reported the wrong size or position.

![Asking how much of the page is on view on foot on an isolated Wayland display (test demo)](../media/e4/e4918c0bf4130ba5942ae6293bf6ab27c75171011369b4cdad489cc167e11734.png)

**What went wrong**

- Test *extent*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

One behaviour on this card relies on this one and was not scored: [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decrqde-reports-displayed-extent/README.md)

<sub>`dec-vt420/reports/decrqde-reports-displayed-extent` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decrqde-reports-displayed-extent#extent` 🚫, `dec-vt420/reports/decrqde-reports-displayed-extent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T201157Z-666a`, single cold capture, recorded 2026-12-19T20:11:57Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Note from test `dec-vt420/reports/decrqde-reports-displayed-extent#extent`: no reply before the sentinel
- Note from test `dec-vt420/reports/decrqde-reports-displayed-extent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## 🚫 Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on foot on an isolated Wayland display (test demo)](../media/b1/b1207f38eac097fabc669534d9b7c6e3404a4c9c9f26cc17f4cfc9ce75c6fcb0.png)

**What went wrong**

- Test *position-and-page*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` 🚫, `dec-vt420/reports/decxcpr-reports-page#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T045954Z-2c1f`, primary cold run of a paired acquisition, recorded 2026-12-23T04:59:54Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Note from test `dec-vt420/reports/decxcpr-reports-page#position-and-page`: no reply before the sentinel
- Note from test `dec-vt420/reports/decxcpr-reports-page#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-da3-reports-unit-id"></a>

## ✅ Asking for the terminal's unit number

Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. The answer is a short message holding eight hexadecimal digits.

**What you should see:** The terminal was asked for its unit number. The line "Terminal answered:" shows ESC P ! | followed by eight hexadecimal digits (0 to 9 and A to F) and ESC \\, like the example in the line "Correct answer:" above it; the digits themselves differ from terminal to terminal (xterm reports zeros). "(no answer)" means the terminal does not support the request.

![Asking for the terminal's unit number on foot on an isolated Wayland display (test demo)](../media/bf/bfdd66ee7c863c7b31806acec59e43281ef06d4c179ffd59b57c6508bb124462.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/reports/da3-reports-unit-id/README.md)

<sub>`dec-vt420/reports/da3-reports-unit-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/da3-reports-unit-id#unit-id` ✅, `dec-vt420/reports/da3-reports-unit-id#explicit-zero` ✅, `dec-vt420/reports/da3-reports-unit-id#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110813Z-777d`, single session with resets between cases, recorded 2026-12-19T11:08:13Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-scroll-decfi-scrolls-left-at-right-margin"></a>

## ❌ Stepping right, or scrolling sideways at the right margin

This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the left: it starts with 3 instead of 0, and three blank columns stand before the right bar. The arrows and bars did not move. If the text inside is still 0123456789ABCDEFGHIJK, the sideways scroll did not happen; if the arrows moved, it ignored the margins.

![Stepping right, or scrolling sideways at the right margin on foot on an isolated Wayland display (test demo)](../media/c5/c55becb69c24a4757340b79c95d3cec95ac8cfbbd211f60e35f35c6fa121c51c.png)

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”
- Test *scrolls-at-right-margin*: expected row 5 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *moves-right*: expected the terminal to report the cursor at row 5, column 11; it reported row 5, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/scroll/decfi-scrolls-left-at-right-margin/README.md)

<sub>`dec-vt420/scroll/decfi-scrolls-left-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#demo` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#scrolls-at-right-margin` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#moves-right` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T075246Z-e7aa`, primary cold run of a paired acquisition, recorded 2026-12-21T07:52:46Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-scroll-decbi-scrolls-right-at-left-margin"></a>

## ❌ Stepping left, or scrolling sideways at the left margin

This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the right: three blank columns stand after the left bar, then 0123456789ABCDEFGH; the last three characters, I, J and K, were pushed out at the right bar. The arrows and bars did not move. If the text inside still starts with 0 right after the left bar, the sideways scroll did not happen.

![Stepping left, or scrolling sideways at the left margin on foot on an isolated Wayland display (test demo)](../media/f5/f578c8f650aac7a3885799975d5c9d8f16be0a6b4f1cc3e572b421103f306c3c.png)

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”
- Test *scrolls-at-left-margin*: expected row 5 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *moves-left*: expected the terminal to report the cursor at row 5, column 9; it reported row 5, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/scroll/decbi-scrolls-right-at-left-margin/README.md)

<sub>`dec-vt420/scroll/decbi-scrolls-right-at-left-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#demo` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#scrolls-at-left-margin` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#moves-left` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T075246Z-e7aa`, primary cold run of a paired acquisition, recorded 2026-12-21T07:52:46Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 6e82175dd5e076e5e6fe9e0260367b12fcc95a90ff93985adba8270602dc4689.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 2; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt420 | 41.9% (18/43) | 87.8% (43/49) | 51 | 18 | 20 | 0 | 5 | 6 | 2 | 0 |
| dec-vt420 (own) | 20.7% (6/29) | 85.3% (29/34) | 36 | 6 | 18 | 0 | 5 | 5 | 2 | 0 |
| dec-vt320 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt220 (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (6/6, n<10) | 100% (6/6) | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 91.7% (11/12) | 100% (12/12) | 12 | 11 | 1 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | 21.4% (6/28) | 87.5% (28/32) | 34 | 6 | 17 | 0 | 5 | 4 | 2 | 0 |
| cumulative L1–L4 | 41.9% (18/43) | 87.8% (43/49) | 51 | 18 | 20 | 0 | 5 | 6 | 2 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt420 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L4 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T045954Z-2c1f`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-12-22T182709Z-4471`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- terminal's own formatted screen copy: `(:calibrated :terminal :foot :attributes (:bold :underline :blink :reverse))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- Foot supplied the characters through pipe-visible. A temporary grey background makes dimming visible on reversed cells. For each printed letter, the reader requires an exact match in both blink phases against all 16 combinations of bold, underline, reverse and blink. The original picture, text and cursor must return.
- Run `2026-12-22T181946Z-cc5d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- terminal's own formatted screen copy: `(:calibrated :terminal :foot :attributes (:bold :underline :blink :reverse))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- Foot supplied the characters through pipe-visible. A temporary grey background makes dimming visible on reversed cells. For each printed letter, the reader requires an exact match in both blink phases against all 16 combinations of bold, underline, reverse and blink. The original picture, text and cursor must return.
- Run `2026-12-22T145251Z-25b1`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-22T132258Z-7485`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- terminal's own plain text copy: `:foot`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, Foot sends the visible screen through pipe-visible to a private file. Before each test ttest checks a fresh marker, the right edge and the cleared screen. This reader covers 24 rows and cannot verify cell attributes.
- Run `2026-12-21T094012Z-7dbc`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-21T083659Z-69d0`: primary cold run of a paired acquisition · no level limit · 6 behaviours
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
- Run `2026-12-21T075246Z-e7aa`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-20T230011Z-5580`: single cold capture · no level limit · 5 behaviours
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
- Run `2026-12-19T201157Z-666a`: single cold capture · no level limit · 8 behaviours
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
- Run `2026-12-19T123627Z-ed51`: single session with resets between cases · no level limit · 14 behaviours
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
- terminal's own plain text copy: `:foot`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, Foot sends the visible screen through pipe-visible to a private file. Before each test ttest checks a fresh marker, the right edge and the cleared screen. This reader covers 24 rows and cannot verify cell attributes.
- Run `2026-12-19T110813Z-777d`: single session with resets between cases · no level limit · 4 behaviours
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
- Run `2026-12-19T110720Z-0267`: single session with resets between cases · no level limit · 9 behaviours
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
