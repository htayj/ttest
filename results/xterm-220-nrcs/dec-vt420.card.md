# How xterm requesting an eight-bit German VT220 dialect did against DEC VT420 (DEC Level 4)

xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 49 behaviours: 17 pass, 24 fail, 5 unsupported, 1 unobservable, 2 not-applicable. Of the unobservable ones: 1 blocked by another check.

<sub>Verification of the rules themselves: 3 verified; 8 verified-provisional; 35 awaiting re-verification; 3 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-nrcs` 412 · standard `dec-vt420`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 49 of the 221 behaviours in [DEC VT420 (DEC Level 4)](../../library/README.md#dec-vt420) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 172 have not been run on xterm requesting an eight-bit German VT220 dialect for this card.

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
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ✅ pass | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ✅ pass | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ✅ pass | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ❌ fail | [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level) | A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. |
| 🚫 unsupported | [Asking for a checksum of part of the screen](#dec-vt420-checksum-decrqcra-echoes-request-id) | A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. |
| 🚫 unsupported | [The same text gives the same checksum](#dec-vt420-checksum-decrqcra-same-text-same-sum) | A checksum is only useful if the same screen contents always give the same number. |
| 🚫 unsupported | [A single changed letter changes the checksum](#dec-vt420-checksum-decrqcra-one-cell-changes-sum) | A checksum is only useful if it notices changes. |
| ❌ fail | [Inserting blank columns](#dec-vt420-edit-decic-inserts-columns) | A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. |
| ❌ fail | [Deleting columns](#dec-vt420-edit-decdc-deletes-columns) | A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. |
| ❌ fail | [Setting the page width to 80 or 132 columns without clearing the screen](#dec-vt420-geometry-decscpp-selects-132-columns) | A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. |
| ✅ pass | [Making the page taller](#dec-vt420-geometry-decslpp-sets-lines-per-page) | A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. |
| ✅ pass | [Backarrow can send Backspace or Delete](#dec-vt420-keyboard-decbkm-selects-backarrow-byte) | The demo taps Backspace twice. |
| ❌ fail | [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four) | A VT420 can imitate older DEC terminals. |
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
| ❌ fail | [Copying a block of text to another place](#dec-vt420-rectangles-deccra-copies-rectangle) | A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. |
| ❌ fail | [Filling a block of the screen with one character](#dec-vt420-rectangles-decfra-fills-rectangle) | A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character. |
| ❌ fail | [Erasing a block of the screen](#dec-vt420-rectangles-decera-erases-rectangle) | A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. |
| ❌ fail | [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells) | Text can be marked as protected when it is written. |
| ❌ fail | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. |
| ❌ fail | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ❌ fail | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |
| 🚫 unsupported | [Asking how much of the page is on view](#dec-vt420-reports-decrqde-reports-displayed-extent) | A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. |
| ⏸️ blocked by another check | [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen) | Not scored: it relies on [“Asking how much of the page is on view”](#dec-vt420-reports-decrqde-reports-displayed-extent), which came out unsupported on this terminal. |
| ❌ fail | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| 🚫 unsupported | [Asking for the terminal's unit number](#dec-vt420-reports-da3-reports-unit-id) | Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. |
| ❌ fail | [Stepping right, or scrolling sideways at the right margin](#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window. |
| ❌ fail | [Stepping left, or scrolling sideways at the left margin](#dec-vt420-scroll-decbi-scrolls-right-at-left-margin) | This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/05/059692cebd2776e1ccc28281bac97908372f2e51ea16c70f09be24254cae795f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/71/711a2dec84a4385a82b16bd18dc9f9689aa13d6eb91218ff21b4cd33d972e455.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T044715Z-aa06`, primary cold run of a paired acquisition, recorded 2026-12-23T04:47:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c3d28fe8c052038c3d5f461cb8cd23117beb7d55b21c0f03651dfa4e6acc459f.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/94/949667f84d6415ea8c9758a28641be9fa89345f40b34bf5c3a915d0cf2f51ed1.png)

Screen measurements for test relative-line <img src="../media/52/52a4d3a894d49f1df4d60cdebc6f5bd62cda2ab2ea6c794538b3367d43fd9ce2.png" alt="cursor on a space" width="240"> <img src="../media/73/7317c4d7440c7782b883b8e664b3f55109c4006863ce4b2b51731d8a0c356f6b.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/07/0702e21a1c7704ce04a9d8829fbda235283712ddac848a47f889100411c11eac.png" alt="cursor on a space" width="240"> <img src="../media/71/715b7d963d677123d0b03dee0fa0b403282cab5a79b4755e09caad9ec48301b1.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/f7/f7c8a4d4b726446adb25d13452cf87fba4488c61c21eb2ecf7f0b01a9d32f4fb.png" alt="cursor on a space" width="240"> <img src="../media/bd/bdf82d4c052f7ef8a47832a42536447e7bf07fe6db741616d8c6f2a2199ce111.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T033924Z-8696`, primary cold run of a paired acquisition, recorded 2026-12-23T03:39:24Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a027573ac735a996dbc2aab22bdfefefeca899f4`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b36e5473ae7d01076b13709374a2f8e174495e248d89618ed778d6678eac3525.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/6e/6eca16a6c9fb3f2fdeb6878ec804754879238a8c114975c01099768d1be1d074.png)

Screen measurements for test home-of-region <img src="../media/b6/b63dcca2fcb2dab17d645f2a4cd7f307dfdda4a69e484018829fb53d843dd22c.png" alt="cursor on a space" width="240"> <img src="../media/5b/5b3ed24b463594450cb04fa5f53b48c569d35e4cc9042281a036c5a6fc2b9ee7.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/3b/3be193bc8925b139cf4a901d3f8fc42d0ac683249962ee9fdbd25b1d4b1f6843.png" alt="cursor on a space" width="240"> <img src="../media/25/256665e3f25d0feaa5d19447a2627f24f563f5d3b397fa29e726b08c56d1731b.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/02/023903ab3914251fcd78261e1004ba4235f322099febbb66a114e5c5bde42d7e.png" alt="cursor on a space" width="240"> <img src="../media/42/422fea2f3fdfc74625808e8211fae2536475949ad9ab0062635e1f64e96a1557.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/32/320bf9c7eb72812d1d241cdf900976cbd9ba06f41e465cccc728d63a2f76c75a.png" alt="cursor on a space" width="240"> <img src="../media/18/18857d244d9a97fd02a2f75325f6a30846e1aeb123a6d1c0f1c02ca95cab507b.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/61/61b4ed9dbf45d5257a57ac4159af33c3a7356931638d2c03decab6997097e876.png" alt="before reading the screen" width="240"> <img src="../media/61/61b4ed9dbf45d5257a57ac4159af33c3a7356931638d2c03decab6997097e876.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T033924Z-8696`, primary cold run of a paired acquisition, recorded 2026-12-23T03:39:24Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a027573ac735a996dbc2aab22bdfefefeca899f4`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b36e5473ae7d01076b13709374a2f8e174495e248d89618ed778d6678eac3525.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/88/880628f0e7c5c9eba31bc35917b92d01957c0d321a674d4a65dd39fd4617d7ae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/9a/9a352844ab9cbbdd56c76ac0655b50111f1c3729bfe603efdbc88c49f3cccc9a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#ind`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#nel`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#lf`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/94/94046b7d5d4a10f508d0524740e921bbf2434229e3d4c770bca25f299164479d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/ff/ffbace0efa7c37b33119f8fa8b1917164c07a28b1d692675487bc117cd96f140.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines`: Readback: printed screen contents
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin`: Readback: printed screen contents
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/b4/b4aa499cec8308594633e33a1e9a45066655444de1ba0a662f1dc590343e12a2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ✅ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/43/434b57cc18a930fa0b21ff0a0e73d755807e412e7a92657552dd0dfaf1c01862.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#above` ✅, `dec-vt220/erase/decsed-skips-protected-cells#all` ✅, `dec-vt220/erase/decsed-skips-protected-cells#below` ✅, `dec-vt220/erase/decsed-skips-protected-cells#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T123304Z-4d35`, primary cold run of a paired acquisition, recorded 2026-12-22T12:33:04Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `c9923a9fb210616513b7ec139338af0ff5cd1d07`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1355693ce6ebed5cc6a2a930f56e16dbd80a3ea2c7ab6f2178ffce8d6fe67910.
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#above`: Readback: printed screen contents
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#all`: Readback: printed screen contents
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#below`: Readback: printed screen contents
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ✅ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/06/06b71d6d68d9ece8e524ab93140b9eae164941041e3c193d181413b4854ee9b9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ✅, `dec-vt220/level/decscl-performs-soft-reset#margins` ✅, `dec-vt220/level/decscl-performs-soft-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T033924Z-8696`, primary cold run of a paired acquisition, recorded 2026-12-23T03:39:24Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a027573ac735a996dbc2aab22bdfefefeca899f4`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b36e5473ae7d01076b13709374a2f8e174495e248d89618ed778d6678eac3525.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: Readback: printed screen contents; reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## ❌ Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

![Asking which terminal generation the terminal is imitating on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/ab/abcd46445d585f27f65f6d57ce42069bf30f59c8689ae4308488672081353369.png)

**What went wrong**

- Test *level-three-seven-bit*: expected the terminal to report its `" p` setting as `ESC [ 6 3 ; 1 " p`; it reported `ESC [ 6 2 ; 1 " p`
- Test *demo*: expected the terminal to report its `" p` setting as `ESC [ 6 3 ; 1 " p`; it reported `ESC [ 6 2 ; 1 " p`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` ❌, `dec-vt320/reports/decrqss-reports-conformance-level#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T033924Z-8696`, primary cold run of a paired acquisition, recorded 2026-12-23T03:39:24Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a027573ac735a996dbc2aab22bdfefefeca899f4`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b36e5473ae7d01076b13709374a2f8e174495e248d89618ed778d6678eac3525.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: reprobed after DECSCL: level 2
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: reprobed after DECSCL: level 2
- Exact check for test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: expected `(:STATUS "\"p" :PARAMS (63 1))`; observed `(:STATUS "\"p" "62;1\"p" (:VALIDITY 1))`
- Exact check for test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: expected `(:STATUS "\"p" :PARAMS (63 1))`; observed `(:STATUS "\"p" "62;1\"p" (:VALIDITY 1))`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-echoes-request-id"></a>

## 🚫 Asking for a checksum of part of the screen

A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. Test tools use this to check what is on the screen without seeing it.

**What you should see:** The line "Terminal answered:" shows a checksum report for row 8, columns 1 to 12, tagged "pid 11" like the request, with some value after it, as the line "Correct answer:" above it describes. The value itself does not matter here. "(no answer)" means the terminal does not report checksums; a different pid means it lost the request's tag.

![Asking for a checksum of part of the screen on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/05/05b04822fcfa1e99e2e843a21b791e68efc3d98f8be5ce29a37b28a7fa8240bc.png)

**What went wrong**

- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *reply-shape*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-echoes-request-id/README.md)

<sub>`dec-vt420/checksum/decrqcra-echoes-request-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-echoes-request-id#demo` 🚫, `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T141315Z-2808`, primary cold run of a paired acquisition, recorded 2026-12-22T14:13:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f5835ed176b7b904dbdef9b35ca901469be677671d6b56793491a4e2a69fac67.
- Note from test `dec-vt420/checksum/decrqcra-echoes-request-id#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-same-text-same-sum"></a>

## 🚫 The same text gives the same checksum

A checksum is only useful if the same screen contents always give the same number. Asked for checksums of two places on the screen that hold identical text, the terminal must report the same value for both.

**What you should see:** Rows 8 and 10 both read "Hello, world". Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must be the same. Different numbers mean the checksum depends on something other than the text; "(no answer)" means the terminal does not report checksums.

![The same text gives the same checksum on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/48/48b07a204789cd0be5aa193c86fee0938cb1061afc92756485b085b37de5f916.png)

**What went wrong**

- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *equal*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *equal-with-offset*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-same-text-same-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-same-text-same-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-same-text-same-sum#demo` 🚫, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal` 🚫, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T141315Z-2808`, primary cold run of a paired acquisition, recorded 2026-12-22T14:13:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f5835ed176b7b904dbdef9b35ca901469be677671d6b56793491a4e2a69fac67.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#equal`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-one-cell-changes-sum"></a>

## 🚫 A single changed letter changes the checksum

A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values.

**What you should see:** Row 8 reads "Hello, world" and row 10 "Hello, World", with a capital W. Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must differ. Equal numbers mean the checksum missed the change; "(no answer)" means the terminal does not report checksums.

![A single changed letter changes the checksum on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/37/37c2b1a82b4074ecfd9b4b347c905a0ad75550a5e9e90906dfea464473bad5c5.png)

**What went wrong**

- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *differs*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *differs-by-blank*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-one-cell-changes-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-one-cell-changes-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo` 🚫, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs` 🚫, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T141315Z-2808`, primary cold run of a paired acquisition, recorded 2026-12-22T14:13:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f5835ed176b7b904dbdef9b35ca901469be677671d6b56793491a4e2a69fac67.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decic-inserts-columns"></a>

## ❌ Inserting blank columns

A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored.

![Inserting blank columns on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/6e/6e1607cd906dc3a3cb0039b0ca0500e447e6513020ebe2dbc05ae07cca8402f4.png)

**What went wrong**

- Test *insert*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “ABCDEFGHIJ”; expected row 5 to read “AB  CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *within-top-bottom-margins*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/edit/decic-inserts-columns/README.md)

<sub>`dec-vt420/edit/decic-inserts-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decic-inserts-columns#insert` ❌, `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decic-inserts-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/edit/decic-inserts-columns#insert`: Readback: printed screen contents
- Note from test `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins`: Readback: printed screen contents
- Note from test `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored`: Readback: printed screen contents
- Note from test `dec-vt420/edit/decic-inserts-columns#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decdc-deletes-columns"></a>

## ❌ Deleting columns

A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. Spreadsheets and tables use it to remove a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, the letters K, L and M have been removed, so N follows J directly. The top and bottom rows lie outside the margins and still show the whole alphabet. If K, L and M are still on the middle rows, the request was ignored; if they are missing from every row, the margins were ignored.

![Deleting columns on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/cb/cb370ada4f0d2af2b9f245ccd0f15a0a49f8fcdaf250e3f66637735fcfb54cf0.png)

**What went wrong**

- Test *delete*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “ABCDEFGHIJ”; expected row 5 to read “ABEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *within-top-bottom-margins*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/edit/decdc-deletes-columns/README.md)

<sub>`dec-vt420/edit/decdc-deletes-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decdc-deletes-columns#delete` ❌, `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decdc-deletes-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/edit/decdc-deletes-columns#delete`: Readback: printed screen contents
- Note from test `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins`: Readback: printed screen contents
- Note from test `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored`: Readback: printed screen contents
- Note from test `dec-vt420/edit/decdc-deletes-columns#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decscpp-selects-132-columns"></a>

## ❌ Setting the page width to 80 or 132 columns without clearing the screen

A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen.

**What you should see:** The screen is wide: on row 8 the sentence "the screen is 132 columns wide -&gt;|" ends with its bar in the last column, 132, at the far right. The line "Terminal answered:" must match the line "Correct answer: row 8, column 132" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80.

![Setting the page width to 80 or 132 columns without clearing the screen on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/63/633a27abf51384e87c0c00a9c9d211d5d0e2033982708bdc19c580cde87fe94c.png)

**What went wrong**

- Test *wide*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 132; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/geometry/decscpp-selects-132-columns/README.md)

<sub>`dec-vt420/geometry/decscpp-selects-132-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decscpp-selects-132-columns#wide` ❌, `dec-vt420/geometry/decscpp-selects-132-columns#default-is-80` ✅, `dec-vt420/geometry/decscpp-selects-132-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T225615Z-1651`, single cold capture, recorded 2026-12-19T22:56:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cbbb9acc1b130370e94443e57456f6e8c2daa33e230fad862bf4004db250a57d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decslpp-sets-lines-per-page"></a>

## ✅ Making the page taller

A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. On a VT420 the page lives in the terminal's memory and the screen shows the part around the cursor; terminals in a window simply grow taller.

**What you should see:** The page is 36 lines long: the line "this is line 36, the last line of the page" sits on the bottom row, with the cursor on it, and the report under "Correct answer:" says row 36. If the page stayed 24 lines long, that line ends up on row 24 and the report says row 24.

![Making the page taller on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/92/9257da58e9e1749bc13dec7c718da61e82cada9e6e6c883b74ac3844d5882035.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/geometry/decslpp-sets-lines-per-page/README.md)

<sub>`dec-vt420/geometry/decslpp-sets-lines-per-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decslpp-sets-lines-per-page#thirty-six` ✅, `dec-vt420/geometry/decslpp-sets-lines-per-page#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T225615Z-1651`, single cold capture, recorded 2026-12-19T22:56:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cbbb9acc1b130370e94443e57456f6e8c2daa33e230fad862bf4004db250a57d.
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

- Run `2026-12-19T225615Z-1651`, single cold capture, recorded 2026-12-19T22:56:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cbbb9acc1b130370e94443e57456f6e8c2daa33e230fad862bf4004db250a57d.

</details>

<a id="dec-vt420-keyboard-decbkm-selects-backarrow-byte"></a>

## ✅ Backarrow can send Backspace or Delete

The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Backarrow can send Backspace or Delete on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/8d/8d986bf45cd82eadc8d4ef2e0725d998edc1e5414f5debe108445b7e74b02188.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/keyboard/decbkm-selects-backarrow-byte/README.md)

<sub>`dec-vt420/keyboard/decbkm-selects-backarrow-byte` · status draft · tests `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored` ✅, `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-level-decscl-sixty-four-selects-level-four"></a>

## ❌ Choosing to work as a VT420

A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4.

**What you should see:** The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line "Terminal answered:" must match the line "Correct answer:" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; "answered nothing" or "(no answer)" means the terminal does not report its level.

![Choosing to work as a VT420 on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/24/24afcdc30e300dbdcd7d22a531bf618865751bdb70c88800698704f6b02b1d59.png)

**What went wrong**

- Test *demo*: expected the terminal to report its `" p` setting as `ESC [ 6 4 ; 1 " p`; it reported `ESC [ 6 2 ; 1 " p`
- Test *level-four*: expected the terminal to report its `" p` setting as `ESC [ 6 4 ; 1 " p`; it reported `ESC [ 6 2 ; 1 " p`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/level/decscl-sixty-four-selects-level-four/README.md)

<sub>`dec-vt420/level/decscl-sixty-four-selects-level-four` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/level/decscl-sixty-four-selects-level-four#demo` ❌, `dec-vt420/level/decscl-sixty-four-selects-level-four#level-four` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T033924Z-8696`, primary cold run of a paired acquisition, recorded 2026-12-23T03:39:24Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a027573ac735a996dbc2aab22bdfefefeca899f4`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b36e5473ae7d01076b13709374a2f8e174495e248d89618ed778d6678eac3525.
- Note from test `dec-vt420/level/decscl-sixty-four-selects-level-four#demo`: reprobed after DECSCL: level 2; This window reported level 2, stopped reporting at level 1 and reported level 2 again. It still reported level 2 after the requested switch.
- Note from test `dec-vt420/level/decscl-sixty-four-selects-level-four#level-four`: reprobed after DECSCL: level 2; This window reported level 2, stopped reporting at level 1 and reported level 2 again. It still reported level 2 after the requested switch.
- Exact check for test `dec-vt420/level/decscl-sixty-four-selects-level-four#demo`: expected `(:STATUS "\"p" :PARAMS (64 1))`; observed `(:STATUS "\"p" "62;1\"p" (:VALIDITY 1))`
- Exact check for test `dec-vt420/level/decscl-sixty-four-selects-level-four#level-four`: expected `(:STATUS "\"p" :PARAMS (64 1))`; observed `(:STATUS "\"p" "62;1\"p" (:VALIDITY 1))`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-declrmm-gates-left-right-margins"></a>

## ✅ Side margins only work after they are switched on

A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. Other terminals use the same code to save the cursor position, so the switch keeps older programs from narrowing the screen by accident.

**What you should see:** Two long sentences, on rows 6 and 12, each run in one unbroken line from column 10 to near the right edge. The first was written after side margins at columns 10 to 30 were requested while the feature was off; the second after margins were switched on, set and switched off again. If the margins took hold either time, that sentence breaks at column 30 and its end continues on the line below, starting at column 10.

![Side margins only work after they are switched on on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/b3/b3ea6ed9ef52f9fb6a1a466f4b3d040afbb50288b0bfede2ecea454c916f3e0a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/margins/declrmm-gates-left-right-margins/README.md)

<sub>`dec-vt420/margins/declrmm-gates-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/declrmm-gates-left-right-margins#ignored-while-off` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#switching-off-clears` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/declrmm-gates-left-right-margins#ignored-while-off`: Readback: printed screen contents
- Note from test `dec-vt420/margins/declrmm-gates-left-right-margins#switching-off-clears`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-sets-left-and-right-margins"></a>

## ❌ Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

**What you should see:** Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

![Setting the left and right margins on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/75/75a77963facb3874436ae36add3e10bd38856dbe473f42e241ae3b364e464bf1.png)

**What went wrong**

- Test *margins*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *clamped-by-right-margin*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-sets-left-and-right-margins/README.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-homes-cursor"></a>

## ❌ Setting side margins sends the cursor home

When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. Programs rely on this so that, after changing the margins, they know exactly where the next text will appear.

**What you should see:** A star covers the dot in the top-left corner of the screen. The cursor had been placed on row 12, column 30, on the second dot, before the side margins were set, and the star was written straight afterwards. If setting the margins did not send the cursor home, the star covers the dot on row 12 instead and the top-left dot stays visible.

![Setting side margins sends the cursor home on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/af/af64b457558e6b85bb01b5427e9bdb420caf4fb58625ff8b909fa95f9a470855.png)

**What went wrong**

- Test *with-margins*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 5
- Test *defaulted*: expected the terminal to report the cursor at row 1, column 1; it reported row 7, column 30
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-homes-cursor/README.md)

<sub>`dec-vt420/margins/decslrm-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-homes-cursor#with-margins` ❌, `dec-vt420/margins/decslrm-homes-cursor#defaulted` ❌, `dec-vt420/margins/decslrm-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-ignores-invalid-margins"></a>

## ❌ Impossible side margins are ignored

If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. Ignoring a mistaken request is safer than squeezing all the text into a strip that makes no sense.

**What you should see:** The alphabet is written between two columns of bars at columns 9 and 21: abcdefghijk on row 8, lmnopqrstuv on row 9 and wxyz on row 10, all inside the bars. Margins at columns 10 and 20 were set first, then two impossible requests were sent, which must be ignored. If one of them was obeyed, the alphabet runs straight across the bars instead of wrapping inside them.

![Impossible side margins are ignored on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/8d/8d36af20d1c463c447d544a989d892a26df65866f7eaa66f3f312af36d1ba305.png)

**What went wrong**

- Test *reversed*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *single-column*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *wrap-unchanged*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *demo*: expected the terminal to report the cursor at row 10, column 14; it reported row 8, column 36

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-ignores-invalid-margins/README.md)

<sub>`dec-vt420/margins/decslrm-ignores-invalid-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#wrap-unchanged` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: cursor position report (CPR)
- Note from test `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cup-honours-left-right-margins"></a>

## ❌ With origin mode, rows and columns count from the margins

In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen.

**What you should see:** A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen.

![With origin mode, rows and columns count from the margins on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/ea/ea4a699efd9cf6a832fc41ec2a75bf1ef2b7f3594193b402c524e3b116beb491.png)

**What went wrong**

- Test *clamped-at-right-margin*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *counts-from-margins*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held an empty cell; expected the cell at row 7, column 13 to hold “Y”; the cell at row 7, column 13 held an empty cell
- Test *demo*: expected the terminal to report the cursor at row 4, column 21; it reported row 4, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cup-honours-left-right-margins/README.md)

<sub>`dec-vt420/margins/cup-honours-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin` ❌, `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins` ❌, `dec-vt420/margins/cup-honours-left-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decawm-wraps-at-right-margin"></a>

## ❌ Text wraps at the right margin, back to the left margin

With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. This keeps text flowing inside a panel, like a column in a newspaper.

**What you should see:** The sentence "Text that reaches the right margin carries on at the left margin." is broken across four rows, up to 21 characters including spaces per row, all between the bars at columns 19 and 41. If the margins are not honoured, the sentence runs over the right bar to the screen edge and continues at the very start of the next row.

![Text wraps at the right margin, back to the left margin on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/b7/b76781a1be005262b9359febe8c608f0271db44632d5b414b6dd5b9ba4440a67.png)

**What went wrong**

- Test *wraps*: expected the terminal to report the cursor at row 5, column 20; it reported row 5, column 21
- Test *demo*: expected the terminal to report the cursor at row 9, column 22; it reported row 7, column 5

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decawm-wraps-at-right-margin/README.md)

<sub>`dec-vt420/margins/decawm-wraps-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decawm-wraps-at-right-margin#wraps` ❌, `dec-vt420/margins/decawm-wraps-at-right-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cr-returns-to-left-margin"></a>

## ❌ Carriage return goes back to the left margin

A carriage return sends the cursor back to the start of the line. With side margins set, the start of the line is the left margin when the cursor is inside the margins, and the edge of the screen when the cursor is to the left of them. Programs that write a panel line by line depend on this to start every line inside the panel.

**What you should see:** On rows 6, 7 and 8 a star covers the dot in column 10, the left margin: each star was written after a carriage return from column 30. On row 10 a star covers the dot in column 1: that carriage return came from column 5, left of the margin. If carriage return ignores the margin, the stars on rows 6 to 8 land in column 1 and their dots stay visible; if it always goes to the margin, the star on row 10 lands in column 10.

![Carriage return goes back to the left margin on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/3b/3bc67c5032e3a7e88587cf80f77d2661ec5f1e106d6406b857893d1675645a39.png)

**What went wrong**

- Test *inside-margins*: expected the terminal to report the cursor at row 5, column 10; it reported row 5, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 8, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cr-returns-to-left-margin/README.md)

<sub>`dec-vt420/margins/cr-returns-to-left-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cr-returns-to-left-margin#inside-margins` ❌, `dec-vt420/margins/cr-returns-to-left-margin#left-of-margin` ✅, `dec-vt420/margins/cr-returns-to-left-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ind-scrolls-only-margin-box"></a>

## ❌ Scrolling stays inside the margin box

When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. This is what lets a program scroll one pane of a split screen while the panes beside it stand still.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. Inside the frame the letters moved up one row, so the rows there read b, c, d, e and then a blank row at the bottom; outside the frame, on both sides, the rows still read a to e. If the whole lines scrolled, the side parts moved up too and the bottom row is blank all the way across.

![Scrolling stays inside the margin box on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/de/de37a850ade7506f565218f27ad713992be5e8f04e40ec62d899613d0b33db1f.png)

**What went wrong**

- Test *index*: expected row 2 to read “BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB”; row 2 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 3 to read “CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC”; row 3 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 4 to read “DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD”; row 4 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 5 to read “EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE”; row 5 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”; expected row 6 to read “FFFFFFFFF           FFFFFFFFFF”; row 6 was blank
- Test *line-feed*: expected row 2 to read “BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB”; row 2 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 3 to read “CCCCCCCCC           CCCCCCCCCC”; row 3 was blank
- Test *demo*: expected row 6 to read “         aaaaaaaaaaaaaaaaaaa|bbbbbbbbbbbbbbbbbbbbb|aaaaaaaaaaaaaaaaaaa”; row 6 read “         bbbbbbbbbbbbbbbbbbb|bbbbbbbbbbbbbbbbbbbbb|bbbbbbbbbbbbbbbbbbb”; expected row 10 to read “         eeeeeeeeeeeeeeeeeee|                     |eeeeeeeeeeeeeeeeeee”; row 10 was blank

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/ind-scrolls-only-margin-box/README.md)

<sub>`dec-vt420/margins/ind-scrolls-only-margin-box` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ind-scrolls-only-margin-box#index` ❌, `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed` ❌, `dec-vt420/margins/ind-scrolls-only-margin-box#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/ind-scrolls-only-margin-box#index`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ind-scrolls-only-margin-box#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ich-dch-stay-inside-margins"></a>

## ❌ Inserting and deleting characters stays inside the side margins

When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. With the cursor outside the margins nothing happens. This lets an editor change one pane of a split screen without disturbing the pane next to it.

**What you should see:** Rows 8 and 10 each hold a line of letters between two bars, with arrows outside the bars on both sides. On row 8 three blanks were inserted after "abcde": the letters after them moved right and the last three letters (2, 3, 4) were pushed out at the right bar. On row 10 three letters (f, g, h) were deleted: the rest moved left and a three-column gap opened just before the right bar. The bars and the arrows did not move. If the margins are ignored, the right bar and its arrows shift right on row 8 and left on row 10.

![Inserting and deleting characters stays inside the side margins on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/d6/d640f04d7ca79705ef131c8419ef693d243388a8752317e8210ce599492922f0.png)

**What went wrong**

- Test *insert*: expected row 5 to read “ABCDEFGHIJK  LMNOPQRUVWXYZ0123”; row 5 read “ABCDEFGHIJK  LMNOPQRSTUVWXYZ0123”
- Test *delete*: expected row 5 to read “ABCDEFGHIJKNOPQRST  UVWXYZ0123”; row 5 read “ABCDEFGHIJKNOPQRSTUVWXYZ0123”
- Test *outside-ignored*: expected row 5 to read “ABCDEFGHIJKLMNOPQRSTUVWXYZ0123”; row 5 read “ABCDGHIJKLMNOPQRSTUVWX  YZ0123”
- Test *demo*: expected row 8 to read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcde   fghijklmnopqrstuvwxyz01|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 8 read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcde   fghijklmnopqrstuvwxyz01234|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 10 to read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcdeijklmnopqrstuvwxyz01234   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 10 read “&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|abcdeijklmnopqrstuvwxyz01234|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/ich-dch-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/ich-dch-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ich-dch-stay-inside-margins#insert` ❌, `dec-vt420/margins/ich-dch-stay-inside-margins#delete` ❌, `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored` ❌, `dec-vt420/margins/ich-dch-stay-inside-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#insert`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#delete`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-il-dl-stay-inside-margins"></a>

## ❌ Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

![Inserting and deleting lines stays inside the side margins on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/16/168b48b49a9cda83a7a7de7c07a1bbb13119524e2d323d48745f8a26ccd80ccc.png)

**What went wrong**

- Test *insert*: expected row 3 to read “CCCCCCCCC           CCCCCCCCCC”; row 3 was blank; expected row 4 to read “DDDDDDDDDCCCCCCCCCCCDDDDDDDDDD”; row 4 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 5 to read “EEEEEEEEEDDDDDDDDDDDEEEEEEEEEE”; row 5 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 6 to read “FFFFFFFFFEEEEEEEEEEEFFFFFFFFFF”; row 6 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 7 to read “         FFFFFFFFFFF”; row 7 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”
- Test *delete*: expected row 3 to read “CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC”; row 3 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 4 to read “DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD”; row 4 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 5 to read “EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE”; row 5 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”; expected row 6 to read “FFFFFFFFF           FFFFFFFFFF”; row 6 was blank
- Test *demo*: expected row 7 to read “         bbbbbbbbbbbbbbbbbbb|                     |bbbbbbbbbbbbbbbbbbb”; row 7 was blank; expected row 10 to read “         eeeeeeeeeeeeeeeeeee|ddddddddddddddddddddd|eeeeeeeeeeeeeeeeeee”; row 10 read “         ddddddddddddddddddd|ddddddddddddddddddddd|ddddddddddddddddddd”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/il-dl-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/il-dl-stay-inside-margins#insert` ❌, `dec-vt420/margins/il-dl-stay-inside-margins#delete` ❌, `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#insert`: Readback: printed screen contents
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#delete`: Readback: printed screen contents
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored`: Readback: printed screen contents
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#demo`: Readback: printed screen contents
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

- Run `2026-12-23T044715Z-aa06`, primary cold run of a paired acquisition, recorded 2026-12-23T04:47:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c3d28fe8c052038c3d5f461cb8cd23117beb7d55b21c0f03651dfa4e6acc459f.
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

- Run `2026-12-23T044715Z-aa06`, primary cold run of a paired acquisition, recorded 2026-12-23T04:47:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c3d28fe8c052038c3d5f461cb8cd23117beb7d55b21c0f03651dfa4e6acc459f.
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-rectangles-deccra-copies-rectangle"></a>

## ❌ Copying a block of text to another place

A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections.

**What you should see:** Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box.

![Copying a block of text to another place on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/f9/f98f701e0a5adc46260c2151ecb7ead4a775b2eca1bbf589baf4e4dd52b7df9e.png)

**What went wrong**

- Test *copy*: expected row 10 to read “                             abcde”; row 10 was blank; expected row 11 to read “                             fghij”; row 11 was blank
- Test *demo*: expected row 6 to read “         +-----+                                 +-----+”; row 6 read “         +-----+                                 .......”; expected row 7 to read “         |ABCDE|                                 |ABCDE|”; row 7 read “         |ABCDE|                                 .......”; expected row 8 to read “         +-----+                                 +-----+”; row 8 read “         +-----+                                 .......”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccra-copies-rectangle/README.md)

<sub>`dec-vt420/rectangles/deccra-copies-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/deccra-copies-rectangle#copy` ❌, `dec-vt420/rectangles/deccra-copies-rectangle#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/rectangles/deccra-copies-rectangle#copy`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccra-copies-rectangle#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decfra-fills-rectangle"></a>

## ❌ Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

**What you should see:** A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

![Filling a block of the screen with one character on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/35/3508f1985df6e6666be328452e3eaba000a47e2d53dc0282442f3145c2f7b3a0.png)

**What went wrong**

- Test *fill*: expected row 5 to read “         \*\*\*\*\*”; row 5 was blank; expected row 6 to read “012345678\*\*\*\*\*EFGHIJ”; row 6 read “0123456789ABCDEFGHIJ”; expected row 7 to read “         \*\*\*\*\*”; row 7 was blank
- Test *demo*: expected row 7 to read “                            |#####################|”; row 7 read “                            |.....................|”; expected row 9 to read “                            |#####################|”; row 9 read “                            |.....................|”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decfra-fills-rectangle/README.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decfra-fills-rectangle#fill` ❌, `dec-vt420/rectangles/decfra-fills-rectangle#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/rectangles/decfra-fills-rectangle#fill`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decfra-fills-rectangle#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decera-erases-rectangle"></a>

## ❌ Erasing a block of the screen

A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines.

**What you should see:** A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken.

![Erasing a block of the screen on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/db/db924b0ab3ac3cead2158701dea2b92370711a5a34fc759e966a62601b7854f9.png)

**What went wrong**

- Test *erase*: expected row 5 to read “012345678     EFGHIJ”; row 5 read “0123456789ABCDEFGHIJ”; expected row 6 to read “012345678     EFGHIJ”; row 6 read “0123456789ABCDEFGHIJ”
- Test *demo*: expected row 8 to read “                   ##########                     ##########”; row 8 read “                   #########################################”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decera-erases-rectangle/README.md)

<sub>`dec-vt420/rectangles/decera-erases-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decera-erases-rectangle#erase` ❌, `dec-vt420/rectangles/decera-erases-rectangle#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/rectangles/decera-erases-rectangle#erase`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decera-erases-rectangle#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsera-skips-protected-cells"></a>

## ❌ Erasing a block but keeping protected text

Text can be marked as protected when it is written. A selective block erase then clears a rectangle of the screen but leaves protected text in place, which is how forms keep their labels while the answers typed into them are cleared.

**What you should see:** Row 8 shows only the words THESE WORDS WERE PROTECTED; the rows of x's on rows 8 and 10 have been erased. The words were written as protected text between unprotected x's, and the whole area was then selectively erased. If the protected words are gone too, protection was ignored; if x's remain, the erase did not happen.

![Erasing a block but keeping protected text on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/f2/f23d0df8b17a6518fcc27aa1eed7ad0c6bb53c84181fbcfee2f1815dbc59e86e.png)

**What went wrong**

- Test *demo*: expected the cell at row 8, column 10 to hold an empty cell; the cell at row 8, column 10 held “x”; expected the cell at row 8, column 48 to hold an empty cell; the cell at row 8, column 48 held “x”; expected the cell at row 10, column 10 to hold an empty cell; the cell at row 10, column 10 held “x”; expected the cell at row 10, column 57 to hold an empty cell; the cell at row 10, column 57 held “x”
- Test *selective*: expected the cell at row 5, column 10 to hold an empty cell; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold an empty cell; the cell at row 5, column 11 held “A”; expected the cell at row 5, column 12 to hold an empty cell; the cell at row 5, column 12 held “A”; expected the cell at row 5, column 13 to hold an empty cell; the cell at row 5, column 13 held “A”; expected the cell at row 5, column 14 to hold an empty cell; the cell at row 5, column 14 held “A”; expected the cell at row 5, column 20 to hold an empty cell; the cell at row 5, column 20 held “A”; expected the cell at row 5, column 21 to hold an empty cell; the cell at row 5, column 21 held “A”; expected the cell at row 5, column 22 to hold an empty cell; the cell at row 5, column 22 held “A”; expected the cell at row 5, column 23 to hold an empty cell; the cell at row 5, column 23 held “A”; expected the cell at row 5, column 24 to hold an empty cell; the cell at row 5, column 24 held “A”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decsera-skips-protected-cells/README.md)

<sub>`dec-vt420/rectangles/decsera-skips-protected-cells` · status verified-provisional · tests `dec-vt420/rectangles/decsera-skips-protected-cells#demo` ❌, `dec-vt420/rectangles/decsera-skips-protected-cells#selective` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T123304Z-4d35`, primary cold run of a paired acquisition, recorded 2026-12-22T12:33:04Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `c9923a9fb210616513b7ec139338af0ff5cd1d07`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1355693ce6ebed5cc6a2a930f56e16dbd80a3ea2c7ab6f2178ffce8d6fe67910.
- Note from test `dec-vt420/rectangles/decsera-skips-protected-cells#demo`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decsera-skips-protected-cells#selective`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ❌ Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

![Highlighting a block of text that is already on the screen on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/7a/7ac0ed5823db74843d3d1a0ce0e83f9da1d0cdb076e04ec44b53aee76a49afae.gif)

*No change seen during 4.0 seconds (target region).*

**What went wrong**

- Test *set-clear-blink*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”
- Test *bold*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”
- Test *clear-then-reverse*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”; expected the cell at row 5, column 14 to hold “E”; the cell at row 5, column 14 held “E”
- Test *demo*: expected the cell at row 8, column 34 to hold “T”; the cell at row 8, column 34 held “T”; expected the cell at row 8, column 51 to hold “D”; the cell at row 8, column 51 held “D”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status verified-provisional · tests `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ❌, `dec-vt420/rectangles/deccara-changes-attributes#bold` ❌, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ❌, `dec-vt420/rectangles/deccara-changes-attributes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#bold`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#demo`: A readable cell in the recorded print contradicts the expected style. Screen print cannot show the attributes of the blank cell at row 8, column 33.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ❌ Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

![Flipping highlighting on and off over a block of text on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/d1/d14a0d9d7f16dc756ffcd628604595f14bb783abfa6fec6a3dd0edaaf88ecc89.gif)

*No change seen during 4.0 seconds (target region).*

**What went wrong**

- Test *toggle-blink*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”
- Test *toggle-bold*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”; expected the cell at row 5, column 13 to hold “D”; the cell at row 5, column 13 held “D”
- Test *demo*: expected the cell at row 10, column 10 to hold “p”; the cell at row 10, column 10 held “p”; expected the cell at row 10, column 23 to hold “R”; the cell at row 10, column 23 held “R”; expected the cell at row 10, column 36 to hold “S”; the cell at row 10, column 36 held “S”; expected the cell at row 10, column 49 to hold “s”; the cell at row 10, column 49 held “s”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status verified-provisional · tests `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ❌, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ❌, `dec-vt420/rectangles/decrara-reverses-attributes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#demo`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ❌ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/18/18c35138ce274d7f0ea3566c4fae4506100d726adae241588b13e3be73b5c996.png)

**What went wrong**

- Test *rectangle*: expected the cell at row 5, column 4 to hold “D”; the cell at row 5, column 4 held “D”; expected the cell at row 5, column 6 to hold “F”; the cell at row 5, column 6 held “F”; expected the cell at row 6, column 5 to hold “E”; the cell at row 6, column 5 held “E”
- Test *stream*: expected the cell at row 5, column 4 to hold “D”; the cell at row 5, column 4 held “D”; expected the cell at row 5, column 8 to hold “H”; the cell at row 5, column 8 held “H”; expected the cell at row 6, column 2 to hold “B”; the cell at row 6, column 2 held “B”; expected the cell at row 6, column 6 to hold “F”; the cell at row 6, column 6 held “F”
- Test *demo*: expected the cell at row 8, column 12 to hold “h”; the cell at row 8, column 12 held “h”; expected the cell at row 12, column 46 to hold “b”; the cell at row 12, column 46 held “b”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status verified-provisional · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120211Z-6c5d`, single session with resets between cases, recorded 2026-12-19T12:02:11Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`: Readback: screen grid attributes read through the screen print route; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decrqde-reports-displayed-extent"></a>

## 🚫 Asking how much of the page is on view

A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. Programs use the answer to find out the size of the window they are drawing in.

**What you should see:** The terminal was asked how much of the page it shows. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 2 4 ; 8 0 ; 1 ; 1 ; 1 " w: 24 lines and 80 columns, starting at column 1, line 1, of page 1. "(no answer)" means the terminal does not support the request; other numbers mean it reported the wrong size or position.

![Asking how much of the page is on view on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/1b/1b03fd4a9b9e94c316d1d72e952d65df64bdc04967880a6a65ac58bad1f16f97.png)

**What went wrong**

- Test *extent*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

One behaviour on this card relies on this one and was not scored: [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decrqde-reports-displayed-extent/README.md)

<sub>`dec-vt420/reports/decrqde-reports-displayed-extent` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decrqde-reports-displayed-extent#extent` 🚫, `dec-vt420/reports/decrqde-reports-displayed-extent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T225615Z-1651`, single cold capture, recorded 2026-12-19T22:56:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cbbb9acc1b130370e94443e57456f6e8c2daa33e230fad862bf4004db250a57d.
- Note from test `dec-vt420/reports/decrqde-reports-displayed-extent#extent`: no reply before the sentinel
- Note from test `dec-vt420/reports/decrqde-reports-displayed-extent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## ❌ Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/4b/4b67155a253cc6ed1bee8e7a7c151a66281c54e0a8ee8f4afcaf75adca0e8768.png)

**What went wrong**

- Test *position-and-page*: expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ ? 5 ; 1 0 R`
- Test *demo*: expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ ? 5 ; 1 0 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` ❌, `dec-vt420/reports/decxcpr-reports-page#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T044715Z-aa06`, primary cold run of a paired acquisition, recorded 2026-12-23T04:47:15Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c3d28fe8c052038c3d5f461cb8cd23117beb7d55b21c0f03651dfa4e6acc459f.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-da3-reports-unit-id"></a>

## 🚫 Asking for the terminal's unit number

Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. The answer is a short message holding eight hexadecimal digits.

**What you should see:** The terminal was asked for its unit number. The line "Terminal answered:" shows ESC P ! | followed by eight hexadecimal digits (0 to 9 and A to F) and ESC \\, like the example in the line "Correct answer:" above it; the digits themselves differ from terminal to terminal (xterm reports zeros). "(no answer)" means the terminal does not support the request.

![Asking for the terminal's unit number on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/85/852780696a6ee85ac95980f08a0e0097578b19f46c632117412b7635401b6e29.png)

**What went wrong**

- Test *unit-id*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *explicit-zero*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/da3-reports-unit-id/README.md)

<sub>`dec-vt420/reports/da3-reports-unit-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/da3-reports-unit-id#unit-id` 🚫, `dec-vt420/reports/da3-reports-unit-id#explicit-zero` 🚫, `dec-vt420/reports/da3-reports-unit-id#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120247Z-e170`, single session with resets between cases, recorded 2026-12-19T12:02:47Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/reports/da3-reports-unit-id#unit-id`: no reply before the sentinel
- Note from test `dec-vt420/reports/da3-reports-unit-id#explicit-zero`: no reply before the sentinel
- Note from test `dec-vt420/reports/da3-reports-unit-id#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-scroll-decfi-scrolls-left-at-right-margin"></a>

## ❌ Stepping right, or scrolling sideways at the right margin

This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the left: it starts with 3 instead of 0, and three blank columns stand before the right bar. The arrows and bars did not move. If the text inside is still 0123456789ABCDEFGHIJK, the sideways scroll did not happen; if the arrows moved, it ignored the margins.

![Stepping right, or scrolling sideways at the right margin on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/29/2939db02cee04fd2649cd405c4600617cd2f477e4b8a3a67a7a3db95de3c32c0.png)

**What went wrong**

- Test *moves-right*: expected the terminal to report the cursor at row 5, column 11; it reported row 5, column 10
- Test *scrolls-at-right-margin*: expected row 5 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/scroll/decfi-scrolls-left-at-right-margin/README.md)

<sub>`dec-vt420/scroll/decfi-scrolls-left-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#moves-right` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#scrolls-at-right-margin` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120247Z-e170`, single session with resets between cases, recorded 2026-12-19T12:02:47Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#scrolls-at-right-margin`: Readback: printed screen contents
- Note from test `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-scroll-decbi-scrolls-right-at-left-margin"></a>

## ❌ Stepping left, or scrolling sideways at the left margin

This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the right: three blank columns stand after the left bar, then 0123456789ABCDEFGH; the last three characters, I, J and K, were pushed out at the right bar. The arrows and bars did not move. If the text inside still starts with 0 right after the left bar, the sideways scroll did not happen.

![Stepping left, or scrolling sideways at the left margin on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/5c/5caf09ed02e4a2c3a1f443e4a34834a26666995a18b5ceecd48e9d934b217a60.png)

**What went wrong**

- Test *moves-left*: expected the terminal to report the cursor at row 5, column 9; it reported row 5, column 10
- Test *scrolls-at-left-margin*: expected row 5 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/scroll/decbi-scrolls-right-at-left-margin/README.md)

<sub>`dec-vt420/scroll/decbi-scrolls-right-at-left-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#moves-left` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#scrolls-at-left-margin` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120247Z-e170`, single session with resets between cases, recorded 2026-12-19T12:02:47Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#scrolls-at-left-margin`: Readback: printed screen contents
- Note from test `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#demo`: Readback: printed screen contents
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
| dec-vt420 | 37.0% (17/46) | 97.9% (46/47) | 49 | 17 | 24 | 0 | 5 | 1 | 2 | 0 |
| dec-vt420 (own) | 9.7% (3/31) | 96.9% (31/32) | 34 | 3 | 23 | 0 | 5 | 1 | 2 | 0 |
| dec-vt320 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (6/6, n<10) | 100% (6/6) | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 100% (11/11) | 100% (11/11) | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | 9.7% (3/31) | 96.9% (31/32) | 34 | 3 | 23 | 0 | 5 | 1 | 2 | 0 |
| cumulative L1–L4 | 37.0% (17/46) | 97.9% (46/47) | 49 | 17 | 24 | 0 | 5 | 1 | 2 | 0 |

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

- Run `2026-12-23T044715Z-aa06`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-23T033924Z-8696`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-22T141315Z-2808`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-22T123304Z-4d35`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- protection in screen prints: `:xterm-412`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text protection checks, ttest prints the same letters before, during and after changing their protection flags. On xterm 412 an extra reset before an otherwise plain letter identifies its stored flag. The text remaining after an erase is checked separately.
- Run `2026-12-19T225615Z-1651`: single cold capture · no level limit · 4 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T120247Z-e170`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T120211Z-6c5d`: single session with resets between cases · no level limit · 28 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
