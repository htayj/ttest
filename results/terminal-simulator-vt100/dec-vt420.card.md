# How Genuine VT100 firmware (emulated) did against DEC VT420 (DEC Level 4)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 49 behaviours: 9 pass, 27 fail, 5 unsupported, 8 unobservable. Of the unobservable ones: 8 blocked by another check.

<sub>Verification of the rules themselves: 3 verified; 8 verified-provisional; 35 awaiting re-verification; 3 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt420`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 49 of the 221 behaviours in [DEC VT420 (DEC Level 4)](../../library/README.md#dec-vt420) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 172 have not been run on Genuine VT100 firmware (emulated) for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ❌ fail | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ⏸️ blocked by another check | [Inserting and deleting characters stays inside the side margins](#dec-vt420-margins-ich-dch-stay-inside-margins) | Not scored: it relies on [“Opening a gap in a row”](#ecma-48-edit-ich-inserts-blank-characters), which came out fail on this terminal. |
| ❌ fail | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ❌ fail | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ⏸️ blocked by another check | [Inserting and deleting lines stays inside the side margins](#dec-vt420-margins-il-dl-stay-inside-margins) | Not scored: it relies on [“Inserting lines inside a scrolling region”](#dec-vt102-edit-il-stays-inside-scrolling-region), which came out fail on this terminal. |
| ❌ fail | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ❌ fail | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ⏸️ blocked by another check | [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells) | Not scored: it relies on [“Selective erase of the screen spares protected text”](#dec-vt220-erase-decsed-skips-protected-cells), which came out fail on this terminal. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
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
| ❌ fail | [Copying a block of text to another place](#dec-vt420-rectangles-deccra-copies-rectangle) | A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. |
| ❌ fail | [Filling a block of the screen with one character](#dec-vt420-rectangles-decfra-fills-rectangle) | A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character. |
| ❌ fail | [Erasing a block of the screen](#dec-vt420-rectangles-decera-erases-rectangle) | A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. |
| ❌ fail | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. |
| ❌ fail | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ❌ fail | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |
| 🚫 unsupported | [Asking how much of the page is on view](#dec-vt420-reports-decrqde-reports-displayed-extent) | A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. |
| ⏸️ blocked by another check | [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen) | Not scored: it relies on [“Asking how much of the page is on view”](#dec-vt420-reports-decrqde-reports-displayed-extent), which came out unsupported on this terminal. |
| 🚫 unsupported | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| ⏸️ blocked by another check | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page), [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | Not scored: they rely on [“Asking where the cursor is, including the page”](#dec-vt420-reports-decxcpr-reports-page), which came out unsupported on this terminal. |
| ❌ fail | [Asking for the terminal's unit number](#dec-vt420-reports-da3-reports-unit-id) | Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. |
| ❌ fail | [Stepping right, or scrolling sideways at the right margin](#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window. |
| ❌ fail | [Stepping left, or scrolling sideways at the left margin](#dec-vt420-scroll-decbi-scrolls-right-at-left-margin) | This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Genuine VT100 firmware (emulated) (test demo)](../media/4f/4f0ac7f5ee3fad620db61de4aea0990f3c1920f9335ff24083e86a37b1076417.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153903Z-614f`, single session with resets between cases, recorded 2026-12-19T15:39:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ❌ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on Genuine VT100 firmware (emulated) (test demo)](../media/fc/fcb2876b688fc5b6a89921709c9d2d2e316b9ac6498b37a385425d43562a7953.png)

**What went wrong**

- Test *by-count*: expected row 5 to read “AB  CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *no-parameter*: expected row 5 to read “AB CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *demo*: expected row 8 to read “Terminal's result:   ABCDEFGHI     JKLMNOPQRSTUVWXYZ”; row 8 read “Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ”

One behaviour on this card relies on this one and was not scored: [Inserting and deleting characters stays inside the side margins](#dec-vt420-margins-ich-dch-stay-inside-margins).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ❌, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ❌, `ecma-48/edit/ich-inserts-blank-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153903Z-614f`, single session with resets between cases, recorded 2026-12-19T15:39:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ❌ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on Genuine VT100 firmware (emulated) (test demo)](../media/fe/fec9435f5a41688ac7c226428504be7a545b3a0a96a5a5bb5d63b1bb9aef765a.png)

**What went wrong**

- Test *by-count*: expected row 5 to read “ABEFGHIJ”; row 5 read “ABCDEFGHIJ”; expected the cell at row 5, column 10 to hold an empty cell; the cell at row 5, column 10 held “J”
- Test *no-parameter*: expected row 5 to read “ABDEFGHIJ”; row 5 read “ABCDEFGHIJ”; expected the cell at row 5, column 10 to hold an empty cell; the cell at row 5, column 10 held “J”
- Test *demo*: expected row 8 to read “Terminal's result:   ABCDEFGHIOPQRSTUVWXYZ”; row 8 read “Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ❌, `ecma-48/edit/dch-deletes-characters#no-parameter` ❌, `ecma-48/edit/dch-deletes-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153903Z-614f`, single session with resets between cases, recorded 2026-12-19T15:39:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Genuine VT100 firmware (emulated) (test demo)](../media/56/5635de2ad33024bf005af2fa84ff5c6f715513f6dd5542e5525a348b24e1b590.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T022343Z-1398`, primary cold run of a paired acquisition, recorded 2026-12-21T02:23:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Genuine VT100 firmware (emulated) (test demo)](../media/83/83ff01c0fd62264ebe0a8913168f5921d6be668d8728e0497459b1c506c2e939.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T022343Z-1398`, primary cold run of a paired acquisition, recorded 2026-12-21T02:23:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/1f/1f91322ec9a73858d6c16ec43db23ec0ac3aab43529e89871e60a0d4a0a0ae6e.png)

Screen measurements for test relative-line <img src="../media/01/0130754643c8018de118ba4d32078c0b923ac236a6ff5830a55f8059cf315a62.png" alt="cursor on a space" width="240"> <img src="../media/01/0130754643c8018de118ba4d32078c0b923ac236a6ff5830a55f8059cf315a62.png" alt="cursor on a space" width="240"> <img src="../media/2a/2a866cb5615f03042ffba82b788e21df97a63769087a6b462669dae6907d2807.png" alt="cursor on a space" width="240"> <img src="../media/01/0130754643c8018de118ba4d32078c0b923ac236a6ff5830a55f8059cf315a62.png" alt="cursor on a space" width="240"> <img src="../media/01/0130754643c8018de118ba4d32078c0b923ac236a6ff5830a55f8059cf315a62.png" alt="cursor on a space" width="240"> <img src="../media/2a/2a866cb5615f03042ffba82b788e21df97a63769087a6b462669dae6907d2807.png" alt="cursor on a space" width="240"> <img src="../media/d9/d9a965f500b698f5fbb63f3567ca979cb6d2502acc50ff89e9cfa9d1fad62eea.png" alt="cursor on A" width="240"> <img src="../media/d9/d9a965f500b698f5fbb63f3567ca979cb6d2502acc50ff89e9cfa9d1fad62eea.png" alt="cursor on A" width="240"> <img src="../media/2a/2a866cb5615f03042ffba82b788e21df97a63769087a6b462669dae6907d2807.png" alt="cursor on A" width="240"> <img src="../media/d9/d9a965f500b698f5fbb63f3567ca979cb6d2502acc50ff89e9cfa9d1fad62eea.png" alt="cursor on A" width="240"> <img src="../media/d9/d9a965f500b698f5fbb63f3567ca979cb6d2502acc50ff89e9cfa9d1fad62eea.png" alt="cursor on A" width="240"> <img src="../media/2a/2a866cb5615f03042ffba82b788e21df97a63769087a6b462669dae6907d2807.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/57/5707e363407079ea4244c1c9c456c494297e8040534358a8fecd17e253e23948.png" alt="cursor on a space" width="240"> <img src="../media/57/5707e363407079ea4244c1c9c456c494297e8040534358a8fecd17e253e23948.png" alt="cursor on a space" width="240"> <img src="../media/dd/dd33008441c9081e5e04474da82cb9c194afc1f8bce9ede1f9fa7a6c433873b8.png" alt="cursor on a space" width="240"> <img src="../media/57/5707e363407079ea4244c1c9c456c494297e8040534358a8fecd17e253e23948.png" alt="cursor on a space" width="240"> <img src="../media/57/5707e363407079ea4244c1c9c456c494297e8040534358a8fecd17e253e23948.png" alt="cursor on a space" width="240"> <img src="../media/dd/dd33008441c9081e5e04474da82cb9c194afc1f8bce9ede1f9fa7a6c433873b8.png" alt="cursor on a space" width="240"> <img src="../media/a9/a940006d275de143337420aa1b8eef857ed6633f0b4be58144ac9792d6303ba8.png" alt="cursor on A" width="240"> <img src="../media/a9/a940006d275de143337420aa1b8eef857ed6633f0b4be58144ac9792d6303ba8.png" alt="cursor on A" width="240"> <img src="../media/dd/dd33008441c9081e5e04474da82cb9c194afc1f8bce9ede1f9fa7a6c433873b8.png" alt="cursor on A" width="240"> <img src="../media/a9/a940006d275de143337420aa1b8eef857ed6633f0b4be58144ac9792d6303ba8.png" alt="cursor on A" width="240"> <img src="../media/a9/a940006d275de143337420aa1b8eef857ed6633f0b4be58144ac9792d6303ba8.png" alt="cursor on A" width="240"> <img src="../media/dd/dd33008441c9081e5e04474da82cb9c194afc1f8bce9ede1f9fa7a6c433873b8.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/75/75e50daecd671acda3f432238bcff318ba56ac9335308f37448ccf430f919f39.png" alt="cursor on a space" width="240"> <img src="../media/75/75e50daecd671acda3f432238bcff318ba56ac9335308f37448ccf430f919f39.png" alt="cursor on a space" width="240"> <img src="../media/1a/1a1d77dd0b86714232828bd79c0272cb1a23bfddca0186f863628e35160d1a90.png" alt="cursor on a space" width="240"> <img src="../media/75/75e50daecd671acda3f432238bcff318ba56ac9335308f37448ccf430f919f39.png" alt="cursor on a space" width="240"> <img src="../media/75/75e50daecd671acda3f432238bcff318ba56ac9335308f37448ccf430f919f39.png" alt="cursor on a space" width="240"> <img src="../media/1a/1a1d77dd0b86714232828bd79c0272cb1a23bfddca0186f863628e35160d1a90.png" alt="cursor on a space" width="240"> <img src="../media/78/783153ca7888c9888141fec345d6e112bb28ffeb8822058261a50a38d030fb8a.png" alt="cursor on A" width="240"> <img src="../media/78/783153ca7888c9888141fec345d6e112bb28ffeb8822058261a50a38d030fb8a.png" alt="cursor on A" width="240"> <img src="../media/1a/1a1d77dd0b86714232828bd79c0272cb1a23bfddca0186f863628e35160d1a90.png" alt="cursor on A" width="240"> <img src="../media/78/783153ca7888c9888141fec345d6e112bb28ffeb8822058261a50a38d030fb8a.png" alt="cursor on A" width="240"> <img src="../media/78/783153ca7888c9888141fec345d6e112bb28ffeb8822058261a50a38d030fb8a.png" alt="cursor on A" width="240"> <img src="../media/1a/1a1d77dd0b86714232828bd79c0272cb1a23bfddca0186f863628e35160d1a90.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T022343Z-1398`, primary cold run of a paired acquisition, recorded 2026-12-21T02:23:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/b1/b1f6ad233404e80b24a5d8fb864d00221752798b7bb65e2be94b0d5040d599d1.png)

Screen measurements for test home-of-region <img src="../media/4b/4b877233724e52ded4bb231edb85c30eb14eebaace0954e371f13a6150fa1c92.png" alt="cursor on a space" width="240"> <img src="../media/4b/4b877233724e52ded4bb231edb85c30eb14eebaace0954e371f13a6150fa1c92.png" alt="cursor on a space" width="240"> <img src="../media/af/affd2bfee42299c8ecc170e4a6d305ce3f35eba168c7dc18abc39c5cc96e14e8.png" alt="cursor on a space" width="240"> <img src="../media/4b/4b877233724e52ded4bb231edb85c30eb14eebaace0954e371f13a6150fa1c92.png" alt="cursor on a space" width="240"> <img src="../media/4b/4b877233724e52ded4bb231edb85c30eb14eebaace0954e371f13a6150fa1c92.png" alt="cursor on a space" width="240"> <img src="../media/af/affd2bfee42299c8ecc170e4a6d305ce3f35eba168c7dc18abc39c5cc96e14e8.png" alt="cursor on a space" width="240"> <img src="../media/d9/d983b54817986508490c7a3c681e0ddec0e7bdbcace2e9424f0880cd743b2faa.png" alt="cursor on A" width="240"> <img src="../media/d9/d983b54817986508490c7a3c681e0ddec0e7bdbcace2e9424f0880cd743b2faa.png" alt="cursor on A" width="240"> <img src="../media/af/affd2bfee42299c8ecc170e4a6d305ce3f35eba168c7dc18abc39c5cc96e14e8.png" alt="cursor on A" width="240"> <img src="../media/d9/d983b54817986508490c7a3c681e0ddec0e7bdbcace2e9424f0880cd743b2faa.png" alt="cursor on A" width="240"> <img src="../media/d9/d983b54817986508490c7a3c681e0ddec0e7bdbcace2e9424f0880cd743b2faa.png" alt="cursor on A" width="240"> <img src="../media/af/affd2bfee42299c8ecc170e4a6d305ce3f35eba168c7dc18abc39c5cc96e14e8.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/33/3336514c3e49e28c33e004d03853b29e868a3f68415a804eaf22c078129855e9.png" alt="cursor on a space" width="240"> <img src="../media/33/3336514c3e49e28c33e004d03853b29e868a3f68415a804eaf22c078129855e9.png" alt="cursor on a space" width="240"> <img src="../media/9c/9c8ee40d9d25e09f71d6762b02b1af12281f6456dad56a43d82a40952483a8a9.png" alt="cursor on a space" width="240"> <img src="../media/33/3336514c3e49e28c33e004d03853b29e868a3f68415a804eaf22c078129855e9.png" alt="cursor on a space" width="240"> <img src="../media/33/3336514c3e49e28c33e004d03853b29e868a3f68415a804eaf22c078129855e9.png" alt="cursor on a space" width="240"> <img src="../media/9c/9c8ee40d9d25e09f71d6762b02b1af12281f6456dad56a43d82a40952483a8a9.png" alt="cursor on a space" width="240"> <img src="../media/d0/d03d8eed4e4e5288cd5683618e587f68d7e1d13b3dfabbf11f1331cbf38ed71c.png" alt="cursor on A" width="240"> <img src="../media/d0/d03d8eed4e4e5288cd5683618e587f68d7e1d13b3dfabbf11f1331cbf38ed71c.png" alt="cursor on A" width="240"> <img src="../media/9c/9c8ee40d9d25e09f71d6762b02b1af12281f6456dad56a43d82a40952483a8a9.png" alt="cursor on A" width="240"> <img src="../media/d0/d03d8eed4e4e5288cd5683618e587f68d7e1d13b3dfabbf11f1331cbf38ed71c.png" alt="cursor on A" width="240"> <img src="../media/d0/d03d8eed4e4e5288cd5683618e587f68d7e1d13b3dfabbf11f1331cbf38ed71c.png" alt="cursor on A" width="240"> <img src="../media/9c/9c8ee40d9d25e09f71d6762b02b1af12281f6456dad56a43d82a40952483a8a9.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/8e/8e42cc7c6288372689487106bb27ab73131411abdb605f260232f6995df239d0.png" alt="cursor on a space" width="240"> <img src="../media/8e/8e42cc7c6288372689487106bb27ab73131411abdb605f260232f6995df239d0.png" alt="cursor on a space" width="240"> <img src="../media/c9/c9243ade69d889c8bb08dd99d8813f2ffd830df4d97e42c6544c28908ee74278.png" alt="cursor on a space" width="240"> <img src="../media/8e/8e42cc7c6288372689487106bb27ab73131411abdb605f260232f6995df239d0.png" alt="cursor on a space" width="240"> <img src="../media/8e/8e42cc7c6288372689487106bb27ab73131411abdb605f260232f6995df239d0.png" alt="cursor on a space" width="240"> <img src="../media/c9/c9243ade69d889c8bb08dd99d8813f2ffd830df4d97e42c6544c28908ee74278.png" alt="cursor on a space" width="240"> <img src="../media/5d/5d58362ad3f3b65437ce453f5374bcbf9868f30d2a7c71a17e1aa23d958dbbcd.png" alt="cursor on A" width="240"> <img src="../media/5d/5d58362ad3f3b65437ce453f5374bcbf9868f30d2a7c71a17e1aa23d958dbbcd.png" alt="cursor on A" width="240"> <img src="../media/c9/c9243ade69d889c8bb08dd99d8813f2ffd830df4d97e42c6544c28908ee74278.png" alt="cursor on A" width="240"> <img src="../media/5d/5d58362ad3f3b65437ce453f5374bcbf9868f30d2a7c71a17e1aa23d958dbbcd.png" alt="cursor on A" width="240"> <img src="../media/5d/5d58362ad3f3b65437ce453f5374bcbf9868f30d2a7c71a17e1aa23d958dbbcd.png" alt="cursor on A" width="240"> <img src="../media/c9/c9243ade69d889c8bb08dd99d8813f2ffd830df4d97e42c6544c28908ee74278.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/79/7951a8f1c43af74a76e7e7c0877f68166d6dc39b0e6cf084dedf4d1cdb25f764.png" alt="cursor on a space" width="240"> <img src="../media/79/7951a8f1c43af74a76e7e7c0877f68166d6dc39b0e6cf084dedf4d1cdb25f764.png" alt="cursor on a space" width="240"> <img src="../media/0f/0f7fa7f67ac2610da6d11a56a3375fb99dd37ef1eb60a517ca1d1845013b90af.png" alt="cursor on a space" width="240"> <img src="../media/79/7951a8f1c43af74a76e7e7c0877f68166d6dc39b0e6cf084dedf4d1cdb25f764.png" alt="cursor on a space" width="240"> <img src="../media/79/7951a8f1c43af74a76e7e7c0877f68166d6dc39b0e6cf084dedf4d1cdb25f764.png" alt="cursor on a space" width="240"> <img src="../media/0f/0f7fa7f67ac2610da6d11a56a3375fb99dd37ef1eb60a517ca1d1845013b90af.png" alt="cursor on a space" width="240"> <img src="../media/d5/d52baff1d5f61749c73a1647e2b10022936ae11bce56aba7d1e4b88378583034.png" alt="cursor on A" width="240"> <img src="../media/d5/d52baff1d5f61749c73a1647e2b10022936ae11bce56aba7d1e4b88378583034.png" alt="cursor on A" width="240"> <img src="../media/0f/0f7fa7f67ac2610da6d11a56a3375fb99dd37ef1eb60a517ca1d1845013b90af.png" alt="cursor on A" width="240"> <img src="../media/d5/d52baff1d5f61749c73a1647e2b10022936ae11bce56aba7d1e4b88378583034.png" alt="cursor on A" width="240"> <img src="../media/d5/d52baff1d5f61749c73a1647e2b10022936ae11bce56aba7d1e4b88378583034.png" alt="cursor on A" width="240"> <img src="../media/0f/0f7fa7f67ac2610da6d11a56a3375fb99dd37ef1eb60a517ca1d1845013b90af.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="after reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T022343Z-1398`, primary cold run of a paired acquisition, recorded 2026-12-21T02:23:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Genuine VT100 firmware (emulated) (test demo)](../media/36/364985f3a591e87c659ea6e500c59647075c3eeca9f481632c6cdb40c2568634.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153903Z-614f`, single session with resets between cases, recorded 2026-12-19T15:39:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/26/26efcc1546e82b15e108cd5cc5d40f7fc5a4a798bf3d973a11ffcae032bd6e3a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153903Z-614f`, single session with resets between cases, recorded 2026-12-19T15:39:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Genuine VT100 firmware (emulated) (test demo)](../media/25/25faa5f7548ac7b01e1fc0424859c7e505cdc272974058c4f5f36b4e8a39ec17.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#demo` ✅, `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T022343Z-1398`, primary cold run of a paired acquisition, recorded 2026-12-21T02:23:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ❌ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/ec/ecc2981299ec1f81dd7f901a4f12a653861289d410f3e7dfa9126218b55a2edc.png)

**What went wrong**

- Test *two-lines*: expected row 7 to read “”; row 7 read “r7”; expected row 8 to read “”; row 8 read “r8”; expected row 9 to read “r7”; row 9 read “r9”; expected row 10 to read “r8”; row 10 read “r10”
- Test *count-past-bottom-margin*: expected row 8 to read “”; row 8 read “r8”; expected row 9 to read “”; row 9 read “r9”; expected row 10 to read “”; row 10 read “r10”
- Test *demo*: expected row 12 to read “”; row 12 read “row 12  moves down two rows, to row 14”; expected row 13 to read “”; row 13 read “row 13  moves down two rows, to row 15”; expected row 14 to read “row 12  moves down two rows, to row 14”; row 14 read “row 14  pushed out of the region: must vanish”; expected row 15 to read “row 13  moves down two rows, to row 15”; row 15 read “row 15  bottom of the region: must vanish”

One behaviour on this card relies on this one and was not scored: [Inserting and deleting lines stays inside the side margins](#dec-vt420-margins-il-dl-stay-inside-margins).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ❌, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ❌, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ❌ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/ab/abb3adab6265ed70ecc5aac45c3d5f96ba440c3e1e1c4741b624a796aa1c386c.png)

**What went wrong**

- Test *two-lines*: expected row 7 to read “r9”; row 7 read “r7”; expected row 8 to read “r10”; row 8 read “r8”; expected row 9 to read “”; row 9 read “r9”; expected row 10 to read “”; row 10 read “r10”
- Test *count-past-bottom-margin*: expected row 8 to read “”; row 8 read “r8”; expected row 9 to read “”; row 9 read “r9”; expected row 10 to read “”; row 10 read “r10”
- Test *demo*: expected row 12 to read “row 14  moves up two rows, to row 12”; row 12 read “row 12  deleted: must vanish”; expected row 13 to read “row 15  bottom of the region: moves up to row 13”; row 13 read “row 13  deleted: must vanish”; expected row 14 to read “”; row 14 read “row 14  moves up two rows, to row 12”; expected row 15 to read “”; row 15 read “row 15  bottom of the region: moves up to row 13”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ❌, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ❌, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ❌ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on Genuine VT100 firmware (emulated) (test demo)](../media/af/af539e6bcc5a9b05f0a61a679a25876b934a2ec1fdc901c538a2cce0bb9ee453.png)

**What went wrong**

- Test *above*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell; expected the cell at row 3, column 6 to hold “f”; the cell at row 3, column 6 held “q”
- Test *all*: expected the cell at row 3, column 5 to hold “E”; the cell at row 3, column 5 held an empty cell; expected the cell at row 3, column 6 to hold “F”; the cell at row 3, column 6 held an empty cell
- Test *below*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 1, column 1 to hold “S”; the cell at row 1, column 1 held an empty cell; expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 7, column 1 to hold “C”; the cell at row 7, column 1 held an empty cell

One behaviour on this card relies on this one and was not scored: [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#above` ❌, `dec-vt220/erase/decsed-skips-protected-cells#all` ❌, `dec-vt220/erase/decsed-skips-protected-cells#below` ❌, `dec-vt220/erase/decsed-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131809Z-3299`, primary cold run of a paired acquisition, recorded 2026-12-22T13:18:09Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `101f4f082ba608fa5c4482f32e5bbf2410f5959a`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b992b43ddef2227e1c6653a36812b11faffb5529ebebca0e9f5087b6e0472c0a.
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

![Choosing a compatibility level also tidies up the terminal on Genuine VT100 firmware (emulated) (test demo)](../media/c4/c4c4c4eeb66ed8322df8e018e0795efb4e38bd700949b690834175ea46e05c87.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2

2 behaviours on this card rely on this one and were not scored: [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt420-checksum-decrqcra-echoes-request-id"></a>

## 🚫 Asking for a checksum of part of the screen

A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. Test tools use this to check what is on the screen without seeing it.

**What you should see:** The line "Terminal answered:" shows a checksum report for row 8, columns 1 to 12, tagged "pid 11" like the request, with some value after it, as the line "Correct answer:" above it describes. The value itself does not matter here. "(no answer)" means the terminal does not report checksums; a different pid means it lost the request's tag.

![Asking for a checksum of part of the screen on Genuine VT100 firmware (emulated) (test demo)](../media/59/59a2e1ea61c8efc9738768684653af80f7601538fa0bbc2e97a8bdf93d2f572b.png)

**What went wrong**

- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *reply-shape*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-echoes-request-id/README.md)

<sub>`dec-vt420/checksum/decrqcra-echoes-request-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-echoes-request-id#demo` 🚫, `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T152731Z-add2`, primary cold run of a paired acquisition, recorded 2026-12-22T15:27:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
- Note from test `dec-vt420/checksum/decrqcra-echoes-request-id#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-same-text-same-sum"></a>

## 🚫 The same text gives the same checksum

A checksum is only useful if the same screen contents always give the same number. Asked for checksums of two places on the screen that hold identical text, the terminal must report the same value for both.

**What you should see:** Rows 8 and 10 both read "Hello, world". Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must be the same. Different numbers mean the checksum depends on something other than the text; "(no answer)" means the terminal does not report checksums.

![The same text gives the same checksum on Genuine VT100 firmware (emulated) (test demo)](../media/c4/c481c811f47479a8166e2cc45ecc9ba12d3a0cf562d6fed47e250004ece94627.png)

**What went wrong**

- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *equal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *equal-with-offset*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-same-text-same-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-same-text-same-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-same-text-same-sum#demo` 🚫, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal` 🚫, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T152731Z-add2`, primary cold run of a paired acquisition, recorded 2026-12-22T15:27:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#equal`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-one-cell-changes-sum"></a>

## 🚫 A single changed letter changes the checksum

A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values.

**What you should see:** Row 8 reads "Hello, world" and row 10 "Hello, World", with a capital W. Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must differ. Equal numbers mean the checksum missed the change; "(no answer)" means the terminal does not report checksums.

![A single changed letter changes the checksum on Genuine VT100 firmware (emulated) (test demo)](../media/50/50a9e18caab7090af8820ced43c64397e60edfe0bc6b4ed08b69853f3499f9b5.png)

**What went wrong**

- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *differs*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Test *differs-by-blank*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-one-cell-changes-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-one-cell-changes-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo` 🚫, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs` 🚫, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T152731Z-add2`, primary cold run of a paired acquisition, recorded 2026-12-22T15:27:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Note from test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT420 screen checksum (DECRQCRA). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decic-inserts-columns"></a>

## ❌ Inserting blank columns

A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored.

![Inserting blank columns on Genuine VT100 firmware (emulated) (test demo)](../media/fa/faab9fffd9bf754820942e4eab2cc83c92ba36774e4990a9f404ca573bf89e54.png)

**What went wrong**

- Test *insert*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “AB}DEFGHIJ”; expected row 5 to read “AB  CDEFGHIJ”; row 5 read “ABCDEFGHIJ”; expected the cursor at row 4, column 3; the cursor was at row 4, column 4
- Test *within-top-bottom-margins*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “AB}DEFGHIJ”
- Test *outside-margins-ignored*: expected row 5 to read “ABCDEFGHIJ”; row 5 read “AB}DEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/edit/decic-inserts-columns/README.md)

<sub>`dec-vt420/edit/decic-inserts-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decic-inserts-columns#insert` ❌, `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored` ❌, `dec-vt420/edit/decic-inserts-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decdc-deletes-columns"></a>

## ❌ Deleting columns

A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. Spreadsheets and tables use it to remove a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, the letters K, L and M have been removed, so N follows J directly. The top and bottom rows lie outside the margins and still show the whole alphabet. If K, L and M are still on the middle rows, the request was ignored; if they are missing from every row, the margins were ignored.

![Deleting columns on Genuine VT100 firmware (emulated) (test demo)](../media/a2/a2f19706a8e141eba9acf0d86f8802b1ab9af70f23ad16ed4a71ca5622e43a88.png)

**What went wrong**

- Test *delete*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “AB~DEFGHIJ”; expected row 5 to read “ABEFGHIJ”; row 5 read “ABCDEFGHIJ”; expected the cursor at row 4, column 3; the cursor was at row 4, column 4
- Test *within-top-bottom-margins*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “AB~DEFGHIJ”
- Test *outside-margins-ignored*: expected row 5 to read “ABCDEFGHIJ”; row 5 read “AB~DEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/edit/decdc-deletes-columns/README.md)

<sub>`dec-vt420/edit/decdc-deletes-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decdc-deletes-columns#delete` ❌, `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored` ❌, `dec-vt420/edit/decdc-deletes-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decscpp-selects-132-columns"></a>

## ❌ Setting the page width to 80 or 132 columns without clearing the screen

A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen.

**What you should see:** The screen is wide: on row 8 the sentence "the screen is 132 columns wide -&gt;|" ends with its bar in the last column, 132, at the far right. The line "Terminal answered:" must match the line "Correct answer: row 8, column 132" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80.

![Setting the page width to 80 or 132 columns without clearing the screen on Genuine VT100 firmware (emulated) (test demo)](../media/cb/cbec2bd6cca420a53cd10b75129babbb35951e8711e3dd2902e03780eebd5b34.png)

**What went wrong**

- Test *wide*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 132; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/geometry/decscpp-selects-132-columns/README.md)

<sub>`dec-vt420/geometry/decscpp-selects-132-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decscpp-selects-132-columns#wide` ❌, `dec-vt420/geometry/decscpp-selects-132-columns#default-is-80` ✅, `dec-vt420/geometry/decscpp-selects-132-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decslpp-sets-lines-per-page"></a>

## ❌ Making the page taller

A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. On a VT420 the page lives in the terminal's memory and the screen shows the part around the cursor; terminals in a window simply grow taller.

**What you should see:** The page is 36 lines long: the line "this is line 36, the last line of the page" sits on the bottom row, with the cursor on it, and the report under "Correct answer:" says row 36. If the page stayed 24 lines long, that line ends up on row 24 and the report says row 24.

![Making the page taller on Genuine VT100 firmware (emulated) (test demo)](../media/bd/bd6f8914e5c600e5cf7446f7051076383005da6a3c66664d857e05ca2f66e253.png)

**What went wrong**

- Test *thirty-six*: expected the terminal to report the cursor at row 36, column 1; it reported row 24, column 1
- Test *demo*: expected the terminal to report the cursor at row 36, column 43; it reported row 24, column 43

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/geometry/decslpp-sets-lines-per-page/README.md)

<sub>`dec-vt420/geometry/decslpp-sets-lines-per-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decslpp-sets-lines-per-page#thirty-six` ❌, `dec-vt420/geometry/decslpp-sets-lines-per-page#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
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

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt420-keyboard-decbkm-selects-backarrow-byte"></a>

## ❌ Backarrow can send Backspace or Delete

The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Backarrow can send Backspace or Delete on Genuine VT100 firmware (emulated) (test demo)](../media/be/be7710c568659bda4eeda15333d09203f1652d0b16f6bcb786f53481261e6850.png)

**What went wrong**

- Test *scored*: expected the terminal to send `0x7F`; it sent `0x08`
- Test *demo*: expected the terminal to send `0x7F`; it sent `0x08`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/keyboard/decbkm-selects-backarrow-byte/README.md)

<sub>`dec-vt420/keyboard/decbkm-selects-backarrow-byte` · status draft · tests `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored` ❌, `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Exact check for test `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored`: expected `(:INPUT (:BYTES 127))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo`: expected `(:INPUT (:BYTES 127))`; input bytes `0x08 (fail) [hex: 08] (gui)`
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

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt420-margins-declrmm-gates-left-right-margins"></a>

## ✅ Side margins only work after they are switched on

A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. Other terminals use the same code to save the cursor position, so the switch keeps older programs from narrowing the screen by accident.

**What you should see:** Two long sentences, on rows 6 and 12, each run in one unbroken line from column 10 to near the right edge. The first was written after side margins at columns 10 to 30 were requested while the feature was off; the second after margins were switched on, set and switched off again. If the margins took hold either time, that sentence breaks at column 30 and its end continues on the line below, starting at column 10.

*No screenshot was captured for this behaviour in this run.*

![Side margins only work after they are switched on on Genuine VT100 firmware (emulated) (test demo)](../media/df/df1a496f87a379c4cc57125522051dab7586a3d8030400a7bffe9da80a039a04.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/margins/declrmm-gates-left-right-margins/README.md)

<sub>`dec-vt420/margins/declrmm-gates-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/declrmm-gates-left-right-margins#ignored-while-off` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#switching-off-clears` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-sets-left-and-right-margins"></a>

## ❌ Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

**What you should see:** Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

![Setting the left and right margins on Genuine VT100 firmware (emulated) (test demo)](../media/f2/f2e2a0a8ad0fc101549ea6903a8798698f9b769476e301bf6515ae70791ccb4b.png)

**What went wrong**

- Test *margins*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *clamped-by-right-margin*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-sets-left-and-right-margins/README.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-homes-cursor"></a>

## ❌ Setting side margins sends the cursor home

When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. Programs rely on this so that, after changing the margins, they know exactly where the next text will appear.

**What you should see:** A star covers the dot in the top-left corner of the screen. The cursor had been placed on row 12, column 30, on the second dot, before the side margins were set, and the star was written straight afterwards. If setting the margins did not send the cursor home, the star covers the dot on row 12 instead and the top-left dot stays visible.

![Setting side margins sends the cursor home on Genuine VT100 firmware (emulated) (test demo)](../media/9a/9ae21eebac019566825cb497c1b48f38b2a85c2242eafb09f00dfe6d017bb591.png)

**What went wrong**

- Test *with-margins*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 5
- Test *defaulted*: expected the terminal to report the cursor at row 1, column 1; it reported row 7, column 30
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-homes-cursor/README.md)

<sub>`dec-vt420/margins/decslrm-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-homes-cursor#with-margins` ❌, `dec-vt420/margins/decslrm-homes-cursor#defaulted` ❌, `dec-vt420/margins/decslrm-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-ignores-invalid-margins"></a>

## ❌ Impossible side margins are ignored

If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. Ignoring a mistaken request is safer than squeezing all the text into a strip that makes no sense.

**What you should see:** The alphabet is written between two columns of bars at columns 9 and 21: abcdefghijk on row 8, lmnopqrstuv on row 9 and wxyz on row 10, all inside the bars. Margins at columns 10 and 20 were set first, then two impossible requests were sent, which must be ignored. If one of them was obeyed, the alphabet runs straight across the bars instead of wrapping inside them.

*No screenshot was captured for this behaviour in this run.*

![Impossible side margins are ignored on Genuine VT100 firmware (emulated) (test demo)](../media/1e/1e516070b37a01e80b778076897357e7f1983c4bcb64f6edf66ac5c3bdcebcd8.png)

**What went wrong**

- Test *wrap-unchanged*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *reversed*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *single-column*: expected the terminal to report the cursor at row 6, column 11; it reported row 5, column 22
- Test *demo*: expected the terminal to report the cursor at row 10, column 14; it reported row 8, column 36

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-ignores-invalid-margins/README.md)

<sub>`dec-vt420/margins/decslrm-ignores-invalid-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-ignores-invalid-margins#wrap-unchanged` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column` ❌, `dec-vt420/margins/decslrm-ignores-invalid-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed`: Readback: cursor position report (CPR)
- Note from test `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cup-honours-left-right-margins"></a>

## ❌ With origin mode, rows and columns count from the margins

In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen.

**What you should see:** A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen.

*No screenshot was captured for this behaviour in this run.*

![With origin mode, rows and columns count from the margins on Genuine VT100 firmware (emulated) (test demo)](../media/3c/3c54d42b4e0e7e369d4b7062f15eddbda9126fd2172236ac1eca966684a69b49.png)

**What went wrong**

- Test *counts-from-margins*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held an empty cell; expected the cell at row 7, column 13 to hold “Y”; the cell at row 7, column 13 held an empty cell
- Test *clamped-at-right-margin*: expected the terminal to report the cursor at row 1, column 11; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 4, column 21; it reported row 4, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cup-honours-left-right-margins/README.md)

<sub>`dec-vt420/margins/cup-honours-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins` ❌, `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin` ❌, `dec-vt420/margins/cup-honours-left-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decawm-wraps-at-right-margin"></a>

## ❌ Text wraps at the right margin, back to the left margin

With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. This keeps text flowing inside a panel, like a column in a newspaper.

**What you should see:** The sentence "Text that reaches the right margin carries on at the left margin." is broken across four rows, up to 21 characters including spaces per row, all between the bars at columns 19 and 41. If the margins are not honoured, the sentence runs over the right bar to the screen edge and continues at the very start of the next row.

![Text wraps at the right margin, back to the left margin on Genuine VT100 firmware (emulated) (test demo)](../media/bd/bda0a5cd8c3be7750562fa260ef17ac6e84c8099016507758ec07f440642769c.png)

**What went wrong**

- Test *wraps*: expected the terminal to report the cursor at row 5, column 20; it reported row 5, column 21
- Test *demo*: expected the terminal to report the cursor at row 9, column 22; it reported row 7, column 5

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decawm-wraps-at-right-margin/README.md)

<sub>`dec-vt420/margins/decawm-wraps-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decawm-wraps-at-right-margin#wraps` ❌, `dec-vt420/margins/decawm-wraps-at-right-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cr-returns-to-left-margin"></a>

## ❌ Carriage return goes back to the left margin

A carriage return sends the cursor back to the start of the line. With side margins set, the start of the line is the left margin when the cursor is inside the margins, and the edge of the screen when the cursor is to the left of them. Programs that write a panel line by line depend on this to start every line inside the panel.

**What you should see:** On rows 6, 7 and 8 a star covers the dot in column 10, the left margin: each star was written after a carriage return from column 30. On row 10 a star covers the dot in column 1: that carriage return came from column 5, left of the margin. If carriage return ignores the margin, the stars on rows 6 to 8 land in column 1 and their dots stay visible; if it always goes to the margin, the star on row 10 lands in column 10.

![Carriage return goes back to the left margin on Genuine VT100 firmware (emulated) (test demo)](../media/a7/a7816504882c72cfe68582e63349b977bb569c7961ac5893d4baf5aca44ed323.png)

**What went wrong**

- Test *inside-margins*: expected the terminal to report the cursor at row 5, column 10; it reported row 5, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 8, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cr-returns-to-left-margin/README.md)

<sub>`dec-vt420/margins/cr-returns-to-left-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cr-returns-to-left-margin#inside-margins` ❌, `dec-vt420/margins/cr-returns-to-left-margin#left-of-margin` ✅, `dec-vt420/margins/cr-returns-to-left-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ind-scrolls-only-margin-box"></a>

## ❌ Scrolling stays inside the margin box

When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. This is what lets a program scroll one pane of a split screen while the panes beside it stand still.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. Inside the frame the letters moved up one row, so the rows there read b, c, d, e and then a blank row at the bottom; outside the frame, on both sides, the rows still read a to e. If the whole lines scrolled, the side parts moved up too and the bottom row is blank all the way across.

![Scrolling stays inside the margin box on Genuine VT100 firmware (emulated) (test demo)](../media/62/622f6ec2378d03857bfc78f5de9a423661f59d821b18b2e2251bd9e58d99a461.png)

**What went wrong**

- Test *index*: expected row 2 to read “BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB”; row 2 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 3 to read “CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC”; row 3 read “DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD”; expected row 4 to read “DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD”; row 4 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; expected row 5 to read “EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE”; row 5 read “FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF”; expected row 6 to read “FFFFFFFFF           FFFFFFFFFF”; row 6 was blank
- Test *line-feed*: expected row 2 to read “BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB”; row 2 read “CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC”; expected row 3 to read “CCCCCCCCC           CCCCCCCCCC”; row 3 was blank
- Test *demo*: expected row 6 to read “         aaaaaaaaaaaaaaaaaaa|bbbbbbbbbbbbbbbbbbbbb|aaaaaaaaaaaaaaaaaaa”; row 6 read “         bbbbbbbbbbbbbbbbbbb|bbbbbbbbbbbbbbbbbbbbb|bbbbbbbbbbbbbbbbbbb”; expected row 10 to read “         eeeeeeeeeeeeeeeeeee|                     |eeeeeeeeeeeeeeeeeee”; row 10 was blank

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/ind-scrolls-only-margin-box/README.md)

<sub>`dec-vt420/margins/ind-scrolls-only-margin-box` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ind-scrolls-only-margin-box#index` ❌, `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed` ❌, `dec-vt420/margins/ind-scrolls-only-margin-box#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ich-dch-stay-inside-margins"></a>

## ⏸️ Inserting and deleting characters stays inside the side margins

When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. With the cursor outside the margins nothing happens. This lets an editor change one pane of a split screen without disturbing the pane next to it.

**What you should see:** Rows 8 and 10 each hold a line of letters between two bars, with arrows outside the bars on both sides. On row 8 three blanks were inserted after "abcde": the letters after them moved right and the last three letters (2, 3, 4) were pushed out at the right bar. On row 10 three letters (f, g, h) were deleted: the rest moved left and a three-column gap opened just before the right bar. The bars and the arrows did not move. If the margins are ignored, the right bar and its arrows shift right on row 8 and left on row 10.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Opening a gap in a row”](#ecma-48-edit-ich-inserts-blank-characters), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/margins/ich-dch-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/ich-dch-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ich-dch-stay-inside-margins#insert` ⏸️, `dec-vt420/margins/ich-dch-stay-inside-margins#delete` ⏸️, `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored` ⏸️, `dec-vt420/margins/ich-dch-stay-inside-margins#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt420-margins-il-dl-stay-inside-margins"></a>

## ⏸️ Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Inserting lines inside a scrolling region”](#dec-vt102-edit-il-stays-inside-scrolling-region), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/margins/il-dl-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/il-dl-stay-inside-margins#insert` ⏸️, `dec-vt420/margins/il-dl-stay-inside-margins#delete` ⏸️, `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored` ⏸️, `dec-vt420/margins/il-dl-stay-inside-margins#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt420-pages-np-moves-to-home-of-next-page"></a>

## ⏸️ Turning to the next page of the terminal's memory

A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows a page with just the line "Page 2: the terminal turned to a new, empty page." at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Asking where the cursor is, including the page”](#dec-vt420-reports-decxcpr-reports-page), which came out unsupported on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md)

<sub>`dec-vt420/pages/np-moves-to-home-of-next-page` · status draft · tests `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page` ⏸️, `dec-vt420/pages/np-moves-to-home-of-next-page#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt420-pages-pp-moves-to-home-of-preceding-page"></a>

## ⏸️ Turning back to the previous page of the terminal's memory

A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows page 1 again: the title and the explanation written there, with the line "Back on page 1" on row 10. Page 2 was used in between and its text, "This is page 2", is not on the screen. If the terminal has no pages, both texts are mixed on one screen.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Asking where the cursor is, including the page”](#dec-vt420-reports-decxcpr-reports-page), which came out unsupported on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md)

<sub>`dec-vt420/pages/pp-moves-to-home-of-preceding-page` · status draft · tests `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page` ⏸️, `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt420-rectangles-deccra-copies-rectangle"></a>

## ❌ Copying a block of text to another place

A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections.

**What you should see:** Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box.

![Copying a block of text to another place on Genuine VT100 firmware (emulated) (test demo)](../media/6a/6a963efe61cf50992c246816b0197a0bc894f464333e168cb1be70f04da36047.png)

**What went wrong**

- Test *copy*: expected row 10 to read “                             abcde”; row 10 was blank; expected row 11 to read “                             fghij”; row 11 was blank; expected the cursor at row 20, column 1; the cursor was at row 20, column 2
- Test *demo*: expected row 6 to read “         +-----+                                 +-----+”; row 6 read “         +-----+                                 .......”; expected row 7 to read “         |ABCDE|                                 |ABCDE|”; row 7 read “         |ABCDE|                                 .......”; expected row 8 to read “         +-----+                                 +-----+”; row 8 read “         +-----+                                 .......”; expected the cursor at row 20, column 1; the cursor was at row 20, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccra-copies-rectangle/README.md)

<sub>`dec-vt420/rectangles/deccra-copies-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/deccra-copies-rectangle#copy` ❌, `dec-vt420/rectangles/deccra-copies-rectangle#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decfra-fills-rectangle"></a>

## ❌ Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

**What you should see:** A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

![Filling a block of the screen with one character on Genuine VT100 firmware (emulated) (test demo)](../media/73/73a2f123720529acbd95ea72314b094be91ee02c612e5af37609c7cb50a1b140.png)

**What went wrong**

- Test *fill*: expected row 5 to read “         \*\*\*\*\*”; row 5 was blank; expected row 6 to read “012345678\*\*\*\*\*EFGHIJ”; row 6 read “0123456789ABCDEFGHIJ”; expected row 7 to read “         \*\*\*\*\*”; row 7 was blank; expected the cursor at row 20, column 1; the cursor was at row 20, column 2
- Test *demo*: expected row 7 to read “                            |#####################|”; row 7 read “                            |.....................|”; expected row 9 to read “                            |#####################|”; row 9 read “                            |.....................|”; expected the cursor at row 20, column 1; the cursor was at row 20, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decfra-fills-rectangle/README.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decfra-fills-rectangle#fill` ❌, `dec-vt420/rectangles/decfra-fills-rectangle#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decera-erases-rectangle"></a>

## ❌ Erasing a block of the screen

A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines.

**What you should see:** A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken.

![Erasing a block of the screen on Genuine VT100 firmware (emulated) (test demo)](../media/13/13b4ca49629af2107372532005f5f00c0e4280c91344399e0dbe7284983f4a0b.png)

**What went wrong**

- Test *erase*: expected row 5 to read “012345678     EFGHIJ”; row 5 read “0123456789ABCDEFGHIJ”; expected row 6 to read “012345678     EFGHIJ”; row 6 read “0123456789ABCDEFGHIJ”; expected the cursor at row 20, column 1; the cursor was at row 20, column 2
- Test *demo*: expected row 8 to read “                   ##########                     ##########”; row 8 read “                   #########################################”; expected the cursor at row 20, column 1; the cursor was at row 20, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decera-erases-rectangle/README.md)

<sub>`dec-vt420/rectangles/decera-erases-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decera-erases-rectangle#erase` ❌, `dec-vt420/rectangles/decera-erases-rectangle#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ❌ Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

![Highlighting a block of text that is already on the screen on Genuine VT100 firmware (emulated) (test demo)](../media/54/545ae1183560f2326d34bc9f93c69ef1151d75bd579538e5becda3581827912c.gif)

*No change seen during 4.1 seconds (target region).*

Screen measurements for test bold <img src="../media/42/424fd10588bd43f88c7935c21f45ed7a9c721e252c1d5421ee99c29881f4d4a2.png" alt="VT100 character reference" width="240"> <img src="../media/42/424fd10588bd43f88c7935c21f45ed7a9c721e252c1d5421ee99c29881f4d4a2.png" alt="VT100 character reference" width="240"> <img src="../media/83/831104fc821b21a67adc17b2015aa38222aa282db9f86e989aa783fb6ce6f220.png" alt="VT100 character reference" width="240"> <img src="../media/42/424fd10588bd43f88c7935c21f45ed7a9c721e252c1d5421ee99c29881f4d4a2.png" alt="VT100 character reference" width="240"> <img src="../media/42/424fd10588bd43f88c7935c21f45ed7a9c721e252c1d5421ee99c29881f4d4a2.png" alt="VT100 character reference" width="240"> <img src="../media/83/831104fc821b21a67adc17b2015aa38222aa282db9f86e989aa783fb6ce6f220.png" alt="VT100 character reference" width="240"> <img src="../media/19/1979b4ac04ba4424ceb3c71a04b88db50856ee26de3ce6acc09b1e36ed19f88e.png" alt="VT100 cursor blink" width="240"> <img src="../media/19/1979b4ac04ba4424ceb3c71a04b88db50856ee26de3ce6acc09b1e36ed19f88e.png" alt="VT100 cursor blink" width="240"> <img src="../media/bc/bce19bcc8152c07b65b7b8630e961f3ed77ad5a4d6e1619dd08ce35977ff9b23.png" alt="VT100 cursor blink" width="240"> <img src="../media/19/1979b4ac04ba4424ceb3c71a04b88db50856ee26de3ce6acc09b1e36ed19f88e.png" alt="VT100 cursor blink" width="240"> <img src="../media/19/1979b4ac04ba4424ceb3c71a04b88db50856ee26de3ce6acc09b1e36ed19f88e.png" alt="VT100 cursor blink" width="240"> <img src="../media/bc/bce19bcc8152c07b65b7b8630e961f3ed77ad5a4d6e1619dd08ce35977ff9b23.png" alt="VT100 cursor blink" width="240"> <img src="../media/a4/a4837de9bcd7df81e4f9a6d678a555a50fd911b3853f86c8633f0fdf6984397d.png" alt="VT100 cursor blink" width="240"> <img src="../media/a4/a4837de9bcd7df81e4f9a6d678a555a50fd911b3853f86c8633f0fdf6984397d.png" alt="VT100 cursor blink" width="240"> <img src="../media/bc/bce19bcc8152c07b65b7b8630e961f3ed77ad5a4d6e1619dd08ce35977ff9b23.png" alt="VT100 cursor blink" width="240"> <img src="../media/a4/a4837de9bcd7df81e4f9a6d678a555a50fd911b3853f86c8633f0fdf6984397d.png" alt="VT100 cursor blink" width="240"> <img src="../media/a4/a4837de9bcd7df81e4f9a6d678a555a50fd911b3853f86c8633f0fdf6984397d.png" alt="VT100 cursor blink" width="240"> <img src="../media/bc/bce19bcc8152c07b65b7b8630e961f3ed77ad5a4d6e1619dd08ce35977ff9b23.png" alt="VT100 cursor blink" width="240">

Screen measurements for test clear-then-reverse <img src="../media/96/96d6656776a75530981d1c611b4d16f6104e5b77670df25be122cbfb67cea575.png" alt="VT100 character reference" width="240"> <img src="../media/96/96d6656776a75530981d1c611b4d16f6104e5b77670df25be122cbfb67cea575.png" alt="VT100 character reference" width="240"> <img src="../media/b8/b8e7eb4457132afc4d4f24f887c43232bbe025bccbbadb3449221b808938dca8.png" alt="VT100 character reference" width="240"> <img src="../media/96/96d6656776a75530981d1c611b4d16f6104e5b77670df25be122cbfb67cea575.png" alt="VT100 character reference" width="240"> <img src="../media/96/96d6656776a75530981d1c611b4d16f6104e5b77670df25be122cbfb67cea575.png" alt="VT100 character reference" width="240"> <img src="../media/b8/b8e7eb4457132afc4d4f24f887c43232bbe025bccbbadb3449221b808938dca8.png" alt="VT100 character reference" width="240"> <img src="../media/95/95fe097c12e142f9e19c8b3cfea47a5229baca2ed49d31164711a95ae33b76cb.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/95fe097c12e142f9e19c8b3cfea47a5229baca2ed49d31164711a95ae33b76cb.png" alt="VT100 cursor blink" width="240"> <img src="../media/83/838b940c36bab770dedfdca5fd3ab2f9883f2be4dea2c727888e92aa254ef146.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/95fe097c12e142f9e19c8b3cfea47a5229baca2ed49d31164711a95ae33b76cb.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/95fe097c12e142f9e19c8b3cfea47a5229baca2ed49d31164711a95ae33b76cb.png" alt="VT100 cursor blink" width="240"> <img src="../media/83/838b940c36bab770dedfdca5fd3ab2f9883f2be4dea2c727888e92aa254ef146.png" alt="VT100 cursor blink" width="240"> <img src="../media/06/0682b5036e7ad8e297fdb5116846cb0b698a8e423abccf792347874386b8def8.png" alt="VT100 cursor blink" width="240"> <img src="../media/06/0682b5036e7ad8e297fdb5116846cb0b698a8e423abccf792347874386b8def8.png" alt="VT100 cursor blink" width="240"> <img src="../media/83/838b940c36bab770dedfdca5fd3ab2f9883f2be4dea2c727888e92aa254ef146.png" alt="VT100 cursor blink" width="240"> <img src="../media/06/0682b5036e7ad8e297fdb5116846cb0b698a8e423abccf792347874386b8def8.png" alt="VT100 cursor blink" width="240"> <img src="../media/06/0682b5036e7ad8e297fdb5116846cb0b698a8e423abccf792347874386b8def8.png" alt="VT100 cursor blink" width="240"> <img src="../media/83/838b940c36bab770dedfdca5fd3ab2f9883f2be4dea2c727888e92aa254ef146.png" alt="VT100 cursor blink" width="240">

Screen measurements for test demo <img src="../media/8b/8b980e286a3a45287c45c5afaccb738911878bf428f32005742a5a42d30526d0.png" alt="VT100 character reference" width="240"> <img src="../media/8b/8b980e286a3a45287c45c5afaccb738911878bf428f32005742a5a42d30526d0.png" alt="VT100 character reference" width="240"> <img src="../media/c4/c4ad1644aefcd21a8b0d322c75d6427245d2d4d04b31cd87c45979b4aed3483e.png" alt="VT100 character reference" width="240"> <img src="../media/8b/8b980e286a3a45287c45c5afaccb738911878bf428f32005742a5a42d30526d0.png" alt="VT100 character reference" width="240"> <img src="../media/8b/8b980e286a3a45287c45c5afaccb738911878bf428f32005742a5a42d30526d0.png" alt="VT100 character reference" width="240"> <img src="../media/c4/c4ad1644aefcd21a8b0d322c75d6427245d2d4d04b31cd87c45979b4aed3483e.png" alt="VT100 character reference" width="240"> <img src="../media/91/91ea47f83dcfc6b0d7c047d4b75d81b9cdd8d726c1c6d2c1ee6a86efca382758.png" alt="VT100 cursor blink" width="240"> <img src="../media/91/91ea47f83dcfc6b0d7c047d4b75d81b9cdd8d726c1c6d2c1ee6a86efca382758.png" alt="VT100 cursor blink" width="240"> <img src="../media/5a/5af118dc3ef6ce26d8cc343522fc89f62cf0a3155558665b434de93db099bf09.png" alt="VT100 cursor blink" width="240"> <img src="../media/91/91ea47f83dcfc6b0d7c047d4b75d81b9cdd8d726c1c6d2c1ee6a86efca382758.png" alt="VT100 cursor blink" width="240"> <img src="../media/91/91ea47f83dcfc6b0d7c047d4b75d81b9cdd8d726c1c6d2c1ee6a86efca382758.png" alt="VT100 cursor blink" width="240"> <img src="../media/5a/5af118dc3ef6ce26d8cc343522fc89f62cf0a3155558665b434de93db099bf09.png" alt="VT100 cursor blink" width="240"> <img src="../media/46/468325a4439bbc6792dcf861941e7a88ca909163a892ce2167d7557301882cd1.png" alt="VT100 cursor blink" width="240"> <img src="../media/46/468325a4439bbc6792dcf861941e7a88ca909163a892ce2167d7557301882cd1.png" alt="VT100 cursor blink" width="240"> <img src="../media/5a/5af118dc3ef6ce26d8cc343522fc89f62cf0a3155558665b434de93db099bf09.png" alt="VT100 cursor blink" width="240"> <img src="../media/46/468325a4439bbc6792dcf861941e7a88ca909163a892ce2167d7557301882cd1.png" alt="VT100 cursor blink" width="240"> <img src="../media/46/468325a4439bbc6792dcf861941e7a88ca909163a892ce2167d7557301882cd1.png" alt="VT100 cursor blink" width="240"> <img src="../media/5a/5af118dc3ef6ce26d8cc343522fc89f62cf0a3155558665b434de93db099bf09.png" alt="VT100 cursor blink" width="240">

Screen measurements for test set-clear-blink <img src="../media/d7/d7c0a346c273d793bb721b95648c7d50abf895a25e3aa5cc4e87bba52e938ad7.png" alt="VT100 character reference" width="240"> <img src="../media/d7/d7c0a346c273d793bb721b95648c7d50abf895a25e3aa5cc4e87bba52e938ad7.png" alt="VT100 character reference" width="240"> <img src="../media/93/93da6b5162c09b6df03f84404422b27462c7751be2a288cb17d5427964ab6637.png" alt="VT100 character reference" width="240"> <img src="../media/d7/d7c0a346c273d793bb721b95648c7d50abf895a25e3aa5cc4e87bba52e938ad7.png" alt="VT100 character reference" width="240"> <img src="../media/d7/d7c0a346c273d793bb721b95648c7d50abf895a25e3aa5cc4e87bba52e938ad7.png" alt="VT100 character reference" width="240"> <img src="../media/93/93da6b5162c09b6df03f84404422b27462c7751be2a288cb17d5427964ab6637.png" alt="VT100 character reference" width="240"> <img src="../media/5b/5bda0b9dbc69dd8a91339b557898908f72dbaf4daecda70879c26ac50ae5166e.png" alt="VT100 cursor blink" width="240"> <img src="../media/5b/5bda0b9dbc69dd8a91339b557898908f72dbaf4daecda70879c26ac50ae5166e.png" alt="VT100 cursor blink" width="240"> <img src="../media/6a/6a8a3ed7ef1d2824a8884d949a9bfda777d4f81bcb5c60340c7ae914440c18ab.png" alt="VT100 cursor blink" width="240"> <img src="../media/5b/5bda0b9dbc69dd8a91339b557898908f72dbaf4daecda70879c26ac50ae5166e.png" alt="VT100 cursor blink" width="240"> <img src="../media/5b/5bda0b9dbc69dd8a91339b557898908f72dbaf4daecda70879c26ac50ae5166e.png" alt="VT100 cursor blink" width="240"> <img src="../media/6a/6a8a3ed7ef1d2824a8884d949a9bfda777d4f81bcb5c60340c7ae914440c18ab.png" alt="VT100 cursor blink" width="240"> <img src="../media/e7/e7e07015831abc74eef37cb5896b7a7ef860b6a511511b32ab3fb6561dc46faa.png" alt="VT100 cursor blink" width="240"> <img src="../media/e7/e7e07015831abc74eef37cb5896b7a7ef860b6a511511b32ab3fb6561dc46faa.png" alt="VT100 cursor blink" width="240"> <img src="../media/6a/6a8a3ed7ef1d2824a8884d949a9bfda777d4f81bcb5c60340c7ae914440c18ab.png" alt="VT100 cursor blink" width="240"> <img src="../media/e7/e7e07015831abc74eef37cb5896b7a7ef860b6a511511b32ab3fb6561dc46faa.png" alt="VT100 cursor blink" width="240"> <img src="../media/e7/e7e07015831abc74eef37cb5896b7a7ef860b6a511511b32ab3fb6561dc46faa.png" alt="VT100 cursor blink" width="240"> <img src="../media/6a/6a8a3ed7ef1d2824a8884d949a9bfda777d4f81bcb5c60340c7ae914440c18ab.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *bold*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”; expected the cursor at row 20, column 1; the cursor was at row 20, column 2
- Test *demo*: expected the cell at row 8, column 34 to hold “T”; the cell at row 8, column 34 held “T”; expected the cell at row 8, column 51 to hold “D”; the cell at row 8, column 51 held “D”
- Test *set-clear-blink*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status verified-provisional · tests `dec-vt420/rectangles/deccara-changes-attributes#bold` ❌, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ✅, `dec-vt420/rectangles/deccara-changes-attributes#demo` ❌, `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T175608Z-1c01`, primary cold run of a paired acquisition, recorded 2026-12-22T17:56:08Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 2b636f7eb49aba21f05b554f04893a6398fbd76f4141e35cfabfeaba897bca84.
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#bold`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#demo`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ❌ Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

![Flipping highlighting on and off over a block of text on Genuine VT100 firmware (emulated) (test demo)](../media/b6/b6d2a18d976064c2402f06415f78883529d1bf3a5283e5e6a03be070b3247dfe.gif)

*No change seen during 4.1 seconds (target region).*

Screen measurements for test demo <img src="../media/46/46ec38dbf54d05ec5e4b58272372fa23626f7dd9fe8b96e4c35a0e66e3c5f727.png" alt="VT100 character reference" width="240"> <img src="../media/46/46ec38dbf54d05ec5e4b58272372fa23626f7dd9fe8b96e4c35a0e66e3c5f727.png" alt="VT100 character reference" width="240"> <img src="../media/97/97c8dbc5ac6a8852edfe16213369f164271d79fd8e9f32fb6705bb3cf20c4292.png" alt="VT100 character reference" width="240"> <img src="../media/46/46ec38dbf54d05ec5e4b58272372fa23626f7dd9fe8b96e4c35a0e66e3c5f727.png" alt="VT100 character reference" width="240"> <img src="../media/46/46ec38dbf54d05ec5e4b58272372fa23626f7dd9fe8b96e4c35a0e66e3c5f727.png" alt="VT100 character reference" width="240"> <img src="../media/97/97c8dbc5ac6a8852edfe16213369f164271d79fd8e9f32fb6705bb3cf20c4292.png" alt="VT100 character reference" width="240"> <img src="../media/50/5014a9b417ef5504528d9c3535fda3433919253dcb721dff3116ee291a83abed.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/5014a9b417ef5504528d9c3535fda3433919253dcb721dff3116ee291a83abed.png" alt="VT100 cursor blink" width="240"> <img src="../media/d5/d5b020f37fb665ade45286acc7b5e95f65e80ce7b843c829d18aac1a36cc2673.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/5014a9b417ef5504528d9c3535fda3433919253dcb721dff3116ee291a83abed.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/5014a9b417ef5504528d9c3535fda3433919253dcb721dff3116ee291a83abed.png" alt="VT100 cursor blink" width="240"> <img src="../media/d5/d5b020f37fb665ade45286acc7b5e95f65e80ce7b843c829d18aac1a36cc2673.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74adddae3c7dcf976d3ea2ebb837404089f9e9a4bc29a0a059cebd3603cfce7a.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74adddae3c7dcf976d3ea2ebb837404089f9e9a4bc29a0a059cebd3603cfce7a.png" alt="VT100 cursor blink" width="240"> <img src="../media/d5/d5b020f37fb665ade45286acc7b5e95f65e80ce7b843c829d18aac1a36cc2673.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74adddae3c7dcf976d3ea2ebb837404089f9e9a4bc29a0a059cebd3603cfce7a.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74adddae3c7dcf976d3ea2ebb837404089f9e9a4bc29a0a059cebd3603cfce7a.png" alt="VT100 cursor blink" width="240"> <img src="../media/d5/d5b020f37fb665ade45286acc7b5e95f65e80ce7b843c829d18aac1a36cc2673.png" alt="VT100 cursor blink" width="240">

Screen measurements for test toggle-blink <img src="../media/55/55bbc48939bbaf102f1a8e8558685547c169624d539fa45201cf391566e1fc07.png" alt="VT100 character reference" width="240"> <img src="../media/55/55bbc48939bbaf102f1a8e8558685547c169624d539fa45201cf391566e1fc07.png" alt="VT100 character reference" width="240"> <img src="../media/80/80ef3e925737e50371f4c6ff64fc557c93ebeb6796e837eb425221432903f974.png" alt="VT100 character reference" width="240"> <img src="../media/55/55bbc48939bbaf102f1a8e8558685547c169624d539fa45201cf391566e1fc07.png" alt="VT100 character reference" width="240"> <img src="../media/55/55bbc48939bbaf102f1a8e8558685547c169624d539fa45201cf391566e1fc07.png" alt="VT100 character reference" width="240"> <img src="../media/80/80ef3e925737e50371f4c6ff64fc557c93ebeb6796e837eb425221432903f974.png" alt="VT100 character reference" width="240"> <img src="../media/7b/7b8742703b26fb94f9ee2f0f3db22ab28aff2d8a5954ed333c93982ed8416ce9.png" alt="VT100 cursor blink" width="240"> <img src="../media/7b/7b8742703b26fb94f9ee2f0f3db22ab28aff2d8a5954ed333c93982ed8416ce9.png" alt="VT100 cursor blink" width="240"> <img src="../media/92/92e9eb4a49f0ae00ac6f2b35c27d6a92546087cadbe6f431a39e80e2c43244da.png" alt="VT100 cursor blink" width="240"> <img src="../media/7b/7b8742703b26fb94f9ee2f0f3db22ab28aff2d8a5954ed333c93982ed8416ce9.png" alt="VT100 cursor blink" width="240"> <img src="../media/7b/7b8742703b26fb94f9ee2f0f3db22ab28aff2d8a5954ed333c93982ed8416ce9.png" alt="VT100 cursor blink" width="240"> <img src="../media/92/92e9eb4a49f0ae00ac6f2b35c27d6a92546087cadbe6f431a39e80e2c43244da.png" alt="VT100 cursor blink" width="240"> <img src="../media/02/02eef6784542aa9e7dd8480db3e75e065e47911440a67cbd15666797130b950a.png" alt="VT100 cursor blink" width="240"> <img src="../media/02/02eef6784542aa9e7dd8480db3e75e065e47911440a67cbd15666797130b950a.png" alt="VT100 cursor blink" width="240"> <img src="../media/92/92e9eb4a49f0ae00ac6f2b35c27d6a92546087cadbe6f431a39e80e2c43244da.png" alt="VT100 cursor blink" width="240"> <img src="../media/02/02eef6784542aa9e7dd8480db3e75e065e47911440a67cbd15666797130b950a.png" alt="VT100 cursor blink" width="240"> <img src="../media/02/02eef6784542aa9e7dd8480db3e75e065e47911440a67cbd15666797130b950a.png" alt="VT100 cursor blink" width="240"> <img src="../media/92/92e9eb4a49f0ae00ac6f2b35c27d6a92546087cadbe6f431a39e80e2c43244da.png" alt="VT100 cursor blink" width="240">

Screen measurements for test toggle-bold <img src="../media/c7/c766d10b3fec8e8eabef4ed4a9a24427147a375fb5816354e919d07c2ac64038.png" alt="VT100 character reference" width="240"> <img src="../media/c7/c766d10b3fec8e8eabef4ed4a9a24427147a375fb5816354e919d07c2ac64038.png" alt="VT100 character reference" width="240"> <img src="../media/57/5731b3bda0594f4c78cb8c2eab5ebeb8f6ba6a8d7e5ac10a977a583e1eacc5cd.png" alt="VT100 character reference" width="240"> <img src="../media/c7/c766d10b3fec8e8eabef4ed4a9a24427147a375fb5816354e919d07c2ac64038.png" alt="VT100 character reference" width="240"> <img src="../media/c7/c766d10b3fec8e8eabef4ed4a9a24427147a375fb5816354e919d07c2ac64038.png" alt="VT100 character reference" width="240"> <img src="../media/57/5731b3bda0594f4c78cb8c2eab5ebeb8f6ba6a8d7e5ac10a977a583e1eacc5cd.png" alt="VT100 character reference" width="240"> <img src="../media/3e/3ee02e77d9f31850f3eefcbc318b5126349938f956254ee41336d9d79bba7f08.png" alt="VT100 cursor blink" width="240"> <img src="../media/3e/3ee02e77d9f31850f3eefcbc318b5126349938f956254ee41336d9d79bba7f08.png" alt="VT100 cursor blink" width="240"> <img src="../media/13/13d4ee771a8d311f63309d59f06db8d91b1241a8b951fe74b31220bf6274dc06.png" alt="VT100 cursor blink" width="240"> <img src="../media/3e/3ee02e77d9f31850f3eefcbc318b5126349938f956254ee41336d9d79bba7f08.png" alt="VT100 cursor blink" width="240"> <img src="../media/3e/3ee02e77d9f31850f3eefcbc318b5126349938f956254ee41336d9d79bba7f08.png" alt="VT100 cursor blink" width="240"> <img src="../media/13/13d4ee771a8d311f63309d59f06db8d91b1241a8b951fe74b31220bf6274dc06.png" alt="VT100 cursor blink" width="240"> <img src="../media/64/64ca40425524f7d1fca2b8610744b7ef66a339e3a186a1b74bb447975b5aed27.png" alt="VT100 cursor blink" width="240"> <img src="../media/64/64ca40425524f7d1fca2b8610744b7ef66a339e3a186a1b74bb447975b5aed27.png" alt="VT100 cursor blink" width="240"> <img src="../media/13/13d4ee771a8d311f63309d59f06db8d91b1241a8b951fe74b31220bf6274dc06.png" alt="VT100 cursor blink" width="240"> <img src="../media/64/64ca40425524f7d1fca2b8610744b7ef66a339e3a186a1b74bb447975b5aed27.png" alt="VT100 cursor blink" width="240"> <img src="../media/64/64ca40425524f7d1fca2b8610744b7ef66a339e3a186a1b74bb447975b5aed27.png" alt="VT100 cursor blink" width="240"> <img src="../media/13/13d4ee771a8d311f63309d59f06db8d91b1241a8b951fe74b31220bf6274dc06.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *demo*: expected the cell at row 10, column 10 to hold “p”; the cell at row 10, column 10 held “p”; expected the cell at row 10, column 23 to hold “R”; the cell at row 10, column 23 held “R”; expected the cell at row 10, column 36 to hold “S”; the cell at row 10, column 36 held “S”; expected the cell at row 10, column 49 to hold “s”; the cell at row 10, column 49 held “s”
- Test *toggle-blink*: expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”
- Test *toggle-bold*: expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”; expected the cell at row 5, column 13 to hold “D”; the cell at row 5, column 13 held “D”; expected the cursor at row 20, column 1; the cursor was at row 20, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status verified-provisional · tests `dec-vt420/rectangles/decrara-reverses-attributes#demo` ❌, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ❌, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T175608Z-1c01`, primary cold run of a paired acquisition, recorded 2026-12-22T17:56:08Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 2b636f7eb49aba21f05b554f04893a6398fbd76f4141e35cfabfeaba897bca84.
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#demo`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ❌ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on Genuine VT100 firmware (emulated) (test demo)](../media/1a/1acc162130ff8b6929e71701c9d4408521294b7089e68c7783501fab6f7ad211.png)

Screen measurements for test demo <img src="../media/45/45ec694e1477e7a43a408c740620f50a3cf5ba569200cc7880c98d9c3a10aa0a.png" alt="VT100 character reference" width="240"> <img src="../media/45/45ec694e1477e7a43a408c740620f50a3cf5ba569200cc7880c98d9c3a10aa0a.png" alt="VT100 character reference" width="240"> <img src="../media/28/2811fa95d0d383f14a0750b3d658f96b6dddea18af34bfaf3b8312d8a4dffac1.png" alt="VT100 character reference" width="240"> <img src="../media/45/45ec694e1477e7a43a408c740620f50a3cf5ba569200cc7880c98d9c3a10aa0a.png" alt="VT100 character reference" width="240"> <img src="../media/45/45ec694e1477e7a43a408c740620f50a3cf5ba569200cc7880c98d9c3a10aa0a.png" alt="VT100 character reference" width="240"> <img src="../media/28/2811fa95d0d383f14a0750b3d658f96b6dddea18af34bfaf3b8312d8a4dffac1.png" alt="VT100 character reference" width="240"> <img src="../media/c6/c684912ecfc5b87bc9c871e381259df737882c01a2c904953d1077570040c2a7.png" alt="VT100 cursor blink" width="240"> <img src="../media/c6/c684912ecfc5b87bc9c871e381259df737882c01a2c904953d1077570040c2a7.png" alt="VT100 cursor blink" width="240"> <img src="../media/6c/6c3cfb9b4bf16e86f0cd66796f917c2231a7e5699a335f84776ad02ced40339c.png" alt="VT100 cursor blink" width="240"> <img src="../media/c6/c684912ecfc5b87bc9c871e381259df737882c01a2c904953d1077570040c2a7.png" alt="VT100 cursor blink" width="240"> <img src="../media/c6/c684912ecfc5b87bc9c871e381259df737882c01a2c904953d1077570040c2a7.png" alt="VT100 cursor blink" width="240"> <img src="../media/6c/6c3cfb9b4bf16e86f0cd66796f917c2231a7e5699a335f84776ad02ced40339c.png" alt="VT100 cursor blink" width="240"> <img src="../media/0a/0a9dd17905f267d15d38607b88a5170d19cbf81e3350b07a56753e799a21cda8.png" alt="VT100 cursor blink" width="240"> <img src="../media/0a/0a9dd17905f267d15d38607b88a5170d19cbf81e3350b07a56753e799a21cda8.png" alt="VT100 cursor blink" width="240"> <img src="../media/6c/6c3cfb9b4bf16e86f0cd66796f917c2231a7e5699a335f84776ad02ced40339c.png" alt="VT100 cursor blink" width="240"> <img src="../media/0a/0a9dd17905f267d15d38607b88a5170d19cbf81e3350b07a56753e799a21cda8.png" alt="VT100 cursor blink" width="240"> <img src="../media/0a/0a9dd17905f267d15d38607b88a5170d19cbf81e3350b07a56753e799a21cda8.png" alt="VT100 cursor blink" width="240"> <img src="../media/6c/6c3cfb9b4bf16e86f0cd66796f917c2231a7e5699a335f84776ad02ced40339c.png" alt="VT100 cursor blink" width="240">

Screen measurements for test rectangle <img src="../media/86/869f1ed64ef93b50538c4ce0faebb1e3817b31677ba234107e00e6b7f2a25db3.png" alt="VT100 character reference" width="240"> <img src="../media/86/869f1ed64ef93b50538c4ce0faebb1e3817b31677ba234107e00e6b7f2a25db3.png" alt="VT100 character reference" width="240"> <img src="../media/b2/b24bcf6c0ac65d40f2a6e0656172fd772c3f9f4df755c41de8e91dd7dea88f9d.png" alt="VT100 character reference" width="240"> <img src="../media/86/869f1ed64ef93b50538c4ce0faebb1e3817b31677ba234107e00e6b7f2a25db3.png" alt="VT100 character reference" width="240"> <img src="../media/86/869f1ed64ef93b50538c4ce0faebb1e3817b31677ba234107e00e6b7f2a25db3.png" alt="VT100 character reference" width="240"> <img src="../media/b2/b24bcf6c0ac65d40f2a6e0656172fd772c3f9f4df755c41de8e91dd7dea88f9d.png" alt="VT100 character reference" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240">

Screen measurements for test stream <img src="../media/7d/7ddf25102c495f5a02f5b640e6c6a4998843f38dc58b4e1ceb772ac151b5ea99.png" alt="VT100 character reference" width="240"> <img src="../media/7d/7ddf25102c495f5a02f5b640e6c6a4998843f38dc58b4e1ceb772ac151b5ea99.png" alt="VT100 character reference" width="240"> <img src="../media/d2/d22b7f606f928c8a1b4591c18403198a7d3f9f8964a23dc7426b8a348bee6b4a.png" alt="VT100 character reference" width="240"> <img src="../media/7d/7ddf25102c495f5a02f5b640e6c6a4998843f38dc58b4e1ceb772ac151b5ea99.png" alt="VT100 character reference" width="240"> <img src="../media/7d/7ddf25102c495f5a02f5b640e6c6a4998843f38dc58b4e1ceb772ac151b5ea99.png" alt="VT100 character reference" width="240"> <img src="../media/d2/d22b7f606f928c8a1b4591c18403198a7d3f9f8964a23dc7426b8a348bee6b4a.png" alt="VT100 character reference" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/d3/d3f559159377e7c79f40ec6e8bd7a15a8ff6c5880ccb478d04a0c4a5ec2de4fa.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/7d/7d4cf8a4a21962b5c0d19fadf2388c77f6d0f17ab08d47f802169c1551091cb1.png" alt="VT100 cursor blink" width="240"> <img src="../media/b8/b8dcfdb5586e5763aa2b1e7f276698fdc639599f7a73e791b3d7f08d789bed9f.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *demo*: expected the cell at row 8, column 12 to hold “h”; the cell at row 8, column 12 held “h”; expected the cell at row 12, column 46 to hold “b”; the cell at row 12, column 46 held “b”
- Test *rectangle*: expected the cell at row 5, column 4 to hold “D”; the cell at row 5, column 4 held “D”; expected the cell at row 5, column 6 to hold “F”; the cell at row 5, column 6 held “F”; expected the cell at row 6, column 5 to hold “E”; the cell at row 6, column 5 held “E”
- Test *stream*: expected the cell at row 5, column 4 to hold “D”; the cell at row 5, column 4 held “D”; expected the cell at row 5, column 8 to hold “H”; the cell at row 5, column 8 held “H”; expected the cell at row 6, column 2 to hold “B”; the cell at row 6, column 2 held “B”; expected the cell at row 6, column 6 to hold “F”; the cell at row 6, column 6 held “F”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status verified-provisional · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T180043Z-68f0`, primary cold run of a paired acquisition, recorded 2026-12-22T18:00:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 2b636f7eb49aba21f05b554f04893a6398fbd76f4141e35cfabfeaba897bca84.
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle`: Readback: screen grid attributes
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decrqde-reports-displayed-extent"></a>

## 🚫 Asking how much of the page is on view

A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. Programs use the answer to find out the size of the window they are drawing in.

**What you should see:** The terminal was asked how much of the page it shows. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 2 4 ; 8 0 ; 1 ; 1 ; 1 " w: 24 lines and 80 columns, starting at column 1, line 1, of page 1. "(no answer)" means the terminal does not support the request; other numbers mean it reported the wrong size or position.

![Asking how much of the page is on view on Genuine VT100 firmware (emulated) (test demo)](../media/21/21a25073369008a3a251a698d9f21d27ee483ae3659063cba7ddd637d8e11128.png)

**What went wrong**

- Test *extent*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

One behaviour on this card relies on this one and was not scored: [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decrqde-reports-displayed-extent/README.md)

<sub>`dec-vt420/reports/decrqde-reports-displayed-extent` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decrqde-reports-displayed-extent#extent` 🚫, `dec-vt420/reports/decrqde-reports-displayed-extent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T010606Z-f519`, single cold capture, recorded 2026-12-20T01:06:06Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt420/reports/decrqde-reports-displayed-extent#extent`: no reply before the sentinel
- Note from test `dec-vt420/reports/decrqde-reports-displayed-extent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## 🚫 Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on Genuine VT100 firmware (emulated) (test demo)](../media/e8/e8058cd6a91807ac1d90115749db3777fe9bb9cb9ad15423eed492628f2ccd97.png)

**What went wrong**

- Test *position-and-page*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

2 behaviours on this card rely on this one and were not scored: [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page), [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` 🚫, `dec-vt420/reports/decxcpr-reports-page#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153150Z-c0ed`, single session with resets between cases, recorded 2026-12-19T15:31:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt420/reports/decxcpr-reports-page#position-and-page`: no reply before the sentinel
- Note from test `dec-vt420/reports/decxcpr-reports-page#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-da3-reports-unit-id"></a>

## ❌ Asking for the terminal's unit number

Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. The answer is a short message holding eight hexadecimal digits.

**What you should see:** The terminal was asked for its unit number. The line "Terminal answered:" shows ESC P ! | followed by eight hexadecimal digits (0 to 9 and A to F) and ESC \\, like the example in the line "Correct answer:" above it; the digits themselves differ from terminal to terminal (xterm reports zeros). "(no answer)" means the terminal does not support the request.

![Asking for the terminal's unit number on Genuine VT100 firmware (emulated) (test demo)](../media/2b/2b6d63de8432e001bc5c091d12f7cd468bc3f8e26da990d5b8060518e64a4519.png)

**What went wrong**

- Test *unit-id*: expected an answer like `ESC P 8 hexadecimal digits ESC \`; it answered `ESC [ ? 1 ; 0 c`
- Test *explicit-zero*: expected an answer like `ESC P 8 hexadecimal digits ESC \`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC P 8 hexadecimal digits ESC \`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/da3-reports-unit-id/README.md)

<sub>`dec-vt420/reports/da3-reports-unit-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/da3-reports-unit-id#unit-id` ❌, `dec-vt420/reports/da3-reports-unit-id#explicit-zero` ❌, `dec-vt420/reports/da3-reports-unit-id#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144717Z-7fb8`, single session with resets between cases, recorded 2026-12-19T14:47:17Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-scroll-decfi-scrolls-left-at-right-margin"></a>

## ❌ Stepping right, or scrolling sideways at the right margin

This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the left: it starts with 3 instead of 0, and three blank columns stand before the right bar. The arrows and bars did not move. If the text inside is still 0123456789ABCDEFGHIJK, the sideways scroll did not happen; if the arrows moved, it ignored the margins.

![Stepping right, or scrolling sideways at the right margin on Genuine VT100 firmware (emulated) (test demo)](../media/b9/b9e437e3b041df2fe3278e30650fd8fa4ac147fd5191c8106ee9ff50029c8cfb.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *scrolls-at-right-margin*: expected row 5 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”
- Test *moves-right*: expected the terminal to report the cursor at row 5, column 11; it reported row 5, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/scroll/decfi-scrolls-left-at-right-margin/README.md)

<sub>`dec-vt420/scroll/decfi-scrolls-left-at-right-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#scrolls-at-right-margin` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#demo` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#moves-right` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-scroll-decbi-scrolls-right-at-left-margin"></a>

## ❌ Stepping left, or scrolling sideways at the left margin

This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the right: three blank columns stand after the left bar, then 0123456789ABCDEFGH; the last three characters, I, J and K, were pushed out at the right bar. The arrows and bars did not move. If the text inside still starts with 0 right after the left bar, the sideways scroll did not happen.

![Stepping left, or scrolling sideways at the left margin on Genuine VT100 firmware (emulated) (test demo)](../media/a6/a6aa3d670399c3018afd19f5fd24f13a54e027152f4d767f7d99b3e2a4867a14.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *scrolls-at-left-margin*: expected row 5 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”
- Test *moves-left*: expected the terminal to report the cursor at row 5, column 9; it reported row 5, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/scroll/decbi-scrolls-right-at-left-margin/README.md)

<sub>`dec-vt420/scroll/decbi-scrolls-right-at-left-margin` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#scrolls-at-left-margin` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#demo` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#moves-left` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153802Z-ccf2`, single session with resets between cases, recorded 2026-12-19T15:38:02Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 1; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt420 | 22.0% (9/41) | 83.7% (41/49) | 49 | 9 | 27 | 0 | 5 | 8 | 0 | 0 |
| dec-vt420 (own) | 3.7% (1/27) | 79.4% (27/34) | 34 | 1 | 21 | 0 | 5 | 7 | 0 | 0 |
| dec-vt320 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt220 (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (6/6, n<10) | 100% (6/6) | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/4, n<10) | 100% (4/4) | 4 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 72.7% (8/11) | 100% (11/11) | 11 | 8 | 3 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | 3.7% (1/27) | 79.4% (27/34) | 34 | 1 | 21 | 0 | 5 | 7 | 0 | 0 |
| cumulative L1–L4 | 22.0% (9/41) | 83.7% (41/49) | 49 | 9 | 27 | 0 | 5 | 8 | 0 | 0 |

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
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L4 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T180043Z-68f0`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own formatted screen copy: `(:calibrated :terminal :vt100 :attributes (:bold :underline :blink :reverse))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The base VT100 stores one highlighting bit per cell. The reader checked the video-line characters against the calibrated dot patterns with the cursor in two places. In this setup the bit reverses all ten active scans. There are no separate bold, underline or blink bits.
- Run `2026-12-22T175608Z-1c01`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own formatted screen copy: `(:calibrated :terminal :vt100 :attributes (:bold :underline :blink :reverse))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The base VT100 stores one highlighting bit per cell. The reader checked the video-line characters against the calibrated dot patterns with the cursor in two places. In this setup the bit reverses all ten active scans. There are no separate bold, underline or blink bits.
- Run `2026-12-22T164758Z-3c68`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own formatted screen copy: `(:calibrated :terminal :vt100 :attributes (:bold :underline :blink :reverse))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The base VT100 stores one highlighting bit per cell. The reader checked the video-line characters against the calibrated dot patterns with the cursor in two places. In this setup the bit reverses all ten active scans. There are no separate bold, underline or blink bits.
- Run `2026-12-22T152731Z-add2`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T131809Z-3299`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:vt100`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- Run `2026-12-21T022343Z-1398`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-20T010606Z-f519`: single cold capture · no level limit · 7 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T153903Z-614f`: single session with resets between cases · no level limit · 6 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- terminal's own plain text copy: `:vt100`
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- Run `2026-12-19T153802Z-ccf2`: single session with resets between cases · no level limit · 16 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:vt100`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- Run `2026-12-19T153150Z-c0ed`: single session with resets between cases · no level limit · 11 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- terminal's own plain text copy: `:vt100`
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- Run `2026-12-19T144717Z-7fb8`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
