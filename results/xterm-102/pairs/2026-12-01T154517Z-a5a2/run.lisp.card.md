# How xterm acting as a VT102 did against DEC VT102 (DEC Level 1)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

This run recorded outcomes for 44 behaviours: 42 pass, 2 unobservable.

<sub>Verification of the rules themselves: 35 awaiting re-verification; 9 draft.</sub>

<sub>ttest scorecard · terminal `xterm-102` 412 · standard `dec-vt102`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. |
| ✅ pass | [Inserting blank rows](#ecma-48-edit-il-inserts-blank-lines) | A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. |
| ✅ pass | [Deleting rows](#ecma-48-edit-dl-deletes-lines) | A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. |
| ✅ pass | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. |
| ✅ pass | [Erasing from the cursor to the end of the screen](#ecma-48-erase-ed-zero-erases-to-end-of-screen) | A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. |
| ✅ pass | [Erasing from the top of the screen to the cursor](#ecma-48-erase-ed-one-erases-from-start-of-screen) | A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. |
| ✅ pass | [Clearing the whole screen](#ecma-48-erase-ed-two-erases-whole-screen) | A program can wipe the entire screen in one step. |
| ✅ pass | [Erasing from the cursor to the end of the row](#ecma-48-erase-el-zero-erases-to-end-of-line) | A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. |
| ✅ pass | [Erasing from the start of the row to the cursor](#ecma-48-erase-el-one-erases-from-start-of-line) | A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. |
| ✅ pass | [Erasing the whole row](#ecma-48-erase-el-two-erases-whole-line) | A program can wipe the entire row the cursor is on without touching any other row. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ✅ pass (animation not verified) | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass (animation not verified) | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ✅ pass | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ✅ pass | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Moving the cursor never scrolls the screen](#dec-vt100-cursor-cursor-moves-never-scroll) | Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. |
| ✅ pass (animation not verified) | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ✅ pass | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ✅ pass | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [The screen-alignment test pattern](#dec-vt100-reset-decaln-fills-screen-with-e) | DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Scrolling down moves only the rows of the scrolling region](#dec-vt100-scroll-ri-scrolls-only-the-region) | Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. |
| ✅ pass (animation not verified) | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ❔ unobservable | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ✅ pass | [Deleting more characters than the line has left](#dec-vt102-edit-dch-clamps-at-line-end) | A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. |
| ✅ pass | [A count of zero deletes or inserts one](#dec-vt102-edit-dch-il-dl-zero-means-one) | Commands that delete characters, insert lines or delete lines take a count. |
| ✅ pass | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ✅ pass | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ✅ pass | [Insert mode drops what is pushed off the right edge](#dec-vt102-edit-irm-drops-characters-past-right-edge) | In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. |
| ✅ pass | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. |
| ✅ pass | [Sending raw text to the printer](#dec-vt102-printer-mc-five-routes-to-printer) | Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text. |
| ❔ unobservable | [Returning from the printer to the screen](#dec-vt102-printer-mc-four-resumes-display) | The screen starts with EARLIER. |
| ✅ pass | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside. |
| ✅ pass | [Ending a printed page with form feed](#dec-vt102-printer-decpff-controls-form-feed) | The same page is printed twice. |
| ✅ pass | [A full reset turns insert mode off](#dec-vt102-reset-ris-resets-insert-mode) | A full reset puts the terminal back to how it was when it was switched on. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/6/captures/ecma-48-cursor-cup--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/83/captures/ecma-48-edit-dch-deletes-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ✅ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/86/captures/ecma-48-edit-il-inserts-blank-lines--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ✅, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ✅, `ecma-48/edit/il-inserts-blank-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/edit/il-inserts-blank-lines#by-count`: Readback: printed screen contents
- Note from test `ecma-48/edit/il-inserts-blank-lines#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/edit/il-inserts-blank-lines#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ✅ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/89/captures/ecma-48-edit-dl-deletes-lines--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ✅, `ecma-48/edit/dl-deletes-lines#no-parameter` ✅, `ecma-48/edit/dl-deletes-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/edit/dl-deletes-lines#by-count`: Readback: printed screen contents
- Note from test `ecma-48/edit/dl-deletes-lines#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/edit/dl-deletes-lines#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/92/captures/ecma-48-edit-irm-inserts-written-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ✅ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/95/captures/ecma-48-erase-ed-zero-erases-to-end-of-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/97/captures/ecma-48-erase-ed-one-erases-from-start-of-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ✅, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/99/captures/ecma-48-erase-ed-two-erases-whole-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ✅, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#erases-all`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/102/captures/ecma-48-erase-el-zero-erases-to-end-of-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/104/captures/ecma-48-erase-el-one-erases-from-start-of-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ✅, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#erases-before`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/106/captures/ecma-48-erase-el-two-erases-whole-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ✅, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/erase/el-two-erases-whole-line#erases-line`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-two-erases-whole-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/108/captures/ecma-48-sgr-sgr-one-selects-bold--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅, `ecma-48/sgr/sgr-one-selects-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/110/captures/ecma-48-sgr-sgr-four-selects-underline--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅, `ecma-48/sgr/sgr-four-selects-underline#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ (animation not verified) Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/112/captures/ecma-48-sgr-sgr-five-selects-blink--demo.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅, `ecma-48/sgr/sgr-five-selects-blink#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/114/captures/ecma-48-sgr-sgr-seven-selects-negative-image--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ (animation not verified) Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/117/captures/ecma-48-sgr-sgr-zero-cancels-all-renditions--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ✅ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/120/captures/dec-vt52-erase-esc-j-erases-to-end-of-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: Readback: printed screen contents; reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: Readback: printed screen contents; reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ✅ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/123/captures/dec-vt52-erase-esc-k-erases-to-end-of-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: Readback: printed screen contents; reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: Readback: printed screen contents; reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/10/captures/dec-vt100-cursor-cup-clamps-to-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ✅ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/43/captures/dec-vt100-cursor-cursor-moves-never-scroll--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ✅ (animation not verified) Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/47/captures/dec-vt100-cursor-decsc-saves-graphic-rendition--demo.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ✅ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/50/captures/dec-vt100-modes-deccolm-selects-column-count--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ✅, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ✅ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/54/captures/dec-vt100-modes-deccolm-clears-screen-and-homes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/61/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ✅ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/57/captures/dec-vt100-reset-decaln-fills-screen-with-e--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#fills` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#fills`: Readback: printed screen contents
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/19/captures/dec-vt100-scroll-decstbm-homes-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/63/captures/dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/68/captures/dec-vt100-scroll-ind-scrolls-only-the-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#ind`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#nel`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#lf`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ✅ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/71/captures/dec-vt100-scroll-ri-scrolls-only-the-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ✅ (animation not verified) Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/74/captures/dec-vt100-sgr-sgr-attributes-combine--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ✅, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/77/captures/dec-vt100-sgr-sgr-persists-across-cursor-moves--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/80/captures/dec-vt100-sgr-erase-leaves-cells-unattributed--demo.png)

**Why this could not be scored**

- Test *el*: the test could not read the screen attributes this check needs
- Test *ed*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 3, column 3; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 3, column 3; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ✅ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Deleting more characters than the line has left on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/13/captures/dec-vt102-edit-dch-clamps-at-line-end--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ✅, `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge` ✅, `dec-vt102/edit/dch-clamps-at-line-end#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#past-line-end`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-il-dl-zero-means-one"></a>

## ✅ A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**What you should see:** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![A count of zero deletes or inserts one on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/17/captures/dec-vt102-edit-dch-il-dl-zero-means-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · tests `dec-vt102/edit/dch-il-dl-zero-means-one#dch` ✅, `dec-vt102/edit/dch-il-dl-zero-means-one#il` ✅, `dec-vt102/edit/dch-il-dl-zero-means-one#dl` ✅, `dec-vt102/edit/dch-il-dl-zero-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dch`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#il`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dl`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/22/captures/dec-vt102-edit-il-stays-inside-scrolling-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines`: Readback: printed screen contents
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin`: Readback: printed screen contents
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/25/captures/dec-vt102-edit-dl-stays-inside-scrolling-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

## ✅ Insert mode drops what is pushed off the right edge

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**What you should see:** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

![Insert mode drops what is pushed off the right edge on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/28/captures/dec-vt102-edit-irm-drops-characters-past-right-edge--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

<sub>`dec-vt102/edit/irm-drops-characters-past-right-edge` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ✅ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Printing the displayed page on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/30/captures/dec-vt102-printer-mc-zero-prints-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` ✅, `dec-vt102/printer/mc-zero-prints-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/printer/mc-zero-prints-screen#scored`: printer byte form text is not this terminal's (attributed)
- Note from test `dec-vt102/printer/mc-zero-prints-screen#demo`: printer byte form text is not this terminal's (attributed)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## ✅ Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/32/captures/dec-vt102-printer-mc-five-routes-to-printer--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` ✅, `dec-vt102/printer/mc-five-routes-to-printer#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❔ Returning from the printer to the screen

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**What you should see:** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/34/captures/dec-vt102-printer-mc-four-resumes-display--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#scored` ❔, `dec-vt102/printer/mc-four-resumes-display#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/printer/mc-four-resumes-display#scored`: Readback: screen grid read through the screen print route; screen print refused: this case uses Media Copy, so the printer is not an independent observer; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/printer/mc-four-resumes-display#demo`: Readback: screen grid read through the screen print route; screen print refused: this case uses Media Copy, so the printer is not an independent observer; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ✅ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/36/captures/dec-vt102-printer-decpex-selects-print-extent--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ✅, `dec-vt102/printer/decpex-selects-print-extent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte form text is not this terminal's (attributed)
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte form text is not this terminal's (attributed)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## ✅ Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/38/captures/dec-vt102-printer-decpff-controls-form-feed--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` ✅, `dec-vt102/printer/decpff-controls-form-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/printer/decpff-controls-form-feed#scored`: printer byte form text is not this terminal's (attributed)
- Note from test `dec-vt102/printer/decpff-controls-form-feed#demo`: printer byte form text is not this terminal's (attributed)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-reset-ris-resets-insert-mode"></a>

## ✅ A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**What you should see:** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![A full reset turns insert mode off on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-12-01T154517Z-a5a2/1/40/captures/dec-vt102-reset-ris-resets-insert-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset` ✅, `dec-vt102/reset/ris-resets-insert-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.
- Note from test `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/reset/ris-resets-insert-mode#demo`: Readback: printed screen contents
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
| dec-vt102 | 100% (42/42) | 95.5% (42/44) | 44 | 42 | 0 | 0 | 0 | 2 | 0 | 0 |
| dec-vt102 (own) | 100% (10/10) | 90.9% (10/11) | 11 | 10 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt100 (own) | 100% (13/13) | 92.9% (13/14) | 14 | 13 | 0 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | 100% (17/17) | 100% (17/17) | 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 100% (42/42) | 95.5% (42/44) | 44 | 42 | 0 | 0 | 0 | 2 | 0 | 0 |
| cumulative L1 | 100% (42/42) | 95.5% (42/44) | 44 | 42 | 0 | 0 | 0 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?6c` |
| secondary device attributes (DA2) | `>0;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `:unanswered` |
| screen print (Media Copy) | `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))` |
| level limit (--max-level) | `1` |

<details><summary>About this capture</summary>

- Run `2026-12-01T154517Z-a5a2`, whole run, recorded 2026-12-01T15:45:17Z, level limit 1.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 7d9053e873d970986a51cc73431d0c97787742282962973083b7584ed51e8971.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 1, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 1, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- This run was limited to what a genuine DEC Level 1 terminal can answer (--max-level 1), whatever this terminal answers beyond that.
